variable "devA" {

}
variable "acr_devA" {

}
variable "stg_devA" {

}

variable "pip_devA" {
}
variable "vnet_devA" {

  type = map(object({
    name          = string
    rg_name       = string
    location      = string
    address_space = list(string)
  }))

}
variable "aks_devA" {

}
