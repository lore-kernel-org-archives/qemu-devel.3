Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 793AE606A323
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=VV4DVY4Q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeJwj-0005IW-F4; Thu, 17 Dec 2026 17:27:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>) id 1xeEb9-0001Hi-Fu
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:49:10 -0500
Received: from out203-205-221-210.mail.qq.com ([203.205.221.210])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>) id 1xeEam-0005Q4-U8
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:44:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797525853; bh=LsATXxMGs1jicGYV1rWQRg5FQTFFR6p46p+X7zsEPTI=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=VV4DVY4Qk8AZtMFKOfrhLGScOwAGd+bGmR06t3VPF3qmUFfEeugdChRmAWucMmb8L
 2ije7upIBomuZXTOpvwtrorBdNwITWxN15+gyjU6vt54dY21ViKiobGqnDULfKeDg/
 5CfnlNcV6EPfSeKHNxghJnwwBXJkpKNY+fbdW5b0=
Received: from localhost.localdomain ([240e:325:6ab:c700:97a1:c6cb:d1e3:4d5f])
 by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
 id 8D82844F; Thu, 17 Dec 2026 23:35:24 +0800
X-QQ-mid: xmsmtpt1797521777t0hrh2w8h
Message-ID: <tencent_3DC157FBE46072857A2E50B1AB9FE40EB305@qq.com>
X-QQ-XMAILINFO: NA8WCMn5GQiMtB+pm4mMK1v8Pmgmh2BdUvG/dLIpfmo/H+TD6yf3oPC9tM7Abx
 eUW9wWgDbQKgMfl2Nu1J7QqA52pRWk7fCjBV7VbK86yq7nGVc8x6k1v31meg2y8vMXDV4YijFXc7
 2b2TvpXF6ykJJx/JXAm8Uypw9vvn6Win8nr0gmpWHtx3A172la22CZpR5mE3M0LKYNg8PQDbaoOQ
 gAODTykGt/e5S+ZBa0EGeF0r0ejxoDb092cwaQwRUyB+3BM0FJJm9a+4p3PV6vs6yGNaQu9NgIVs
 8Xfz5oBAF7Eqo4fJ8E0hmDghEwJLCt5sr4JN5SJTHhzu4s+8TyUdGfku78rXTAtVzfXH+Md7BxmV
 omIyWqYzj345A8fURxUH1gMOHaz2oizuyPak6JxQIwF8k30sbBeyOZtWXEgI91e2X5fs68tfP28D
 YUZ/sZob0oLcREo1wwsUN8fPDMZrWvyTj5lcLlMBJxwaTgd19XbX0YHC+wFImDezhFa1GebbPeMx
 up8R+3XVv1xaN8O0wtVKeXQiOsG2PdKZ768IJm5coTLoq5GLDXrdHfAgI7tPEdu80IKeT6nx+JhK
 DFvw9sO8mXFW85p32+1OKVlII+J8gRmlxX6+GkEDm9R096uorzaZrdHxq+pTSevYbzkbLUG8ovvh
 jLsi2tnbQoVaHu7cT+a5qZksOcSp8wkUc7YjihLCmRrzNQR1KLBAdk1946fMSaMVER3WH0EZtLIG
 BtQ2pApW9IrcX7QDkCAB34MTZw0YEJ9hghy5uLic136TPS8gtGpf6+hBPyAfL+l/IM97FnBgw5gJ
 Sn5zfxSHCvOJOviCsOBP3tuV07zNEXAfwHZIkCJOo8rpY7b14effKeqWF/gSIy3fZbazeqVfUc8L
 vC9IN5I6wX4gIT9hSdFpDszWQV9HSpHfrpsvshRo1Fm0GG7jKwoHSrx6x57NFDwww/Q8Im66r4Zn
 6Wq7iWMfeXXZVohpqjZmWicUu3+sMHx5Oh4mFegRQbtWM4hYMKpzaFFQWfiAm+rsPpz2MCkZg+Zq
 28l57QddG2rTdLKJm2+Ydg9lfEjHIe1XET9rI3cmFGTkSkFYkQiqpHHqasaiHY+vWX7YXBICO7AK
 s+G9c0U0/TPDwPej/LRT1Cbjn0xRRjijLEuODaMEax/Z9uRnM38UXd8m0oCwiLEIkWOzcTnxM58M
 Aw5Ac=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Chunyao Li <2799485837@qq.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Subject: [PATCH 4/4] tests/functional: Test Linux boot on MusePi Pro
