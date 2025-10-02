provider "aws" {
  region = var.region
}

# Create IAM Groups
resource "aws_iam_group" "admin" {
  name = "admin"
}

resource "aws_iam_group" "billings" {
  name = "billings"
}

resource "aws_iam_group" "developer" {
  name = "developer"
}

resource "aws_iam_group" "devops" {
  name = "devops"
}

# Create IAM Users (replacing john, benson with joe and boy)
resource "aws_iam_user" "joe" {
  name = "joe"
}

resource "aws_iam_user" "boy" {
  name = "boy"
}

resource "aws_iam_user" "paul" {
  name = "paul"
}

resource "aws_iam_user" "alice" {
  name = "alice"
}

resource "aws_iam_user" "benson" {
  name = "benson"  # Still keeping this user, just replacing the others
}

# Assign users to groups
resource "aws_iam_user_group_membership" "joe_group_membership" {
  user = aws_iam_user.joe.name
  groups = [
    aws_iam_group.billings.name,
    aws_iam_group.developer.name
  ]
}

resource "aws_iam_user_group_membership" "boy_group_membership" {
  user = aws_iam_user.boy.name
  groups = [
    aws_iam_group.billings.name,
    aws_iam_group.developer.name
  ]
}

resource "aws_iam_user_group_membership" "paul_group_membership" {
  user = aws_iam_user.paul.name
  groups = [
    aws_iam_group.billings.name,
    aws_iam_group.developer.name
  ]
}

resource "aws_iam_user_group_membership" "alice_group_membership" {
  user = aws_iam_user.alice.name
  groups = [
    aws_iam_group.billings.name,
    aws_iam_group.developer.name
  ]
}

resource "aws_iam_user_group_membership" "benson_group_membership" {
  user = aws_iam_user.benson.name
  groups = [
    aws_iam_group.billings.name,
    aws_iam_group.developer.name
  ]
}

# Create EC2 Servers with Jenkins installation
resource "aws_instance" "server1" {
  ami           = var.ami
  instance_type = "t2.micro"
  key_name      = "godwin01"  # Key pair name without .pem extension

  user_data = <<-EOT
              #!/bin/bash
              sudo yum update -y
              sudo amazon-linux-extras install java-openjdk11 -y
              sudo yum install jenkins -y
              sudo service jenkins start
              sudo systemctl enable jenkins
              EOT
}

resource "aws_instance" "server2" {
  ami           = var.ami
  instance_type = "t2.micro"
  key_name      = "godwin01"  # Key pair name without .pem extension

  user_data = <<-EOT
              #!/bin/bash
              sudo yum update -y
              sudo amazon-linux-extras install java-openjdk11 -y
              sudo yum install jenkins -y
              sudo service jenkins start
              sudo systemctl enable jenkins
              EOT
}

resource "aws_instance" "server3" {
  ami           = var.ami
  instance_type = "t2.micro"
  key_name      = "godwin01"  # Key pair name without .pem extension

  user_data = <<-EOT
              #!/bin/bash
              sudo yum update -y
              sudo amazon-linux-extras install java-openjdk11 -y
              sudo yum install jenkins -y
              sudo service jenkins start
              sudo systemctl enable jenkins
              EOT
}

# AWS Billing IAM Policy for primary users
resource "aws_iam_policy" "billing_policy" {
  name        = "BillingAccess"
  description = "Access to AWS Billing"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = "aws-portal:ViewBilling"
        Resource = "*"
      },
      {
        Effect   = "Allow"
        Action   = "aws-portal:ViewPaymentMethods"
        Resource = "*"
      },
      {
        Effect   = "Allow"
        Action   = "aws-portal:ViewAccount"
        Resource = "*"
      }
    ]
  })
}

# Attach the Billing Policy to Primary Users
resource "aws_iam_user_policy_attachment" "joe_billing" {
  user       = aws_iam_user.joe.name
  policy_arn = aws_iam_policy.billing_policy.arn
}

resource "aws_iam_user_policy_attachment" "boy_billing" {
  user       = aws_iam_user.boy.name
  policy_arn = aws_iam_policy.billing_policy.arn
}

resource "aws_iam_user_policy_attachment" "paul_billing" {
  user       = aws_iam_user.paul.name
  policy_arn = aws_iam_policy.billing_policy.arn
}

resource "aws_iam_user_policy_attachment" "alice_billing" {
  user       = aws_iam_user.alice.name
  policy_arn = aws_iam_policy.billing_policy.arn
}

resource "aws_iam_user_policy_attachment" "benson_billing" {
  user       = aws_iam_user.benson.name
  policy_arn = aws_iam_policy.billing_policy.arn
}

