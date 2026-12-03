Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9417606A33A
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=BjXjerxZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ5ob-0008Fy-8C; Thu, 03 Dec 2026 07:21:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xZ5oY-0008Ap-Id
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 07:21:30 -0500
Received: from 2.mo15.mail-out.ovh.net ([5.135.90.179])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xZ5oU-00066u-VQ
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 07:21:30 -0500
Received: from DAGFR11EX3.OVH.local (unknown [10.110.54.78])
 by mo15.mail-out.ovh.net (Postfix) with ESMTPS id 4jgDHt71bMz3xgC;
 Thu,  3 Dec 2026 12:21:14 +0000 (UTC)
Received: from ovhcloud.com (109.190.254.5) by DAGFR11EX3.OVH.local
 (172.16.2.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 13:21:14 +0100
From: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
To: <qemu-devel@nongnu.org>
CC: <qemu-block@nongnu.org>, Eric Blake <eblake@redhat.com>, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, Kevin Wolf
 <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>, Markus Armbruster
 <armbru@redhat.com>, Guillaume Vincke <guillaume.vincke@ovhcloud.com>
Subject: [PATCH v4 2/2] iotests: Add coverage for x-debug-query-nbd-client QMP
 command
Date: Thu, 3 Dec 2026 13:20:55 +0100
Message-ID: <20261203122055.134148-3-guillaume.vincke@ovhcloud.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203122055.134148-1-guillaume.vincke@ovhcloud.com>
References: <20261203122055.134148-1-guillaume.vincke@ovhcloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CAS2.OVH.local (172.16.1.2) To DAGFR11EX3.OVH.local
 (172.16.2.113)
X-OVH-CORPLIMIT-SKIP: true
x-ovh-tracer-id: 6826049662360830392
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEq69cDspz7zuhH0FURZWXz6atqakHey8PophP8M2DiIlvZ4H+96a5ELjwWZUdwBNiQAgv50Rb+1KnwqqQ6dZ3/JsGrQj/F+t0QzcNdfzRm/gmVmdJ10bFSthYwPK/q0HAe+qy7+VlaJynKsTYtDl/jZ16ZYfRItYPkYoRLK3OmXA8KilnRB7jHCx9wLhZUWbVDEi3ZisBJXi1uRRWPLE3x1uZpxNXmLfbvCFuHmmWZ/0R7b66SxiyrQLwV3Kpq8/TkDLr7heyJiNLTsJdZICd92s9PVh0ADl4q4cDi61Nxia051oWO60Q7AxeZew84lDp2BSFIBmMyMZFXS1ZcW927RM9V3Ib/9WMDlq+Vo06fkP/emXxWLRPVv9v3NQXkdOSEWjD/lz9Dyzrm3En2HuzCkN6nJ83UKwFytaoR3BAHAiuDRJlE2+stpSc8CVvMJMMEBZCWxxYEMLKZPMzyUf2IcG52qi3HN9erWWOHyvUlF4W6Fwi38HXQiDMh42Qa/YYk3vE+dpUWYPUZogbFIsT7y3S8FgxhJC64gF3jPMAb7QqoXHgwOVHIBsLhtwmFe/DDTVAyr+DJeJjlZkB73QzM/6F/PUlBS8DJ3bJTF/wv3jMEmKuSPbETUgM1GMBjOCMIXTQl6oNcbIu9kwVCWBhtM+lsQmqx60Ndy8VCluvt0Q
DKIM-Signature: a=rsa-sha256; bh=a/z/7O19/IIs9+RHeZbLb8m+iLFrM4hJ8R9zGCuRHmA=; 
 c=relaxed/relaxed; d=ovhcloud.com; h=From; s=mailout;
 t=1796300475; v=1; 
 b=BjXjerxZVb71og+MQieoE4cMVyEnqLBHsRB6fsliXuYWch/ISP2hqIRhn8eAfRzvux3stXxk
 ptO75/o6+Oe1n20impZAr814xlazZa7bMJL0QOJY6c0I0Tdrm56oydpynWpZRukSR30L++/ZXnz
 L8Eu4zDiKbjs3OxbX4iAfAwI=
Received-SPF: pass client-ip=5.135.90.179;
 envelope-from=guillaume.vincke@ovhcloud.com; helo=2.mo15.mail-out.ovh.net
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
Reviewed-by: Eric Blake <eblake@redhat.com>
Tested-by: Eric Blake <eblake@redhat.com>
---
 tests/qemu-iotests/tests/nbd-client-query     | 78 +++++++++++++++++++
 tests/qemu-iotests/tests/nbd-client-query.out | 15 ++++
 2 files changed, 93 insertions(+)
 create mode 100755 tests/qemu-iotests/tests/nbd-client-query
 create mode 100644 tests/qemu-iotests/tests/nbd-client-query.out

diff --git a/tests/qemu-iotests/tests/nbd-client-query b/tests/qemu-iotests/tests/nbd-client-query
new file mode 100755
index 0000000000..1cc2be7404
--- /dev/null
+++ b/tests/qemu-iotests/tests/nbd-client-query
@@ -0,0 +1,78 @@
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
+
+        # yanking the NBD node moves the client to the quit state
+        nbd_block_node = {'type': 'block-node', 'node-name': node_name}
+        iotests.log(vm.qmp('yank', instances=[nbd_block_node]))
+        iotests.log(vm.qmp('x-debug-query-nbd-client', node_name=node_name))
diff --git a/tests/qemu-iotests/tests/nbd-client-query.out b/tests/qemu-iotests/tests/nbd-client-query.out
new file mode 100644
index 0000000000..100b66df64
--- /dev/null
+++ b/tests/qemu-iotests/tests/nbd-client-query.out
@@ -0,0 +1,15 @@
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
+{"return": {}}
+{"return": {"connector": {"state": "idle"}, "state": "quit"}}
+Kill NBD server
-- 
2.43.0


