resource "aws_cloudwatch_log_group" "ecs" {
  name              = "/ecs/devops-app"
  retention_in_days = 7

  tags = {
    Name = "devops-ecs-logs"
  }
}