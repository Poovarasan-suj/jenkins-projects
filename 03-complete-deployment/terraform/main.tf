provider "aws" {
   region = "us-east-1"
}

variable "myvpc_test" {
   default = "10.0.0.0/16"
}

resource "aws_vpc" "myvpc" {
   cidr_block = var.myvpc_test

   tags = {
     Name = "myvpc"
   }
}

resource "aws_subnet" "mypublic_subnet" {
   vpc_id                  = aws_vpc.myvpc.id
   cidr_block              = "10.0.1.0/24"
   map_public_ip_on_launch = true

   tags = {
     Name = "public-subnet"
   }
}

resource "aws_internet_gateway" "igw" {
   vpc_id = aws_vpc.myvpc.id

   tags = {
     Name = "myvpc_igw"
   }
}

resource "aws_route_table" "my_public_rt" {
   vpc_id = aws_vpc.myvpc.id

   route {
     cidr_block = "0.0.0.0/0"
     gateway_id = aws_internet_gateway.igw.id
   }

   tags = {
     Name = "public-rt"
   }
}

resource "aws_route_table_association" "a" {
   subnet_id      = aws_subnet.mypublic_subnet.id
   route_table_id = aws_route_table.my_public_rt.id
}

resource "aws_security_group" "devops_sg" {
   name        = "devops_sg"
   description = "Allow SSH and HTTP inbound traffic and all outbound traffic"
   vpc_id      = aws_vpc.myvpc.id
}

resource "aws_vpc_security_group_ingress_rule" "ec2_inbound" {
   security_group_id = aws_security_group.devops_sg.id
   cidr_ipv4         = "0.0.0.0/0"
   from_port         = 22
   ip_protocol       = "tcp"
   to_port           = 22
}

resource "aws_vpc_security_group_ingress_rule" "httpd_inbound" {
   security_group_id = aws_security_group.devops_sg.id
   cidr_ipv4         = "0.0.0.0/0"
   from_port         = 80
   ip_protocol       = "tcp"
   to_port           = 80
}

resource "aws_vpc_security_group_egress_rule" "ec2_outbound" {
   security_group_id = aws_security_group.devops_sg.id
   cidr_ipv4         = "0.0.0.0/0"
   ip_protocol       = "-1"
}

resource "aws_instance" "my_ec2" {
   ami                    = "ami-02dfbd4ff395f2a1b"
   instance_type          = "t2.micro"
   subnet_id              = aws_subnet.mypublic_subnet.id
   key_name               = "my_new_key"
   vpc_security_group_ids = [aws_security_group.devops_sg.id]

}