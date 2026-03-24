#!/usr/bin/python
#
# Take a certificate PEM, say from LDAP, and convert it into a valid
# PEM file.
#
# I"m too lazy to read the data first so paste that sucker in.
#
line="MIID....HXsDg=="

n = 64
s = [line[i:i+n] for i in range(0, len(line), n)]
print('-----BEGIN CERTIFICATE-----')
print('\n'.join(s))
print('-----END CERTIFICATE-----')

