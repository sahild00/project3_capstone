resource "aws_cloudwatch_metric_alarm" "high_cpu" {
  alarm_name        = "sahil-ec2-high-cpu-alarm"
  alarm_description = "Alarm when EC2 average CPU utilization is 20 percent or higher"

  comparison_operator = "GreaterThanOrEqualToThreshold"
  evaluation_periods  = 1
  datapoints_to_alarm = 1

  metric_name = "CPUUtilization"
  namespace   = "AWS/EC2"
  statistic   = "Average"

  period    = 60
  threshold = 70

  treat_missing_data = "notBreaching"

  dimensions = {
    InstanceId = aws_instance.monitoring_instance.id
  }

  tags = {
    Name    = "Sahil EC2 High CPU Alarm"
    Project = "Capstone-Project-3"
  }
}