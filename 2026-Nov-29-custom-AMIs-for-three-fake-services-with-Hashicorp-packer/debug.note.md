user@USERnoMacBook-Pro 2026-Nov-29-custom-AMIs-for-three-fake-services-with-Hashicorp-packer % packer build -debug -only="fake-services.*" -var-file=variables.pkrvars.hcl .
Debug mode enabled. Builds will not be parallelized.
fake-services.amazon-ebs.customer-profile: output will be in this color.
fake-services.amazon-ebs.account: output will be in this color.
fake-services.amazon-ebs.statement: output will be in this color.

==> fake-services.amazon-ebs.customer-profile: Prevalidating any provided VPC information
==> fake-services.amazon-ebs.customer-profile: Prevalidating AMI Name: hellocloud-customer-profile-svc-1796047631
==> fake-services.amazon-ebs.customer-profile: Pausing after run of step 'StepPreValidate'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Found Image ID: ami-013e55b262a9651ad
==> fake-services.amazon-ebs.customer-profile: Pausing after run of step 'StepSourceAMIInfo'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing after run of step 'StepNetworkInfo'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Creating temporary keypair: packer_6b0d830f-2c13-80e6-dfa3-306828c0e9e6
==> fake-services.amazon-ebs.customer-profile: Saving key for debug purposes: ec2_customer-profile.pem
==> fake-services.amazon-ebs.customer-profile: Pausing after run of step 'StepKeyPair'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Creating temporary security group for this instance: packer_6b0d8334-ec3b-2fe8-bc7e-870091af2d63
==> fake-services.amazon-ebs.customer-profile: Authorizing access to port 22 from [0.0.0.0/0] in the temporary security groups...
==> fake-services.amazon-ebs.customer-profile: Pausing after run of step 'StepSecurityGroup'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing after run of step 'StepIamInstanceProfile'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing after run of step 'StepCleanupVolumes'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Launching a source AWS instance...
==> fake-services.amazon-ebs.customer-profile: Instance ID: i-0a49f003b183ee8a2
==> fake-services.amazon-ebs.customer-profile: Waiting for instance (i-0a49f003b183ee8a2) to become ready...
==> fake-services.amazon-ebs.customer-profile: Public DNS: ec2-13-229-200-138.ap-southeast-1.compute.amazonaws.com
==> fake-services.amazon-ebs.customer-profile: Public IP: 13.229.200.138
==> fake-services.amazon-ebs.customer-profile: Private IP: 172.31.45.233
==> fake-services.amazon-ebs.customer-profile: Pausing after run of step 'StepRunSourceInstance'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing after run of step 'StepGetPassword'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing after run of step 'StepCreateSSMTunnel'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Using SSH communicator to connect: 13.229.200.138
==> fake-services.amazon-ebs.customer-profile: Waiting for SSH to become available...
==> fake-services.amazon-ebs.customer-profile: Connected to SSH!
==> fake-services.amazon-ebs.customer-profile: Pausing after run of step 'StepConnect'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing after run of step 'StepSetGeneratedData'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing before the next provisioner . Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Uploading /Users/user/Downloads/fake_service_linux_amd64.zip => /tmp/fake-service.zip
    fake-services.amazon-ebs.customer-profile: fake_service_linux_amd64.zip 10.49 MiB / 10.49 MiB [==================] 100.00% 1s
