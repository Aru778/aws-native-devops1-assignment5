#!/bin/bash
set -e

cat > /etc/systemd/system/assignment5.service <<'EOF'
[Unit]
Description=Assignment 5 Flask Application
After=network.target

[Service]
WorkingDirectory=/opt/assignment5
ExecStart=/usr/bin/python3 /opt/assignment5/app.py
Restart=always
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable assignment5
systemctl restart assignment5
