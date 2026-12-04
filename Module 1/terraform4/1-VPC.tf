# this  makes  vpc.id which is aws_vpc.app1.id
resource "aws_vpc" "chewbacca-vpc" {
  cidr_block = "10.89.0.0/16"

  tags = {
    Name = "chewbacca-vpc"
    Service = "application1"
    Owner = "Chewbacca"
    Planet = "Mustafar"
  }
}