==> fake-services.amazon-ebs.customer-profile: Pausing before the next provisioner . Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Provisioning with shell script: /var/folders/kx/nvcjvs0575g9vqhzncrdvgsh0000gn/T/packer-shell1944341978
==> fake-services.amazon-ebs.customer-profile: 2026-11-30T14:08:38Z INFO Waiting for "snap.amazon-ssm-agent.amazon-ssm-agent.service" to stop.
==> fake-services.amazon-ebs.customer-profile: amazon-ssm-agent removed (snap data snapshot saved)
==> fake-services.amazon-ebs.customer-profile: Hit:1 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble InRelease
==> fake-services.amazon-ebs.customer-profile: Hit:2 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates InRelease
==> fake-services.amazon-ebs.customer-profile: Get:3 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports InRelease [126 kB]
==> fake-services.amazon-ebs.customer-profile: Get:4 http://security.ubuntu.com/ubuntu noble-security InRelease [126 kB]
==> fake-services.amazon-ebs.customer-profile: Get:5 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble/universe amd64 Packages [15.0 MB]
==> fake-services.amazon-ebs.customer-profile: Get:6 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble/universe Translation-en [5982 kB]
==> fake-services.amazon-ebs.customer-profile: Get:7 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble/universe amd64 Components [3871 kB]
==> fake-services.amazon-ebs.customer-profile: Get:8 http://security.ubuntu.com/ubuntu noble-security/main amd64 Packages [1244 kB]
==> fake-services.amazon-ebs.customer-profile: Get:9 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble/universe amd64 c-n-f Metadata [301 kB]
==> fake-services.amazon-ebs.customer-profile: Get:10 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble/multiverse amd64 Packages [269 kB]
==> fake-services.amazon-ebs.customer-profile: Get:11 http://security.ubuntu.com/ubuntu noble-security/universe amd64 Packages [1241 kB]
==> fake-services.amazon-ebs.customer-profile: Get:12 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble/multiverse Translation-en [118 kB]
==> fake-services.amazon-ebs.customer-profile: Get:13 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble/multiverse amd64 Components [35.0 kB]
==> fake-services.amazon-ebs.customer-profile: Get:14 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble/multiverse amd64 c-n-f Metadata [8328 B]
==> fake-services.amazon-ebs.customer-profile: Get:15 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/universe amd64 Packages [1716 kB]
==> fake-services.amazon-ebs.customer-profile: Get:16 http://security.ubuntu.com/ubuntu noble-security/universe Translation-en [249 kB]
==> fake-services.amazon-ebs.customer-profile: Get:17 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/universe Translation-en [346 kB]
==> fake-services.amazon-ebs.customer-profile: Get:18 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/universe amd64 Components [388 kB]
==> fake-services.amazon-ebs.customer-profile: Get:19 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/universe amd64 c-n-f Metadata [34.9 kB]
==> fake-services.amazon-ebs.customer-profile: Get:20 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/multiverse amd64 Packages [50.7 kB]
==> fake-services.amazon-ebs.customer-profile: Get:21 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/multiverse Translation-en [14.6 kB]
==> fake-services.amazon-ebs.customer-profile: Get:22 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/multiverse amd64 Components [940 B]
==> fake-services.amazon-ebs.customer-profile: Get:23 http://security.ubuntu.com/ubuntu noble-security/universe amd64 Components [76.2 kB]
==> fake-services.amazon-ebs.customer-profile: Get:24 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/multiverse amd64 c-n-f Metadata [656 B]
==> fake-services.amazon-ebs.customer-profile: Get:25 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/main amd64 Packages [40.6 kB]
==> fake-services.amazon-ebs.customer-profile: Get:26 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/main Translation-en [9172 B]
==> fake-services.amazon-ebs.customer-profile: Get:27 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/main amd64 Components [5780 B]
==> fake-services.amazon-ebs.customer-profile: Get:28 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/main amd64 c-n-f Metadata [368 B]
==> fake-services.amazon-ebs.customer-profile: Get:29 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/universe amd64 Packages [31.0 kB]
==> fake-services.amazon-ebs.customer-profile: Get:30 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/universe Translation-en [18.6 kB]
==> fake-services.amazon-ebs.customer-profile: Get:31 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/universe amd64 Components [12.7 kB]
==> fake-services.amazon-ebs.customer-profile: Get:32 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/universe amd64 c-n-f Metadata [1588 B]
==> fake-services.amazon-ebs.customer-profile: Get:33 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/restricted amd64 Components [212 B]
==> fake-services.amazon-ebs.customer-profile: Get:34 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/restricted amd64 c-n-f Metadata [116 B]
==> fake-services.amazon-ebs.customer-profile: Get:35 http://security.ubuntu.com/ubuntu noble-security/universe amd64 c-n-f Metadata [24.2 kB]
==> fake-services.amazon-ebs.customer-profile: Get:36 http://security.ubuntu.com/ubuntu noble-security/restricted amd64 Packages [1874 kB]
==> fake-services.amazon-ebs.customer-profile: Get:37 http://security.ubuntu.com/ubuntu noble-security/multiverse amd64 Packages [45.4 kB]
==> fake-services.amazon-ebs.customer-profile: Get:38 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/multiverse amd64 Packages [748 B]
==> fake-services.amazon-ebs.customer-profile: Get:39 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/multiverse Translation-en [340 B]
==> fake-services.amazon-ebs.customer-profile: Get:40 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/multiverse amd64 Components [212 B]
==> fake-services.amazon-ebs.customer-profile: Get:41 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/multiverse amd64 c-n-f Metadata [116 B]
==> fake-services.amazon-ebs.customer-profile: Get:42 http://security.ubuntu.com/ubuntu noble-security/multiverse Translation-en [12.7 kB]
==> fake-services.amazon-ebs.customer-profile: Get:43 http://security.ubuntu.com/ubuntu noble-security/multiverse amd64 Components [208 B]
==> fake-services.amazon-ebs.customer-profile: Get:44 http://security.ubuntu.com/ubuntu noble-security/multiverse amd64 c-n-f Metadata [468 B]
==> fake-services.amazon-ebs.customer-profile: Fetched 33.3 MB in 5s (6130 kB/s)
==> fake-services.amazon-ebs.customer-profile: Reading package lists...
==> fake-services.amazon-ebs.customer-profile: Reading package lists...
==> fake-services.amazon-ebs.customer-profile: Building dependency tree...
==> fake-services.amazon-ebs.customer-profile: Reading state information...
==> fake-services.amazon-ebs.customer-profile: Suggested packages:
==> fake-services.amazon-ebs.customer-profile:   zip
==> fake-services.amazon-ebs.customer-profile: The following NEW packages will be installed:
==> fake-services.amazon-ebs.customer-profile:   unzip
==> fake-services.amazon-ebs.customer-profile: 0 upgraded, 1 newly installed, 0 to remove and 1 not upgraded.
==> fake-services.amazon-ebs.customer-profile: Need to get 174 kB of archives.
==> fake-services.amazon-ebs.customer-profile: After this operation, 384 kB of additional disk space will be used.
==> fake-services.amazon-ebs.customer-profile: Get:1 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/main amd64 unzip amd64 6.0-28ubuntu4.1 [174 kB]
==> fake-services.amazon-ebs.customer-profile: debconf: unable to initialize frontend: Dialog
==> fake-services.amazon-ebs.customer-profile: debconf: (Dialog frontend will not work on a dumb terminal, an emacs shell buffer, or without a controlling terminal.)
==> fake-services.amazon-ebs.customer-profile: debconf: falling back to frontend: Readline
==> fake-services.amazon-ebs.customer-profile: debconf: unable to initialize frontend: Readline
==> fake-services.amazon-ebs.customer-profile: debconf: (This frontend requires a controlling tty.)
==> fake-services.amazon-ebs.customer-profile: debconf: falling back to frontend: Teletype
==> fake-services.amazon-ebs.customer-profile: dpkg-preconfigure: unable to re-open stdin:
==> fake-services.amazon-ebs.customer-profile: Fetched 174 kB in 0s (9546 kB/s)
==> fake-services.amazon-ebs.customer-profile: Selecting previously unselected package unzip.
==> fake-services.amazon-ebs.customer-profile: (Reading database ... 79306 files and directories currently installed.)
==> fake-services.amazon-ebs.customer-profile: Preparing to unpack .../unzip_6.0-28ubuntu4.1_amd64.deb ...
==> fake-services.amazon-ebs.customer-profile: Unpacking unzip (6.0-28ubuntu4.1) ...
==> fake-services.amazon-ebs.customer-profile: Setting up unzip (6.0-28ubuntu4.1) ...
==> fake-services.amazon-ebs.customer-profile: Processing triggers for man-db (2.12.0-4build2) ...
==> fake-services.amazon-ebs.customer-profile: debconf: unable to initialize frontend: Dialog
==> fake-services.amazon-ebs.customer-profile: debconf: (Dialog frontend will not work on a dumb terminal, an emacs shell buffer, or without a controlling terminal.)
==> fake-services.amazon-ebs.customer-profile: debconf: falling back to frontend: Readline
==> fake-services.amazon-ebs.customer-profile: debconf: unable to initialize frontend: Readline
==> fake-services.amazon-ebs.customer-profile: debconf: (This frontend requires a controlling tty.)
==> fake-services.amazon-ebs.customer-profile: debconf: falling back to frontend: Teletype
==> fake-services.amazon-ebs.customer-profile:
==> fake-services.amazon-ebs.customer-profile: Running kernel seems to be up-to-date.
==> fake-services.amazon-ebs.customer-profile:
==> fake-services.amazon-ebs.customer-profile: No services need to be restarted.
==> fake-services.amazon-ebs.customer-profile:
==> fake-services.amazon-ebs.customer-profile: No containers need to be restarted.
==> fake-services.amazon-ebs.customer-profile:
==> fake-services.amazon-ebs.customer-profile: No user sessions are running outdated binaries.
==> fake-services.amazon-ebs.customer-profile:
==> fake-services.amazon-ebs.customer-profile: No VM guests are running outdated hypervisor (qemu) binaries on this host.
==> fake-services.amazon-ebs.customer-profile: Archive:  /tmp/fake-service.zip
==> fake-services.amazon-ebs.customer-profile:   inflating: /tmp/fake-service-bin/fake-service
==> fake-services.amazon-ebs.customer-profile: Created symlink /etc/systemd/system/multi-user.target.wants/customer-profile.service → /etc/systemd/system/customer-profile.service.
==> fake-services.amazon-ebs.customer-profile: Pausing after run of step 'StepProvision'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing after run of step 'StepCleanupTempKeys'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Stopping the source instance...
==> fake-services.amazon-ebs.customer-profile: Stopping instance
==> fake-services.amazon-ebs.customer-profile: Waiting for the instance to stop...
==> fake-services.amazon-ebs.customer-profile: Pausing after run of step 'StepStopEBSBackedInstance'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing after run of step 'StepModifyEBSBackedInstance'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing after run of step 'StepDeregisterAMI'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Creating AMI hellocloud-customer-profile-svc-1796047631 from instance i-0a49f003b183ee8a2
==> fake-services.amazon-ebs.customer-profile: Attaching run tags to AMI...
==> fake-services.amazon-ebs.customer-profile: AMI: ami-08fd6af46b1e7f805
==> fake-services.amazon-ebs.customer-profile: Waiting for AMI to become ready...
==> fake-services.amazon-ebs.customer-profile: Pausing after run of step 'stepCreateAMI'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing after run of step 'StepAMIRegionCopy'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing after run of step 'stepPrepareFastLaunchTemplate'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing after run of step 'stepEnableFastLaunch'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Skipping Enable AMI deprecation...
==> fake-services.amazon-ebs.customer-profile: Pausing after run of step 'StepEnableDeprecation'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Skipping Enable AMI deregistration protection...
==> fake-services.amazon-ebs.customer-profile: Pausing after run of step 'StepEnableDeregistrationProtection'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing after run of step 'StepModifyAMIAttributes'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Adding tags to AMI (ami-08fd6af46b1e7f805)...
==> fake-services.amazon-ebs.customer-profile: Tagging snapshot: snap-0780260069483faa7
==> fake-services.amazon-ebs.customer-profile: Creating AMI tags
==> fake-services.amazon-ebs.customer-profile: Adding tag: "Name": "hellocloud-customer-profile-svc"
==> fake-services.amazon-ebs.customer-profile: Adding tag: "Owner": "hellocloud"
==> fake-services.amazon-ebs.customer-profile: Adding tag: "Service": "customer-profile-svc"
==> fake-services.amazon-ebs.customer-profile: Creating snapshot tags
==> fake-services.amazon-ebs.customer-profile: Pausing after run of step 'StepCreateTags'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing before cleanup of step 'StepCreateTags'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing before cleanup of step 'StepModifyAMIAttributes'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing before cleanup of step 'StepEnableDeregistrationProtection'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing before cleanup of step 'StepEnableDeprecation'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing before cleanup of step 'stepEnableFastLaunch'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing before cleanup of step 'stepPrepareFastLaunchTemplate'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing before cleanup of step 'StepAMIRegionCopy'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing before cleanup of step 'stepCreateAMI'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing before cleanup of step 'StepDeregisterAMI'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing before cleanup of step 'StepModifyEBSBackedInstance'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing before cleanup of step 'StepStopEBSBackedInstance'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing before cleanup of step 'StepCleanupTempKeys'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing before cleanup of step 'StepProvision'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing before cleanup of step 'StepSetGeneratedData'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing before cleanup of step 'StepConnect'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing before cleanup of step 'StepCreateSSMTunnel'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing before cleanup of step 'StepGetPassword'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing before cleanup of step 'StepRunSourceInstance'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Terminating the source AWS instance...

