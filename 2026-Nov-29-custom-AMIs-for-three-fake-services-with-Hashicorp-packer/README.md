### Packer 3 Custom AMIs Hands-On Note

#### 1. What Packer Does Here

* Builds **3 custom AMIs** (`customer-profile-svc`, `account-svc`, `statement-svc`) from Ubuntu 24.04 with `fake-service` and `systemd` services pre-configured.

---

#### 2. Key Packer Files

* `variables.pkr.hcl` — Declares input variables and **fallback defaults**.
* `variables.pkrvars.hcl` — Overrides variable values for a build run (`owner = "hellocloud"`, `aws_region = "ap-southeast-1"`).
* `fake-services.pkr.hcl` — Defines the 3 AMI sources, uploads/unzips `fake-service`, and enables `systemd` units.

---

#### 3. Variable Priority (Lowest → Highest)

1. `default` in `variables.pkr.hcl` *(lowest — fallback)*
2. `-var-file=variables.pkrvars.hcl` *(preset file)*
3. `PKR_VAR_<name>` *(environment variable)*
4. `-var="key=value"` *(highest — CLI flag)*

---

#### 4. Core Packer Commands

```bash
# 1. Install Packer plugins
packer init .

# 2. Check syntax and variables
packer validate -var-file=variables.pkrvars.hcl .

# 3. Build all 3 fake-service AMIs
packer build -only="fake-services.*" -var-file=variables.pkrvars.hcl .

```