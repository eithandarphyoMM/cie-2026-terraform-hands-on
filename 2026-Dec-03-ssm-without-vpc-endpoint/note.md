frontend_vpc_id = "vpc-06cd0bbcb736503c4"
instance_ids = {
  "instance01" = "i-0a890faa4e765f4d3"
  "instance02" = "i-024c5f73aed4e4086"
}
session_manager_commands = {
  "instance01" = "aws ssm start-session --target i-0a890faa4e765f4d3"
  "instance02" = "aws ssm start-session --target i-024c5f73aed4e4086"
}