==> fake-services.amazon-ebs.customer-profile: Pausing before cleanup of step 'StepCleanupVolumes'. Press enter to continue. ==> fake-services.amazon-ebs.customer-profile: Cleaning up any extra volumes...
==> fake-services.amazon-ebs.customer-profile: No volumes to clean up, skipping
==> fake-services.amazon-ebs.customer-profile: Pausing before cleanup of step 'StepIamInstanceProfile'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing before cleanup of step 'StepSecurityGroup'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Deleting temporary security group...
==> fake-services.amazon-ebs.customer-profile: Pausing before cleanup of step 'StepKeyPair'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Deleting temporary keypair...
==> fake-services.amazon-ebs.customer-profile: Pausing before cleanup of step 'StepNetworkInfo'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing before cleanup of step 'StepSourceAMIInfo'. Press enter to continue. 
==> fake-services.amazon-ebs.customer-profile: Pausing before cleanup of step 'StepPreValidate'. Press enter to continue. 
Build 'fake-services.amazon-ebs.customer-profile' finished after 7 minutes 36 seconds.
==> fake-services.amazon-ebs.account: Prevalidating any provided VPC information
==> fake-services.amazon-ebs.account: Prevalidating AMI Name: hellocloud-account-svc-1796047631
==> fake-services.amazon-ebs.account: Pausing after run of step 'StepPreValidate'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Found Image ID: ami-013e55b262a9651ad
==> fake-services.amazon-ebs.account: Pausing after run of step 'StepSourceAMIInfo'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing after run of step 'StepNetworkInfo'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Creating temporary keypair: packer_6b0d830f-0920-2033-a14e-0bfc33932405
==> fake-services.amazon-ebs.account: Saving key for debug purposes: ec2_account.pem
==> fake-services.amazon-ebs.account: Pausing after run of step 'StepKeyPair'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Creating temporary security group for this instance: packer_6b0d84dd-c010-52e8-722f-deebbf0a6523
==> fake-services.amazon-ebs.account: Authorizing access to port 22 from [0.0.0.0/0] in the temporary security groups...
==> fake-services.amazon-ebs.account: Pausing after run of step 'StepSecurityGroup'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing after run of step 'StepIamInstanceProfile'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing after run of step 'StepCleanupVolumes'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Launching a source AWS instance...
==> fake-services.amazon-ebs.account: Instance ID: i-0caeab9f66f940a32
==> fake-services.amazon-ebs.account: Waiting for instance (i-0caeab9f66f940a32) to become ready...
==> fake-services.amazon-ebs.account: Public DNS: ec2-52-77-220-141.ap-southeast-1.compute.amazonaws.com
==> fake-services.amazon-ebs.account: Public IP: 52.77.220.141
==> fake-services.amazon-ebs.account: Private IP: 172.31.41.33

