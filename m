Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D646606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=OCLRJfEA;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=YB2moi+X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=wxkxTbCbkMv9Sdi8wLdaA356hweSyjN4zEB63u2iKRE=; b=OCLRJfEAovslzI693Vju
	KqLpd/fCEn783MW4ODBtvivR/SuISHJm92NuWgrRoCs6m25WKvbyQX2SACoxuSVZps8Tf2VYcexeS
	qwCf/4q1pSsBXN/8AUR1amTzZt56Zsx+sDa2UX87o9zqp/KRUJvx/l+k9VBcxC0UPNuGJtazgF0Tv
	ZEfZ0VmdcnsQb01vE2Gmp3oJC3aOfotHM9fBocFmOgW5WanjJDhbfglZF8Hcs4Ov82q4b7B3h20O2
	MfXtcC+FuPeTp5KVxqeTdqTL8k9KTInfWu324t642gjOWGxkM8VroSfr/frbu/3EztaVoGyg7bjLU
	z3uTjd8ZCwXPkA==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQwo-00050V-49; Fri, 04 Dec 2026 05:55:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261204104505b64c0547bc00020710-ItBdNU@rts-flowmailer.siemens.com>)
 id 1xZQwm-0004zh-As
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:24 -0500
Received: from mta-65-225.siemens.flowmailer.net ([185.136.65.225])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261204104505b64c0547bc00020710-ItBdNU@rts-flowmailer.siemens.com>)
 id 1xZQwh-0005Lp-GX
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:24 -0500
Received: by mta-65-225.siemens.flowmailer.net with ESMTPSA id
 20261204104505b64c0547bc00020710 for <qemu-devel@nongnu.org>;
 Fri, 04 Dec 2026 11:45:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=wxkxTbCbkMv9Sdi8wLdaA356hweSyjN4zEB63u2iKRE=;
 b=YB2moi+XGkdtxhjwdeObVKfPxE+/QDQ55WcoYhVRc7f0LodgBGUBo7PL6hUrkFn4v5O9ap
 Z/i6qclH1uF/BJcuWuRXphNQd7+Ir4kOaMK7SvMPF4dd6KVm2xpcZndO98Z74+D0uI0dxNOO
 MnJse8qzU4pLh518pJHQhLh+YESEqrPwjoKl51PjFpchPa9yltSo0CjLOYuEy3dqy7himg9E
 izgk2wKPlZa/2kWJ+1Mhd9eYvpjtFuEFG9DVq9nxdliDozk3wQnZuQO6Pb3kiujK6fbpSE0t
 XwZj+yj8MSg7WV4PtkFZ6tn3r1RwCLFz36FcvAEnWsassN8nHEnGYzFQ==;
Date: Fri, 04 Dec 2026 11:45:08 +0100
Subject: [PATCH 16/16] tests/functional: test the netdev-user-hostfwd QMP
 commands
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-adrianf-netdev-user-hostfwd-v1-16-4b4c3b50290f@siemens.com>
References: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
In-Reply-To: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
To: qemu-devel@nongnu.org
Cc: Samuel Thibault <samuel.thibault@ens-lyon.org>, 
 Jason Wang <jasowangio@gmail.com>, Eric Blake <eblake@redhat.com>, 
 Markus Armbruster <armbru@redhat.com>, 
 "Dr. David Alan Gilbert" <dave@treblig.org>, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 Adrian Freihofer <adrian.freihofer@siemens.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
Received-SPF: pass client-ip=185.136.65.225;
 envelope-from=fm-1329275-20261204104505b64c0547bc00020710-ItBdNU@rts-flowmailer.siemens.com;
 helo=mta-65-225.siemens.flowmailer.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Reply-to:  Adrian Freihofer <adrian.freihofer@siemens.com>
From:  Adrian Freihofer via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check that query-netdev-user-hostfwd reports the host forwarding rules
from the command line with the effective host port, that rules can be
added and removed with netdev-user-hostfwd-add and
netdev-user-hostfwd-remove, and that invalid rules and netdev ids are
rejected.

