Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7757606BA7B
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 19:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EwxMbj7t
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfifN-0004km-Lr; Mon, 21 Dec 2026 14:03:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xfiet-0004cD-VE
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 14:02:58 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xfiem-0004AC-JT
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 14:02:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797879760;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=SAQ8YcLknOiTW0+qq3gfaYNyKbi660tzGTyRMNm/Lgo=;
 b=EwxMbj7tQvHWQ6b8hsFDinf5qyriUT0pOAlg6IWo2wEI/lFj6iQwtgqpP/noiVanvpnD8p
 V728NT20WzzSG2qIDah8yon1F8r1MCCr93XYTBVyQBrAZb6A2KMK3VQlNcXFfl0xpze6DL
 krwTMdIKZbCfT+ZgE7GhHPezOvoPdJ0=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-519-agMShKWsNNipX6UdEVWBnA-1; Mon,
 21 Dec 2026 19:02:32 +0000
X-MC-Unique: agMShKWsNNipX6UdEVWBnA-1
X-Mimecast-MFC-AGG-ID: agMShKWsNNipX6UdEVWBnA_1797879751
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id D325D1800359; Mon, 21 Dec 2026 19:02:30 +0000 (UTC)
Received: from eblake.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 3676C436; Mon, 21 Dec 2026 19:02:29 +0000 (UTC)
From: Eric Blake <eblake@redhat.com>
To: qemu-devel@nongnu.org
Cc: Guillaume Vincke <guillaume.vincke@ovhcloud.com>,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 qemu-block@nongnu.org (open list:Network Block Dev...)
Subject: [PULL 2/5] iotests: Add coverage for x-debug-query-nbd-client QMP
 command
Date: Mon, 21 Dec 2026 13:01:56 -0600
Message-ID: <20261221190223.3230085-9-eblake@redhat.com>
In-Reply-To: <20261221190223.3230085-7-eblake@redhat.com>
References: <20261221190223.3230085-7-eblake@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eblake@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Guillaume Vincke <guillaume.vincke@ovhcloud.com>

Check that running it on a nonexistent or non-nbd node fails. Also
check each state reached when the server restarts.

Running x-qemu-io on a bare node would drain its temporary
BlockBackend, which blocks until the request completes and hides
connecting-wait. We force the I/O to go through a device to avoid this
issue.

Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
Reviewed-by: Eric Blake <eblake@redhat.com>
Tested-by: Eric Blake <eblake@redhat.com>
Message-ID: <20261203122055.134148-3-guillaume.vincke@ovhcloud.com>
Signed-off-by: Eric Blake <eblake@redhat.com>
---
 tests/qemu-iotests/tests/nbd-client-query     | 78 +++++++++++++++++++
 tests/qemu-iotests/tests/nbd-client-query.out | 15 ++++
 2 files changed, 93 insertions(+)
 create mode 100755 tests/qemu-iotests/tests/nbd-client-query
 create mode 100644 tests/qemu-iotests/tests/nbd-client-query.out

diff --git a/tests/qemu-iotests/tests/nbd-client-query b/tests/qemu-iotests/tests/nbd-client-query
new file mode 100755
index 00000000000..1cc2be7404c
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
index 00000000000..100b66df64a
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
2.56.1


