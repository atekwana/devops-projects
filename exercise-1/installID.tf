# ============================================================
# File:   installID.tf
# Author: Kasey
# Date:   12/07/2026
# ============================================================

# search image outside of terraform
data "aws_ami" "amiID" {

  # arguments
  most_recent = true

  owners = ["099720109477"] # canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-resolute-26.04-amd64-server-*"] # taken from the ami ID
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

}

# printing
output "instance_id" {
  description = "AMI ID of Ubuntu instance"
  value       = data.aws_ami.amiID.id
}
