locals {
  identity   = var.identity == null ? [] : [var.identity]
  encryption = var.encryption == null ? [] : [var.encryption]
}
