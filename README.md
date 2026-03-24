# ipatools
Tools that I semi-regularly use during IPA development. Adding here
in case they may be useful for others. This is all pretty raw stuff
and I did zero cleanups on it so beware and please don't judge too
harshly.

All installers configure a DNS server and use the domain example.test
and realm EXAMPLE.TEST.

# reset.sh
Basic IPA master installation script. I use this on temporary VMs
and it helps me avoid dumb mistakes, like not setting the hostname.
It can be re-run over and over as it will always attempt an uninstall
first.

# softhsm.sh
Install an HSM-enabled IPA server using the softhsm library. THIS IS
NOT MEANT FOR PRODUCTION SERVERS. Do not do this. It is useful for
troubleshooting HSM issues in IPA though.

This also runs the uninstall between runs, and will remove any tokens
to avoid duplicates, but it doesn't catch all install failures in a way
that will be detected. So you may have to manually run
ipa-server-install --uninstall depending on what broke.

# hsm_install.sh
I used this for installing hardware HSMs. Tweak the values at the
top of the script for your environment. It makes things easier.
This is similar to my reset.sh and softhsm.sh scripts.

# hsm_cleantoken.sh
Primarily for hardware HSMs. I never tried this with softhsm but there
it is also trivial to just re-create a new token so that's what I
always did. This is useful if you install IPA, then uninstall it, and
want to clean up the orphaned private keys from the HSM. The pki tools
are used to do this. It requires a standalone NSS database, /root/nssdb,
that is configured to use the HSM.

# batch.py
Simple script to add entries as a batch. The batch command is awesome
but quite complex to understand. I kept this around as a refresher
and if you want to add a lot of entries a bit faster than one at a
time this can work. It is configured to add users.

# allpem
If you have a chain in a PEM file then only the first certificate will
be displayed when using openssl x509. This will print all certificates
in the file.

# branch
Display the current git branch. I never deleted git branches and
had > 300 on my main server. This helped sort things out. There is
probably a better way to do it but this solved it for me and I
moved on.

# makepem.py
When retrieving certificates from LDAP they come as one gigantic line.
This was useful to convert it into a PEM file. It takes no arguments.
The source line is embedded in the script.

# timeload_certs.py
While researching an issue with very long times for ipa cert-find
I discovered that a signficant portion of it was just in parsing
the certificates. I tried, in 2023, a couple of methods of loading
the certificates. See fa3a69f91fcb4e15714f78a6eee4944bb8ca5e1b

# ca directory
I used this to generate external CA's and self-signed external
certificates. It generates a root and subordinate CA which is useful
if you are testing things with a less trivial trust chain.

# Random thoughts

## LDAP Cache
I added an LDAP cache that lasts a session because I noticed that
within a single command we may make the same LDAP searches multiple
times. This saved a fair bit of searching.

If you have ldap_cache_debug=True set then contrib/cachelog
can be used to dig through the Apache error log to pull out the
statistics.

This is not a very aggressive cache.