==> fake-services.amazon-ebs.account: Pausing after run of step 'StepRunSourceInstance'. Press enter to continue. ==> fake-services.amazon-ebs.account: Pausing after run of step 'StepGetPassword'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing after run of step 'StepCreateSSMTunnel'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Using SSH communicator to connect: 52.77.220.141
==> fake-services.amazon-ebs.account: Waiting for SSH to become available...
==> fake-services.amazon-ebs.account: Connected to SSH!
==> fake-services.amazon-ebs.account: Pausing after run of step 'StepConnect'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing after run of step 'StepSetGeneratedData'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing before the next provisioner . Press enter to continue. 
==> fake-services.amazon-ebs.account: Uploading /Users/user/Downloads/fake_service_linux_amd64.zip => /tmp/fake-service.zip
    fake-services.amazon-ebs.account: fake_service_linux_amd64.zip 10.49 MiB / 10.49 MiB [===========================] 100.00% 1s
==> fake-services.amazon-ebs.account: Pausing before the next provisioner . Press enter to continue. 
==> fake-services.amazon-ebs.account: Provisioning with shell script: /var/folders/kx/nvcjvs0575g9vqhzncrdvgsh0000gn/T/packer-shell2964009466
==> fake-services.amazon-ebs.account: 2026-11-30T14:16:05Z INFO Waiting for "snap.amazon-ssm-agent.amazon-ssm-agent.service" to stop.
==> fake-services.amazon-ebs.account: amazon-ssm-agent removed (snap data snapshot saved)
==> fake-services.amazon-ebs.account: Hit:1 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble InRelease
==> fake-services.amazon-ebs.account: Hit:2 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates InRelease
==> fake-services.amazon-ebs.account: Get:3 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports InRelease [126 kB]
==> fake-services.amazon-ebs.account: Get:4 http://security.ubuntu.com/ubuntu noble-security InRelease [126 kB]
==> fake-services.amazon-ebs.account: Get:5 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble/universe amd64 Packages [15.0 MB]
==> fake-services.amazon-ebs.account: Get:6 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble/universe Translation-en [5982 kB]
==> fake-services.amazon-ebs.account: Get:7 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble/universe amd64 Components [3871 kB]
==> fake-services.amazon-ebs.account: Get:8 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble/universe amd64 c-n-f Metadata [301 kB]
==> fake-services.amazon-ebs.account: Get:9 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble/multiverse amd64 Packages [269 kB]
==> fake-services.amazon-ebs.account: Get:10 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble/multiverse Translation-en [118 kB]
==> fake-services.amazon-ebs.account: Get:11 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble/multiverse amd64 Components [35.0 kB]
==> fake-services.amazon-ebs.account: Get:12 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble/multiverse amd64 c-n-f Metadata [8328 B]
==> fake-services.amazon-ebs.account: Get:13 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/universe amd64 Packages [1716 kB]
==> fake-services.amazon-ebs.account: Get:14 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/universe Translation-en [346 kB]
==> fake-services.amazon-ebs.account: Get:15 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/universe amd64 Components [388 kB]
==> fake-services.amazon-ebs.account: Get:16 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/universe amd64 c-n-f Metadata [34.9 kB]
==> fake-services.amazon-ebs.account: Get:17 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/multiverse amd64 Packages [50.7 kB]
==> fake-services.amazon-ebs.account: Get:18 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/multiverse Translation-en [14.6 kB]
==> fake-services.amazon-ebs.account: Get:19 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/multiverse amd64 Components [940 B]
==> fake-services.amazon-ebs.account: Get:20 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/multiverse amd64 c-n-f Metadata [656 B]
==> fake-services.amazon-ebs.account: Get:21 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/main amd64 Packages [40.6 kB]
==> fake-services.amazon-ebs.account: Get:22 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/main Translation-en [9172 B]
==> fake-services.amazon-ebs.account: Get:23 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/main amd64 Components [5780 B]
==> fake-services.amazon-ebs.account: Get:24 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/main amd64 c-n-f Metadata [368 B]
==> fake-services.amazon-ebs.account: Get:25 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/universe amd64 Packages [31.0 kB]
==> fake-services.amazon-ebs.account: Get:26 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/universe Translation-en [18.6 kB]
==> fake-services.amazon-ebs.account: Get:27 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/universe amd64 Components [12.7 kB]
==> fake-services.amazon-ebs.account: Get:28 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/universe amd64 c-n-f Metadata [1588 B]
==> fake-services.amazon-ebs.account: Get:29 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/restricted amd64 Components [212 B]
==> fake-services.amazon-ebs.account: Get:30 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/restricted amd64 c-n-f Metadata [116 B]
==> fake-services.amazon-ebs.account: Get:31 http://security.ubuntu.com/ubuntu noble-security/main amd64 Packages [1244 kB]
==> fake-services.amazon-ebs.account: Get:32 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/multiverse amd64 Packages [748 B]
==> fake-services.amazon-ebs.account: Get:33 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/multiverse Translation-en [340 B]
==> fake-services.amazon-ebs.account: Get:34 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/multiverse amd64 Components [212 B]
==> fake-services.amazon-ebs.account: Get:35 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/multiverse amd64 c-n-f Metadata [116 B]
==> fake-services.amazon-ebs.account: Get:36 http://security.ubuntu.com/ubuntu noble-security/universe amd64 Packages [1241 kB]
==> fake-services.amazon-ebs.account: Get:37 http://security.ubuntu.com/ubuntu noble-security/universe Translation-en [249 kB]
==> fake-services.amazon-ebs.account: Get:38 http://security.ubuntu.com/ubuntu noble-security/universe amd64 Components [76.2 kB]
==> fake-services.amazon-ebs.account: Get:39 http://security.ubuntu.com/ubuntu noble-security/universe amd64 c-n-f Metadata [24.2 kB]
==> fake-services.amazon-ebs.account: Get:40 http://security.ubuntu.com/ubuntu noble-security/restricted amd64 Packages [1874 kB]
==> fake-services.amazon-ebs.account: Get:41 http://security.ubuntu.com/ubuntu noble-security/multiverse amd64 Packages [45.4 kB]
==> fake-services.amazon-ebs.account: Get:42 http://security.ubuntu.com/ubuntu noble-security/multiverse Translation-en [12.7 kB]
==> fake-services.amazon-ebs.account: Get:43 http://security.ubuntu.com/ubuntu noble-security/multiverse amd64 Components [208 B]
==> fake-services.amazon-ebs.account: Get:44 http://security.ubuntu.com/ubuntu noble-security/multiverse amd64 c-n-f Metadata [468 B]
==> fake-services.amazon-ebs.account: Fetched 33.3 MB in 5s (6418 kB/s)
==> fake-services.amazon-ebs.account: Reading package lists...
==> fake-services.amazon-ebs.account: Reading package lists...
==> fake-services.amazon-ebs.account: Building dependency tree...
==> fake-services.amazon-ebs.account: Reading state information...
==> fake-services.amazon-ebs.account: Suggested packages:
==> fake-services.amazon-ebs.account:   zip
==> fake-services.amazon-ebs.account: The following NEW packages will be installed:
==> fake-services.amazon-ebs.account:   unzip
==> fake-services.amazon-ebs.account: 0 upgraded, 1 newly installed, 0 to remove and 1 not upgraded.
==> fake-services.amazon-ebs.account: Need to get 174 kB of archives.
==> fake-services.amazon-ebs.account: After this operation, 384 kB of additional disk space will be used.
==> fake-services.amazon-ebs.account: Get:1 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/main amd64 unzip amd64 6.0-28ubuntu4.1 [174 kB]
==> fake-services.amazon-ebs.account: debconf: unable to initialize frontend: Dialog
==> fake-services.amazon-ebs.account: debconf: (Dialog frontend will not work on a dumb terminal, an emacs shell buffer, or without a controlling terminal.)
==> fake-services.amazon-ebs.account: debconf: falling back to frontend: Readline
==> fake-services.amazon-ebs.account: debconf: unable to initialize frontend: Readline
==> fake-services.amazon-ebs.account: debconf: (This frontend requires a controlling tty.)
==> fake-services.amazon-ebs.account: debconf: falling back to frontend: Teletype
==> fake-services.amazon-ebs.account: dpkg-preconfigure: unable to re-open stdin:
==> fake-services.amazon-ebs.account: Fetched 174 kB in 0s (10.1 MB/s)
==> fake-services.amazon-ebs.account: Selecting previously unselected package unzip.
==> fake-services.amazon-ebs.account: (Reading database ... 79306 files and directories currently installed.)
==> fake-services.amazon-ebs.account: Preparing to unpack .../unzip_6.0-28ubuntu4.1_amd64.deb ...
==> fake-services.amazon-ebs.account: Unpacking unzip (6.0-28ubuntu4.1) ...
==> fake-services.amazon-ebs.account: Setting up unzip (6.0-28ubuntu4.1) ...
==> fake-services.amazon-ebs.account: Processing triggers for man-db (2.12.0-4build2) ...
==> fake-services.amazon-ebs.account: debconf: unable to initialize frontend: Dialog
==> fake-services.amazon-ebs.account: debconf: (Dialog frontend will not work on a dumb terminal, an emacs shell buffer, or without a controlling terminal.)
==> fake-services.amazon-ebs.account: debconf: falling back to frontend: Readline
==> fake-services.amazon-ebs.account: debconf: unable to initialize frontend: Readline
==> fake-services.amazon-ebs.account: debconf: (This frontend requires a controlling tty.)
==> fake-services.amazon-ebs.account: debconf: falling back to frontend: Teletype
==> fake-services.amazon-ebs.account:
==> fake-services.amazon-ebs.account: Running kernel seems to be up-to-date.
==> fake-services.amazon-ebs.account:
==> fake-services.amazon-ebs.account: No services need to be restarted.
==> fake-services.amazon-ebs.account:
==> fake-services.amazon-ebs.account: No containers need to be restarted.
==> fake-services.amazon-ebs.account:
==> fake-services.amazon-ebs.account: No user sessions are running outdated binaries.
==> fake-services.amazon-ebs.account:
==> fake-services.amazon-ebs.account: No VM guests are running outdated hypervisor (qemu) binaries on this host.
==> fake-services.amazon-ebs.account: Archive:  /tmp/fake-service.zip
==> fake-services.amazon-ebs.account:   inflating: /tmp/fake-service-bin/fake-service
==> fake-services.amazon-ebs.account: Created symlink /etc/systemd/system/multi-user.target.wants/account.service → /etc/systemd/system/account.service.
==> fake-services.amazon-ebs.account: Pausing after run of step 'StepProvision'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing after run of step 'StepCleanupTempKeys'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Stopping the source instance...
==> fake-services.amazon-ebs.account: Stopping instance
==> fake-services.amazon-ebs.account: Waiting for the instance to stop...
==> fake-services.amazon-ebs.account: Pausing after run of step 'StepStopEBSBackedInstance'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing after run of step 'StepModifyEBSBackedInstance'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing after run of step 'StepDeregisterAMI'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Creating AMI hellocloud-account-svc-1796047631 from instance i-0caeab9f66f940a32
==> fake-services.amazon-ebs.account: Attaching run tags to AMI...
==> fake-services.amazon-ebs.account: AMI: ami-05c24c0427f3fe5d7
==> fake-services.amazon-ebs.account: Waiting for AMI to become ready...
==> fake-services.amazon-ebs.account: Pausing after run of step 'stepCreateAMI'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing after run of step 'StepAMIRegionCopy'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing after run of step 'stepPrepareFastLaunchTemplate'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing after run of step 'stepEnableFastLaunch'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Skipping Enable AMI deprecation...
==> fake-services.amazon-ebs.account: Pausing after run of step 'StepEnableDeprecation'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Skipping Enable AMI deregistration protection...
==> fake-services.amazon-ebs.account: Pausing after run of step 'StepEnableDeregistrationProtection'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing after run of step 'StepModifyAMIAttributes'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Adding tags to AMI (ami-05c24c0427f3fe5d7)...
==> fake-services.amazon-ebs.account: Tagging snapshot: snap-0f0f367e0a72cfd53
==> fake-services.amazon-ebs.account: Creating AMI tags
==> fake-services.amazon-ebs.account: Adding tag: "Name": "hellocloud-account-svc"
==> fake-services.amazon-ebs.account: Adding tag: "Owner": "hellocloud"
==> fake-services.amazon-ebs.account: Adding tag: "Service": "account-svc"
==> fake-services.amazon-ebs.account: Creating snapshot tags
==> fake-services.amazon-ebs.account: Pausing after run of step 'StepCreateTags'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing before cleanup of step 'StepCreateTags'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing before cleanup of step 'StepModifyAMIAttributes'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing before cleanup of step 'StepEnableDeregistrationProtection'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing before cleanup of step 'StepEnableDeprecation'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing before cleanup of step 'stepEnableFastLaunch'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing before cleanup of step 'stepPrepareFastLaunchTemplate'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing before cleanup of step 'StepAMIRegionCopy'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing before cleanup of step 'stepCreateAMI'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing before cleanup of step 'StepDeregisterAMI'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing before cleanup of step 'StepModifyEBSBackedInstance'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing before cleanup of step 'StepStopEBSBackedInstance'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing before cleanup of step 'StepCleanupTempKeys'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing before cleanup of step 'StepProvision'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing before cleanup of step 'StepSetGeneratedData'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing before cleanup of step 'StepConnect'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing before cleanup of step 'StepCreateSSMTunnel'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing before cleanup of step 'StepGetPassword'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing before cleanup of step 'StepRunSourceInstance'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Terminating the source AWS instance...
==> fake-services.amazon-ebs.account: Pausing before cleanup of step 'StepCleanupVolumes'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Cleaning up any extra volumes...
==> fake-services.amazon-ebs.account: No volumes to clean up, skipping
==> fake-services.amazon-ebs.account: Pausing before cleanup of step 'StepIamInstanceProfile'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing before cleanup of step 'StepSecurityGroup'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Deleting temporary security group...
==> fake-services.amazon-ebs.account: Pausing before cleanup of step 'StepKeyPair'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Deleting temporary keypair...
==> fake-services.amazon-ebs.account: Pausing before cleanup of step 'StepNetworkInfo'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing before cleanup of step 'StepSourceAMIInfo'. Press enter to continue. 
==> fake-services.amazon-ebs.account: Pausing before cleanup of step 'StepPreValidate'. Press enter to continue. 
Build 'fake-services.amazon-ebs.account' finished after 6 minutes 23 seconds.
==> fake-services.amazon-ebs.statement: Prevalidating any provided VPC information
==> fake-services.amazon-ebs.statement: Prevalidating AMI Name: hellocloud-statement-svc-1796047631
==> fake-services.amazon-ebs.statement: Pausing after run of step 'StepPreValidate'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Found Image ID: ami-013e55b262a9651ad
==> fake-services.amazon-ebs.statement: Pausing after run of step 'StepSourceAMIInfo'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing after run of step 'StepNetworkInfo'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Creating temporary keypair: packer_6b0d830f-8eb0-a0d6-3bd9-708774ec9c33
==> fake-services.amazon-ebs.statement: Saving key for debug purposes: ec2_statement.pem
==> fake-services.amazon-ebs.statement: Pausing after run of step 'StepKeyPair'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Creating temporary security group for this instance: packer_6b0d8665-d9bd-237c-2fd2-5bd7ea798538
==> fake-services.amazon-ebs.statement: Authorizing access to port 22 from [0.0.0.0/0] in the temporary security groups...
==> fake-services.amazon-ebs.statement: Pausing after run of step 'StepSecurityGroup'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing after run of step 'StepIamInstanceProfile'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing after run of step 'StepCleanupVolumes'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Launching a source AWS instance...
==> fake-services.amazon-ebs.statement: Instance ID: i-0a0475f3ba7edd024
==> fake-services.amazon-ebs.statement: Waiting for instance (i-0a0475f3ba7edd024) to become ready...
==> fake-services.amazon-ebs.statement: Public DNS: ec2-54-169-236-148.ap-southeast-1.compute.amazonaws.com
==> fake-services.amazon-ebs.statement: Public IP: 54.169.236.148
==> fake-services.amazon-ebs.statement: Private IP: 172.31.35.112
==> fake-services.amazon-ebs.statement: Pausing after run of step 'StepRunSourceInstance'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing after run of step 'StepGetPassword'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing after run of step 'StepCreateSSMTunnel'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Using SSH communicator to connect: 54.169.236.148
==> fake-services.amazon-ebs.statement: Waiting for SSH to become available...
==> fake-services.amazon-ebs.statement: Connected to SSH!
==> fake-services.amazon-ebs.statement: Pausing after run of step 'StepConnect'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing after run of step 'StepSetGeneratedData'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing before the next provisioner . Press enter to continue. 
==> fake-services.amazon-ebs.statement: Uploading /Users/user/Downloads/fake_service_linux_amd64.zip => /tmp/fake-service.zip
    fake-services.amazon-ebs.statement: fake_service_linux_amd64.zip 10.49 MiB / 10.49 MiB [=========================] 100.00% 3s
