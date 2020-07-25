output "secondary_alb_dns_name" {
  value = module.alb.alb_dns_name
}

output "secondary_s3_bucket" {
  value = module.s3.bucket_name
}