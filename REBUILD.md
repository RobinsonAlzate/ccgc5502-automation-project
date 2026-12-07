# Rebuild checklist (recording day)

1. `az login --use-device-code`, then `. ~/.profile`
   (needs ARM_SUBSCRIPTION_ID, ARM_TENANT_ID, ARM_CLIENT_ID, ARM_CLIENT_SECRET in ~/.profile; never stored in this repo)
2. Only if the backend was deleted: `bash scripts/bootstrap-backend.sh` then `. ~/.profile`
3. `ls ~/.ssh/id_rsa.pub` (the VMs use this key; create one with `ssh-keygen -f ~/.ssh/id_rsa -N ""` if missing)
4. `cd terraform-final && terraform init && terraform validate && terraform plan`  (expect 48 to add)
5. `terraform apply -auto-approve`  (Ansible runs automatically via terraform_data)
6. Verify: `terraform state list | nl` (48 lines), `terraform output`, SSH as user100, load balancer in a browser
7. Destroy: `terraform destroy -auto-approve`
