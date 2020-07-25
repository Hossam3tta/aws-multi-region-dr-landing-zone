output "primary_alb_dns_name" {
  value = module.alb.alb_dns_name
}

output "primary_s3_bucket" {
  value = module.s3.bucket_name
}