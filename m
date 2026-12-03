Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFEF606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=cYSKQDm8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ8mS-0007Cp-0P; Thu, 03 Dec 2026 10:31:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xZ8mD-0007Af-Vg
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:31:19 -0500
Received: from 1.mo508.mail-out.ovh.net ([5.135.90.176])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xZ8mA-0004WN-BP
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:31:16 -0500
Received: from DAGFR11EX3.OVH.local (unknown [10.110.37.13])
 by mo508.mail-out.ovh.net (Postfix) with ESMTPS id 4jgJW21566z7tBr;
 Thu,  3 Dec 2026 15:31:10 +0000 (UTC)
Received: from [10.46.75.214] (109.190.254.5) by DAGFR11EX3.OVH.local
 (172.16.2.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 16:31:09 +0100
Message-ID: <eda279c9-f9e2-4277-83fa-a5f48bc1bc9b@ovhcloud.com>
Date: Thu, 3 Dec 2026 16:31:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/3] iotests: Add coverage for NBD connect thread start
 delay
To: <eblake@redhat.com>
CC: <qemu-devel@nongnu.org>, <qemu-block@nongnu.org>, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, Kevin Wolf
 <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>
References: <20261130124444.256725-1-guillaume.vincke@ovhcloud.com>
 <20261130124444.256725-4-guillaume.vincke@ovhcloud.com>
 <aw75OAttRL8QCaVW@redhat.com>
Content-Language: en-US
From: guillaume vincke <guillaume.vincke@ovhcloud.com>
In-Reply-To: <aw75OAttRL8QCaVW@redhat.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CAS2.OVH.local (172.16.1.2) To DAGFR11EX3.OVH.local
 (172.16.2.113)
X-OVH-CORPLIMIT-SKIP: true
x-ovh-tracer-id: 10033457021600547111
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEddIu577QemvapiDzHcXL+u2tTHGN+tg3gxw5AXR1sUq6Um7N2M1FE2znJGwDephq9JijWvfqvgibkCy9QZ6Wwl+Rg6ci7nY0fAsa02j5hTkVaOWTVd6iSIIR9q5kxcEQbwS61//MsikI+fK93TeZeGPXwLWyhRcY1hYkM07cfLwmmZlX1xlFD19K4qDAYpMnGehXmT4BRGobVIPxbxoIFGr8MOXzqb4vio+TsaGQgg7Mbo4Z0oqwTeF5uYA33I7MZCBU2TYUwk/n0s4oVd8h1plSJVQJG1bf9atdxKCyGJeDEGkWinvqIMq3BQdH6vRJNG3/PQ+oZQZpOONZDGU2ihXvqdyj6v9H/u+rZND+Lf9xQgcGkkwIHqsbwwOkEjPZeV9n5VMa9mO+vhSMDagHEmBUUZ3KkI5rgQOS+RNdaAscIAFmoBOo00zgcQJpcxpvFPV+fib2qi0cc8NUwONwrWQrlPZ5btdGMbDfrlL2RcPqo16SFc3H5LiSq0hmmrR2QpNcbfHXcS759wQMOVif0kisbb2QcwUUGxvXNYxzJJwGYznF7NPVwAoDD949iWkv26EWAT3Nx6IZ7uSSEDmBAYjXvITDPulr3iVW/4EfES++fjIy2GRLp9/VdoFQYcUHUaUiN31YHY4SmKhDoAcZQb8JeVY26IjS3MuFXHHI5MQ
DKIM-Signature: a=rsa-sha256; bh=ND3Z3GY1eeDQ7ET/ptyQ1RqJ+3Tfw0aiCni4HbsPZyA=; 
 c=relaxed/relaxed; d=ovhcloud.com; h=From; s=mailout;
 t=1796311870; v=1; 
 b=cYSKQDm8yFT21TltLn7CO3KlwOhZNpEt63iPhszcprpxNHJzklK3TZqo97iQyBaDtilBCzF7
 ltCnaziHIpP0biXh4A+btGAcgXB7KmJFhxj8qc+EUam68FlX5BXiS1UyrqBMB5Vk8ZsbxfXiewL
 xwcOJIsO3fyQV3QzP2Ly0H1I=
Received-SPF: pass client-ip=5.135.90.176;
 envelope-from=guillaume.vincke@ovhcloud.com; helo=1.mo508.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 18:05, Eric Blake wrote:
