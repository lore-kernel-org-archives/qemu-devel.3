Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C38D606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:05:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=hyoEF2Qh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ7Qx-0008Su-9B; Thu, 03 Dec 2026 09:05:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <w-yf22@mails.tsinghua.edu.cn>)
 id 1xZ7Pp-0007Ic-IB; Thu, 03 Dec 2026 09:04:09 -0500
Received: from smtp46.tsinghua.edu.cn ([101.6.4.70] helo=tsinghua.edu.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <w-yf22@mails.tsinghua.edu.cn>)
 id 1xZ7Pm-0000tp-Ky; Thu, 03 Dec 2026 09:04:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
 Date:Message-ID:In-Reply-To:References:MIME-Version:
 Content-Transfer-Encoding; bh=lhyav4rDwQfpozsN8bwMdTkfLipSDhHsud
 eTNBhfppM=; b=hyoEF2QhAJ+KpDwz4OaXDTnMX8zNXe55L1oGxmHnCWdkoxhWDh
 vWFsg2VWAKu0EtKeVjRocYzw6BDeCybrJNg3W6BvF2zvj2Kwxny36losOVNh1kb4
 z8/cIk/luGGP+hmMzjSdYnqk171kgY/wEvFkp4PbH8+G0N+OtIQ2OAxeE=
Received: from ubuntu (unknown [101.5.155.157])
 by web3 (Coremail) with SMTP id ygQGZQA3242SdhFrYrvpAA--.57140S23;
 Thu, 03 Dec 2026 22:03:57 +0800 (CST)
From: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
To: qemu-devel@nongnu.org
Cc: bin.meng@processmission.com, tangtao1634@phytium.com.cn,
 Chao Liu <chao.liu@processmission.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH v3 21/22] tests/functional: add ROCK 5B boot tests
Date: Thu,  3 Dec 2026 22:02:55 +0800
Message-ID: <b3342edeb5c812d9a556d2b3665cadfe6be561eb.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
References: <cover.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: ygQGZQA3242SdhFrYrvpAA--.57140S23
X-Coremail-Antispam: 1UD129KBjvJXoW3AF1DJry7Zr4xKry8XFy7ZFb_yoWxWr4Dpw
 4UCr15Krs7GF18Jr1IyF4kuFW8Z3yvyFW7JrW2grs5uwnxJF1Igry5Kw1jk34fXr9Yva4S
 kas0qr4xKFWUuaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUmGb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
 8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
 jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI
 8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E
 87Iv6xkF7I0E14v26rxl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20x
 vEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj
 6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7
 CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6ry5MxAIw28IcxkI7VAKI48JMxC20s026xCa
 FVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_Jr
 Wlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26ryj
 6F1UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8Jr0_Cr1UMIIF0xvE42xK8VAvwI8IcIk0rV
 WUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWx
 JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8g4SUUUUUU==
X-CM-SenderInfo: fzn1wj2s6ptxtovo32xlqjx3vdohv3gofq/
Received-SPF: pass client-ip=101.6.4.70;
 envelope-from=w-yf22@mails.tsinghua.edu.cn; helo=tsinghua.edu.cn
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Liu <chao.liu@processmission.com>

Add tests for both boot methods, direct Linux booting and firmware
booting, and check that the boot flow works for each of them.

Signed-off-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
---
 MAINTAINERS                              |   1 +
 tests/functional/aarch64/meson.build     |   2 +
 tests/functional/aarch64/test_rock_5b.py | 123 +++++++++++++++++++++++
 3 files changed, 126 insertions(+)
 create mode 100755 tests/functional/aarch64/test_rock_5b.py

diff --git a/MAINTAINERS b/MAINTAINERS
index 7b3ca148da..e6f6b488b0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1076,6 +1076,7 @@ F: include/hw/misc/rk3588-grf.h
 F: include/hw/misc/rk3588-pmu.h
 F: include/hw/misc/rk3588-scmci.h
 F: include/hw/timer/rockchip-hptimer.h
+F: tests/functional/aarch64/test_rock_5b.py
 
 SABRELITE / i.MX6
 M: Peter Maydell <peter.maydell@linaro.org>
