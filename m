Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99483606A325
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=sxUkc9C1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXzKq-0001S9-SH; Mon, 30 Nov 2026 06:14:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xXzKl-0001Oy-4e
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:14:11 -0500
Received: from 1.mo508.mail-out.ovh.net ([5.135.90.176])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xXzKj-0001Vf-4V
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:14:10 -0500
Received: from DAGFR11EX3.OVH.local (unknown [10.110.0.169])
 by mo508.mail-out.ovh.net (Postfix) with ESMTPS id 4jdLxX6k5cz7tGm;
 Mon, 30 Nov 2026 11:13:52 +0000 (UTC)
Received: from ovhcloud.com (109.190.254.61) by DAGFR11EX3.OVH.local
 (172.16.2.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 12:13:48 +0100
From: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
To: <qemu-devel@nongnu.org>
CC: <qemu-block@nongnu.org>, Eric Blake <eblake@redhat.com>, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, Kevin Wolf
 <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>, Markus Armbruster
 <armbru@redhat.com>, Guillaume Vincke <guillaume.vincke@ovhcloud.com>
Subject: [PATCH v3 2/2] iotests: Add coverage for x-debug-query-nbd-client QMP
 command
Date: Mon, 30 Nov 2026 12:13:27 +0100
Message-ID: <20261130111327.178850-3-guillaume.vincke@ovhcloud.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130111327.178850-1-guillaume.vincke@ovhcloud.com>
References: <20261130111327.178850-1-guillaume.vincke@ovhcloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CAS4.OVH.local (172.16.1.4) To DAGFR11EX3.OVH.local
 (172.16.2.113)
X-OVH-CORPLIMIT-SKIP: true
x-ovh-tracer-id: 6516990136056234424
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEto2/n9/fqQi/a47Aq9KAo+1M1PMHHly+Z7VPNYtddY/FdjEzCWzpm4BQwgkIj4rh72LKoRZxh1sfSBrx/r7a5ys03z0+8a4EnoOGwBUcgqohh3abCaUfsAOn7e70+6OzzDDnPWwZLq9rYeCVEBcJPN+k88WoVenefQ5iNbivzMKZuBDqWrJv2xTiIMeUu4zD0vAL1g09DUR96c9sRMrrag5WK4Xg0C7zeKL6pKWrf7Zq49X1IDEkz6mRWtNBwaJ09LiQRJmnSpQseklK+6vximmTnJEhFLKYCm5ShE/cQOXeMoI7Hf9pKX87vYisedO/IFIbmqpUp9aziHNfbsjD+pVSpi0GylEO4lJ04ijRxR+UcZiYb8dGh5zypwkgpZsKxxlF1Dn1lFjQa+ZfdTvjzG9IBXBuRyIBZjjH9SX6/Em3BC4nG4YEC1owg2oGu3GKH/0q6BvxK9e8+3Iov0vOc3wS20djoRcGtUZF3IajZBbgd4CZnBL5Fxb+XmRo+xEbVvgmVt5XHLPdpz6TjOxU1G2Y2c0xHnJEvzx5GZKq5EVY3+ZBAW90AdiKi/Ydbf6vWUUFXuktxsO0JwMgU8mmN1wzvWTiNLvFlHGYpasa1CafNhd1D9ZE6QmbahnJFPw5IfVp1PCCY9wT5jt9LUqSh1CsUoYl9dnX8rZ3Z4wV+/g
DKIM-Signature: a=rsa-sha256; bh=Og1oRrreHIMepEq/06sCuClqKQRAWacCwmJc8yk4G9I=; 
 c=relaxed/relaxed; d=ovhcloud.com; h=From; s=mailout;
 t=1796037233; v=1; 
 b=sxUkc9C14ELlnV4dBeCjK60nBYti5lIsflfqe6anH6pDUdJ7I2i8QfXqaztH0EjheMCrrUYz
 h5NuD4VlKtS2K8j6KAaVIi6BbgR1NXEKvDRZtzaP0uyVjxUAGaAprwL/ZCpulOHKvq10BPBG9Ty
 gicnUbHQX0g3eCpaa6GZemwc=
Received-SPF: pass client-ip=5.135.90.176;
 envelope-from=guillaume.vincke@ovhcloud.com; helo=1.mo508.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

Check that running it on a nonexistent or non-nbd node fails. Also
check each state reached when the server restarts.

Running x-qemu-io on a bare node would drain its temporary
BlockBackend, which blocks until the request completes and hides
connecting-wait. We force the I/O to go through a device to avoid this
issue.

Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
---
 tests/qemu-iotests/tests/nbd-client-query     | 73 +++++++++++++++++++
 tests/qemu-iotests/tests/nbd-client-query.out | 13 ++++
 2 files changed, 86 insertions(+)
 create mode 100755 tests/qemu-iotests/tests/nbd-client-query
 create mode 100644 tests/qemu-iotests/tests/nbd-client-query.out

diff --git a/tests/qemu-iotests/tests/nbd-client-query b/tests/qemu-iotests/tests/nbd-client-query
new file mode 100755
index 0000000000..bdd4d95d72
--- /dev/null
+++ b/tests/qemu-iotests/tests/nbd-client-query
@@ -0,0 +1,73 @@
+#!/usr/bin/env python3
+# group: rw auto quick
+#
+# Test the x-debug-query-nbd-client QMP command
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
+node_name = 'nbd0'
+
+
+def wait_for_state(virtm, state, connector_state):
+    with iotests.Timeout(30, f"did not reach {state}/{connector_state}"):
+        while True:
+            resp = virtm.qmp('x-debug-query-nbd-client', node_name=node_name)
+            resp_st = resp['return']['state']
+            resp_conn_st = resp['return']['connector']['state']
+            if resp_st == state and resp_conn_st == connector_state:
+                break
+            time.sleep(0.1)
+        iotests.log(resp)
+
+
+with iotests.VM() as vm:
+    vm.add_device('virtio-scsi,id=scsi0')
+    vm.launch()
+
+    # error when the node does not exist
+    iotests.log(vm.qmp('x-debug-query-nbd-client', node_name=node_name))
+
+    # error when the node is not an nbd client
+    vm.cmd('blockdev-add', driver='null-co', node_name='null0')
+    iotests.log(vm.qmp('x-debug-query-nbd-client', node_name='null0'))
+
+    # start the server
+    with iotests.qemu_nbd_popen('-k', nbd_sock, '-f', iotests.imgfmt, disk):
+        # add a nbd node
+        vm.cmd('blockdev-add', {
+            'driver': 'nbd',
+            'node-name': 'nbd0',
+            'server': {'type': 'unix', 'path': nbd_sock},
+            'reconnect-delay': 2,
+        })
+        vm.cmd('device_add', driver='scsi-hd', drive='nbd0', id='dev0')
+        # the client is connected
+        iotests.log(vm.qmp('x-debug-query-nbd-client', node_name=node_name))
+
+    # server is down. An IO moves it to the connecting-wait state
+    iotests.log(
+        vm.qmp('x-qemu-io', qdev='dev0', command='aio_write -P 0x5a 0 64k'))
+    wait_for_state(vm, 'connecting-wait', 'running')
+
+    # when reconnect delay is reached, we get to connecting-nowait
+    wait_for_state(vm, 'connecting-nowait', 'running')
+
+    # restart the server
+    with iotests.qemu_nbd_popen('-k', nbd_sock, '-f', iotests.imgfmt, disk):
+        # the connector gets to the parked state
+        wait_for_state(vm, 'connecting-nowait', 'parked')
+
+        # new request is successful and the client is back in connected
+        iotests.log(
+            vm.qmp('x-qemu-io', qdev='dev0', command='write -P 0x5a 0 64k'))
+        iotests.log(vm.qmp('x-debug-query-nbd-client', node_name=node_name))
diff --git a/tests/qemu-iotests/tests/nbd-client-query.out b/tests/qemu-iotests/tests/nbd-client-query.out
new file mode 100644
index 0000000000..188078676e
--- /dev/null
+++ b/tests/qemu-iotests/tests/nbd-client-query.out
@@ -0,0 +1,13 @@
+{"error": {"class": "GenericError", "desc": "Node 'nbd0' not found"}}
+{"error": {"class": "GenericError", "desc": "Node 'null0' is not an NBD client"}}
+Start NBD server
+{"return": {"connector": {"state": "idle"}, "state": "connected"}}
+Kill NBD server
+{"return": {}}
+{"return": {"connector": {"state": "running"}, "state": "connecting-wait"}}
+{"return": {"connector": {"state": "running"}, "state": "connecting-nowait"}}
+Start NBD server
+{"return": {"connector": {"state": "parked"}, "state": "connecting-nowait"}}
+{"return": {}}
+{"return": {"connector": {"state": "idle"}, "state": "connected"}}
+Kill NBD server
-- 
2.43.0