> On Mon, Nov 30, 2026 at 01:44:44PM +0100, Guillaume Vincke wrote:
>> Test the connect thread starting condition with reconnect-delay=0 when
>> the server disconnects after a successful handshake but before running
>> operations. Prior to the change to nbd_co_establish_connection(), this
>> test would demonstrate two I/O errors. The tests 264 and 277 covering
>> reconnection do not use reconnect-delay=0 so this case is not exercised.
>>
>> Add a test that provokes multiple errors in order to put an NBD client
>> in the above-mentioned situation and shows that the first operation
>> starts the connect thread and leads to successful subsequent I/O.
>>
>> Add a second test that runs the same actions on a TLS-backed
>> connection. When qemu-nbd closes, it leaves nothing in the socket, so
>> the closed channel is already detected. As other NBD servers send a
> 
> s/send/may send/
> 
>> close_notify before closing, this test uses a minimal custom NBD server
>> to mimic them. Before shutting it down, the server socket is set to
>> non-blocking to avoid waiting for a close_notify response from the
>> client, as it will never arrive from a parked channel.
>>
>> Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
>> ---
>>   tests/qemu-iotests/tests/nbd-stale-connection |  70 ++++++
>>   .../tests/nbd-stale-connection.out            |  17 ++
>>   .../tests/nbd-stale-tls-connection            | 205 ++++++++++++++++++
>>   .../tests/nbd-stale-tls-connection.out        |  14 ++
>>   4 files changed, 306 insertions(+)
>>   create mode 100755 tests/qemu-iotests/tests/nbd-stale-connection
>>   create mode 100644 tests/qemu-iotests/tests/nbd-stale-connection.out
>>   create mode 100755 tests/qemu-iotests/tests/nbd-stale-tls-connection
>>   create mode 100644 tests/qemu-iotests/tests/nbd-stale-tls-connection.out
> 
> Tested-by: Eric Blake <eblake@redhat.com>
> 
>>
>> diff --git a/tests/qemu-iotests/tests/nbd-stale-connection b/tests/qemu-iotests/tests/nbd-stale-connection
>> new file mode 100755
>> index 0000000000..5f559fa22d
>> --- /dev/null
>> +++ b/tests/qemu-iotests/tests/nbd-stale-connection
>> @@ -0,0 +1,70 @@
>> +#!/usr/bin/env python3
>> +# group: quick
> 
>> +++ b/tests/qemu-iotests/tests/nbd-stale-tls-connection
>> @@ -0,0 +1,205 @@
>> +#!/usr/bin/env python3
>> +# group: quick
> 
> For both tests, why not also in auto?

That is true for the non-tls version. Will update in v5.
For the TLS one, on a build without gnutls the test would fail. That is
probably why nbd-tls-iothread is not in auto either.

