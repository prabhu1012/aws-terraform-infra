# 1. BUCKET: state file rakhne ki jagah
resource "aws_s3_bucket" "state" {               # "kya banana hai" "code mein uska naam"
  bucket_prefix = "aws-terraform-infra-tfstate-" # naam ki shuruaat, aage unique number judega

  lifecycle {              # Terraform is resource se kaisa bartav kare
    prevent_destroy = true # terraform destroy se delete nahi hoga
  }
}

# 2. VERSIONING: state ki purani copies bachana
resource "aws_s3_bucket_versioning" "state" {
  bucket = aws_s3_bucket.state.id # upar wale bucket par lagao (type.naam.id)

  versioning_configuration {
    status = "Enabled" # versioning on
  }
}

# 3. ENCRYPTION: data ko lock karke rakhna
resource "aws_s3_bucket_server_side_encryption_configuration" "state" {
  bucket = aws_s3_bucket.state.id # usi bucket par

  rule {                                      # encryption ka niyam
    apply_server_side_encryption_by_default { # har nayi file par apne aap lage
      sse_algorithm = "AES256"                # lock ka tareeka, key S3 sambhalta hai
    }
  }
}

# 4. PUBLIC ACCESS BLOCK: internet se koi na dekh sake
resource "aws_s3_bucket_public_access_block" "state" {
  bucket = aws_s3_bucket.state.id # usi bucket par

  block_public_acls       = true # nayi public ACL lagane se roko (ACL = purani permission list)
  block_public_policy     = true # public policy lagane se roko
  ignore_public_acls      = true # pehle se public ACL ho to use mat maano
  restrict_public_buckets = true # public policy ho tab bhi bahar walon ko roko
}