# Upfinzo local Terraform EC2 deployment

Creates one EC2 instance in AWS Mumbai (`ap-south-1`) using your existing VPC, public subnet, security group, and EC2 key pair. It does not create a VPC, subnet, route table, Internet Gateway, security group, or key pair. S3, DynamoDB, GitHub Actions, and CodeBuild are not used.

## Before you run

- Install Terraform (1.5.0 or newer) and AWS CLI on Windows.
- Configure credentials using `aws configure`; do not put AWS access keys in Terraform files.
- Verify the account with `aws sts get-caller-identity` and ensure it returns account `814114433103`.
- Confirm all resource IDs and the AMI exist in `ap-south-1`.
- Confirm the selected subnet is public and the existing security group allows only the inbound traffic you need.
- Ensure you have the private `.pem` file corresponding to `upfinzo-mumbai-key`.

## Run in PowerShell

```powershell
aws configure
aws sts get-caller-identity
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
terraform output instance_id
terraform output public_ip
```

Review the plan carefully before typing `yes` at `terraform apply`.

## Destroy the instance

From this same folder, run `terraform destroy` and review the plan before confirming. This deletes the managed EC2 instance; it does not delete the existing VPC or other network resources.

## State warning

Terraform state is stored locally in `terraform.tfstate`. Keep it safe and do not delete it or commit it to Git. If you move to another computer, you must securely transfer the state file or Terraform may lose track of the instance.

The supplied AMI and resource IDs came from the project details provided and have not been verified against your live AWS account. Check them before applying. EC2 and EBS may incur charges depending on your account and region.
