export GCP_WIF_POOL_PROVIDER_NAME=output-from-terraform
export GCP_WIF_SA=output-from-terraform
az account get-access-token --query=accessToken -o tsv > token.txt          
gcloud iam workload-identity-pools create-cred-config $GCP_WIF_POOL_PROVIDER_NAME \
  --service-account=$GCP_WIF_SA \
  --output-file=creds_from_file.json \
  --credential-source-file="token.txt"
gcloud auth login --cred-file creds_from_file.json