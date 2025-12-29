resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}
variable "tags" {
  description = "Tags for the resource"
  type        = map(string)
  default     = {}
}
