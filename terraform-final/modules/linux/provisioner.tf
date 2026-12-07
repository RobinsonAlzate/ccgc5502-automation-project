locals {
  ansible_env = {
    ANSIBLE_CONFIG            = "${var.ansible_dir}/ansible.cfg"
    ANSIBLE_HOST_KEY_CHECKING = "False"
    ANSIBLE_FORCE_COLOR       = "true"
    PYTHONUNBUFFERED          = "1"
  }
}

resource "terraform_data" "ansible" {
  # run again whenever any VM is recreated
  triggers_replace = [for vm in azurerm_linux_virtual_machine.this : vm.id]

  # data disks must be attached before the datadisk role runs
  depends_on = [azurerm_virtual_machine_data_disk_attachment.data]

  provisioner "local-exec" {
    working_dir = var.ansible_dir
    environment = local.ansible_env
    command     = "ansible linux -m ansible.builtin.wait_for_connection -a 'timeout=300 delay=10'"
  }

  provisioner "local-exec" {
    working_dir = var.ansible_dir
    environment = local.ansible_env
    command     = "ansible linux -b -m ansible.builtin.command -a 'cloud-init status --wait'"
  }

  provisioner "local-exec" {
    working_dir = var.ansible_dir
    environment = local.ansible_env
    command     = "ansible-playbook ${var.playbook_file}"
  }
}
