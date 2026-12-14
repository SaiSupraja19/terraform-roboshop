module "sg" {
    count = length(var.sg_names)
    source = "git::https://github.com/SaiSupraja19/terraform-module-sg.gitt?ref=main"
    project = var.project
    environment = var.environment
    sg_name = replace(var.sg_names[count.index], "_", "-")
    vpc_id = local.vpc_id
}