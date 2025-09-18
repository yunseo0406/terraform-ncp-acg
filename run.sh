#!/bin/sh
set -e
terraform init
terraform plan -out=tfplan
terraform apply -auto-approve tfplan