#!/bin/bash
#

PASSWORD="password"
HSMTOKEN="hsmtoken"
TOKEN_LIBRARY="/path/to/hsm/token/library.so"

hostnamectl set-hostname ipa.example.test

kdestroy -A
ipa-server-install --uninstall -U --ignore-last-of-role

ipa-server-install -a password -p dmpassword -r EXAMPLE.TEST -U --setup-dns --allow-zone-overlap --no-forwarders -N --auto-reverse --random-serial-numbers --token-name=$HSMTOKEN --token-library-path=$TOKEN_LIBRARY --token-password=$PASSWORD --hostname ipa.example.test
