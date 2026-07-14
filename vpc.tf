module "vpc" {
  source = "terraform-aws-modules/vpc/aws"


  name = var.VPC_NAME
  cidr = var.VpcCIDR

  azs = [var.Zone1, var.Zone2, var.Zone3]

  public_subnets = [var.PubSub1CIDR, var.PubSub2CIDR, var.PubSub3CIDR]

  private_subnets = [var.PrivSub1CIDR, var.PrivSub2CIDR, var.PrivSub3CIDR]

  enable_dns_support      = true
  enable_dns_hostnames    = true
  enable_nat_gateway      = true
  single_nat_gateway      = true
  map_public_ip_on_launch = true

  tags = {
    Name    = var.VPC_NAME
    Project = var.PROJECT
  }

}