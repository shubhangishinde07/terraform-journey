## ec2 instance resource
resource "aws_instance" "my_instance" {
    ami = "ami-002192a70217ac181"
    instance_type = "t3.micro"
    security_groups = [aws_security_group.terra-sg.name]
    key_name = aws_key_pair.my-key.key_name

    root_block_device {
        volume_size = var.root_block_volume_size
        volume_type = "gp3"
    }
    tags = {
        Name = "terra-instance"
    }
}

## key pair resource
resource "aws_key_pair" "my-key" {
    key_name = "terra-key"
    public_key = file("terra-key.pub")
}

## vpc resource
resource "aws_default_vpc" "default" {

}

## security group resource
resource "aws_security_group" "terra-sg" {
    name = "terra-sg"
    vpc_id = aws_default_vpc.default.id

### inboud rules (ingress) for security group
ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
}

ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
}
## outbound rules (egress) for security group
egress {
    from_port = 0 ### here from_port is 0 because all protocols are being allowed
    to_port = 0 ## it's 0 because all protocols are being allowed
    protocol = "-1" ## all protocols like tcp,udp and icmp
    cidr_blocks = ["0.0.0.0/0"]
}output "instance_public_dns" {
    value = aws_instance.my_instance.public_dns
}

output "instance_private_ip" {
    value = aws_instance.my_instance.private_ip
}
}

variable "region" {
    default = "us-east-1"
    type = string
}

variable "root_block_volume_size" {
    default = 8
    type = number
}