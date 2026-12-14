module "vpc" {
    source = "git::https://github.com/SaiSupraja19/terraform-module-vpc.git?ref=main"
    project = var.project
    environment = var.environment
    is_peering_required = true
}