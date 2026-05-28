module "rg" {
  source = "../../module/azurerm_rg"
  rg_dev = var.devA

}
module "acr" {
  source  = "../../module/azurerm_acr"
  acr_dev = var.acr_devA

}
module "stg" {
  depends_on = [module.rg]
  stg_dev    = var.stg_devA
  source     = "../../module/azurerm_stg"

}
module "pip" {
  source = "../../module/azurermpip"

  pip_dev = var.pip_devA

  depends_on = [module.rg]
}

module "vnet" {
  vnet_dev   = var.vnet_devA
  depends_on = [module.rg]
  source     = "../../module/azurerm_vnet"


}
module "aks" {
  aks_dev = var.aks_devA
  source  = "../../module/azurerm_aks"


}
