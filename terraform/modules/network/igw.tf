resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.little_gems_vpc.id

  tags = {
    Name = "${var.project_name}-igw"
  }
}
