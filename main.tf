resource "aws_vpc" "myvpc" {
    cidr_block = var.infra.vpc_cidr
    tags = {
      Name = var.infra.vpc_name
    }
  
}
resource "aws_subnet" "c-sub1" {
    vpc_id = aws_vpc.myvpc.id
    count = length(var.infra.sub_info.sub_az)
    cidr_block = var.infra.sub_info.sub_cidr[count.index]
    availability_zone = var.infra.sub_info.sub_az[count.index]
    tags = {
      Name = var.infra.sub_info.sub_name[count.index]
    }
}
resource "aws_internet_gateway" "c_igw" {
    vpc_id = aws_vpc.myvpc.id
    tags = {
      Name = "my-igw"
    }
  
}
resource "aws_route_table" "c_rt1" {
    vpc_id = aws_vpc.myvpc.id
     count = 3
    route  {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.c_igw.id
    }
        tags = {
            Name = "c-rt1-${count.index + 1}"
        }
    
}
resource "aws_route_table_association" "assos" {
    count = 3
    subnet_id = aws_subnet.c-sub1[count.index].id
    route_table_id = aws_route_table.c_rt1[count.index].id
  
}
resource "aws_security_group" "c_sg" {
    vpc_id = aws_vpc.myvpc.id
    name = "my_sg-1"
    description = "allowing all SSH and HTTP traffic"
    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        
    }
    egress {
        from_port = 0
        to_port   = 0
        protocol  = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
}
resource "aws_security_group" "c_sg2" {
    vpc_id = aws_vpc.myvpc.id
    name = "my_sg-2"
    description = "allowing all SSH and HTTP traffic"
    ingress {
        from_port = 80
        to_port   = 80
        protocol  = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
  
}
resource "aws_security_group" "c_sg3" {
    vpc_id = aws_vpc.myvpc.id
    name = "my_sg-3"
    description = "allowing all SSH and HTTP traffic"
    ingress {
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_blocks  = ["0.0.0.0/0"]
    }
    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks  = ["0.0.0.0/0"]
    }
  
}


