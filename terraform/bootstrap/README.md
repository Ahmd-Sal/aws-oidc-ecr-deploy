First you have to run "terraform init" in this folder to without backend.tf (since you have not created the state file yet)
Then return it and create a backend.hcl file and add the following to it
bucket = "tfstate-aws-oidc-ecr-deploy-<YOUR ACCOUNT ID>"
after that run "terraform init -migrate-state" to move the state file to the cloud
