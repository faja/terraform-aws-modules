// locals tags {{{
locals {
  terraform_module_name    = basename(abspath(path.module))
  terraform_module_version = trimspace(file("${path.module}/VERSION"))

  tags = {
    "managed-by"               = "terraform"
    "terraform:module-name"    = local.terraform_module_name
    "terraform:module-version" = local.terraform_module_version
    "terraform:repo-path"      = var.repo_path
  }
}

variable "repo_path" {
  type    = string
  default = "-"
}
// }}}
// data {{{
data "aws_caller_identity" "current" {}
// }}}
// locals {{{
locals {
  account_id       = data.aws_caller_identity.current.account_id
  account_root_arn = "arn:aws:iam::${local.account_id}:root"
}
// }}}
// variables {{{
variable "name" {
  type = string
}

variable "noncurrent_version_retention_days" {
  type    = number
  default = 30
}
// }}}
