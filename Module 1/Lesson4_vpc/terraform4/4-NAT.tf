resource "aws_eip" "kazapes-balerica-nat" {
  vpc = true

  tags = {
    Name = "kazapes-balerica-nat"
  }
}

resource "aws_nat_gateway" "kazapes-balerica-nat" {
  allocation_id = aws_eip.kazapes-balerica-nat.id
  subnet_id     = aws_subnet.public-us-east-1a.id

  tags = {
    Name = "kazapes-balerica-nat"
  }

  depends_on = [aws_internet_gateway.kazapes-balerica-igw]
}