variable "RGS" {}
variable "VNETS" {}
variable "SNETS" {}
variable "pips" {}
variable "storage_accounts" {}
variable "storage_containers" {}
variable "VMS" {

}

variable "admin_password" {
  type      = string
  sensitive = true
}