module "resource-group" {

  source  = "../../modules/resource-group"
  rg_name = var.rg_name
}

module "storage-account" {

  source     = "../../modules/storage-account"
  depends_on = [module.resource-group]
  strg       = var.strg

}

module "virtual-network" {

  source     = "../../modules/virtual-network"
  vnet       = var.vnet
  depends_on = [module.resource-group]



}

module "subnet" {

  source     = "../../modules/subnet"
  subs       = var.subs
  depends_on = [module.virtual-network]

}

module "pip" {
  source     = "../../modules/pip"
  depends_on = [module.resource-group]
  pip        = var.pip
}

module "nic" {
  source     = "../../modules/nic"
  depends_on = [module.subnet]
  nic        = var.nic
}

module "vmac" {
  source = "../../modules/virtual-machine"
  depends_on = [ module.nic ]
  vmac = var.vmac
  
}