> 
> 
>> +#
>> +# Test the NBD client stale TLS-backed channel discard
>> +#
>> +# Copyright (C) 2026 OVHcloud
>> +#
>> +# SPDX-License-Identifier: GPL-2.0-or-later
>> +
>> +import atexit
>> +import os
>> +import shutil
>> +import socket
>> +import ssl
>> +import struct
>> +import subprocess
>> +import threading
>> +import time
>> +
>> +import iotests
>> +
>> +
>> +iotests.script_initialize(supported_fmts=['qcow2'])
>> +if shutil.which('openssl') is None:
>> +    iotests.notrun('openssl not found')
>> +nbd_sock = iotests.file_path('nbd-sock', base_dir=iotests.sock_dir)
>> +disk = iotests.file_path('disk')
>> +iotests.qemu_img_create('-f', iotests.imgfmt, disk, '1M')
>> +volume_size = 1 * 1024 * 1024
>> +
>> +tls_dir = os.path.join(iotests.test_dir, 'tls')
>> +os.mkdir(tls_dir)
>> +atexit.register(shutil.rmtree, tls_dir, True)
>> +
>> +
>> +def openssl_req(*args):
>> +    common = ['openssl',
>> +              'req', '-x509',
>> +              '-newkey', 'ed25519',
>> +              '-nodes',
>> +              '-days', '1']
>> +    cmd = common + list(args)
>> +    subprocess.run(cmd, check=True, cwd=tls_dir,
>> +                   stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
> 
> This creates a new throwaway certificate every time the test is
> run. Should we be trying to minimize the consumption of host entropy
> by reusing a (longer-lived) throwaway certificate that can be shared
> between multiple tests, instead of this one-shot approach?  At least,
> that's what nbdkit does - its TLS tests reuse a common certificate
> with 1-year lifespan.  I'm not opposed to your approach, just making
> sure we think about whether it has any drawbacks to CI testing.

I did not consider it. I found that qemu-iotests/common.tls actually
uses a fixed key and generates the certificates at each run. I will do
the same in v5.

> 
>> +
>> +
>> +openssl_req('-subj', '/CN=ca',
>> +            '-keyout', 'ca-key.pem',
>> +            '-out', 'ca-cert.pem')
>> +openssl_req('-CA', 'ca-cert.pem',
>> +            '-CAkey', 'ca-key.pem',
>> +            '-subj', '/CN=localhost',
>> +            '-addext', 'basicConstraints=CA:FALSE',
>> +            '-keyout', 'server-key.pem',
>> +            '-out', 'server-cert.pem')
>> +tls_object = (
>> +    f'tls-creds-x509,id=tls0,endpoint=server,dir={tls_dir},verify-peer=off'
>> +)
>> +
>> +
>> +def recv_exact(conn, length):
>> +    buff = b''
>> +    while len(buff) < length:
>> +        chunk = conn.recv(length - len(buff))
>> +        if not chunk:
>> +            raise ConnectionError("Failed to read")
>> +        buff += chunk
>> +    return buff
>> +
>> +
>> +class MockTLSNBDServer:
>> +    NBD_INIT_MAGIC = 0x4e42444d41474943  # "NBDMAGIC"
>> +    NBD_OPTS_MAGIC = 0x49484156454f5054  # "IHAVEOPT"
>> +    NBD_REP_MAGIC = 0x0003e889045565a9
>> +    NBD_FLAG_FIXED_NEWSTYLE = 1
>> +    NBD_FLAG_NO_ZEROES = 2
>> +    NBD_OPT_STARTTLS = 5
>> +    NBD_OPT_GO = 7
>> +    NBD_REP_ACK = 1
>> +    NBD_REP_INFO = 3
>> +    NBD_REP_ERR_UNSUP = 0x80000001  # (1 << 31) | 1
>> +    NBD_INFO_EXPORT = 0
>> +    NBD_FLAG_HAS_FLAGS = 1
> 
> I'm impressed that you went ahead and basically implemented a
> bare-bones TLS server just to test this. I don't know if it is worth
> merging some of this implementation with
> qemu-iotests/nbd-fault-injector.py to be more reusable across other
> NBD TLS tests.  Still, './run tests/qemu-iotests/check 297' (our
> linter test) didn't complain about too much code repetition, so I'm
> not going to hold up this series by insisting on such refactoring.

I did not realize there was already an NBD server implementation in
tests. Changing it to support TLS will be quite a refactor though. Would
it be fine to implement that as a follow up? It could also address your
next point.

> 
>> +
>> +    def __init__(self):
>> +        self._thread = threading.Thread(target=self.run)
>> +        self._close = threading.Event()
>> +        self._sock = socket.socket(socket.AF_UNIX)
>> +        self._ssl_ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
>> +        self._ssl_ctx.load_cert_chain(os.path.join(tls_dir, 'server-cert.pem'),
>> +                                      os.path.join(tls_dir, 'server-key.pem'))
>> +
>> +    def __enter__(self):
>> +        if os.path.exists(nbd_sock):
>> +            os.remove(nbd_sock)
>> +        self._sock.bind(nbd_sock)
>> +        self._sock.listen(1)
>> +        self._thread.start()
>> +        return self
>> +
>> +    def __exit__(self, exc_type, exc, tb):
>> +        self._close.set()
>> +        self._thread.join()
>> +        os.remove(nbd_sock)
>> +
>> +    @staticmethod
>> +    def send_reply(conn, opt, resp, data=b''):
>> +        conn.sendall(struct.pack(
>> +            '>QIII', MockTLSNBDServer.NBD_REP_MAGIC,
>> +            opt, resp, len(data)) + data)
>> +
>> +    def run(self):
>> +        conn, _ = self._sock.accept()
>> +        conn.sendall(struct.pack(
>> +            '>QQH', self.NBD_INIT_MAGIC, self.NBD_OPTS_MAGIC,
>> +            self.NBD_FLAG_FIXED_NEWSTYLE | self.NBD_FLAG_NO_ZEROES))
>> +        recv_exact(conn, 4)
>> +        while True:
>> +            _, opt, length = struct.unpack('>QII', recv_exact(conn, 16))
>> +            recv_exact(conn, length)
>> +
>> +            if opt == self.NBD_OPT_STARTTLS:
>> +                self.send_reply(conn, opt, self.NBD_REP_ACK)
>> +                conn = self._ssl_ctx.wrap_socket(conn, server_side=True)
>> +            elif opt == self.NBD_OPT_GO:
>> +                data = struct.pack(
>> +                    '>HQH', self.NBD_INFO_EXPORT,
>> +                    volume_size, self.NBD_FLAG_HAS_FLAGS)
>> +                self.send_reply(conn, opt, self.NBD_REP_INFO, data)
>> +                self.send_reply(conn, opt, self.NBD_REP_ACK)
>> +                break
> 
> This server appears to accept NBD_OPT_GO even when NBD_OPT_STARTTLS
> was not attempted first. In the context of the test, this doesn't
> matter (the client is QEMU configured to request TLS), but it may
> cause oddities if this mock server is reused in more places with a
> client that does not want TLS.  Again, not a show-stopper; our mock
> server does NOT need to aim for 100% NBD protocol compliance, just
> enough that it lets the test cover the client code we care about.
> 
>> +            else:
>> +                self.send_reply(conn, opt, self.NBD_REP_ERR_UNSUP)
>> +
>> +        conn.setblocking(False)  # don't wait for the peer's close_notify
>> +        self._close.wait()
>> +        try:
>> +            conn.unwrap()
>> +        except ssl.SSLWantReadError:
>> +            # a parked channel does not reply
>> +            pass
>> +        conn.close()
>> +        self._sock.close()
>> +
> 


