resource "aws_internet_gateway" "kazapes-balerica-igw" {
  vpc_id = aws_vpc.kazapes-balerica-vpc.id

  tags = {
    Name    = "kazapes-balerica-igw"
    Service = "application1"
    Owner   = "Luke"
    Planet  = "Musafar"
  }
}