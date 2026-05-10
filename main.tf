resource "aws_instance" "instance" {
  for_each = var.components
  ami           = "ami-0220d79f3f480ecf5"
  instance_type = "t3.micro"
  vpc_security_group_ids = ["sg-03f7da9ebe210e12a"]
  tags = {
    Name = each.key
  }
}

resource "aws_route53_record" "dns" {
  for_each  =  var.components
  zone_id = "Z03351562OJATKDWYEO40"
  name    = "${each.key}-dev"
  type    = "A"
  ttl     = 30
  records = [aws_instance.instance[count.index].private_ip]
}

variable "components" {
    default = {
      frontend = ""
      postgresql = ""
      auth-service = ""
      portfolio-service = ""
      analytics-service = ""
    }
}




