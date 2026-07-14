# ---------- Elastic Beanstalk service role ----------
# Used by the Beanstalk service itself to manage resources (ASG, ELB, CloudWatch, etc.)
resource "aws_iam_role" "aws-elasticbeanstalk-service-role" {
  name = "aws-elasticbeanstalk-service-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "elasticbeanstalk.amazonaws.com"
      }
      Action = "sts:AssumeRole"
      Condition = {
        StringEquals = {
          "sts:ExternalId" = "elasticbeanstalk"
        }
      }
    }]
  })

  tags = {
    Name    = "aws-elasticbeanstalk-service-role"
    Project = var.PROJECT
  }
}

resource "aws_iam_role_policy_attachment" "eb-service-enhanced-health" {
  role       = aws_iam_role.aws-elasticbeanstalk-service-role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSElasticBeanstalkEnhancedHealth"
}

resource "aws_iam_role_policy_attachment" "eb-service-managed-updates" {
  role       = aws_iam_role.aws-elasticbeanstalk-service-role.name
  policy_arn = "arn:aws:iam::aws:policy/AWSElasticBeanstalkManagedUpdatesCustomerRolePolicy"
}

# ---------- Elastic Beanstalk EC2 instance role ----------
# Used by the EC2 instances Beanstalk launches (log shipping, health agent, deployment, etc.)
resource "aws_iam_role" "aws-elasticbeanstalk-ec2-role" {
  name = "aws-elasticbeanstalk-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })

  tags = {
    Name    = "aws-elasticbeanstalk-ec2-role"
    Project = var.PROJECT
  }
}

resource "aws_iam_role_policy_attachment" "eb-ec2-web-tier" {
  role       = aws_iam_role.aws-elasticbeanstalk-ec2-role.name
  policy_arn = "arn:aws:iam::aws:policy/AWSElasticBeanstalkWebTier"
}

resource "aws_iam_role_policy_attachment" "eb-ec2-multicontainer-docker" {
  role       = aws_iam_role.aws-elasticbeanstalk-ec2-role.name
  policy_arn = "arn:aws:iam::aws:policy/AWSElasticBeanstalkMulticontainerDocker"
}

resource "aws_iam_role_policy_attachment" "eb-ec2-worker-tier" {
  role       = aws_iam_role.aws-elasticbeanstalk-ec2-role.name
  policy_arn = "arn:aws:iam::aws:policy/AWSElasticBeanstalkWorkerTier"
}

resource "aws_iam_instance_profile" "aws-elasticbeanstalk-ec2-role" {
  name = "aws-elasticbeanstalk-ec2-role"
  role = aws_iam_role.aws-elasticbeanstalk-ec2-role.name
}