==> fake-services.amazon-ebs.statement: Pausing before the next provisioner . Press enter to continue. 
==> fake-services.amazon-ebs.statement: Provisioning with shell script: /var/folders/kx/nvcjvs0575g9vqhzncrdvgsh0000gn/T/packer-shell1246933094
==> fake-services.amazon-ebs.statement: 2026-11-30T14:22:19Z INFO Waiting for "snap.amazon-ssm-agent.amazon-ssm-agent.service" to stop.
==> fake-services.amazon-ebs.statement: amazon-ssm-agent removed (snap data snapshot saved)
==> fake-services.amazon-ebs.statement: Hit:1 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble InRelease
==> fake-services.amazon-ebs.statement: Hit:2 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates InRelease
==> fake-services.amazon-ebs.statement: Get:3 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports InRelease [126 kB]
==> fake-services.amazon-ebs.statement: Get:4 http://security.ubuntu.com/ubuntu noble-security InRelease [126 kB]
==> fake-services.amazon-ebs.statement: Get:5 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble/universe amd64 Packages [15.0 MB]
==> fake-services.amazon-ebs.statement: Get:6 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble/universe Translation-en [5982 kB]
==> fake-services.amazon-ebs.statement: Get:7 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble/universe amd64 Components [3871 kB]
==> fake-services.amazon-ebs.statement: Get:8 http://security.ubuntu.com/ubuntu noble-security/main amd64 Packages [1244 kB]
==> fake-services.amazon-ebs.statement: Get:9 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble/universe amd64 c-n-f Metadata [301 kB]
==> fake-services.amazon-ebs.statement: Get:10 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble/multiverse amd64 Packages [269 kB]
==> fake-services.amazon-ebs.statement: Get:11 http://security.ubuntu.com/ubuntu noble-security/universe amd64 Packages [1241 kB]
==> fake-services.amazon-ebs.statement: Get:12 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble/multiverse Translation-en [118 kB]
==> fake-services.amazon-ebs.statement: Get:13 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble/multiverse amd64 Components [35.0 kB]
==> fake-services.amazon-ebs.statement: Get:14 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble/multiverse amd64 c-n-f Metadata [8328 B]
==> fake-services.amazon-ebs.statement: Get:15 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/universe amd64 Packages [1716 kB]
==> fake-services.amazon-ebs.statement: Get:16 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/universe Translation-en [346 kB]
==> fake-services.amazon-ebs.statement: Get:17 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/universe amd64 Components [388 kB]
==> fake-services.amazon-ebs.statement: Get:18 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/universe amd64 c-n-f Metadata [34.9 kB]
==> fake-services.amazon-ebs.statement: Get:19 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/multiverse amd64 Packages [50.7 kB]
==> fake-services.amazon-ebs.statement: Get:20 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/multiverse Translation-en [14.6 kB]
==> fake-services.amazon-ebs.statement: Get:21 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/multiverse amd64 Components [940 B]
==> fake-services.amazon-ebs.statement: Get:22 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/multiverse amd64 c-n-f Metadata [656 B]
==> fake-services.amazon-ebs.statement: Get:23 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/main amd64 Packages [40.6 kB]
==> fake-services.amazon-ebs.statement: Get:24 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/main Translation-en [9172 B]
==> fake-services.amazon-ebs.statement: Get:25 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/main amd64 Components [5780 B]
==> fake-services.amazon-ebs.statement: Get:26 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/main amd64 c-n-f Metadata [368 B]
==> fake-services.amazon-ebs.statement: Get:27 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/universe amd64 Packages [31.0 kB]
==> fake-services.amazon-ebs.statement: Get:28 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/universe Translation-en [18.6 kB]
==> fake-services.amazon-ebs.statement: Get:29 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/universe amd64 Components [12.7 kB]
==> fake-services.amazon-ebs.statement: Get:30 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/universe amd64 c-n-f Metadata [1588 B]
==> fake-services.amazon-ebs.statement: Get:31 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/restricted amd64 Components [212 B]
==> fake-services.amazon-ebs.statement: Get:32 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/restricted amd64 c-n-f Metadata [116 B]
==> fake-services.amazon-ebs.statement: Get:33 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/multiverse amd64 Packages [748 B]
==> fake-services.amazon-ebs.statement: Get:34 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/multiverse Translation-en [340 B]
==> fake-services.amazon-ebs.statement: Get:35 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/multiverse amd64 Components [212 B]
==> fake-services.amazon-ebs.statement: Get:36 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-backports/multiverse amd64 c-n-f Metadata [116 B]
==> fake-services.amazon-ebs.statement: Get:37 http://security.ubuntu.com/ubuntu noble-security/universe Translation-en [249 kB]
==> fake-services.amazon-ebs.statement: Get:38 http://security.ubuntu.com/ubuntu noble-security/universe amd64 Components [76.2 kB]
==> fake-services.amazon-ebs.statement: Get:39 http://security.ubuntu.com/ubuntu noble-security/universe amd64 c-n-f Metadata [24.2 kB]
==> fake-services.amazon-ebs.statement: Get:40 http://security.ubuntu.com/ubuntu noble-security/restricted amd64 Packages [1874 kB]
==> fake-services.amazon-ebs.statement: Get:41 http://security.ubuntu.com/ubuntu noble-security/multiverse amd64 Packages [45.4 kB]
==> fake-services.amazon-ebs.statement: Get:42 http://security.ubuntu.com/ubuntu noble-security/multiverse Translation-en [12.7 kB]
==> fake-services.amazon-ebs.statement: Get:43 http://security.ubuntu.com/ubuntu noble-security/multiverse amd64 Components [208 B]
==> fake-services.amazon-ebs.statement: Get:44 http://security.ubuntu.com/ubuntu noble-security/multiverse amd64 c-n-f Metadata [468 B]
==> fake-services.amazon-ebs.statement: Fetched 33.3 MB in 14s (2355 kB/s)
==> fake-services.amazon-ebs.statement: Reading package lists...
==> fake-services.amazon-ebs.statement: Reading package lists...
==> fake-services.amazon-ebs.statement: Building dependency tree...
==> fake-services.amazon-ebs.statement: Reading state information...
==> fake-services.amazon-ebs.statement: Suggested packages:
==> fake-services.amazon-ebs.statement:   zip
==> fake-services.amazon-ebs.statement: The following NEW packages will be installed:
==> fake-services.amazon-ebs.statement:   unzip
==> fake-services.amazon-ebs.statement: 0 upgraded, 1 newly installed, 0 to remove and 1 not upgraded.
==> fake-services.amazon-ebs.statement: Need to get 174 kB of archives.
==> fake-services.amazon-ebs.statement: After this operation, 384 kB of additional disk space will be used.
==> fake-services.amazon-ebs.statement: Get:1 http://ap-southeast-1.ec2.archive.ubuntu.com/ubuntu noble-updates/main amd64 unzip amd64 6.0-28ubuntu4.1 [174 kB]
==> fake-services.amazon-ebs.statement: Fetched 174 kB in 0s (9401 kB/s)
==> fake-services.amazon-ebs.statement: debconf: unable to initialize frontend: Dialog
==> fake-services.amazon-ebs.statement: debconf: (Dialog frontend will not work on a dumb terminal, an emacs shell buffer, or without a controlling terminal.)
==> fake-services.amazon-ebs.statement: debconf: falling back to frontend: Readline
==> fake-services.amazon-ebs.statement: debconf: unable to initialize frontend: Readline
==> fake-services.amazon-ebs.statement: debconf: (This frontend requires a controlling tty.)
==> fake-services.amazon-ebs.statement: debconf: falling back to frontend: Teletype
==> fake-services.amazon-ebs.statement: dpkg-preconfigure: unable to re-open stdin:
==> fake-services.amazon-ebs.statement: Selecting previously unselected package unzip.
==> fake-services.amazon-ebs.statement: (Reading database ... 79306 files and directories currently installed.)
==> fake-services.amazon-ebs.statement: Preparing to unpack .../unzip_6.0-28ubuntu4.1_amd64.deb ...
==> fake-services.amazon-ebs.statement: Unpacking unzip (6.0-28ubuntu4.1) ...
==> fake-services.amazon-ebs.statement: Setting up unzip (6.0-28ubuntu4.1) ...
==> fake-services.amazon-ebs.statement: Processing triggers for man-db (2.12.0-4build2) ...
==> fake-services.amazon-ebs.statement: debconf: unable to initialize frontend: Dialog
==> fake-services.amazon-ebs.statement: debconf: (Dialog frontend will not work on a dumb terminal, an emacs shell buffer, or without a controlling terminal.)
==> fake-services.amazon-ebs.statement: debconf: falling back to frontend: Readline
==> fake-services.amazon-ebs.statement: debconf: unable to initialize frontend: Readline
==> fake-services.amazon-ebs.statement: debconf: (This frontend requires a controlling tty.)
==> fake-services.amazon-ebs.statement: debconf: falling back to frontend: Teletype
==> fake-services.amazon-ebs.statement:
==> fake-services.amazon-ebs.statement: Running kernel seems to be up-to-date.
==> fake-services.amazon-ebs.statement:
==> fake-services.amazon-ebs.statement: No services need to be restarted.
==> fake-services.amazon-ebs.statement:
==> fake-services.amazon-ebs.statement: No containers need to be restarted.
==> fake-services.amazon-ebs.statement:
==> fake-services.amazon-ebs.statement: No user sessions are running outdated binaries.
==> fake-services.amazon-ebs.statement:
==> fake-services.amazon-ebs.statement: No VM guests are running outdated hypervisor (qemu) binaries on this host.
==> fake-services.amazon-ebs.statement: Archive:  /tmp/fake-service.zip
==> fake-services.amazon-ebs.statement:   inflating: /tmp/fake-service-bin/fake-service
==> fake-services.amazon-ebs.statement: Created symlink /etc/systemd/system/multi-user.target.wants/statement.service → /etc/systemd/system/statement.service.
==> fake-services.amazon-ebs.statement: Pausing after run of step 'StepProvision'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing after run of step 'StepCleanupTempKeys'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Stopping the source instance...
==> fake-services.amazon-ebs.statement: Stopping instance
==> fake-services.amazon-ebs.statement: Waiting for the instance to stop...
==> fake-services.amazon-ebs.statement: Pausing after run of step 'StepStopEBSBackedInstance'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing after run of step 'StepModifyEBSBackedInstance'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing after run of step 'StepDeregisterAMI'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Creating AMI hellocloud-statement-svc-1796047631 from instance i-0a0475f3ba7edd024
==> fake-services.amazon-ebs.statement: Attaching run tags to AMI...
==> fake-services.amazon-ebs.statement: AMI: ami-0130c3f323bb12838
==> fake-services.amazon-ebs.statement: Waiting for AMI to become ready...
==> fake-services.amazon-ebs.statement: Pausing after run of step 'stepCreateAMI'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing after run of step 'StepAMIRegionCopy'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing after run of step 'stepPrepareFastLaunchTemplate'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing after run of step 'stepEnableFastLaunch'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Skipping Enable AMI deprecation...
==> fake-services.amazon-ebs.statement: Pausing after run of step 'StepEnableDeprecation'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Skipping Enable AMI deregistration protection...
==> fake-services.amazon-ebs.statement: Pausing after run of step 'StepEnableDeregistrationProtection'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing after run of step 'StepModifyAMIAttributes'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Adding tags to AMI (ami-0130c3f323bb12838)...
==> fake-services.amazon-ebs.statement: Tagging snapshot: snap-033ee86cc204fcd79
==> fake-services.amazon-ebs.statement: Creating AMI tags
==> fake-services.amazon-ebs.statement: Adding tag: "Service": "statement-svc"
==> fake-services.amazon-ebs.statement: Adding tag: "Name": "hellocloud-statement-svc"
==> fake-services.amazon-ebs.statement: Adding tag: "Owner": "hellocloud"
==> fake-services.amazon-ebs.statement: Creating snapshot tags
==> fake-services.amazon-ebs.statement: Pausing after run of step 'StepCreateTags'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing before cleanup of step 'StepCreateTags'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing before cleanup of step 'StepModifyAMIAttributes'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing before cleanup of step 'StepEnableDeregistrationProtection'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing before cleanup of step 'StepEnableDeprecation'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing before cleanup of step 'stepEnableFastLaunch'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing before cleanup of step 'stepPrepareFastLaunchTemplate'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing before cleanup of step 'StepAMIRegionCopy'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing before cleanup of step 'stepCreateAMI'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing before cleanup of step 'StepDeregisterAMI'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing before cleanup of step 'StepModifyEBSBackedInstance'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing before cleanup of step 'StepStopEBSBackedInstance'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing before cleanup of step 'StepCleanupTempKeys'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing before cleanup of step 'StepProvision'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing before cleanup of step 'StepSetGeneratedData'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing before cleanup of step 'StepConnect'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing before cleanup of step 'StepCreateSSMTunnel'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing before cleanup of step 'StepGetPassword'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing before cleanup of step 'StepRunSourceInstance'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Terminating the source AWS instance...
==> fake-services.amazon-ebs.statement: Pausing before cleanup of step 'StepCleanupVolumes'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Cleaning up any extra volumes...
==> fake-services.amazon-ebs.statement: No volumes to clean up, skipping
==> fake-services.amazon-ebs.statement: Pausing before cleanup of step 'StepIamInstanceProfile'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing before cleanup of step 'StepSecurityGroup'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Deleting temporary security group...
==> fake-services.amazon-ebs.statement: Pausing before cleanup of step 'StepKeyPair'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Deleting temporary keypair...
==> fake-services.amazon-ebs.statement: Pausing before cleanup of step 'StepNetworkInfo'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing before cleanup of step 'StepSourceAMIInfo'. Press enter to continue. 
==> fake-services.amazon-ebs.statement: Pausing before cleanup of step 'StepPreValidate'. Press enter to continue. 
Build 'fake-services.amazon-ebs.statement' finished after 6 minutes 39 seconds.

==> Wait completed after 20 minutes 39 seconds

==> Builds finished. The artifacts of successful builds are:
--> fake-services.amazon-ebs.customer-profile: AMIs were created:
ap-southeast-1: ami-08fd6af46b1e7f805

--> fake-services.amazon-ebs.account: AMIs were created:
ap-southeast-1: ami-05c24c0427f3fe5d7

--> fake-services.amazon-ebs.statement: AMIs were created:
ap-southeast-1: ami-0130c3f323bb12838