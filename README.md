
# AzureCloudopsChallenge

Hello Everyone, I am participating in [10 weeks of CloudOps Challenge](https://github.com/piyushsachdeva/10weeksofcloudops/blob/main/README.md) by [Piyush Sachdeva](https://www.linkedin.com/in/piyush-sachdeva/) and here is my challenge for the Second week

## Design  and implement A Three-Tier Web Application in Azure

<img src="Architecturediagram.png" alt="Archtecture diagram">

I wrote about my challenges and improvements made in this [blog post](https://blog.mmuyideen.xyz)

git clone -b week2 https://github.com/thakurnishu/10_Weeks_Of_CloudOps.git

add db creation with dns zone

file edit and ;push to github

az network nic ip-config address-pool add \
   --address-pool myBackendPool \
   --ip-config-name ipconfig1 \
   --nic-name $app-VMVMNic \
   --resource-group CreateIntLBQS-rg \
   --lb-name myLoadBalancer
  done