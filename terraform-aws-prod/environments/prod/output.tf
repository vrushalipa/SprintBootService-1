output "alb_dns" {
  value = module.alb.alb_dns
}

output "bucket_name" {
  value = module.s3.bucket_name
}

output "dynamodb_table" {
  value = module.dynamodb.table_name
}
