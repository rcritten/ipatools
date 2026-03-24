#!/bin/bash
#
# Based on script provided by RHCS team to remove keys from a token
#
# This assumes that you created /root/nssdb to do basic HSM validation
# of the token and it is still around. The location doesn't matter but
# you need a database pointing to the token that is independent of an
# IPA installation.
#
# Mar 2, 2023

NSSPATH="/root/nssdb"
PASSWORD="password"
HSMTOKEN="hsmtoken"

pki -d $NSSPATH -c $PASSWORD --token $HSMTOKEN nss-cert-find > /tmp/a
sed -i 's/Nickname://g' /tmp/a
cat /tmp/a | grep -i "$HSMTOKEN" > /tmp/new_file


while read line
do
    pki -d $NSSPATH -c $PASSWORD --token $HSMTOKEN nss-cert-del "${line}"
done < /tmp/new_file
