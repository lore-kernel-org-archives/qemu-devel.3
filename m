Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C49606A336
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cLZsdMOF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfo9W-0004mf-3o; Mon, 21 Dec 2026 19:54:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9M-0004jE-2D
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:45 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9K-0001UD-5G
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:43 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8e1a4dbdabfso180995b3a.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900880; x=1798505680; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2xwIzu2Te+roN3UJUjndrBdZXD11iDxMwIvfERyq5vU=;
 b=cLZsdMOFioQZ7BpRxgf+ddr9oywfotcctd9LjDVRcgM2FsjlHIY8FW7ohiuFRmaj4Z
 4wVzao2mzZjwe7lbYzA/sFpGCXK16qtpR89a2y/ZO7tkvGQmpLEfs/65svEQ05MtTGRa
 1jtOkzv7DPKNX3baZJhYrdVOqzZvYvz1uj1TtDU3sBi1KOt8Ndn78OdmyHEIn4WyXSN8
 6nmusUSJrSGckLTgp9Yqyeka0B0qX+KChYdE0wy9rPXod2aPhy4LX5HEu55nyUrnRQFa
 0jd/ExjmatLJWHEHAC986FwCZUWZaZihHvTdunvTecJwrsFCuvINxHjPMuJoWPkc9Ab/
 dRnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900880; x=1798505680;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2xwIzu2Te+roN3UJUjndrBdZXD11iDxMwIvfERyq5vU=;
 b=0LAPFXFiZnuM2iFmzCeFRmIIRtS/66bAYhXDh+Ny0hMAcD3+8yTQzU1Pf4HSl+YQRz
 uq9DEtkwpibme6EohnC9WR/6htXGzooyseN8Rm3GMRQkOjWX/sZ2uh/gqdASY/euFV7r
 D4UVqBe0JQ/mabfUxDVBSYGdfyKPepOQX3A3O05LDvrlxWMATGM2jDH1csU+YqmVqAFS
 B5P+YMK1ugbQZZD1PZYlRXjLGUAbwKQ7vCa4Obv5u3AD//kEm4c6Z4OR3i7Z6H/3FTwm
 q2lXY4GkERTcHut3v7J4NGZue0COtvl+QSa5RLPwQXMZZE3JZgmn+PJ/8o/IJbmy6LDm
 YAnQ==
X-Gm-Message-State: AB4q+uGIUZUbhWipsJn++EboZxNimiqb24bBtfQCQdUJ/TAkfjyDT4Ze
 muWqFwSM0IUHUAKgDUIftbYocI0GhcA6WRKsgRy8C63p6zR1x/c6wytqIqBp93ql
X-Gm-Gg: AZFdTZdkiON4L2H9N1jCX+2XPetc+PNiL94DSZdliSQt93XDP+5fqvvgt6raXvIO/Ff
 qtb27g728Y/bTPH7UoqY07uRhWqcSrHYO0hheQjmY1mIWkVg2cWX1jeX4IvMNTVqrMFm1ZsbV4w
 Nz+VwwdHT6vGuCNojQfqKKvqUjJ6XX+MKwS9RJGkGt147YMiBheAG7oGI734Jzk/0jkD1/cV8Ot
 ivM6JJ5nUpmxzH/cTdrIkdRPmVTqVIGQsNZtVM9VZlz2hjypeeq7iMeOEChqF85iw3rqLuYrVYJ
 0K+9/KvpqotBMtxZa4gTXfG5t8T/+6bXLGy9zWwaYMfo0rBwAukgHa+OzI2rXfbeg/jYNAQ65QP
 naM2NOIvjhrVLn7Iqj8qMY7Nx3RhHtE7gMzytk6HnGlTDuSuPBOtfeKsyWDB/AVatkFQCc1S60Y
 cqHpfATP0PL5akAjiWJ8kTjC4p4uhz7oEkDMaoEGCpTM8aAiaEZJ3sciDt8sq82CU4/zNLOUHf1
 huPEBkaQwk26UQfQDa6ZxgaP3YYEEIeDAzf6DZx6yJz7abg2BvJNAB1H8kEk5YSjWN9LC8uWCjM
 OrBuwFzvRZRNen+RMAs3epvvDxgeMDouQD94VFvNchmcpKLdrAFMZPoKXeY74yzZtcfU
