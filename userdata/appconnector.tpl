#!/bin/bash
touch /etc/yum.repos.d/zscaler.repo
cat > /etc/yum.repos.d/zscaler.repo << EOF
[zscaler]
name=Zscaler Private Access Repository
baseurl=https://yum.private.zscaler.com/yum/el7
enabled=1
gpgcheck=1
gpgkey=https://yum.private.zscaler.com/yum/el7/gpg
EOF

yum install -y zpa-connector

systemctl enable zpa-connector
systemctl start zpa-connector

# The OIDC enrollment code will be printed to the system console
# Retrieve it via: AWS Console → EC2 → Actions → Monitor and Troubleshoot → Get System Log
