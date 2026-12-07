#!/usr/bin/env bash
# Recreates the Terraform remote backend (idempotent, safe to run twice)
set -euo pipefail
HID="n10028935"
REGION="canadacentral"
RG="tfstate${HID}RG"
SA="tfstate${HID}sa"
CONT="tfstatefiles"

az group create -l "$REGION" -n "$RG" -o none
az storage account create -l "$REGION" -n "$SA" -g "$RG" --sku Standard_LRS -o none
KEY=$(az storage account keys list -g "$RG" -n "$SA" --query '[0].value' -o tsv)
az storage container create -n "$CONT" --account-name "$SA" --account-key "$KEY" -o none

sed -i '/^export ARM_ACCESS_KEY=/d' ~/.profile
echo "export ARM_ACCESS_KEY=\"$KEY\"" >> ~/.profile
echo "Backend ready. Now run:  . ~/.profile"
