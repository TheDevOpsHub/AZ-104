# Lab 4: Linux VM and network checks

**Goal:** deploy a small VM with Bicep, find network problems with Network Watcher, and resize the VM.

**Cost:** you pay for a small VM (`Standard_B2ats_v2`), a Standard SSD disk and a Standard public IP. The [free account](https://learn.microsoft.com/en-us/azure/cost-management-billing/manage/create-free-services) includes monthly hours for this size. Delete everything on the same day.

Commands were checked for syntax, not deployed. See the [lab guide](README.md).

## 1. Deploy the VM

Read [bicep/vm.bicep](bicep/vm.bicep) first. SSH is open only to your own IP address.

```bash
RG=rg-az104-lab4
az group create --name $RG --location eastus

# Create a key only for this lab
ssh-keygen -t ed25519 -f ./lab4-key -N ""

# Your own public IP. Run this on the computer that you will use for SSH
MY_IP=$(curl -s https://api.ipify.org)

az deployment group create --resource-group $RG --name vm --template-file bicep/vm.bicep \
  --parameters allowedSshSource="$MY_IP/32" sshPublicKey="$(cat lab4-key.pub)"
```

If you see `SkuNotAvailable`, list other sizes and set the `vmSize` parameter:

```bash
az vm list-skus --location eastus --size Standard_B2 --output table
```

## 2. Connect

```bash
VM_IP=$(az deployment group show --resource-group $RG --name vm \
  --query properties.outputs.publicIpAddress.value --output tsv)
ssh -i ./lab4-key azureuser@$VM_IP "uname -a"
```

## 3. Is the traffic allowed?

```bash
PRIVATE_IP=$(az deployment group show --resource-group $RG --name vm \
  --query properties.outputs.privateIpAddress.value --output tsv)

# SSH from your IP: allowed
az network watcher test-ip-flow --resource-group $RG --vm vm-lab \
  --direction Inbound --protocol TCP --local $PRIVATE_IP:22 --remote $MY_IP:60000

# HTTP from your IP: denied
az network watcher test-ip-flow --resource-group $RG --vm vm-lab \
  --direction Inbound --protocol TCP --local $PRIVATE_IP:80 --remote $MY_IP:60000
```

**Expected result:** the first check returns `Allow` with your rule. The second returns `Deny` with the default rule `DenyAllInBound`.

## 4. Where does the traffic go?

```bash
az network watcher show-next-hop --resource-group $RG --vm vm-lab \
  --source-ip $PRIVATE_IP --dest-ip 8.8.8.8

az network nic list-effective-nsg --resource-group $RG --name nic-vm
az network nic show-effective-route-table --resource-group $RG --name nic-vm --output table
```

**Expected result:** the next hop type is `Internet`.

## 5. Resize the VM

```bash
az vm list-vm-resize-options --resource-group $RG --name vm-lab --output table
az vm resize --resource-group $RG --name vm-lab --size Standard_B2als_v2
```

The VM restarts. This size is not in the free hours, so do the cleanup soon.

## 6. Stop paying for compute

```bash
az vm deallocate --resource-group $RG --name vm-lab
az vm get-instance-view --resource-group $RG --name vm-lab \
  --query "instanceView.statuses[1].displayStatus" --output tsv
```

**Expected result:** `VM deallocated`. You still pay for the disk and the public IP.

If you continue with [lab 6](lab-06-monitor-and-backup.md), start the VM again: `az vm start --resource-group $RG --name vm-lab`.

## Check yourself

- What is the difference between `Stopped` and `Stopped (deallocated)`?
- The VM has no NAT Gateway. Why can it still reach the internet from a private subnet?

<details>
<summary>Answers</summary>

- With `Stopped`, Azure still keeps the hardware for you and you pay for it. With `deallocated` you do not pay for compute.
- It has a Standard public IP. This is an explicit outbound method.

</details>

## Clean up

Skip this step if you do lab 6 now.

```bash
az group delete --name $RG --yes
rm lab4-key lab4-key.pub
```
