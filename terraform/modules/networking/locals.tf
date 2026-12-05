data "aws_availability_zones" "available" {
  state = "available"
}

locals {
  name_prefix = "${var.project_name}-${var.environment}"

  availability_zones = slice(
    data.aws_availability_zones.available.names,
    0,
    var.availability_zone_count
  )

  public_subnets = {
    for index, az in local.availability_zones :
    az => var.public_subnet_cidrs[index]
  }

  private_subnets = {
    for index, az in local.availability_zones :
    az => var.private_subnet_cidrs[index]
  }
}