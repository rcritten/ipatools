#!/bin/bash
#
# View all certs in a PEM file

openssl crl2pkcs7 -nocrl -certfile $1 | openssl pkcs7 -print_certs -text -noout