X-Received: by 2002:a05:6a00:189f:b0:88c:e59e:e168 with SMTP id
 d2e1a72fcca58-8f274e269e9mr306317b3a.52.1797900880506; 
 Mon, 21 Dec 2026 16:54:40 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.54.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:54:40 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Chao Liu <chao.liu@processmission.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Bin Meng <bin.meng@processmission.com>
Subject: [PULL 22/91] tests/functional/riscv64: boot K230 from
 qemu-machine-images
Date: Tue, 22 Dec 2026 10:50:13 +1000
Message-ID: <20261222005122.284896-23-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x431.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Liu <chao.liu@processmission.com>

Fetch the prebuilt K230 images from the processmission
qemu-machine-images v1.2.0 release archive instead of the
zevorn/k230-boot-assets repository.

Signed-off-by: Chao Liu <chao.liu@processmission.com>
Acked-by: Alistair Francis <alistair.francis@wdc.com>
Reviewed-by: Bin Meng <bin.meng@processmission.com>
Message-ID: <8ccce284bed69c31ee16bcbd95d562e2861bd636.1793433265.git.chao.liu@processmission.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 tests/functional/riscv64/test_k230.py | 90 +++++++++------------------
 1 file changed, 29 insertions(+), 61 deletions(-)

diff --git a/tests/functional/riscv64/test_k230.py b/tests/functional/riscv64/test_k230.py
index 6ccbf2d58179..c2a3f44849fd 100755
--- a/tests/functional/riscv64/test_k230.py
+++ b/tests/functional/riscv64/test_k230.py
@@ -11,96 +11,64 @@
 #
 # SPDX-License-Identifier: GPL-2.0-or-later
 
-import os
-
 from qemu_test import Asset, LinuxKernelTest
 from qemu_test import exec_command_and_wait_for_pattern
-from qemu_test import interrupt_interactive_console_until_pattern
+from qemu_test import skipIfMissingCommands
+from qemu_test import wait_for_console_pattern
 
 
 class K230Machine(LinuxKernelTest):
 
-    ASSET_KERNEL = Asset(
-        ('https://raw.githubusercontent.com/zevorn/k230-boot-assets/'
-         'c3c32fb46e8307c5063f13e8f367c98bf9273cd1/'
-         'yocto/direct-boot/Image'),
-        '3a44970213fa68ad318d308518adfc0bf4bee72ed1b2926f9b468f82ef7d7829')
-    ASSET_DTB = Asset(
-        ('https://raw.githubusercontent.com/zevorn/k230-boot-assets/'
-         'c3c32fb46e8307c5063f13e8f367c98bf9273cd1/'
-         'yocto/direct-boot/k230-canmv.dtb'),
-        '5050240b48ce0988c73eaefa73e4945a40abca503cf488d22a3adf6ef50bbe4c')
-    ASSET_INITRD = Asset(
-        ('https://raw.githubusercontent.com/zevorn/k230-boot-assets/'
-         'c3c32fb46e8307c5063f13e8f367c98bf9273cd1/'
-         'yocto/direct-boot/rootfs.cpio.gz'),
-        '4e1869a99a232ee60324f71f3a9e84a79b03ccabb5b73f8a727c5ff5be5c0914')
-    ASSET_UBOOT = Asset(
-        ('https://raw.githubusercontent.com/zevorn/k230-boot-assets/'
-         'c3c32fb46e8307c5063f13e8f367c98bf9273cd1/common/u-boot'),
-        '0915b9a92a7c911846a8cf691866ef14ef050a51d04209f884ae8e9ec33f36d2')
-    ASSET_FW_JUMP = Asset(
-        ('https://raw.githubusercontent.com/zevorn/k230-boot-assets/'
-         'c3c32fb46e8307c5063f13e8f367c98bf9273cd1/'
-         'common/fw_jump.uImage'),
-        'cf7788e470f1d6e8c85491ecdc2705518db1b6af54080e8c7a3464bad0d902b7')
+    # The release archive contains Image, rootfs.cpio.gz, k230-qemu.dtb,
+    # u-boot, fw_jump.uImage, and boot.itb under the images/ directory.
+    ASSET_IMAGES = Asset(
+        ('https://github.com/processmission/qemu-machine-images/releases/'
+         'download/v1.2.0/riscv64-k230-v1.2.0.tar.zst'),
+        'fde65d0542127486078121c1748c7edacfe9d3ca29b5c2bcc93c67485139385c')
+
+    def extract_images(self):
+        archive = self.uncompress(self.ASSET_IMAGES, target='images.tar',
+                                  format='zstd')
+        self.archive_extract(archive, format='tar')
 
     def wait_for_linux_shell(self):
