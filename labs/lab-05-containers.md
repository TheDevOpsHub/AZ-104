# Lab 5: Containers

**Goal:** run the same kind of web page on Azure Container Instances and Azure Container Apps, and compare them.

**Cost:** low. You pay for Container Instances while the container runs. Container Apps has a [monthly free amount](https://learn.microsoft.com/en-us/azure/container-apps/billing), and this app goes to zero when nobody uses it.

Commands were checked for syntax, not deployed. See the [lab guide](README.md).

## 1. Prepare

```bash
RG=rg-az104-lab5
az group create --name $RG --location eastus

az provider register --namespace Microsoft.ContainerInstance --wait
az provider register --namespace Microsoft.App --wait
az provider register --namespace Microsoft.OperationalInsights --wait
```

## 2. Azure Container Instances

```bash
DNS_NAME=az104-$RANDOM$RANDOM

az container create --resource-group $RG --name aci-hello \
  --image mcr.microsoft.com/azuredocs/aci-helloworld \
  --os-type Linux --cpu 1 --memory 1.5 \
  --ports 80 --dns-name-label $DNS_NAME --restart-policy OnFailure

FQDN=$(az container show --resource-group $RG --name aci-hello --query ipAddress.fqdn --output tsv)
curl "http://$FQDN"

az container logs --resource-group $RG --name aci-hello
```

Delete it now to stop the cost:

```bash
az container delete --resource-group $RG --name aci-hello --yes
```

## 3. Azure Container Apps

An app runs in an **environment**. Several apps can share one environment.

```bash
az containerapp env create --resource-group $RG --name cae-lab \
  --location eastus --logs-destination none

az containerapp create --resource-group $RG --name ca-hello \
  --environment cae-lab --image mcr.microsoft.com/k8se/quickstart:latest \
  --ingress external --target-port 80 \
  --min-replicas 0 --max-replicas 3 \
  --scale-rule-name http-rule --scale-rule-http-concurrency 20

APP_FQDN=$(az containerapp show --resource-group $RG --name ca-hello \
  --query properties.configuration.ingress.fqdn --output tsv)
curl "https://$APP_FQDN"
```

## 4. Look at revisions and scaling

```bash
az containerapp update --resource-group $RG --name ca-hello --max-replicas 5
az containerapp revision list --resource-group $RG --name ca-hello --all --output table
az containerapp replica list --resource-group $RG --name ca-hello --output table
```

A change of the scale settings creates a new **revision**. Wait some minutes without traffic and run the last command again. The list should be empty.

## Check yourself

- Which service gave you HTTPS without extra work?
- You need five copies of the container on Container Instances. What must you do?
- The first request after a quiet time is slow. Which setting changes this?

<details>
<summary>Answers</summary>

- Container Apps. Its ingress includes a certificate for the default domain.
- Create five container groups yourself. Container Instances has no scaling.
- Set `--min-replicas 1`. Then one replica always runs, and you pay for it.

</details>

## Clean up

```bash
az group delete --name $RG --yes
```
