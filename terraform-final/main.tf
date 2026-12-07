locals {
  humber_id = "n10028935"
  prefix    = "8935"
  location  = "canadacentral"

  tags = {
    Project        = "CCGC 5502 Automation Project"
    Name           = "robinson.alzate"
    ExpirationDate = "2028-12-31"
    Environment    = "Lab"
  }

  names = {
    rg      = "${local.prefix}-rg-ccgc5502"
    vnet    = "${local.prefix}-vnet-ccgc5502"
    subnet1 = "${local.prefix}-snet-web"
    subnet2 = "${local.prefix}-snet-app"
    nsg1    = "${local.prefix}-nsg-web"
    nsg2    = "${local.prefix}-nsg-app"
    lb      = "${local.prefix}-lb-ccgc5502"
    law     = "${local.prefix}-law-ccgc5502"
    vault   = "rv-ccgc5502-${local.prefix}"
    storage = "${local.prefix}ccgc5502sa"
    psql    = "${local.prefix}-psql-ccgc5502"
  }

  vnet_cidr    = ["10.0.0.0/16"]
  subnet_cidrs = { web = "10.0.1.0/24", app = "10.0.2.0/24" }

  nsg_web_rules = {
    allow-ssh  = { priority = 100, port = "22" }
    allow-http = { priority = 200, port = "80" }
  }
  nsg_app_rules = {
    allow-rdp   = { priority = 100, port = "3389" }
    allow-winrm = { priority = 200, port = "5985" }
    allow-pgsql = { priority = 300, port = "5432" }
  }
}

module "rg" {
  source   = "./modules/resource_group"
  name     = local.names.rg
  location = local.location
  tags     = local.tags
}

module "network" {
  source        = "./modules/network"
  rg_name       = module.rg.name
  location      = local.location
  tags          = local.tags
  vnet_name     = local.names.vnet
  vnet_cidr     = local.vnet_cidr
  subnet_names  = { web = local.names.subnet1, app = local.names.subnet2 }
  subnet_cidrs  = local.subnet_cidrs
  nsg_names     = { web = local.names.nsg1, app = local.names.nsg2 }
  nsg_web_rules = local.nsg_web_rules
  nsg_app_rules = local.nsg_app_rules
}

locals {
  ssh_key_path = pathexpand("~/.ssh/id_rsa.pub")

  linux = {
    size         = "Standard_F1ads_v7"
    avs          = "${local.prefix}-avs-linux"
    admin        = local.humber_id
    data_disk_gb = 10
    os_disk      = { type = "StandardSSD_LRS", size_gb = 32, caching = "ReadWrite" }
    image = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts-gen2"
      version   = "latest"
    }
    vms = {
      for i in range(1, 4) : "${local.prefix}-c-vm${i}" => {
        dns_label = "${local.humber_id}-c-vm${i}"
      }
    }
  }

  windows = {
    name      = "${local.prefix}-w-vm1"
    dns_label = "${local.humber_id}-w-vm1"
    size      = "Standard_F1ads_v7"
    avs       = "${local.prefix}-avs-windows"
    admin     = "winadm"
    password  = "Winadm!23" # lab-only value from Lab 7. Never reuse it anywhere real.
    os_disk   = { type = "StandardSSD_LRS", size_gb = 128, caching = "ReadWrite" }
    image = {
      publisher = "MicrosoftWindowsServer"
      offer     = "WindowsServer"
      sku       = "2022-datacenter-g2"
      version   = "latest"
    }
  }
}

module "linux" {
  source              = "./modules/linux"
  rg_name             = module.rg.name
  location            = local.location
  tags                = local.tags
  subnet_id           = module.network.subnet_ids["web"]
  avs_name            = local.linux.avs
  vms                 = local.linux.vms
  vm_size             = local.linux.size
  admin_username      = local.linux.admin
  ssh_public_key_path = local.ssh_key_path
  os_disk             = local.linux.os_disk
  image               = local.linux.image
  data_disk_gb        = local.linux.data_disk_gb
  ansible_dir         = local.ansible.dir
  playbook_file       = local.ansible.playbook
}

module "windows" {
  source         = "./modules/windows"
  rg_name        = module.rg.name
  location       = local.location
  tags           = local.tags
  subnet_id      = module.network.subnet_ids["app"]
  avs_name       = local.windows.avs
  vm_name        = local.windows.name
  dns_label      = local.windows.dns_label
  vm_size        = local.windows.size
  admin_username = local.windows.admin
  admin_password = local.windows.password
  os_disk        = local.windows.os_disk
  image          = local.windows.image
}

locals {
  lb = {
    dns_label = "${local.humber_id}-lb"
  }

  db = {
    admin      = "pgadmin"
    db_name    = "appdb"
    version    = "16"
    sku        = "B_Standard_B1ms"
    storage_mb = 32768
  }
}

module "loadbalancer" {
  source    = "./modules/loadbalancer"
  rg_name   = module.rg.name
  location  = local.location
  tags      = local.tags
  name      = local.names.lb
  dns_label = local.lb.dns_label
  nic_ids   = module.linux.nic_ids
}

module "storage" {
  source   = "./modules/storage"
  rg_name  = module.rg.name
  location = local.location
  tags     = local.tags
  name     = local.names.storage
}

module "monitoring" {
  source   = "./modules/monitoring"
  rg_name  = module.rg.name
  location = local.location
  tags     = local.tags
  law_name = local.names.law
  lb_id    = module.loadbalancer.lb_id
}

module "backup" {
  source     = "./modules/backup"
  rg_name    = module.rg.name
  location   = local.location
  tags       = local.tags
  vault_name = local.names.vault
  vm_id      = module.windows.vm_id
}

module "database" {
  source     = "./modules/database"
  rg_name    = module.rg.name
  location   = local.location
  tags       = local.tags
  name       = local.names.psql
  admin      = local.db.admin
  db_name    = local.db.db_name
  pg_version = local.db.version
  sku        = local.db.sku
  storage_mb = local.db.storage_mb
}

locals {
  ansible = {
    dir      = abspath("${path.root}/../ansible")
    playbook = "${local.humber_id}-playbook.yml"
  }
}