Date: Thu, 17 Dec 2026 23:35:20 +0800
X-OQ-MSGID: <20261217153520.3034154-5-2799485837@qq.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217153520.3034154-1-2799485837@qq.com>
References: <20261217153520.3034154-1-2799485837@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=203.205.221.210; envelope-from=2799485837@qq.com;
 helo=out203-205-221-210.mail.qq.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HELO_STATIC_HOST=-0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 17 Dec 2026 15:30:35 -0500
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Boot Linux 7.3.7 using OpenSBI, an external device tree and
an initramfs. Verify that all eight CPUs come online and that
uname -a can be executed from the serial console shell.

Co-developed-by: Yapeng Wang <snowmantin@foxmail.com>
Signed-off-by: Yapeng Wang <snowmantin@foxmail.com>
Signed-off-by: Chunyao Li <2799485837@qq.com>
---
 tests/functional/riscv64/meson.build         |  2 +
 tests/functional/riscv64/test_spacemit_k1.py | 58 ++++++++++++++++++++
 2 files changed, 60 insertions(+)
 create mode 100644 tests/functional/riscv64/test_spacemit_k1.py

diff --git a/tests/functional/riscv64/meson.build b/tests/functional/riscv64/meson.build
index 211ea9a..f62c225 100644
--- a/tests/functional/riscv64/meson.build
+++ b/tests/functional/riscv64/meson.build
@@ -4,6 +4,7 @@ test_riscv64_timeouts = {
   'boston' : 120,
   'k230' : 120,
   'server_ref' : 120,
+  'spacemit_k1' : 180,
   'tuxrun' : 120,
 }
 
@@ -18,6 +19,7 @@ tests_riscv64_system_thorough = [
   'k230',
   'server_ref',
   'sifive_u',
+  'spacemit_k1',
   'tt_atlantis',
   'tuxrun',
   'milkv_duo',
diff --git a/tests/functional/riscv64/test_spacemit_k1.py b/tests/functional/riscv64/test_spacemit_k1.py
new file mode 100644
index 0000000..02f7bc7
--- /dev/null
+++ b/tests/functional/riscv64/test_spacemit_k1.py
@@ -0,0 +1,58 @@
+#!/usr/bin/env python3
+#
+# Functional test for the SpacemiT K1 MusePi Pro machine
+#
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+"""Boot pinned SpacemiT QEMU firmware and Linux assets from a GitHub release."""
+
+from shutil import which
+
+from qemu_test import Asset, QemuSystemTest
+from qemu_test import exec_command_and_wait_for_pattern
+from qemu_test import wait_for_console_pattern
+
+
+class SpacemitK1Test(QemuSystemTest):
+    """Test the QEMU-configured vendor firmware and Linux boot path."""
+
+    ASSET_IMAGES = Asset(
+        'https://github.com/processmission/qemu-machine-images/releases/'
+        'download/v1.3.0/riscv64-musepi-pro-v1.3.0.tar.zst',
+        '08e0aa5b3837370b328dfa44e32f4ad7f34eba9a5c18d311896de8c8f57a6348')
+
+    def test_linux_boot(self):
+        if which('zstd') is None:
+            self.skipTest('zstd not found in $PATH')
+        archive = self.uncompress(self.ASSET_IMAGES)
+        self.archive_extract(archive, format='tar')
+        self.set_machine('musepi-pro')
+        self.vm.add_args('-m', '8G',
+                         '-bios', self.scratch_file('images/fw_dynamic.bin'),
+                         '-kernel', self.scratch_file('images/Image'),
+                         '-initrd', self.scratch_file('images/rootfs.cpio'),
+                         '-dtb',
+                         self.scratch_file('images/k1-musepi-pro-qemu.dtb'),
+                         '-append',
+                         'console=ttyS0,115200 '
+                         'earlycon=uart8250,mmio32,0xd4017000,115200 '
+                         'rdinit=/init',
+                         '-no-reboot')
+        self.vm.set_console()
+        self.vm.launch()
+
+        panic = 'Kernel panic - not syncing'
+        for pattern in ('OpenSBI v1.3',
+                        'Machine model: SpacemiT MusePi Pro',
+                        'SBI implementation ID=0x1',
+                        'smp: Brought up 1 node, 8 CPUs',
+                        'K1 MusePi Pro Linux interactive shell',
+                        '~ #'):
+            wait_for_console_pattern(self, pattern, panic)
+
+        exec_command_and_wait_for_pattern(self, 'uname -a',
+                                         'Linux (none) 7.3.7', panic)
+
+
+if __name__ == '__main__':
+    QemuSystemTest.main()
-- 
2.34.1


