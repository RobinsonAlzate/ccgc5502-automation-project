# Rebuild checklist
1. `az login --use-device-code`, then `. ~/.profile` (ARM_* variables live only in ~/.profile, never in this repo)
2. If the backend was deleted: `bash scripts/bootstrap-backend.sh` then `. ~/.profile`
3. Check `~/.ssh/id_rsa.pub` exists (create with `ssh-keygen -f ~/.ssh/id_rsa -N ""` if not)
4. `cd terraform-final && terraform init && terraform validate && terraform plan` (expect 48 to add)
5. `terraform apply -auto-approve` (Ansible runs through terraform_data)
6. Verify: `terraform state list | nl`, `terraform output`, SSH as user100, load balancer in a browser
7. `terraform destroy -auto-approve`