-        self.wait_for_console_pattern('meta-k230 initramfs starting...')
-        self.wait_for_console_pattern('~ #')
+        wait_for_console_pattern(self, 'k230 login:')
+        exec_command_and_wait_for_pattern(self, 'root', '# ')
 
+    @skipIfMissingCommands('zstd')
     def test_k230_direct_boot(self):
         self.set_machine('k230')
-        kernel_path = self.ASSET_KERNEL.fetch()
-        dtb_path = self.ASSET_DTB.fetch()
-        initrd_path = self.ASSET_INITRD.fetch()
+        self.extract_images()
+        kernel_path = self.scratch_file('images', 'Image')
+        dtb_path = self.scratch_file('images', 'k230-qemu.dtb')
+        initrd_path = self.scratch_file('images', 'rootfs.cpio.gz')
 
         self.vm.set_console()
         self.vm.add_args('-kernel', kernel_path,
                          '-dtb', dtb_path,
                          '-initrd', initrd_path,
-                         '-append', 'console=ttyS0,115200 earlycon=sbi',
+                         '-append', 'console=ttyS0,115200 '
+                         'earlycon=uart8250,mmio32,0x91400000 cma=0',
                          '-no-reboot')
         self.vm.launch()
         self.wait_for_linux_shell()
 
-    def test_k230_uboot_boot(self):
+    @skipIfMissingCommands('zstd')
+    def test_k230_firmware_boot(self):
         self.set_machine('k230')
-        kernel_path = self.ASSET_KERNEL.fetch()
-        dtb_path = self.ASSET_DTB.fetch()
-        initrd_path = self.ASSET_INITRD.fetch()
-        uboot_path = self.ASSET_UBOOT.fetch()
-        fw_jump_path = self.ASSET_FW_JUMP.fetch()
-        initrd_end = 0x0a100000 + os.path.getsize(initrd_path)
+        self.extract_images()
+        uboot_path = self.scratch_file('images', 'u-boot')
+        boot_itb_path = self.scratch_file('images', 'boot.itb')
 
         self.vm.set_console()
         self.vm.add_args(
             '-bios', uboot_path,
             '-device',
-            f'loader,file={fw_jump_path},addr=0xc100000,force-raw=on',
-            '-device',
-            f'loader,file={kernel_path},addr=0x8200000,force-raw=on',
-            '-device',
-            f'loader,file={initrd_path},addr=0xa100000,force-raw=on',
-            '-device',
-            f'loader,file={dtb_path},addr=0xa000000,force-raw=on',
+            f'loader,file={boot_itb_path},addr=0xc100000,force-raw=on',
             '-no-reboot')
         self.vm.launch()
 
-        interrupt_interactive_console_until_pattern(self, 'K230#')
-        commands = (
-            'setenv bootargs console=ttyS0,115200 earlycon=sbi',
-            'fdt addr 0xa000000',
-            'fdt resize 8192',
-            'fdt set /chosen linux,initrd-start <0x0 0xa100000>',
-            f'fdt set /chosen linux,initrd-end <0x0 0x{initrd_end:x}>',
-        )
-        for command in commands:
-            exec_command_and_wait_for_pattern(self, command, 'K230#')
-
-        exec_command_and_wait_for_pattern(
-            self, 'bootm 0xc100000 - 0xa000000',
-            'Starting kernel ...', failure_message='ERROR')
+        wait_for_console_pattern(self, 'Starting kernel ...')
         self.wait_for_linux_shell()
 
 
-- 
2.56.1


