resource "aws_elastic_beanstalk_application" "vprofile-prod" {
  name        = "vprofile-prod"
  description = "Vprofile production application"

  tags = {
    Name      = "vprofile-prod"
    Managedby = "Terraform"
    Project   = var.PROJECT
  }
}
