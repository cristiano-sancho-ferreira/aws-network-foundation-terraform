#### Execução local ####

python parameters.py wordpress prd

cd multi-purpose-pipeline
terraform init -var-file="../prd.tfvars" -backend-config="region=us-east-1" -backend-config="bucket=sancho-terraform-states" -reconfigure
terraform validate
terraform fmt -recursive   
terraform plan -var-file="../prd.tfvars"
terraform apply -auto-approve -var-file="../prd.tfvars" -parallelism=3  




# Atualiza as referências remotas
git fetch origin

# Vai para a main e garante que está atualizada
git checkout main
git pull origin main

# Faz o merge da prdelop na main
git merge prdelop

# Envia para o remoto
git push origin main