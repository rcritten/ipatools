from ipalib import api
from ipalib import errors
import sys


def add_batch_operation(command, *args, **kw):
    batch_args.append({
        "method": command,
        "params": [args, kw],
    })


def flush_batch_operation():
    if not batch_args:
        return None

    kw = {}

    try:
        ret = api.Command['batch'](*batch_args, **kw)
    except errors.CCacheError as e:
        print(e)
        sys.exit(1)

    print(ret)
    return ret


api.bootstrap(context='batch')
api.finalize()
api.Backend.rpcclient.connect()

lineno = 0
batch_args = 0
count = 0
batch_args = list()
while count < 1:
    lineno += 1
    login = 'tuser%d' % count
    params = [login]
    kw = {
        'givenname': "Test",
        'sn': "User",
        'cn': "User %d" % count,
        'gecos': "Test User %d" % count,
    }

    add_batch_operation('user_add', *params, **kw)
    count += 1

    if count % 50 == 0:
        print("%d entries" % count)
        results = flush_batch_operation()
        for result in results.get('results'):
            if result.get('error') is not None:
                print(result.get('error'))
        batch_args = list()

print(batch_args)
flush_batch_operation()