diff --git a/tests/functional/aarch64/meson.build b/tests/functional/aarch64/meson.build
index f0881bed16..d6b79314e6 100644
--- a/tests/functional/aarch64/meson.build
+++ b/tests/functional/aarch64/meson.build
@@ -11,6 +11,7 @@ test_aarch64_timeouts = {
   'reverse_debug' : 180,
   'rme_virt' : 1200,
   'rme_sbsaref' : 1200,
+  'rock_5b' : 180,
   'sbsaref_alpine' : 1200,
   'sbsaref_freebsd' : 720,
   'smmu' : 720,
@@ -45,6 +46,7 @@ tests_aarch64_system_thorough = [
   'reverse_debug',
   'rme_virt',
   'rme_sbsaref',
+  'rock_5b',
   'sbsaref',
   'sbsaref_alpine',
   'sbsaref_freebsd',
diff --git a/tests/functional/aarch64/test_rock_5b.py b/tests/functional/aarch64/test_rock_5b.py
new file mode 100755
index 0000000000..912baebad4
--- /dev/null
+++ b/tests/functional/aarch64/test_rock_5b.py
@@ -0,0 +1,123 @@
+# Functional test for ROCK 5B SPL, U-Boot and direct Linux boot
+#
+# Copyright (C) 2026 Process Mission
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+from qemu_test import Asset, QemuSystemTest, skipIfMissingCommands
+from qemu_test import exec_command, exec_command_and_wait_for_pattern
+from qemu_test import wait_for_console_pattern
+
+
+class Rock5BMachine(QemuSystemTest):
+
+    ASSET_IMAGE = Asset(
+        ('https://github.com/processmission/qemu-machine-images/releases/'
+         'download/v1.2.1/aarch64-rock-5b-v1.2.1.tar.zst'),
+        '9176e7580a5f1c1cd4c2292d705f8b214a121415069352a98f31d57630818112')
+
+    UBOOT_PATTERNS = ('U-Boot SPL 2025.01',
+                      'Trying to boot from SPI',
+                      'NOTICE:  BL31: v2.12.0',
+                      'U-Boot 2025.01',
+                      'SF: Detected xt25f128',
+                      'SF: 12582912 bytes @ 0x400000 Read: OK',
+                      'Starting kernel')
+    LINUX_PATTERNS = ('Booting Linux on physical CPU',)
+    LINUX_APPEND = ('console=ttyS2,1500000n8 '
+                    'earlycon=uart8250,mmio32,0xfeb50000 '
+                    'rdinit=/init')
+
+    def _extract_images(self) -> None:
+        self.require_accelerator('tcg')
+        self.set_machine('rock-5b')
+        archive = self.uncompress(self.ASSET_IMAGE, target='images.tar',
+                                  format='zstd')
+        self.archive_extract(archive, format='tar')
+
+    def _boot_and_login(self, patterns: tuple[str, ...]) -> None:
+        for pattern in patterns + ('rock5b login:',):
+            wait_for_console_pattern(self, pattern, 'Kernel panic')
+        exec_command_and_wait_for_pattern(self, 'root', '# ')
+
+    def _check_guest(self, command: str) -> None:
+        # Split the marker so an echoed command cannot satisfy the check.
+        exec_command_and_wait_for_pattern(
+            self,
+            command + " && printf '\\nROCK5B_%s\\n' OK"
+                      " || printf '\\nROCK5B_%s\\n' FAIL",
+            'ROCK5B_OK', 'ROCK5B_FAIL')
+        wait_for_console_pattern(self, '# ')
+
+    def _check_board(self) -> None:
+        self._check_guest('test "$(uname -m)" = aarch64')
+        self._check_guest('test "$(grep -c ^processor /proc/cpuinfo)" -eq 8')
+        self._check_guest('test -c /dev/ttyS2 && '
+                          'test -d /sys/devices/system/cpu/cpu7')
+        self._check_guest(
+            'test "$(tr -d \'\\000\' < /proc/device-tree/model)" '
+            '= \'Radxa ROCK 5B\'')
+        self._check_guest(
+            "tr '\\000' '\\n' < /proc/device-tree/compatible | "
+            "grep -qx 'radxa,rock-5b'")
+        self._check_guest(
+            "printf 'rock5b-boot\\n' > /root/boot-check && "
+            'test "$(cat /root/boot-check)" = rock5b-boot')
+
+    def _reboot(self, patterns: tuple[str, ...]) -> None:
+        exec_command(self, 'reboot -f')
+        self._boot_and_login(patterns)
+        self._check_guest('test "$(grep -c ^processor /proc/cpuinfo)" -eq 8')
+        self._check_guest('test ! -e /root/boot-check')
+
+    def _poweroff(self) -> None:
+        exec_command_and_wait_for_pattern(self, 'poweroff -f',
+                                          'reboot: Power down')
+        self.vm.wait()
+        self.assertEqual(self.vm.exitcode(), 0)
+
+    @skipIfMissingCommands('zstd')
+    def test_flash_boot(self) -> None:
+        self._extract_images()
+        firmware = self.scratch_file('images', 'u-boot-spl.bin')
+        flash = self.scratch_file('images', 'spi-nor.img')
+
+        self.vm.set_console()
+        self.vm.add_args('-accel', 'tcg', '-m', '2G', '-smp', '8',
+                         '-bios', firmware,
+                         '-drive', f'if=mtd,index=0,file={flash},'
+                                   'format=raw,snapshot=on')
+        self.vm.launch()
+        self._boot_and_login(self.UBOOT_PATTERNS)
+        self._check_board()
+        self._reboot(self.UBOOT_PATTERNS)
+        # BL31 power-off needs the board's PMIC, which is not modeled.
+        self.vm.shutdown()
+
+    @skipIfMissingCommands('zstd')
+    def test_direct_boot(self) -> None:
+        self._extract_images()
+
+        self.vm.set_console()
+        # 5 GiB of RAM continues above the peripheral hole at 0x100000000.
+        self.vm.add_args('-accel', 'tcg', '-m', '5G', '-smp', '8',
+                         '-kernel', self.scratch_file('images', 'Image'),
+                         '-initrd',
+                         self.scratch_file('images', 'rootfs.cpio.gz'),
+                         '-dtb',
+                         self.scratch_file('images', 'rk3588-rock-5b.dtb'),
+                         '-append', self.LINUX_APPEND)
+        self.vm.launch()
+        self._boot_and_login(self.LINUX_PATTERNS)
+        self._check_board()
+        self._check_guest('grep -q rdinit=/init /proc/cmdline')
+        self._check_guest('test -d /proc/device-tree/memory@100000000')
+        # Low RAM ends at 0xf0000000, which is 3932160 KiB.
+        self._check_guest(
+            'test "$(awk \'/^MemTotal/ {print $2}\' /proc/meminfo)" '
+            '-gt 3932160')
+        self._reboot(self.LINUX_PATTERNS)
+        self._poweroff()
+
+
+if __name__ == '__main__':
+    QemuSystemTest.main()
-- 
2.53.0


