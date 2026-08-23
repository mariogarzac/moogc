# Define containers
module "pihole" {
  source               = "./containers"
  vmid                 = "110"
  hostname             = "pihole"
  ostemplate           = "local:vztmpl/ubuntu-26.04-standard_26.04-1_amd64.tar.zst"
  cores                = 1
  memory               = 512
  disk_size            = "10G"
  storage              = "vm-ssd"
  ip                   = "192.168.71.110/22"
  gw                   = "192.168.68.1"
  ssh_public_key       = var.ssh_public_key
  ssh_private_key_path = var.ssh_private_key_path
}

module "postgres_dev" {
  source               = "./containers"
  vmid                 = "111"
  hostname             = "postgres-dev"
  ostemplate           = "local:vztmpl/ubuntu-26.04-standard_26.04-1_amd64.tar.zst"
  storage              = "vm-ssd"
  cores                = 2
  memory               = 2048
  disk_size            = "20G"
  ip                   = "192.168.71.111/22"
  gw                   = "192.168.68.1"
  ssh_public_key       = var.ssh_public_key
  ssh_private_key_path = var.ssh_private_key_path
}

module "gitea" {
  source                = "./containers"
  vmid                  = "112"
  hostname              = "gitea"
  ostemplate            = "local:vztmpl/ubuntu-26.04-standard_26.04-1_amd64.tar.zst"
  storage               = "vm-ssd"
  cores                 = 1
  memory                = 1024
  disk_size             = "10G"
  ip                    = "192.168.71.112/22"
  gw                    = "192.168.68.1"
  ssh_public_key        = var.ssh_public_key
  ssh_private_key_path  = var.ssh_private_key_path
}

module "quartz_wiki" {
  source                = "./containers"
  vmid                  = "113"
  hostname              = "quartz-wiki"
  ostemplate            = "local:vztmpl/ubuntu-26.04-standard_26.04-1_amd64.tar.zst"
  storage               = "vm-ssd"
  cores                 = 1
  memory                = 512
  disk_size             = "10G"
  ip                    = "192.168.71.113/22"
  gw                    = "192.168.68.1"
  ssh_public_key        = var.ssh_public_key
  ssh_private_key_path  = var.ssh_private_key_path
}

module "cloudflare" {
  source                = "./containers"
  vmid                  = "114"
  hostname              = "cloudflare"
  ostemplate            = "local:vztmpl/ubuntu-26.04-standard_26.04-1_amd64.tar.zst"
  storage               = "vm-ssd"
  cores                 = 1
  memory                = 512
  disk_size             = "5G"
  ip                    = "192.168.71.114/22"
  gw                    = "192.168.68.1"
  ssh_public_key        = var.ssh_public_key
  ssh_private_key_path  = var.ssh_private_key_path
}

module "blitzed" {
  source                = "./containers"
  vmid                  = "115"
  hostname              = "blitzed"
  ostemplate            = "local:vztmpl/ubuntu-26.04-standard_26.04-1_amd64.tar.zst"
  storage               = "vm-ssd"
  cores                 = 1
  memory                = 512
  disk_size             = "10G"
  ip                    = "192.168.71.115/22"
  gw                    = "192.168.68.1"
  ssh_public_key        = var.ssh_public_key
  ssh_private_key_path  = var.ssh_private_key_path
}

module "escalatro" {
  source                = "./containers"
  vmid                  = "116"
  hostname              = "escalatro"
  ostemplate            = "local:vztmpl/ubuntu-26.04-standard_26.04-1_amd64.tar.zst"
  storage               = "vm-ssd"
  cores                 = 1
  memory                = 512
  disk_size             = "10G"
  ip                    = "192.168.71.116/22"
  gw                    = "192.168.68.1"
  ssh_public_key        = var.ssh_public_key
  ssh_private_key_path  = var.ssh_private_key_path
}

module "monitoring" {
  source                = "./containers"
  vmid                  = "117"
  hostname              = "monitoring"
  ostemplate            = "local:vztmpl/ubuntu-26.04-standard_26.04-1_amd64.tar.zst"
  storage               = "vm-ssd"
  cores                 = 1
  memory                = 2048
  disk_size             = "40G"
  ip                    = "192.168.71.117/22"
  gw                    = "192.168.68.1"
  ssh_public_key        = var.ssh_public_key
  ssh_private_key_path  = var.ssh_private_key_path
}

module "caddy" {
  source                = "./containers"
  vmid                  = "118"
  hostname              = "caddy"
  ostemplate            = "local:vztmpl/ubuntu-26.04-standard_26.04-1_amd64.tar.zst"
  storage               = "vm-ssd"
  cores                 = 1
  memory                = 512
  disk_size             = "5G"
  ip                    = "192.168.71.118/22"
  gw                    = "192.168.68.1"
  ssh_public_key        = var.ssh_public_key
  ssh_private_key_path  = var.ssh_private_key_path
}

module "navidrome" {
  source                = "./containers"
  vmid                  = "119"
  hostname              = "navidrome"
  ostemplate            = "local:vztmpl/ubuntu-26.04-standard_26.04-1_amd64.tar.zst"
  storage               = "vm-ssd"
  cores                 = 2
  memory                = 512
  disk_size             = "50G"
  ip                    = "192.168.71.119/22"
  gw                    = "192.168.68.1"
  ssh_public_key        = var.ssh_public_key
  ssh_private_key_path  = var.ssh_private_key_path
}
