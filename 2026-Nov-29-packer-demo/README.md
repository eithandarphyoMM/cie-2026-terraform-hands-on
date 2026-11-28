```markdown
# Packer AWS AMI Build Guide

A step-by-step guide to installing HashiCorp Packer via `asdf`, configuring the AWS Amazon plugin, and building an AMI.

---

## Prerequisites

* `asdf` installed on macOS
* AWS credentials configured (`AWS_ACCESS_KEY_ID` and `AWS_SECRET_ACCESS_KEY` or `~/.aws/credentials`)
* Variable file (`variables.pkrvars.hcl`) prepared in the project root
---

## 1. Check Packer Version

```bash
packer version
```
---

## 2. Install Packer with asdf

### Add Packer Plugin

Reference: [asdf-hashicorp GitHub Repository](https://github.com/asdf-community/asdf-hashicorp.git)

```bash
asdf plugin add packer [https://github.com/asdf-community/asdf-hashicorp.git](https://github.com/asdf-community/asdf-hashicorp.git)
```

### List Available Versions

```bash
asdf list all packer
```

### Install Latest Version

```bash
asdf install packer latest
```

### Activate Latest Version

```bash
asdf set packer latest
```

### Verify Installed Version

```bash
packer version
```
---

##  Packer plugin
https://developer.hashicorp.com/packer/integrations/hashicorp/amazon

### Run below command to Install packer plugin
```packer plugins install github.com/hashicorp/amazon```
```
Installed plugin github.com/hashicorp/amazon v1.8.4 in "/Users/eithandar/.config/packer/plugins/github.com/hashicorp/amazon/packer-plugin-amazon_v1.8.4_x5.0_darwin_arm64"
```

### Expected Output
```
/Users/eithandar/.config/packer/plugins/github.com/hashicorp/amazon/packer-plugin-amazon_v1.8.4_x5.0_darwin_arm64
```
### Build AMI

```bash
packer build -var-file="variables.pkrvars.hcl" .
```
## Troubleshooting: `Timeout waiting for SSH`

* **Issue:** `packer build` timed out waiting for SSH on port `22`.
* **Root Cause:** The default Internet Gateway (`igw-014d773a9048bda38`) was detached from VPC `vpc-09d851e9fb24b2cda`, leaving the `0.0.0.0/0` route in `rtb-073634a568db6688a` in a `blackhole` state.
* **Fix:** Re-attached `igw-014d773a9048bda38` to `vpc-09d851e9fb24b2cda`:
  ```bash
  aws ec2 attach-internet-gateway \
    --region ap-southeast-1 \
    --internet-gateway-id igw-014d773a9048bda38 \
    --vpc-id vpc-09d851e9fb24b2cda
