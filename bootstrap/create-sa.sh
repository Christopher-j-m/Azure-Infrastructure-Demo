#!/usr/bin/env bash
set -euo pipefail

## Variables
SA_NAME="pdinterviewtfbackend"
RG_NAME="RG-Christopher-Julian-Mueller"
CONTAINER_NAME="tfstates"
LOCATION="westeurope"
ACCESS_TIER="Cool"
SKU="Standard_LRS"
HTTPS_ONLY="true"
PUBLIC_NETW_ACCESS="Enabled"
TLS_VERSION="TLS1_2"
BLOB_ACCESS="false"
SHARED_KEY_ACCESS="false"
ENABLE_VERSIONING="true"
ENABLE_DELETE_RETENTION="true"
DELETE_RETENTION_DAYS="7"

## Check if SA name is available
if [[ "$(az storage account check-name -n "${SA_NAME}" --query nameAvailable -o tsv)" != "true" ]]; then
    echo "The SA name ${SA_NAME} is already taken. Stopping..."
    exit 1
fi

## Create Storage Account
echo "Creating SA '$SA_NAME' in RG '$RG_NAME'..."
az storage account create \
    -n "$SA_NAME" \
    -g "$RG_NAME" \
    -l "$LOCATION" \
    --access-tier "$ACCESS_TIER" \
    --sku "$SKU" \
    --public-network-access "$PUBLIC_NETW_ACCESS" \
    --https-only "$HTTPS_ONLY" \
    --min-tls-version "$TLS_VERSION" \
    --allow-blob-public-access "$BLOB_ACCESS" \
    --allow-shared-key-access "$SHARED_KEY_ACCESS"

## Set blob retention policies
if [[ "$ENABLE_VERSIONING" == "true" ]]; then
    echo "Enabling blob version & retention policies..."
    az storage account blob-service-properties update \
        -n "$SA_NAME" \
        -g "$RG_NAME" \
        --enable-versioning "$ENABLE_VERSIONING" \
        --enable-delete-retention "$ENABLE_DELETE_RETENTION" \
        --delete-retention-days "$DELETE_RETENTION_DAYS"
fi 

# Grant ourself the required permissions on the blob storage when shared keys are disabled
# => Otherwise we can't create container and provision via terraform
if [[ "$SHARED_KEY_ACCESS" == "false" ]]; then
    echo "Assigning current user 'Storage Blob Data Contributor'..."
    az role assignment create \
      --assignee "$(az ad signed-in-user show --query id -o tsv)" \
      --role "Storage Blob Data Contributor" \
      --scope "$(az storage account show -n "$SA_NAME" -g "$RG_NAME" --query id -o tsv)"
fi

## Create blob container - sometimes takes 10-30s after prev. permission assignment
echo "Creating the container '$CONTAINER_NAME'..."
created="false"
for i in {1..10}; do
    az storage container create \
        -n "$CONTAINER_NAME" \
        --account-name "$SA_NAME" \
        --auth-mode login \
    2>/dev/null && { created="true"; break; }
    echo "Waiting for permissions to propagate... ($i/10)"
    sleep 12
done

# Error out when we timed out on container creation
if [[ "$created" != "true" ]]; then
    echo "Container '$CONTAINER_NAME' couldn't be created - most likely permission issues..." >&2
    exit 1
fi

echo "Done!"