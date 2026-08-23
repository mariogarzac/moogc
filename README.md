# MOOGC

Repository for things done in my server.

Homelab infrastructure-as-code for a Proxmox cluster: Packer builds VM templates, Terraform
provisions LXC containers from them, and Ansible configures the containers afterward (updates,
monitoring, a reverse proxy with real trusted HTTPS certs, etc). See `automation/` for the
details.
