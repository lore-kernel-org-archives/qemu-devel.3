Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CA07606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 12:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=M57HPbqB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY0kv-0003rI-PX; Mon, 30 Nov 2026 07:45:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xY0kr-0003nl-W7; Mon, 30 Nov 2026 07:45:15 -0500
Received: from 1.mo15.mail-out.ovh.net ([5.135.90.178])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xY0kn-0002Z6-MK; Mon, 30 Nov 2026 07:45:13 -0500
Received: from DAGFR11EX3.OVH.local (unknown [10.110.37.118])
 by mo15.mail-out.ovh.net (Postfix) with ESMTPS id 4jdNyq0xvzz3wwP;
 Mon, 30 Nov 2026 12:45:07 +0000 (UTC)
Received: from ovhcloud.com (109.190.254.61) by DAGFR11EX3.OVH.local
 (172.16.2.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 13:45:06 +0100
From: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
To: <qemu-devel@nongnu.org>
CC: <qemu-block@nongnu.org>, Eric Blake <eblake@redhat.com>, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, Kevin Wolf
 <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>, Guillaume Vincke
 <guillaume.vincke@ovhcloud.com>
Subject: [PATCH v4 3/3] iotests: Add coverage for NBD connect thread start
 delay
Date: Mon, 30 Nov 2026 13:44:44 +0100
Message-ID: <20261130124444.256725-4-guillaume.vincke@ovhcloud.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130124444.256725-1-guillaume.vincke@ovhcloud.com>
References: <20261130124444.256725-1-guillaume.vincke@ovhcloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CAS4.OVH.local (172.16.1.4) To DAGFR11EX3.OVH.local
 (172.16.2.113)
X-OVH-CORPLIMIT-SKIP: true
x-ovh-tracer-id: 8057784160068911399
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGeTJh/n+PBktL3YV2PRXo6qwQ1P/OodrcHBRNeL8uiYZhVeZTMVmzCPtemsk9rKkiED5Z6g++1Xf+3vslCzawrIRFHWdbpCRg6Smuz2nDZ2C04sZk0M6cokXsIwcRFIlD5RT74faBYArSF2pyTdGNmwgwK8nKJkvkuP4RbkTUTgLohuMYt/DAE6H0ApUret87X8kT+owTP73X5pbHmzBBrUiy+ZElFnK5OcXp629AgAxrHXoFV2ImN7R8fTULkxHvT2KTFf0DkXHP+alazFU4YlUiKrFFMyUXmNGuzinmrfdJxuCZTTv9kSkCFjYRavpTMT6udkujYPx4IQV8IV9VMh7hnUElV+WHRoN+CM9Q4Sa3jmcsSXxLPtyFkBfpwpfbNpnDbG34t8JH2zxoDqOJt9pooT3G0k++3mCF7uhIM6I4JK0UL6/lUtpyT63LZ8+lw+4EkDxDUojaMUamYI9LzIGaIzxPijck0aeeqP6fV4IG6mGGpjVu01VPB1OtmH5NmTMA7Fdr0ETtdcQX5sgmvt5r0hdU4W+Kxbm1O0Wb1S9DrDkILkrNNSDRq7pjCyoKTtBHAHlgatWozdY6XuETVfZAsRJvS5g1QkIMtj4UDUFdHUXkjHir43UbO8IoT9n30JCuiZ3zwIA1D27rq+VDRHta4OYBMc30Crp05smULeA
DKIM-Signature: a=rsa-sha256; bh=4rKuqvW4ljkOlgygIgG4qSKD20x5xDpSFSkkbCumEYU=; 
 c=relaxed/relaxed; d=ovhcloud.com; h=From; s=mailout;
 t=1796042707; v=1; 
 b=M57HPbqBDXclkhUs2gjUguWiaKCxbGDv5tKIokJ/ZeO41ok/dBTwTwMJnYC+Z/94pvV9BAQS
 rf7BaEel2k2OZqavmaQE+xhcuglxJfuJTkB3IhQddJH6vf41XPKeTNfFvWNarqE0/U3WmT5eVQs
 YCcM/shmqN4Y3asiqZ87qhVk=
Received-SPF: pass client-ip=5.135.90.178;
 envelope-from=guillaume.vincke@ovhcloud.com; helo=1.mo15.mail-out.ovh.net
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
Reply-To: guillaume.vincke@ovhcloud.com
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Test the connect thread starting condition with reconnect-delay=0 when
the server disconnects after a successful handshake but before running
operations. Prior to the change to nbd_co_establish_connection(), this
test would demonstrate two I/O errors. The tests 264 and 277 covering
reconnection do not use reconnect-delay=0 so this case is not exercised.

Add a test that provokes multiple errors in order to put an NBD client
in the above-mentioned situation and shows that the first operation
starts the connect thread and leads to successful subsequent I/O.

Add a second test that runs the same actions on a TLS-backed
connection. When qemu-nbd closes, it leaves nothing in the socket, so
the closed channel is already detected. As other NBD servers send a
close_notify before closing, this test uses a minimal custom NBD server
to mimic them. Before shutting it down, the server socket is set to
non-blocking to avoid waiting for a close_notify response from the
client, as it will never arrive from a parked channel.

Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
---
 tests/qemu-iotests/tests/nbd-stale-connection |  70 ++++++
 .../tests/nbd-stale-connection.out            |  17 ++
 .../tests/nbd-stale-tls-connection            | 205 ++++++++++++++++++
 .../tests/nbd-stale-tls-connection.out        |  14 ++
 4 files changed, 306 insertions(+)
 create mode 100755 tests/qemu-iotests/tests/nbd-stale-connection
 create mode 100644 tests/qemu-iotests/tests/nbd-stale-connection.out
 create mode 100755 tests/qemu-iotests/tests/nbd-stale-tls-connection
 create mode 100644 tests/qemu-iotests/tests/nbd-stale-tls-connection.out

diff --git a/tests/qemu-iotests/tests/nbd-stale-connection b/tests/qemu-iotests/tests/nbd-stale-connection
new file mode 100755
index 0000000000..5f559fa22d
--- /dev/null
+++ b/tests/qemu-iotests/tests/nbd-stale-connection
@@ -0,0 +1,70 @@
+#!/usr/bin/env python3
+# group: quick
+#
+# Test the NBD client stale channel discard
+#
+# Copyright (C) 2026 OVHcloud
+#
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+import time
+import iotests
+
+
+iotests.script_initialize(supported_fmts=['qcow2'])
+nbd_sock = iotests.file_path('nbd-sock', base_dir=iotests.sock_dir)
+disk = iotests.file_path('disk')
+iotests.qemu_img_create('-f', iotests.imgfmt, disk, '1M')
+
+def wait_for_parked_connection(virtm, node_name):
+    with iotests.Timeout(30, "connect-thread did not reach 'parked' state"):
+        while True:
+            client = virtm.qmp('x-debug-query-nbd-client', node_name=node_name)
+            if client['return'].get('connector', {}).get('state') == 'parked':
+                return
+            time.sleep(0.1)
+
+
+with iotests.VM() as vm:
+
+    vm.launch()
+
+    with iotests.qemu_nbd_popen('-k', nbd_sock, '-f', iotests.imgfmt, disk):
+        vm.cmd('blockdev-add', {
+            'driver': 'nbd',
+            'node-name': 'nbd0',
+            'server': {'type': 'unix', 'path': nbd_sock},
+        })
+        iotests.log('=== NBD Device connected ===')
+        iotests.log(
+            vm.qmp('x-qemu-io', device='nbd0', command='write -P 0x5a 0 64k'))
+
+    iotests.log('=== NBD server down. Detect the break and start the connect '
+                'thread ===')
+    # client was in CONNECTED state a new operation updates to CONNECTING
+    iotests.log(
+        vm.qmp('x-qemu-io', device='nbd0', command='write -P 0x5a 0 64k'))
+
+    with iotests.qemu_nbd_popen('-k', nbd_sock, '-f', iotests.imgfmt, disk):
+        iotests.log('=== NBD server up. Wait for the connect thread to park '
+                    'the channel ===')
+        # in CONNECTING, the operation starts the connect thread
+        iotests.log(
+            vm.qmp('x-qemu-io', device='nbd0', command='write -P 0x5a 0 64k'))
+        # wait for the connect thread to get a new channel and stop
+        wait_for_parked_connection(vm, 'nbd0')
+
+    iotests.log('=== NBD server down. The parked channel is closed ===')
+
+    with iotests.qemu_nbd_popen('-k', nbd_sock, '-f', iotests.imgfmt, disk):
+        iotests.log('=== NBD server up. Restart the connect thread ===')
+        # operation will determine that the channel got closed and restart the
+        # connect thread
+        iotests.log(
+            vm.qmp('x-qemu-io', device='nbd0', command='write -P 0x5a 0 64k'))
+        # Wait for it to succeed
+        iotests.log('=== Wait for the connect thread to park the new channel. '
+                    'Subsequent operations are successful ===')
+        wait_for_parked_connection(vm, 'nbd0')
+        iotests.log(
+            vm.qmp('x-qemu-io', device='nbd0', command='write -P 0x5a 0 64k'))
diff --git a/tests/qemu-iotests/tests/nbd-stale-connection.out b/tests/qemu-iotests/tests/nbd-stale-connection.out
new file mode 100644
index 0000000000..065ba329e9
--- /dev/null
+++ b/tests/qemu-iotests/tests/nbd-stale-connection.out
@@ -0,0 +1,17 @@
+Start NBD server
+=== NBD Device connected ===
+{"return": {}}
+Kill NBD server
+=== NBD server down. Detect the break and start the connect thread ===
+{"error": {"class": "GenericError", "desc": "write failed: Input/output error"}}
+Start NBD server
+=== NBD server up. Wait for the connect thread to park the channel ===
+{"error": {"class": "GenericError", "desc": "write failed: Input/output error"}}
+Kill NBD server
+=== NBD server down. The parked channel is closed ===
+Start NBD server
+=== NBD server up. Restart the connect thread ===
+{"error": {"class": "GenericError", "desc": "write failed: Input/output error"}}
+=== Wait for the connect thread to park the new channel. Subsequent operations are successful ===
+{"return": {}}
+Kill NBD server
diff --git a/tests/qemu-iotests/tests/nbd-stale-tls-connection b/tests/qemu-iotests/tests/nbd-stale-tls-connection
new file mode 100755
index 0000000000..88bfcd9560
--- /dev/null
+++ b/tests/qemu-iotests/tests/nbd-stale-tls-connection
@@ -0,0 +1,205 @@
+#!/usr/bin/env python3
+# group: quick
+#
+# Test the NBD client stale TLS-backed channel discard
+#
+# Copyright (C) 2026 OVHcloud
+#
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+import atexit
+import os
+import shutil
+import socket
+import ssl
+import struct
+import subprocess
+import threading
+import time
+
+import iotests
+
+
+iotests.script_initialize(supported_fmts=['qcow2'])
+if shutil.which('openssl') is None:
+    iotests.notrun('openssl not found')
+nbd_sock = iotests.file_path('nbd-sock', base_dir=iotests.sock_dir)
+disk = iotests.file_path('disk')
+iotests.qemu_img_create('-f', iotests.imgfmt, disk, '1M')
+volume_size = 1 * 1024 * 1024
+
+tls_dir = os.path.join(iotests.test_dir, 'tls')
+os.mkdir(tls_dir)
+atexit.register(shutil.rmtree, tls_dir, True)
+
+
+def openssl_req(*args):
+    common = ['openssl',
+              'req', '-x509',
+              '-newkey', 'ed25519',
+              '-nodes',
+              '-days', '1']
+    cmd = common + list(args)
+    subprocess.run(cmd, check=True, cwd=tls_dir,
+                   stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
+
+
+openssl_req('-subj', '/CN=ca',
+            '-keyout', 'ca-key.pem',
+            '-out', 'ca-cert.pem')
+openssl_req('-CA', 'ca-cert.pem',
+            '-CAkey', 'ca-key.pem',
+            '-subj', '/CN=localhost',
+            '-addext', 'basicConstraints=CA:FALSE',
+            '-keyout', 'server-key.pem',
+            '-out', 'server-cert.pem')
+tls_object = (
+    f'tls-creds-x509,id=tls0,endpoint=server,dir={tls_dir},verify-peer=off'
+)
+
+
+def recv_exact(conn, length):
+    buff = b''
+    while len(buff) < length:
+        chunk = conn.recv(length - len(buff))
+        if not chunk:
+            raise ConnectionError("Failed to read")
+        buff += chunk
+    return buff
+
+
+class MockTLSNBDServer:
+    NBD_INIT_MAGIC = 0x4e42444d41474943  # "NBDMAGIC"
+    NBD_OPTS_MAGIC = 0x49484156454f5054  # "IHAVEOPT"
+    NBD_REP_MAGIC = 0x0003e889045565a9
+    NBD_FLAG_FIXED_NEWSTYLE = 1
+    NBD_FLAG_NO_ZEROES = 2
+    NBD_OPT_STARTTLS = 5
+    NBD_OPT_GO = 7
+    NBD_REP_ACK = 1
+    NBD_REP_INFO = 3
+    NBD_REP_ERR_UNSUP = 0x80000001  # (1 << 31) | 1
+    NBD_INFO_EXPORT = 0
+    NBD_FLAG_HAS_FLAGS = 1
+
+    def __init__(self):
+        self._thread = threading.Thread(target=self.run)
+        self._close = threading.Event()
+        self._sock = socket.socket(socket.AF_UNIX)
+        self._ssl_ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
+        self._ssl_ctx.load_cert_chain(os.path.join(tls_dir, 'server-cert.pem'),
+                                      os.path.join(tls_dir, 'server-key.pem'))
+
+    def __enter__(self):
+        if os.path.exists(nbd_sock):
+            os.remove(nbd_sock)
+        self._sock.bind(nbd_sock)
+        self._sock.listen(1)
+        self._thread.start()
+        return self
+
+    def __exit__(self, exc_type, exc, tb):
+        self._close.set()
+        self._thread.join()
+        os.remove(nbd_sock)
+
+    @staticmethod
+    def send_reply(conn, opt, resp, data=b''):
+        conn.sendall(struct.pack(
+            '>QIII', MockTLSNBDServer.NBD_REP_MAGIC,
+            opt, resp, len(data)) + data)
+
+    def run(self):
+        conn, _ = self._sock.accept()
+        conn.sendall(struct.pack(
+            '>QQH', self.NBD_INIT_MAGIC, self.NBD_OPTS_MAGIC,
+            self.NBD_FLAG_FIXED_NEWSTYLE | self.NBD_FLAG_NO_ZEROES))
+        recv_exact(conn, 4)
+        while True:
+            _, opt, length = struct.unpack('>QII', recv_exact(conn, 16))
+            recv_exact(conn, length)
+
+            if opt == self.NBD_OPT_STARTTLS:
+                self.send_reply(conn, opt, self.NBD_REP_ACK)
+                conn = self._ssl_ctx.wrap_socket(conn, server_side=True)
+            elif opt == self.NBD_OPT_GO:
+                data = struct.pack(
+                    '>HQH', self.NBD_INFO_EXPORT,
+                    volume_size, self.NBD_FLAG_HAS_FLAGS)
+                self.send_reply(conn, opt, self.NBD_REP_INFO, data)
+                self.send_reply(conn, opt, self.NBD_REP_ACK)
+                break
+            else:
+                self.send_reply(conn, opt, self.NBD_REP_ERR_UNSUP)
+
+        conn.setblocking(False)  # don't wait for the peer's close_notify
+        self._close.wait()
+        try:
+            conn.unwrap()
+        except ssl.SSLWantReadError:
+            # a parked channel does not reply
+            pass
+        conn.close()
+        self._sock.close()
+
+
+def wait_for_parked_connection(virtm, node_name):
+    with iotests.Timeout(30, "connect-thread did not reach 'parked' state"):
+        while True:
+            client = virtm.qmp('x-debug-query-nbd-client', node_name=node_name)
+            if client['return'].get('connector', {}).get('state') == 'parked':
+                return
+            time.sleep(0.1)
+
+
+with iotests.VM() as vm:
+    vm.add_object(f"tls-creds-x509,id=tls0,endpoint=client,dir={tls_dir}")
+    vm.launch()
+
+    with iotests.qemu_nbd_popen('-k', nbd_sock,
+                                '-f', iotests.imgfmt,
+                                '--object', tls_object,
+                                '--tls-creds', 'tls0',
+                                disk):
+        vm.cmd('blockdev-add', {
+            'driver': 'nbd',
+            'node-name': 'nbd0',
+            'server': {'type': 'unix', 'path': nbd_sock},
+            'tls-creds': 'tls0',
+            'tls-hostname': 'localhost',
+        })
+        iotests.log('=== NBD Device connected ===')
+        iotests.log(
+            vm.qmp('x-qemu-io', device='nbd0', command='write -P 0x5a 0 64k'))
+
+    iotests.log('=== NBD server down. Detect the break and start the connect '
+                'thread ===')
+    # client was in CONNECTED state a new operation updates to CONNECTING
+    iotests.log(
+        vm.qmp('x-qemu-io', device='nbd0', command='write -P 0x5a 0 64k'))
+
+    with MockTLSNBDServer():
+        iotests.log('=== Mock NBD server up ===')
+        # in CONNECTING, the operation starts the connect thread
+        iotests.log(
+            vm.qmp('x-qemu-io', device='nbd0', command='write -P 0x5a 0 64k'))
+        # wait for the connect thread to get a new channel and stop
+        wait_for_parked_connection(vm, 'nbd0')
+
+    iotests.log('=== Mock NBD server down. `close_notify` sent ===')
+
+    # reconnect qemu nbd
+    with iotests.qemu_nbd_popen('-k', nbd_sock,
+                                '-f', iotests.imgfmt,
+                                '--object', tls_object,
+                                '--tls-creds', 'tls0',
+                                disk):
+        iotests.log('=== NBD server up ===')
+        # operation will determine that the channel got closed and restart the
+        # connect thread
+        iotests.log(
+            vm.qmp('x-qemu-io', device='nbd0', command='write -P 0x5a 0 64k'))
+        wait_for_parked_connection(vm, 'nbd0')
+        # next operation succeeds
+        iotests.log(
+            vm.qmp('x-qemu-io', device='nbd0', command='write -P 0x5a 0 64k'))
diff --git a/tests/qemu-iotests/tests/nbd-stale-tls-connection.out b/tests/qemu-iotests/tests/nbd-stale-tls-connection.out
new file mode 100644
index 0000000000..a900453519
--- /dev/null
+++ b/tests/qemu-iotests/tests/nbd-stale-tls-connection.out
@@ -0,0 +1,14 @@
+Start NBD server
+=== NBD Device connected ===
+{"return": {}}
+Kill NBD server
+=== NBD server down. Detect the break and start the connect thread ===
+{"error": {"class": "GenericError", "desc": "write failed: Input/output error"}}
+=== Mock NBD server up ===
+{"error": {"class": "GenericError", "desc": "write failed: Input/output error"}}
+=== Mock NBD server down. `close_notify` sent ===
+Start NBD server
+=== NBD server up ===
+{"error": {"class": "GenericError", "desc": "write failed: Input/output error"}}
+{"return": {}}
+Kill NBD server
-- 
2.43.0


