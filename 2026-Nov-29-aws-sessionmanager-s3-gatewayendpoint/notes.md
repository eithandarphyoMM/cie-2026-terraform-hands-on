### Terraform Apply Output

```text
Apply complete! Resources: 26 added, 0 changed, 0 destroyed.

Outputs:

instance_ids = {
  "instance01" = "i-09aea19fca22bda55"
}
session_manager_commands = {
  "instance01" = "aws ssm start-session --target i-09aea19fca22bda55"
}

session_manager_role_arn = "arn:aws:iam::904464083807:role/frontend-session-manager-role"

vpc_endpoints = {
  "ec2_messages" = "vpce-085293c09b5f7f8a3"
  "ssm" = "vpce-0018b2e41ab28fb1c"
  "ssm_messages" = "vpce-058f8ef35f75605d8"
}
```

> **Note:** Only `instance01` (`i-09aea19fca22bda55`) is listed in the Terraform outputs above. In `route_table_ids`, `aws_route_table.frontend_private_rtb02.id` is commented out, so the S3 Gateway Endpoint is not associated with `frontend_private_rtb02`; however, `instance02` and `instance03` still appear as `Online` in SSM because their base AMIs already include `amazon-ssm-agent` and communicate via the SSM Interface Endpoints.

### Verify SSM Agent Registration

```bash
aws ssm describe-instance-information --region ap-southeast-1 \
  --query "InstanceInformationList[*].[InstanceId,PingStatus,PlatformName]" \
  --output table
```

### Expected Output

```text
---------------------------------------------------
|           DescribeInstanceInformation           |
+----------------------+---------+----------------+
|  i-0c6ce3d808627efc8 |  Online |  Amazon Linux  |
|  i-002e87a81e6dc076e |  Online |  Ubuntu        |
|  i-09aea19fca22bda55 |  Online |  Ubuntu        |
+----------------------+---------+----------------+
```

## private instanct-01

```bash
aws ssm start-session --target i-09aea19fca22bda55
```

```bash
sudo systemctl status amazon-ssm-agent
```

### Expected Output
```text
● amazon-ssm-agent.service - amazon-ssm-agent
     Loaded: loaded (/usr/lib/systemd/system/amazon-ssm-agent.service; enabled; preset: enabled)
     Active: active (running) since Sun 2026-11-29 14:49:03 UTC; 11min ago
   Main PID: 1073 (amazon-ssm-agen)
      Tasks: 34 (limit: 639)
     Memory: 33.5M (peak: 34.9M)
        CPU: 1.082s
     CGroup: /system.slice/amazon-ssm-agent.service
             ├─1073 /usr/bin/amazon-ssm-agent
             ├─1212 /usr/bin/ssm-agent-worker
             ├─1370 /usr/bin/ssm-session-worker aws-sg-admin-qklt5jsdu5g73h6o8ke477b64a
             ├─1398 sh
             ├─1417 sudo systemctl status amazon-ssm-agent
             ├─1418 sudo systemctl status amazon-ssm-agent
             ├─1419 systemctl status amazon-ssm-agent
             └─1420 less
```

## Private Instance-02

```bash
aws ssm start-session --target i-002e87a81e6dc076e
```

```bash
sudo systemctl status amazon-ssm-agent
```

### Expected Output

```text
Unit amazon-ssm-agent.service could not be found.
```

### Check SSM Agent via Snap (Ubuntu 24.04)

```bash
sudo systemctl status snap.amazon-ssm-agent.amazon-ssm-agent.service
```

### Expected Output

```text
● snap.amazon-ssm-agent.amazon-ssm-agent.service - Service for snap application amazon-ssm-agent.amazon-ssm-agent
     Loaded: loaded (/etc/systemd/system/snap.amazon-ssm-agent.amazon-ssm-agent.service; enabled; preset: enabled)
     Active: active (running) since Sun 2026-11-29 14:48:42 UTC; 37min ago
```

```bash
snap list amazon-ssm-agent
```

### Expected Output

```text
Name              Version     Rev    Tracking       Publisher            Notes
amazon-ssm-agent  3.3.4793.0  13349  latest/stable  aws-snap-publisher✓  classic
```

> **Note:** `systemctl status amazon-ssm-agent` ကို run လျှင် `Unit amazon-ssm-agent.service could not be found.` ဟု ပေါ်နေခြင်းမှာ ဤ Ubuntu 24.04 instance (`instance02`) တွင် SSM Agent ကို `.deb` package အစား Snap (`amazon-ssm-agent` 3.3.4793.0, rev 13349) ဖြင့် ထည့်သွင်းထားသောကြောင့် ဖြစ်ပြီး၊ systemd service အနေဖြင့် `snap.amazon-ssm-agent.amazon-ssm-agent.service` ဟူ၍ run နေခြင်း ဖြစ်သည်။

## private instanct-03

```bash
aws ssm start-session --target i-0c6ce3d808627efc8
```

```bash
sudo systemctl status amazon-ssm-agent
```

```bash
cd /tmp && wget -v https://s3.ap-southeast-1.amazonaws.com/amazon-ssm-ap-southeast-1/latest/debian_amd64/amazon-ssm-agent.deb
```

### Expected Output
```text
--2026-11-29 15:11:30--  https://s3.ap-southeast-1.amazonaws.com/amazon-ssm-ap-southeast-1/latest/debian_amd64/amazon-ssm-agent.deb
Resolving s3.ap-southeast-1.amazonaws.com (s3.ap-southeast-1.amazonaws.com)... 52.219.128.110, 52.219.36.66, 3.5.147.222, ...
Connecting to s3.ap-southeast-1.amazonaws.com (s3.ap-southeast-1.amazonaws.com)|52.219.128.110|:443... connected.
HTTP request sent, awaiting response... 200 OK
Length: 37540438 (36M) [binary/octet-stream]
Saving to: ‘amazon-ssm-agent.deb’

100%[================================================================================>] 37,540,438  77.8MB/s   in 0.5s   

2026-11-29 15:11:30 (77.8 MB/s) - ‘amazon-ssm-agent.deb’ saved [37540438/37540438]
```

```bash
rm -f /tmp/amazon-ssm-agent.deb
```