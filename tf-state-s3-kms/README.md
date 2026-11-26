# tf-state-s3-kms

## usage
```
module "main" {
  source  = "../../../tf-state-s3-kms"
  //version = "1.0.0"

  name                              = "..."
  repo_path                         = "-" // default
  noncurrent_version_retention_days = 30  // default
}
```

## terraform backend s3 config template
```
terraform {
  backend "s3" {
    key = "PATH/TO/TERRAFORM/CONFIG/IN/YOUR/TERRAFORM/REPO.tfstate"

    region         = "..."
    profile        = "..."
    bucket         = "..."
    use_lockfile   = true
    kms_key_id     = "alias/..."
    encrypt        = true
  }
}
```
