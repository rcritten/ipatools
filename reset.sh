#!/bin/bash

hostnamectl set-hostname ipa.example.test
ipa-server-install --uninstall -U --ignore-last-of-role
kdestroy -A
ipa-server-install -a password -p password -r EXAMPLE.TEST -U -N --setup-dns --allow-zone-overlap --no-forwarders --auto-reverse $1
echo password | kinit admin
