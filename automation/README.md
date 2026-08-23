# IaC With Packer and Terraform

## Setup
First step is to setup an API token for Packer using the Proxmox GUI.
- Datacenter
- API Tokens
- Add
- Give the token an ID and uncheck the privilage separation.

This token will go in the credentials file along side the token id and url.

To install Packer and Terraform

```bash
# Packer
brew tap hashicorp/tap
brew install hashicorp/tap/packer

# Terraform
brew tap hashicorp/tap
brew install hashicorp/tap/terraform
```

## Packer Build
Builds a VM template on Proxmox (base OS + cloud-init + whatever's baked in, e.g. Docker/Tailscale).
Templates live under `packer/`, one subdirectory each. Run from that subdirectory:

```hcl
`packer validate -var-file='../../credentials.pkr.hcl' jammy.pkr.hcl`
`packer build -var-file='../../credentials.pkr.hcl' jammy.pkr.hcl`
```

## Creating the Resource with Terraform
Provisions an LXC container from a template built above and creates the `mario` user via SSH.
Run from `terraform/`, with `credentials.auto.tfvars` filled in (copy from the `.example` file):

```hcl
`terraform init`
`terraform plan`
`terraform apply -auto-approve`
```

## Configuring with Ansible
Once a container exists, Ansible handles everything after that: OS updates, node_exporter, and
Caddy (reverse proxy + real HTTPS certs via Let's Encrypt). Run from `ansible/` so `ansible.cfg`
is picked up. New containers need to be added to `inventory/hosts.ini` first.

```bash
ansible-playbook playbooks/update.yml
ansible-playbook playbooks/node_exporter.yml
ansible-playbook playbooks/caddy_https.yml --ask-vault-pass
```
