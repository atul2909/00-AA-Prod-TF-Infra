module "ec2" {
  # Direct reference to tagged/released module repo
  source = "git::https://github.com/mycompany-aws-modules/terraform-aws-ec2.git?ref=v1.2.0"

  instance_type = var.instance_type
  subnet_id     = var.subnet_id
}

