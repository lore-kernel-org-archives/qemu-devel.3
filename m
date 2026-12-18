Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA64606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=hgR7n4wz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeT8K-0005gz-Pn; Fri, 18 Dec 2026 03:16:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xeT8D-0005ez-9q; Fri, 18 Dec 2026 03:16:05 -0500
Received: from out203-205-221-221.mail.qq.com ([203.205.221.221])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xeT89-00012p-Fs; Fri, 18 Dec 2026 03:16:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797581750; bh=LsATXxMGs1jicGYV1rWQRg5FQTFFR6p46p+X7zsEPTI=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=hgR7n4wzUU7rWC7NQvk8R+rc6s4uReHgTcJgRLDoqsF75CQywBci5xUe2aXZomhT5
 fK2AIdx0pNMdNSYUwtPVLHa1iJMVrMB16PEAqUQ8Q2l3GUWcnmwzQg7n3WnaDC1tuh
 epj5qJ/low27zf2NHrmAgs40fCjysUfxgFbPhJN8=
Received: from localhost.localdomain ([223.11.53.139])
 by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
 id 3E2B6A8C; Fri, 18 Dec 2026 16:15:34 +0800
X-QQ-mid: xmsmtpt1797581748tcn4qdqxs
Message-ID: <tencent_1874099060603AF81A9DB84D8651DB06520A@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJGSvH56hON2TFNAcpDxpLjq9Zw4CQYZ8IVLPHEMjrgVqH7v4pvU
 MqtpKgkgmFRVqfYUIVoHy1NvaQB/MFs/zebi3ex627y3AAv54k0igioXzuesw3Hsi7JamT55kO51
 iY+K1AovekJH/pXNU6iYc/g6ltlfXfthnqFvOpl+TenG/5Rp6qiEWuXo58Qfr1sfNBvb1jVap6FO
 Gz0kb/UC0ZcQSf3vOCIbGRqAhd8VtH1EPCoDKKXvqgiABddaD5bweGbtols8uDOl5+Zsf7u/mM+7
 YfekR7hALxrJUWOEly6U2lkQVlRXu5ymj6MhSPlAwtT5tY6AGW+mwC8OvyuAeCOzuiU9HwEYzZ32
 IqXU1wJ1GHgir5fS9xJ3NpxFvVVKonAUVThsllK/nH1gHKiQ3fioeiceMECpRYsqivRm0W4C+NvY
 RN95WurqDghvsKPP7KCn+TnePpvvXTESuVKznE9dPfy5tUEh33pYD5yvV/hTSC0XAqWbqGQEFpWT
 VnRJGOMhR53Aec8ja1IDMtOGsYslmM+17R51E6BvbmpZsXPCBlYK8is7spsAOShaomVDvvBF8G4O
 HZoqxOUpkITBpKvopkAtZa8YgaW/VWbmpEYVExFGz6ee45fRFyO+Rni6yxJmScZrB3e/Nj1N0pvO
 vy8YbJFTg62lzprxK0oNZjJIKj1pJVHSwQetSlTIPqwwr4z8UWjmjKpg+6Z1il0WywBDhD39qqb3
 4tfHiCdViyPZUthrjBuerz4R277KKvwlTramd1ObWMvBwDob7U19F/m3vdd1uqimCNq/DC7EBG0Q
 zNZ2lOV1K9qJIeqNcyKEJoQW6hqQQDxXGPlzHIIEHxWBfwaut4mQjsBFx8L6xDnplJ9NnqhUmegt
 DL/yQT9rCF2qWb7PTQNZZv2cFAhVcMOjAcFNHHN45BUsEx1u8dDV42Lfw84MT9CwBEgdwxyYvdLO
 dBjbasWsHAoLiwMsPe9U+G9YG3ET564iQG29l3E7KFHh1Xx+P8vz021szRiXF541aKmeg0Gstl0J
 IBbzYPz/NUjjb3qNyCYL5Sxj12CMpxlu1BdJtkKfwa77l3KX4Snu1LnxmaoJGv5v/qrRobxYzWe3
 iFByn7/snChW15hRGLVp5Si1bxuSZgFyP42yJdMcsZ4vomoHLysO41JojJRw==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Chunyao Li <2799485837@qq.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Subject: [PATCH RESEND 4/4] tests/functional: Test Linux boot on MusePi Pro
Date: Fri, 18 Dec 2026 16:15:30 +0800
X-OQ-MSGID: <20261218081530.3052570-4-2799485837@qq.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <tencent_B775D716C91AE6BE2FF489F12412F57D2006@qq.com>
References: <tencent_B775D716C91AE6BE2FF489F12412F57D2006@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=203.205.221.221; envelope-from=2799485837@qq.com;
 helo=out203-205-221-221.mail.qq.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HELO_STATIC_HOST=-0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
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


