packer {
  required_plugins {
    amazon = {
      version = ">= 1.2.8"
      source  = "github.com/hashicorp/amazon"
    }
  }
}

variable "fake_service_version" {
  type        = string
  description = "Release tag for nicholasjackson/fake-service"
  default     = "v0.26.2"
}

locals {
  services = {
    customer-profile = {
      ami_prefix    = "customer-profile-svc"
      service_name  = "customer-profile-svc"
      unit_name     = "customer-profile"
      desc          = "Customer Profile Service"
      listen_addr   = "0.0.0.0:9091"
      message       = "HelloCloudBank | Retail Banking | customer-profile-svc"
      upstream_uris = "http://internal-account-alb-971816920.ap-northeast-1.elb.amazonaws.com:9092"
    }
    account = {
      ami_prefix    = "account-svc"
      service_name  = "account-svc"
      unit_name     = "account"
      desc          = "Account Service"
      listen_addr   = "0.0.0.0:9092"
      message       = "HelloCloudBank | Retail Banking | account-svc"
      upstream_uris = ""
    }
    statement = {
      ami_prefix    = "statement-svc"
      service_name  = "statement-svc"
      unit_name     = "statement"
      desc          = "Statement Service"
      listen_addr   = "0.0.0.0:9093"
      message       = "HelloCloudBank | Retail Banking | statement-svc"
      upstream_uris = ""
    }
  }
}

source "amazon-ebs" "customer-profile" {
  ami_name      = "${var.owner}-${local.services["customer-profile"].ami_prefix}-{{timestamp}}"
  region        = var.aws_region
  instance_type = var.aws_instance_type

  source_ami_filter {
    filters = {
      virtualization-type = "hvm"
      name                = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
      root-device-type    = "ebs"
    }
    owners      = ["099720109477"]
    most_recent = true
  }

  communicator = "ssh"
  ssh_username = "ubuntu"

  tags = {
    Name    = "${var.owner}-${local.services["customer-profile"].ami_prefix}"
    Service = local.services["customer-profile"].service_name
    Owner   = var.owner
  }
}

source "amazon-ebs" "account" {
  ami_name      = "${var.owner}-${local.services["account"].ami_prefix}-{{timestamp}}"
  region        = var.aws_region
  instance_type = var.aws_instance_type

  source_ami_filter {
    filters = {
      virtualization-type = "hvm"
      name                = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
      root-device-type    = "ebs"
    }
    owners      = ["099720109477"]
    most_recent = true
  }

  communicator = "ssh"
  ssh_username = "ubuntu"

  tags = {
    Name    = "${var.owner}-${local.services["account"].ami_prefix}"
    Service = local.services["account"].service_name
    Owner   = var.owner
  }
}

source "amazon-ebs" "statement" {
  ami_name      = "${var.owner}-${local.services["statement"].ami_prefix}-{{timestamp}}"
  region        = var.aws_region
  instance_type = var.aws_instance_type

  source_ami_filter {
    filters = {
      virtualization-type = "hvm"
      name                = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
      root-device-type    = "ebs"
    }
    owners      = ["099720109477"]
    most_recent = true
  }

  communicator = "ssh"
  ssh_username = "ubuntu"

  tags = {
    Name    = "${var.owner}-${local.services["statement"].ami_prefix}"
    Service = local.services["statement"].service_name
    Owner   = var.owner
  }
}

build {
  name = "fake-services"

  sources = [
    "source.amazon-ebs.customer-profile",
    "source.amazon-ebs.account",
    "source.amazon-ebs.statement",
  ]

  provisioner "file" {
    source      = "${pathexpand("~/Downloads/fake_service_linux_amd64.zip")}"
    destination = "/tmp/fake-service.zip"
  }

  provisioner "shell" {
    inline = [
      "sleep 10",
      "sudo snap remove amazon-ssm-agent || true",
      "sudo apt-get update -y && sudo apt-get install -y unzip",
      "unzip -o /tmp/fake-service.zip -d /tmp/fake-service-bin",
      "BIN_PATH=$(find /tmp/fake-service-bin -type f -name 'fake-service*' ! -name '*.zip' | head -n 1)",
      "sudo mv \"$BIN_PATH\" /usr/local/bin/fake-service",
      "sudo chmod +x /usr/local/bin/fake-service",
      "sudo mkdir -p /etc/fake-service",
      "cat <<'EOF' | sudo tee /etc/fake-service/env > /dev/null",
      "LISTEN_ADDR=${local.services[source.name].listen_addr}",
      "NAME=${local.services[source.name].service_name}",
      "MESSAGE=${local.services[source.name].message}",
      "${local.services[source.name].upstream_uris != "" ? "UPSTREAM_URIS=${local.services[source.name].upstream_uris}" : "#UPSTREAM_URIS="}",
      "EOF",
      "cat <<EOF | sudo tee /etc/systemd/system/${local.services[source.name].unit_name}.service > /dev/null",
      "[Unit]",
      "Description=${local.services[source.name].desc}",
      "After=network.target",
      "Wants=network-online.target",
      "",
      "[Service]",
      "EnvironmentFile=/etc/fake-service/env",
      "ExecStart=/usr/local/bin/fake-service",
      "Restart=always",
      "RestartSec=2",
      "",
      "[Install]",
      "WantedBy=multi-user.target",
      "EOF",
      "sudo systemctl daemon-reload",
      "sudo systemctl enable ${local.services[source.name].unit_name}.service",
      "rm -rf /tmp/fake-service.zip /tmp/fake-service-bin"
    ]
  }
}