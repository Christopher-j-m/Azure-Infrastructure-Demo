#!/usr/bin/env bash
set -euo pipefail

## Variables
SA_NAME="tfstorage1404"
RG_NAME="prodyna-rg"

## Delete the SA if existing
if [[ -n $(az storage account list --query "[?name==$SA_NAME].name") ]]; then
    echo "Attempting to delete the SA..."
    az storage account delete \
        -n "$SA_NAME" \
        -g "$RG_NAME" \
    && echo "Done!"
else
    echo "Couldn't find the SA '$SA_NAME' in RG '$RG_NAME'. Exiting..."
    exit 1
fi