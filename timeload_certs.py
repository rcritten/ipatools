# time loading of certificates using various libraries

import base64
import timeit

from cryptography import x509 as crypto_x509
import OpenSSL.crypto
from ipalib import x509


with open("/etc/ipa/ca.crt", "r") as fd:
    data = fd.read()

certs = x509.PEM_CERT_REGEX.findall(data.encode('utf-8'))
raw = base64.b64decode(certs[0][1])

# number of iterations to run
n = 1000

print("cryptography")
result = timeit.timeit(stmt='crypto_x509.load_der_x509_certificate(raw)', globals=globals(), number=n)
print(f"Execution time is {(result / n) * 1000} ms\n")

print("OpenSSL")
result = timeit.timeit(stmt='OpenSSL.crypto.load_certificate(OpenSSL.crypto.FILETYPE_ASN1, raw)', globals=globals(), number=n)
print(f"Execution time is {(result / n) * 1000} ms\n")

print("ipalib")
result = timeit.timeit(stmt='x509.load_der_x509_certificate(raw)', globals=globals(), number=n)
print(f"Execution time is {(result / n) * 1000} ms")
