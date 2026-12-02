provider "aws" {
  region = "us-east-1"
}

data "aws_ami" "debian" {
  most_recent = true
  owners      = ["136693071363"] # Compte officiel Debian sur AWS

  filter {
    name   = "name"
    values = ["debian-12-amd64-*"] # Adapter selon la version (ex. debian-12 ou debian-13) et l'architecture (amd64 / arm64)
  }
}

resource "aws_instance" "docker2lastreet" {
  instance_type = "t3.micro"
  availability_zone = "us-east-1a"
  ami = data.aws_ami.debian.id
}

resource "aws_ebs_volume" "volume1" {
  availability_zone = "us-east-1a"
  size = 20
}

resource "aws_volume_attachment" "volume1_attachment" {
  device_name = "/dev/sdb"
  volume_id = aws_ebs_volume.volume1.id
  instance_id = aws_instance.docker2lastreet.id
}
