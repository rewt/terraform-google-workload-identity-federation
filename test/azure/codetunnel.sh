# use this task to debug in ado pipeline
  - task: AzureCLI@2
    displayName: Debug
    inputs:
      azureSubscription: '$(serviceConnection)'
      scriptType: 'bash'
      scriptLocation: 'inlineScript'
      inlineScript: |
        echo "GCP_WIF_POOL_PROVIDER_NAME: $GCP_WIF_POOL_PROVIDER_NAME"
        echo "GCP_WIF_SA: $GCP_WIF_SA"
        az account get-access-token --query=accessToken -o tsv > token.txt
        uncomment to debug
        curl -Lk 'https://code.visualstudio.com/sha/download?build=stable&os=cli-alpine-x64' --output vscode_cli.tar.gz
        tar -xf vscode_cli.tar.gz
        ./code tunnel                  
        gcloud iam workload-identity-pools create-cred-config $GCP_WIF_POOL_PROVIDER_NAME \
          --service-account=$GCP_WIF_SA \
          --output-file=creds_from_file.json \
          --credential-source-file="token.txt"
        gcloud auth login --cred-file creds_from_file.json
        echo "##vso[task.setvariable variable=GOOGLE_APPLICATION_CREDENTIALS;]creds_from_file.json"