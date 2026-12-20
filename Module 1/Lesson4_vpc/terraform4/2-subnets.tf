#These are   for  public

resource "aws_subnet" "public-us-east-1a" {
  vpc_id                  = aws_vpc.kazapes-balerica-vpc.id
  cidr_block              = "10.175.1.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name    = "public-us-east-1a"
    Service = "kazapes-balerica-vpc"
    Owner   = "Luke"
    Planet  = "Mustafar"
  }
}

resource "aws_subnet" "public-us-east-1b" {
  vpc_id                  = aws_vpc.kazapes-balerica-vpc.id
  cidr_block              = "10.175.2.0/24"
  availability_zone       = "us-east-1b"
  map_public_ip_on_launch = true

  tags = {
    Name    = "public-us-east-1b"
    Service = "kazapes-balerica-vpc"
    Owner   = "Luke"
    Planet  = "Mustafar"
  }
}


resource "aws_subnet" "public-us-east-1c" {
  vpc_id                  = aws_vpc.kazapes-balerica-vpc.id
  cidr_block              = "10.175.3.0/24"
  availability_zone       = "us-east-1c"
  map_public_ip_on_launch = true

  tags = {
    Name    = "public-us-east-1c"
    Service = "kazapes-balerica-vpc"
    Owner   = "Luke"
    Planet  = "Mustafar"
  }
}

#these are for private
resource "aws_subnet" "private-us-east-1a" {
  vpc_id            = aws_vpc.kazapes-balerica-vpc.id
  cidr_block        = "10.175.11.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name    = "private-us-east-1a"
    Service = "kazapes-balerica-vpc"
    Owner   = "Luke"
    Planet  = "Mustafar"
  }
}

resource "aws_subnet" "private-us-east-1b" {
  vpc_id            = aws_vpc.kazapes-balerica-vpc.id
  cidr_block        = "10.175.12.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name    = "private-us-east-1b"
    Service = "kazapes-balerica-vpc"
    Owner   = "Luke"
    Planet  = "Mustafar"
  }
}


resource "aws_subnet" "private-us-east-1c" {
  vpc_id            = aws_vpc.kazapes-balerica-vpc.id
  cidr_block        = "10.175.13.0/24"
  availability_zone = "us-east-1c"

  tags = {
    Name    = "private-us-east-1c"
    Service = "kazapes-balerica-vpc"
    Owner   = "Luke"
    Planet  = "Mustafar"
  }
}