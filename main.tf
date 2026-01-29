resource "aws_instance" "cloudwatch_alarm_shambhavi_3" {

  ami           = "ami-0f5ee92e2d63afc18" # Ubuntu 20.04 ap-south-1

  instance_type = "t3.micro"



  tags = {

    Name = "project-3-cpu-alarm-shambhavi"

  }

}



resource "aws_cloudwatch_metric_alarm" "cpu_alarm" {

  alarm_name          = "project-3-cpu-alarm"

  comparison_operator = "GreaterThanThreshold"

  evaluation_periods  = 1

  metric_name         = "CPUUtilization"

  namespace           = "AWS/EC2"

  period              = 300

  statistic           = "Average"

  threshold           = 10

  alarm_description   = "Alarm when EC2 CPU exceeds 10%"



  dimensions = {

    InstanceId = aws_instance.cloudwatch_alarm_shambhavi_3.id

  }

}


