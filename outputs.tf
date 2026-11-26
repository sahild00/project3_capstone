output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.monitoring_instance.id
}

output "instance_state" {
  description = "EC2 instance state"
  value       = aws_instance.monitoring_instance.instance_state
}

output "public_ip" {
  description = "EC2 public IPv4 address"
  value       = aws_instance.monitoring_instance.public_ip
}

output "alarm_name" {
  description = "CloudWatch CPU alarm name"
  value       = aws_cloudwatch_metric_alarm.high_cpu.alarm_name
}

output "alarm_arn" {
  description = "CloudWatch CPU alarm ARN"
  value       = aws_cloudwatch_metric_alarm.high_cpu.arn
}