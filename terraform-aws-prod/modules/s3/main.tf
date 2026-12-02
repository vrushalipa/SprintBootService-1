resource "aws_s3_bucket" "bucket" {

  bucket = "prod-app-storage-bucket-12345"
}

resource "aws_s3_bucket_versioning" "versioning" {

  bucket = aws_s3_bucket.bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}
