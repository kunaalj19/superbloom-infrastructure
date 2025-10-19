# Superbloom Infrastructure

This repository provisions the cloud infrastructure required for the Superbloom website

## Setup Terraform

1. Follow the steps here to setup terraform: https://developer.hashicorp.com/terraform/install
2. Once terraform is setup retrieve the IAM credentials to authenticate the Terraform AWS provider

```
export AWS_ACCESS_KEY_ID=<your-access-key-id>
export AWS_SECRET_ACCESS_KEY=<your-secret-access-key>
```
3. Run the following command to initialize the working directory
```
terraform init
```
4. Note: The repository uses a remote S3 backend to store the state file
5. Run the following command to preview your changes
```
terraform plan
```
6. Run the following command to apply the changes
```
terraform apply
```
