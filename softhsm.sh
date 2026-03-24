#!/bin/bash
TOKEN="ipa_token"
TOKEN_PASSWORD="password"
kdestroy -A
if [ -e /etc/ipa/ca.crt ]; then
    ipa-server-install --uninstall -U --ignore-last-of-role
fi
softhsm2-util --delete-token --token $TOKEN

usermod pkiuser -a -G ods
runuser -u pkiuser -- /usr/bin/softhsm2-util --init-token --free --pin $TOKEN_PASSWORD --so-pin $TOKEN_PASSWORD --label "$TOKEN"

ipa-server-install -a password -p dmpassword -r EXAMPLE.TEST -U --setup-dns --allow-zone-overlap --no-forwarders -N --auto-reverse --token-name="$TOKEN" --token-library-path=/usr/lib64/pkcs11/libsofthsm2.so --token-password=$TOKEN_PASSWORD --skip-mem-check --random-serial-numbers

# In order to install a replica CA you'll need to manually copy the $TOKEN
# files to the replica prior to installation.
