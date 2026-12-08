#!/bin/bash
set -e

dnf install -y python3 python3-pip

mkdir -p /opt/assignment5

python3 -m pip install \
  --break-system-packages \
  -r /opt/assignment5/requirements.txt
