module "rg" {
  source = "../../Modules/RG"
  rg_set = var.rg_set
}
module "STG" {
  depends_on = [module.rg]
  source     = "../../Modules/STG"
  stgs       = var.STG
}
module "NETWORK" {
  source = "../../Modules/NETWORK"
  nsgs   = var.nsgs
  vnets  = var.vnets
  # subnets = var.subnets
  depends_on = [module.rg]
}

module "KEVAULT" {
  source     = "../../Modules/KEVAULT"
  kvaults    = var.kvaults
  secret     = var.secret
  depends_on = [module.rg]
}

module "VM" {
  source     = "../../Modules/VM"
  vms        = var.vms
  kv_secrets = var.secret
  depends_on = [module.NETWORK, module.public_ip, module.KEVAULT]

}



module "public_ip" {
  source     = "../../Modules/PUBLIC_IP"
  public_ips = var.pips
  depends_on = [module.NETWORK]
}
module "database" {
  source         = "../../Modules/database"
  sql_servers    = var.sql_servers
  sql_databases  = var.sql_databases
  firewall_rules = var.firewall_rules
  kv_secrets     = var.secret
  # sql_administrators = var.sql_administrators


  # sql_virtual_network_rules = var.sql_virtual_network_rules
  depends_on = [module.rg, module.KEVAULT]



}
module "aks_cluster" {
  source      = "../../Modules/aks"
  aks_cluster = var.aks_cluster
  depends_on  = [module.rg, module.NETWORK]

}