Also cover reading back a kernel-assigned port while other rules
exist, UDP rules added at run time, querying all user netdevs, Unix
socket rules (duplicate paths, leftover and stale sockets, regular
files), and HMP hostfwd_add/hostfwd_remove including an empty host
port.

Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 MAINTAINERS                                        |   1 +
 tests/functional/generic/meson.build               |   1 +
 .../functional/generic/test_netdev_user_hostfwd.py | 521 +++++++++++++++++++++
 3 files changed, 523 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ad9dfc4389..74439b7f6f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3866,6 +3866,7 @@ M: Samuel Thibault <samuel.thibault@ens-lyon.org>
 S: Maintained
 F: net/slirp.c
 F: include/net/slirp.h
+F: tests/functional/generic/test_netdev_user_hostfwd.py
 T: git https://people.debian.org/~sthibault/qemu.git slirp
 
 Stats
diff --git a/tests/functional/generic/meson.build b/tests/functional/generic/meson.build
index c94105c62e..ebd92db51b 100644
--- a/tests/functional/generic/meson.build
+++ b/tests/functional/generic/meson.build
@@ -5,6 +5,7 @@ tests_generic_system = [
   'info_usernet',
   'linters',
   'monitor_hotplug',
+  'netdev_user_hostfwd',
   'version',
   'vnc',
 ]
