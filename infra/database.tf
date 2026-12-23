resource "aws_dynamodb_table" "taps" {
  name         = "${var.project_name}-taps"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "username"

  attribute {
    name = "username"
    type = "S"
  }
}