# create Application Load Balancer
resource "aws_security_group" "alb" {
  vpc_id = aws_vpc.main.id
  name   = "devops-alb-sg"

  tags = {
    Name = "devops-alb-sg"
  }

}
resource "aws_vpc_security_group_ingress_rule" "alb_http" {
  security_group_id = aws_security_group.alb.id
  description       = "Allow public HTTP traffic"

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"
}
resource "aws_security_group" "ecs" {
  name        = "devops-ecs-sg"
  description = "Security group for ECS Fargate tasks"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "devops-ecs-sg"
  }
}
resource "aws_vpc_security_group_ingress_rule" "ecs_http" {
  security_group_id            = aws_security_group.ecs.id
  referenced_security_group_id = aws_security_group.alb.id
  description                  = "Allow HTTP from ALB only"

  from_port   = 8080
  to_port     = 8080
  ip_protocol = "tcp"
}
resource "aws_vpc_security_group_egress_rule" "alb_to_ecs" {
  security_group_id            = aws_security_group.alb.id
  referenced_security_group_id = aws_security_group.ecs.id
  description                  = "Allow traffic to ECS tasks"

  from_port   = 8080
  to_port     = 8080
  ip_protocol = "tcp"
}
resource "aws_vpc_security_group_egress_rule" "ecs_https" {
  security_group_id = aws_security_group.ecs.id
  description       = "Allow HTTPS for AWS services"

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"
}