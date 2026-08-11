vmss
az vm create --resource-group $resourceGroup \
  --name $web-VM \
  --image Ubuntu2204 \
  --size Standard_B1s \
  --admin-username $adminUser \
  --admin-password $adminPwd \
  --vnet-name $Vnet \
  --subnet $web-Subnet \
  --nsg "" \
  --public-ip-address "" \
  --no-wait


az network application-gateway address-pool update \
    --resource-group week2-cloudops \
    --gateway-name week2-AG \
    --name appGatewayBackendPool \
    --servers 10.0.2.4

az sig create \
    --resource-group week2-cloudops \
    --gallery-name myGallery

az vm get-instance-view \
    -g week2-cloudops \
    -n App-tier-VM\
    --query id

az sig image-definition create \
    --resource-group week2-cloudops \
    --gallery-name myGallery \
    --gallery-image-definition myImageDefinition \
    --publisher myPublisher \
    --offer myOffer \
    --sku mySKU \
    --os-type Linux \
    --features SecurityType=TrustedLaunch \
    --os-state specialized

az sig image-version create \
    --resource-group week2-cloudops \
    --gallery-name myGallery \
    --gallery-image-definition myImageDefinition \
    --gallery-image-version 1.0.0 \
    --target-regions "eastus"  \
    --virtual-machine "/subscriptions/a7eecaef-e61d-46e1-ab7e-677fae607a94/resourceGroups/week2-cloudops/providers/Microsoft.Compute/virtualMachines/App-tier-VM"


vmResourceId=$(az vm get-instance-view \
    -g week2-cloudops \
    -n App-tier-VM\
    --query id)

    az vmss create --resource-group myResourceGroup --name myScaleSet --orchestration-mode flexible --image <SKU image> --admin-username azureuser --generate-ssh-keys