diff --git a/tests/functional/generic/test_netdev_user_hostfwd.py b/tests/functional/generic/test_netdev_user_hostfwd.py
new file mode 100755
index 0000000000..12321329ea
--- /dev/null
+++ b/tests/functional/generic/test_netdev_user_hostfwd.py
@@ -0,0 +1,521 @@
+#!/usr/bin/env python3
+#
+# Test the user mode network host forwarding QMP commands
+#
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+import json
+import os
+import socket
+
+from qemu.machine.machine import VMLaunchFailure
+from qemu.qmp import QMPError
+
+from qemu_test import QemuSystemTest
+from qemu_test.config import BUILD_DIR
+from qemu_test.ports import Ports
+
+
+class NetdevUserHostFwd(QemuSystemTest):
+
+    def setUp(self):
+        super().setUp()
+        self.require_netdev('user')
+        self.set_machine('none')
+
+    def query(self, netdev_id='vnet'):
+        res = self.vm.cmd('query-netdev-user-hostfwd', id=netdev_id)
+        self.assertEqual(len(res), 1)
+        self.assertEqual(res[0]['id'], netdev_id)
+        return res[0]['hostfwd']
+
+    def query_assigned(self):
+        with (BUILD_DIR / 'meson-info/intro-dependencies.json').open() as deps:
+            version = next(dep['version'] for dep in json.load(deps)
+                           if dep['name'] == 'slirp')
+        try:
+            return self.query()
+        except QMPError as err:
+            if tuple(map(int, version.split('.')[:2])) >= (4, 9):
+                raise
+            self.assertIn('Could not determine the assigned host port',
+                          str(err))
+            return None
+
+    def hmp(self, command_line):
+        return self.vm.cmd('human-monitor-command', command_line=command_line)
+
+    def add(self, host, guest_port=22, netdev_id='vnet'):
+        self.vm.cmd('netdev-user-hostfwd-add', id=netdev_id,
+                    hostfwd={'host': host, 'guest-port': guest_port})
+
+    def remove(self, host, netdev_id='vnet'):
+        self.vm.cmd('netdev-user-hostfwd-remove', id=netdev_id, host=host)
+
+    def add_unix(self, path, guest_port=22, netdev_id='vnet'):
+        try:
+            self.add({'protocol': 'unix', 'path': path}, guest_port,
+                     netdev_id)
+        except QMPError as e:
+            if 'not supported' in str(e):
+                self.skipTest('no Unix socket host forwarding support')
+            raise
+
+    def assert_listening_unix(self, path):
+        with socket.socket(socket.AF_UNIX, socket.SOCK_STREAM) as s:
+            s.settimeout(10)
+            s.connect(path)
+
+    def test_cmdline(self):
+        self.vm.add_args('-netdev',
+                         'user,id=vnet,hostfwd=tcp:127.0.0.1:0-:22,'
+                         'hostfwd=udp::0-10.0.2.15:53')
+        self.vm.launch()
+
+        assigned = self.query_assigned()
+        if assigned is None:
+            return
+        rules = {r['host']['protocol']: r for r in assigned}
+        self.assertEqual(set(rules), {'tcp', 'udp'})
+
+        tcp = rules['tcp']
+        self.assertEqual(tcp['host']['addr'], '127.0.0.1')
+        self.assertGreater(tcp['host']['port'], 0)
+        self.assertNotIn('guest-addr', tcp)
+        self.assertEqual(tcp['guest-port'], 22)
+
+        udp = rules['udp']
+        self.assertEqual(udp['host']['addr'], '0.0.0.0')
+        self.assertGreater(udp['host']['port'], 0)
+        self.assertEqual(udp['guest-addr'], '10.0.2.15')
+        self.assertEqual(udp['guest-port'], 53)
+
+        # The reported port is the one QEMU is listening on
+        with socket.create_connection(('127.0.0.1', tcp['host']['port']),
+                                      timeout=10):
+            pass
+
+    def test_add_remove(self):
+        self.vm.add_args('-netdev', 'user,id=vnet')
+        self.vm.launch()
+        self.assertEqual(self.query(), [])
+
+        with Ports() as ports:
+            port = ports.find_free_port()
+            host = {'protocol': 'tcp', 'addr': '127.0.0.1', 'port': port}
+            self.vm.cmd('netdev-user-hostfwd-add', id='vnet',
+                        hostfwd={'host': host, 'guest-port': 22})
+        rules = self.query()
+        self.assertEqual(len(rules), 1)
+        self.assertEqual(rules[0]['host'], host)
+        self.assertEqual(rules[0]['guest-port'], 22)
+
+        # The host port is taken now
+        with self.assertRaises(QMPError):
+            self.vm.cmd('netdev-user-hostfwd-add', id='vnet',
+                        hostfwd={'host': host, 'guest-port': 23})
+        self.assertEqual(len(self.query()), 1)
+
+        self.vm.cmd('netdev-user-hostfwd-remove', id='vnet', host=host)
+        self.assertEqual(self.query(), [])
+        with self.assertRaises(QMPError):
+            self.vm.cmd('netdev-user-hostfwd-remove', id='vnet', host=host)
+
+        # The port is free again
+        self.vm.cmd('netdev-user-hostfwd-add', id='vnet',
+                    hostfwd={'host': host, 'guest-port': 23})
+        self.assertEqual(self.query()[0]['host']['port'], port)
+
+    def test_read_back_with_existing_rules(self):
+        self.vm.add_args('-netdev', 'user,id=vnet,hostfwd=tcp:127.0.0.1:0-:22')
+        self.vm.launch()
+        assigned = self.query_assigned()
+        if assigned is None:
+            self.skipTest('multi-rule read-back needs listener registration')
+        first = assigned[0]['host']['port']
+
+        self.vm.cmd('netdev-user-hostfwd-add', id='vnet',
+                    hostfwd={'host': {'protocol': 'tcp', 'addr': '127.0.0.1',
+                                      'port': 0},
+                             'guest-port': 80})
+        rules = {r['guest-port']: r['host'] for r in self.query()}
+        self.assertEqual(set(rules), {22, 80})
+        self.assertEqual(rules[22]['port'], first)
+        self.assertGreater(rules[80]['port'], 0)
+        self.assertNotEqual(rules[80]['port'], first)
+        for host in rules.values():
+            with socket.create_connection(('127.0.0.1', host['port']),
+                                          timeout=10):
+                pass
+
+    def test_udp_add_remove(self):
+        self.vm.add_args('-netdev', 'user,id=vnet')
+        self.vm.launch()
+
+        self.vm.cmd('netdev-user-hostfwd-add', id='vnet',
+                    hostfwd={'host': {'protocol': 'udp', 'port': 0},
+                             'guest-port': 53})
+        rules = self.query_assigned()
+        if rules is None:
+            return
+        self.assertEqual(len(rules), 1)
+        host = rules[0]['host']
+        self.assertEqual(host['protocol'], 'udp')
+        self.assertEqual(host['addr'], '0.0.0.0')
+        self.assertGreater(host['port'], 0)
+
+        self.vm.cmd('netdev-user-hostfwd-remove', id='vnet', host=host)
+        self.assertEqual(self.query(), [])
+
+    def test_query_all(self):
+        with Ports() as ports:
+            port = ports.find_free_port()
+            self.vm.add_args('-netdev',
+                             f'user,id=vnet,hostfwd=tcp:127.0.0.1:{port}-:22',
+                             '-netdev', 'user,id=vnet2')
+            self.vm.launch()
+
+        res = {n['id']: n['hostfwd'] for n in
+               self.vm.cmd('query-netdev-user-hostfwd')}
+        self.assertEqual(set(res), {'vnet', 'vnet2'})
+        self.assertEqual(len(res['vnet']), 1)
+        self.assertEqual(res['vnet2'], [])
+
+    def test_unix(self):
+        self.vm.add_args('-netdev', 'user,id=vnet')
+        self.vm.launch()
+        path = os.path.join(self.socket_dir().name, 'fwd.sock')
+
+        self.add_unix(path)
+        rules = self.query()
+        self.assertEqual(len(rules), 1)
+        self.assertEqual(rules[0]['host'], {'protocol': 'unix', 'path': path})
+        self.assertEqual(rules[0]['guest-port'], 22)
+        self.assert_listening_unix(path)
+
+        # A path used by another rule is rejected and left alone
+        with self.assertRaises(QMPError):
+            self.add_unix(path, guest_port=23)
+        self.assertEqual(len(self.query()), 1)
+        self.assert_listening_unix(path)
+
+        self.vm.cmd('netdev-user-hostfwd-remove', id='vnet',
+                    host={'protocol': 'unix', 'path': path})
+        self.assertEqual(self.query(), [])
+        with self.assertRaises(QMPError):
+            self.vm.cmd('netdev-user-hostfwd-remove', id='vnet',
+                        host={'protocol': 'unix', 'path': path})
+
+        # A leftover socket file can be reused
+        self.add_unix(path)
+        self.assert_listening_unix(path)
+
+    def test_unix_stale_socket(self):
+        self.vm.add_args('-netdev', 'user,id=vnet')
+        self.vm.launch()
+        path = os.path.join(self.socket_dir().name, 'stale.sock')
+        with socket.socket(socket.AF_UNIX, socket.SOCK_STREAM) as s:
+            s.bind(path)
+
+        self.add_unix(path)
+        self.assertEqual(len(self.query()), 1)
+        self.assert_listening_unix(path)
+
+    def test_unix_not_a_socket(self):
+        self.vm.add_args('-netdev', 'user,id=vnet')
+        self.vm.launch()
+        path = os.path.join(self.socket_dir().name, 'file')
+        with open(path, 'w', encoding='utf-8') as f:
+            f.write('keep')
+
+        with self.assertRaises(QMPError):
+            self.add_unix(path)
+        self.assertEqual(self.query(), [])
+        with open(path, encoding='utf-8') as f:
+            self.assertEqual(f.read(), 'keep')
+
+    def test_hmp(self):
+        self.vm.add_args('-netdev', 'user,id=vnet')
+        self.vm.launch()
+        self.skipTestIfNoHMP()
+
+        with Ports() as ports:
+            port = ports.find_free_port()
+            rule = f'tcp:127.0.0.1:{port}'
+            self.assertEqual(self.hmp(f'hostfwd_add vnet {rule}-:22'), '')
+        self.assertEqual(self.query()[0]['host']['port'], port)
+        self.assertEqual(self.hmp(f'hostfwd_remove vnet {rule}'),
+                         f'host forwarding rule for {rule} removed\r\n')
+        self.assertEqual(self.hmp(f'hostfwd_remove vnet {rule}'),
+                         f'host forwarding rule for {rule} not found\r\n')
+
+        self.assertIn('Bad host port', self.hmp('hostfwd_add vnet tcp::-:22'))
+        self.assertEqual(self.query(), [])
+
+    def test_hmp_unix(self):
+        self.vm.add_args('-netdev', 'user,id=vnet')
+        self.vm.launch()
+        self.skipTestIfNoHMP()
+        path = os.path.join(self.socket_dir().name, 'hmp.sock')
+        self.add_unix(path)
+
+        self.assertEqual(self.hmp(f'hostfwd_remove vnet unix:{path}'),
+                         f'host forwarding rule for unix:{path} removed\r\n')
+        self.assertEqual(self.query(), [])
+
+    def test_errors(self):
+        self.vm.add_args('-netdev', 'user,id=vnet',
+                         '-netdev', 'socket,id=sock,listen=127.0.0.1:0')
+        self.vm.launch()
+        hostfwd = {'host': {'protocol': 'tcp', 'port': 0}, 'guest-port': 22}
+
+        for netdev_id in ('nonexistent', 'sock'):
+            with self.assertRaises(QMPError):
+                self.vm.cmd('netdev-user-hostfwd-add', id=netdev_id,
+                            hostfwd=hostfwd)
+            with self.assertRaises(QMPError):
+                self.vm.cmd('query-netdev-user-hostfwd', id=netdev_id)
+
+        bad = [
+            {'host': {'protocol': 'tcp', 'addr': 'bogus', 'port': 0},
+             'guest-port': 22},
+            {'host': {'protocol': 'tcp', 'port': 0}, 'guest-addr': 'bogus',
+             'guest-port': 22},
+            {'host': {'protocol': 'tcp', 'port': 0}, 'guest-port': 0},
+            {'host': {'protocol': 'unix', 'path': 'relative'},
+             'guest-port': 22},
+        ]
+        for hostfwd in bad:
+            with self.assertRaises(QMPError):
+                self.vm.cmd('netdev-user-hostfwd-add', id='vnet',
+                            hostfwd=hostfwd)
+        self.assertEqual(self.query(), [])
+
+    def test_remove_stops_listening(self):
+        self.vm.add_args('-netdev', 'user,id=vnet')
+        self.vm.launch()
+        path = os.path.join(self.socket_dir().name, 'gone.sock')
+
+        with Ports() as ports:
+            port = ports.find_free_port()
+            host = {'protocol': 'tcp', 'addr': '127.0.0.1', 'port': port}
+            self.add(host)
+            with socket.create_connection(('127.0.0.1', port), timeout=10):
+                pass
+            self.remove(host)
+            with self.assertRaises(ConnectionRefusedError):
+                socket.create_connection(('127.0.0.1', port), timeout=10)
+
+        self.add_unix(path)
+        self.assert_listening_unix(path)
+        self.remove({'protocol': 'unix', 'path': path})
+        with self.assertRaises(OSError):
+            self.assert_listening_unix(path)
+
+    def test_tcp_and_udp_same_port(self):
+        self.vm.add_args('-netdev', 'user,id=vnet')
+        self.vm.launch()
+
+        with Ports() as ports:
+            port = ports.find_free_port()
+            tcp = {'protocol': 'tcp', 'addr': '127.0.0.1', 'port': port}
+            udp = {'protocol': 'udp', 'addr': '127.0.0.1', 'port': port}
+            self.add(tcp)
+            self.add(udp, guest_port=53)
+            self.assertEqual(sorted(r['host']['protocol']
+                                    for r in self.query()), ['tcp', 'udp'])
+
+            self.remove(udp)
+            self.assertEqual([r['host'] for r in self.query()], [tcp])
+            with socket.create_connection(('127.0.0.1', port), timeout=10):
+                pass
+
+    def test_remove_matching(self):
+        self.vm.add_args('-netdev', 'user,id=vnet')
+        self.vm.launch()
+
+        with Ports() as ports:
+            port = ports.find_free_port()
+
+            # Omitting addr means 0.0.0.0, not "any address"
+            self.add({'protocol': 'tcp', 'addr': '127.0.0.1', 'port': port})
+            with self.assertRaises(QMPError):
+                self.remove({'protocol': 'tcp', 'port': port})
+            self.assertEqual(len(self.query()), 1)
+            self.remove({'protocol': 'tcp', 'addr': '127.0.0.1',
+                         'port': port})
+            self.assertEqual(self.query(), [])
+
+            for addr in ({}, {'addr': '0.0.0.0'}):
+                self.add({'protocol': 'tcp', 'port': port})
+                self.assertEqual(self.query()[0]['host']['addr'], '0.0.0.0')
+                self.remove({'protocol': 'tcp', 'port': port, **addr})
+                self.assertEqual(self.query(), [])
+
+        # A rule with a kernel-assigned port is removed by the assigned port
+        self.add({'protocol': 'tcp', 'addr': '127.0.0.1', 'port': 0})
+        with self.assertRaises(QMPError):
+            self.remove({'protocol': 'tcp', 'addr': '127.0.0.1', 'port': 0})
+        rules = self.query_assigned()
+        if rules is None:
+            return
+        self.assertEqual(len(rules), 1)
+        self.remove(rules[0]['host'])
+        self.assertEqual(self.query(), [])
+
+    def test_conflict_across_netdevs(self):
+        self.vm.add_args('-netdev', 'user,id=vnet', '-netdev', 'user,id=vnet2')
+        self.vm.launch()
+        path = os.path.join(self.socket_dir().name, 'shared.sock')
+
+        with Ports() as ports:
+            host = {'protocol': 'tcp', 'addr': '127.0.0.1',
+                    'port': ports.find_free_port()}
+            self.add(host)
+            with self.assertRaises(QMPError):
+                self.add(host, netdev_id='vnet2')
+
+        self.add_unix(path)
+        with self.assertRaisesRegex(QMPError, 'already in use'):
+            self.add_unix(path, netdev_id='vnet2')
+        self.assertEqual(self.query('vnet2'), [])
+        self.assert_listening_unix(path)
+
+    def test_unix_same_socket_via_symlink(self):
+        self.vm.add_args('-netdev', 'user,id=vnet')
+        self.vm.launch()
+        real = os.path.join(self.socket_dir().name, 'real')
+        link = os.path.join(self.socket_dir().name, 'link')
+        os.mkdir(real)
+        os.symlink(real, link)
+
+        self.add_unix(os.path.join(real, 's.sock'))
+        with self.assertRaisesRegex(QMPError, 'already in use'):
+            self.add_unix(os.path.join(link, 's.sock'), guest_port=23)
+        self.assertEqual(len(self.query()), 1)
+        self.assert_listening_unix(os.path.join(real, 's.sock'))
+
+    def test_netdev_del(self):
+        self.vm.add_args('-netdev', 'user,id=vnet')
+        self.vm.launch()
+        path = os.path.join(self.socket_dir().name, 'del.sock')
+
+        with Ports() as ports:
+            port = ports.find_free_port()
+            self.add({'protocol': 'tcp', 'addr': '127.0.0.1', 'port': port})
+            self.add_unix(path, guest_port=23)
+
+            self.vm.cmd('netdev_del', id='vnet')
+            with self.assertRaises(QMPError):
+                self.query()
+            with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
+                s.bind(('127.0.0.1', port))
+
+        self.vm.cmd('netdev_add', type='user', id='vnet2')
+        self.add_unix(path, netdev_id='vnet2')
+        self.assert_listening_unix(path)
+
+    def test_many_assigned_ports(self):
+        self.vm.add_args('-netdev', 'user,id=vnet')
+        self.vm.launch()
+
+        for guest_port in range(1, 17):
+            self.add({'protocol': 'tcp', 'addr': '127.0.0.1', 'port': 0},
+                     guest_port=guest_port)
+        rules = self.query_assigned()
+        if rules is None:
+            return
+        ports = {r['guest-port']: r['host']['port'] for r in rules}
+        self.assertEqual(set(ports), set(range(1, 17)))
+        self.assertEqual(len(set(ports.values())), 16)
+        for port in ports.values():
+            self.assertGreater(port, 0)
+            with socket.create_connection(('127.0.0.1', port), timeout=10):
+                pass
+
+    def test_unix_path_too_long(self):
+        self.vm.add_args('-netdev', 'user,id=vnet')
+        self.vm.launch()
+        path = os.path.join(self.socket_dir().name, 'x' * 120)
+
+        with self.assertRaisesRegex(QMPError, 'too long'):
+            self.add_unix(path)
+        self.assertEqual(self.query(), [])
+
+    def test_bind_failures(self):
+        self.vm.add_args('-netdev', 'user,id=vnet')
+        self.vm.launch()
+
+        # 192.0.2.1 (TEST-NET-1) may still be bindable, e.g. if assigned
+        # locally or with net.ipv4.ip_nonlocal_bind=1
+        addr = '192.0.2.1'
+        with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
+            try:
+                s.bind((addr, 0))
+                bindable = True
+            except OSError:
+                bindable = False
+        host = {'protocol': 'tcp', 'addr': addr, 'port': 0}
+        if bindable:
+            self.add(host)
+            rules = self.query_assigned()
+            if rules is not None:
+                self.assertEqual(rules[0]['host']['addr'], addr)
+                self.remove(rules[0]['host'])
+        else:
+            with self.assertRaisesRegex(QMPError, 'Could not set up'):
+                self.add(host)
+        self.assertEqual(self.query(), [])
+
+        with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as s:
+            s.bind(('127.0.0.1', 0))
+            port = s.getsockname()[1]
+            with self.assertRaisesRegex(QMPError, 'Could not set up'):
+                self.add({'protocol': 'udp', 'addr': '127.0.0.1',
+                          'port': port}, guest_port=53)
+        self.assertEqual(self.query(), [])
+
+    def test_ipv6_rejected(self):
+        self.vm.add_args('-netdev', 'user,id=vnet')
+        self.vm.launch()
+
+        # Update once IPv6 host forwarding is supported
+        with self.assertRaisesRegex(QMPError, 'Bad host address'):
+            self.add({'protocol': 'tcp', 'addr': '::1', 'port': 0})
+        with self.assertRaisesRegex(QMPError, 'Bad guest address'):
+            self.vm.cmd('netdev-user-hostfwd-add', id='vnet',
+                        hostfwd={'host': {'protocol': 'tcp', 'port': 0},
+                                 'guest-addr': '::1', 'guest-port': 22})
+        self.assertEqual(self.query(), [])
+
+    def test_hmp_remove_invalid(self):
+        self.vm.add_args('-netdev', 'user,id=vnet')
+        self.vm.launch()
+        self.skipTestIfNoHMP()
+
+        for rule in ('sctp::22', 'tcp:bogus:22', 'tcp::bogus', 'tcp::65536',
+                     'unix:relative'):
+            self.assertEqual(self.hmp(f'hostfwd_remove vnet {rule}'),
+                             'invalid format\r\n', rule)
+
+    def test_cmdline_errors(self):
+        with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as busy:
+            busy.bind(('127.0.0.1', 0))
+            busy.listen()
+            port = busy.getsockname()[1]
+            cases = [
+                ('sctp::0-:22', 'Bad protocol name'),
+                ('tcp::bogus-:22', 'Bad host port'),
+                ('tcp::0-:0', 'Bad guest port'),
+                (f'tcp:127.0.0.1:{port}-:22', 'Could not set up'),
+            ]
+            for i, (rule, reason) in enumerate(cases):
+                vm = self.get_vm(name=f'bad{i}')
+                vm.add_args('-netdev', f'user,id=vnet,hostfwd={rule}')
+                with self.assertRaises(VMLaunchFailure) as cm:
+                    vm.launch()
+                self.assertIn(reason, cm.exception.output)
+
+
+if __name__ == '__main__':
+    QemuSystemTest.main()

-- 
2.56.1


