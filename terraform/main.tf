resource "aws_security_group" "web" {
  #checkov:skip=CKV2_AWS_5:Lab only, no server to attach
  name        = "web-sg"
  description = "Internal HTTPS only"

  ingress {
    description = "HTTPS from VPC"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
