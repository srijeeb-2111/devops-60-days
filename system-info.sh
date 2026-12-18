#!/bin/bash

SERVER=$(hostname)
KERNEL=$(uname -r)
CURRENT_USER=$(whoami)

echo "Server Name: $SERVER"
echo "Kernel Version: $KERNEL"
echo "Current User: $CURRENT_USER"
