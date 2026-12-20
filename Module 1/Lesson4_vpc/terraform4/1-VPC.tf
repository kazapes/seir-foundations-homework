# this  makes  vpc.id which is aws_vpc.kazapes-balerica-vpc.id
resource "aws_vpc" "kazapes-balerica-vpc" {
  cidr_block = "10.175.0.0/16"

  tags = {
    Name    = "kazapes-balerica-vpc"
    Service = "application1"
    Owner   = "Chewbacca"
    Planet  = "Mustafar"
  }
}