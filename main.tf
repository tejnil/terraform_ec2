 data "aws_security_group" "web_sg" {
     name = "my-sg"
 } 
 
 resource "aws_instance" "my_instance" {
     ami = "ami-0685bcc683dadb6b9"
      instance_type = "t3.micro"       
      key_name = "prashant" 
      vpc_security_group_ids = [data.aws_security_group.web_sg.id] 
      tags = { 
        
        Name = "webserver" 
     } 
 } 