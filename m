Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1123606A321
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:41:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=YWQAudwH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdYNI-0006El-9B; Tue, 15 Dec 2026 14:39:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNG-0006CC-4g
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:46 -0500
Received: from mail-oi1-x230.google.com ([2607:f8b0:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNC-0007q8-C1
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:45 -0500
Received: by mail-oi1-x230.google.com with SMTP id
 5614622812f47-4af81963f35so675159b6e.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797363581; x=1797968381; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tEGH/NDT0fn0lXz7BbruxFDcvqorTYgH4qyRoBXo/lg=;
 b=YWQAudwHgeaImaQ9p75ltDSadHjPTXbw8RD5Yj8/BbkB837HrbbvdloRJzuLFlJvtZ
 e6rxUZOC71OnAjypq2iO2wVgrTo4JHasbe/vnZTCJAsbA5eqc1T+bdQmGueNBBXYiGsJ
 1ikJvmecFe9o67+karIIbRjeqC9XMq6mDOedpx+nf4sLMMK1cUECBjFeS0P4mDXSLUAD
 ULw4DW2ZHXxHxLlN6KVgKeHK2lFfxpVBdBYssZ+UGlstlw25zqqstSWLbkqIwUUOTxb4
 FAUsL4gkY5ZR75tYEaRAYfpgaKxrePgPXy7pPGkEkhmNYKeRkmA3Poo9PQudyJij8YK0
 Qbkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363581; x=1797968381;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tEGH/NDT0fn0lXz7BbruxFDcvqorTYgH4qyRoBXo/lg=;
 b=QNXo9gf8cQds3llZcZfzh3OqksOJOGajNhKc+hUMZaOOVcuqIXsn1Iy5YHD6UTw0EX
 BQ68SS+lVh/nrshrQrKpsw0MFNq01/dR0ZNnT4qgF6cny7GrM6Q+byySAmBJx/b373p4
 AxcIHsgnqvG6MK+P2qJZ4CTxVKKKgd8s84QW76yTHFbSsT4QAdyP683+lA+dYNVRuPEU
 5eV2N4umXM+SdotZmgPAMZ4ohLBKu/CTXuxO9e0fGwMGjDv5Geji/0uQX5bIS8p4OxEu
 LfgwUds8gQCMO3VHR+xAAZEbiUkoNR7LciGHoF65wd9M8tnioNd+VLqLFNBYQQjTP1nV
 snxQ==
X-Gm-Message-State: AB4q+uESP5I5NFKc3vDanuhRgTygLHqS6fDXuQ98iIBiiAbd2iqRdiwx
 9HpE77ZhaP45FgQ5o6oU+rSAeoZiR9er06eGgXT/1F4GDvzZtVjZ/Nd+4obO2c3Pe5E=
X-Gm-Gg: AZFdTZffR+NlHlDukQgSbXornuzFeaG4lJwH43mHgJe3ZMkljUdyoEEmIPDu2gwVmg8
 n1pmIO8D6g/jqhAAG9u/F4OMzHS8RiGrjv65t8oqHLJk10O6RivnRxSDjg4s7VHrdspfadEJnUc
 VQdmI5zS5CBD2Z/lwm887JUTpyxI62tTB876FOdkQJE18sV1wafTQYbn0P8X8Wyw999fhh/OI+N
 E3G3T9z5qWyuroaiZ4PLn5cunDzkG14ETRF+7Xvcar8kNiBGLwg0+DiDoQkj1+cqkg/JLHH1Jrq
 elv/ZyJfvacKFwBYT1ay/pl7/fsjhgev3E7P4lSqQ4SBCA+UH6HAJG5qbOoaAdAGUfa3GGqgz7m
 KzS6nfgPsKO6dZGMBDLZTHEOOJzX6ld1Hu37sfj8PWFXDdK9z5FAt1xASk22O78bCdA3sVMpLMS
 XJkHGuMucjbz7CQ986pZ3dayW6oCJGF352V1ScdslX5WWsp1diIc2DaP1JeWFn0Ws+gdgDRMHy/
 /JKCsBro2gkvJojzc6Ses0oMOVK3qurhLnUP0Y/nC7970mz8DgmHlkR295El5FVJVKAdgFouvAw
 KhCk4xiGaAhJziArP85e6CNXO4+/KRTvVuDsqPo1PV9Rabsp1Uf2QVcV4IhB23t3UFGtC07AXuK
 FOYk=
X-Received: by 2002:a05:6808:5090:b0:572:75e6:1cf3 with SMTP id
 5614622812f47-581f1e8d39bmr635240b6e.35.1797363581074; 
 Tue, 15 Dec 2026 11:39:41 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm2006273b6e.1.2026.12.15.11.39.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:39:40 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 13:39:29 -0600
Subject: [PATCH 08/17] tests/functional: Exercise the designware pcie
 controller in imx8mp_evk tests
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-asrinivasan-designware_pcie_fixes-v1-8-835d3802030d@oss.tenstorrent.com>
References: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
In-Reply-To: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Joel Stanley <joel@jms.id.au>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::230;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-oi1-x230.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update the imx8mp_evk tests to fetch a newer kernel and rootfs from
tuxboot. PCIe is functional with this kernel, so add 2 tests that
exercise the designware pcie controller. The first test uses virtio-blk
with iommu_platform=on so that the DMA path provided by the controller
is actually used (instead of directly accessing the system's
address_space_memory). The 2nd test uses the e1000 nic to make sure that
IO address space is working properly.

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 tests/functional/aarch64/test_imx8mp_evk.py | 111 ++++++++++++++++++----------
 1 file changed, 71 insertions(+), 40 deletions(-)

diff --git a/tests/functional/aarch64/test_imx8mp_evk.py b/tests/functional/aarch64/test_imx8mp_evk.py
index 2ec421c326..d46c3631d3 100755
--- a/tests/functional/aarch64/test_imx8mp_evk.py
+++ b/tests/functional/aarch64/test_imx8mp_evk.py
@@ -1,66 +1,97 @@
 #!/usr/bin/env python3
 #
-# Functional test that boots a Linux kernel and checks the console
+# Functional tests that boot a Linux kernel on the iMX8MP-EVK
+# machine, tests SD and PCIe (storage and networking)
 #
 # SPDX-License-Identifier: GPL-2.0-or-later
 
-from qemu_test import LinuxKernelTest, Asset
+from qemu_test import (
+    LinuxKernelTest,
+    Asset,
+    exec_command_and_wait_for_pattern,
+    skipIfMissingCommands,
+)
 
 
 class Imx8mpEvkMachine(LinuxKernelTest):
 
-    ASSET_IMAGE = Asset(
-        ('https://cloud.debian.org/images/cloud/bookworm/20231210-1590/'
-         'debian-12-generic-arm64-20231210-1590.tar.xz'),
-        '7ebf1577b32d5af6204df74b54ca2e4675de9b5a9fa14f3ff70b88eeb7b3b359')
-
-    KERNEL_OFFSET = 0x51000000
-    KERNEL_SIZE = 32622528
-    INITRD_OFFSET = 0x76000000
-    INITRD_SIZE = 30987766
-    DTB_OFFSET = 0x64F51000
-    DTB_SIZE = 45 * 1024
-
-    def extract(self, in_path, out_path, offset, size):
-        try:
-            with open(in_path, "rb") as source:
-                source.seek(offset)
-                data = source.read(size)
-            with open(out_path, "wb") as target:
-                target.write(data)
-        except (IOError, ValueError) as e:
-            self.log.error(f"Failed to extract {out_path}: {e}")
-            raise
+    ASSET_KERNEL = Asset(
+        'https://storage.tuxboot.com/kernels/20261110/6.18.54/arm64/Image.gz',
+        'e297f12682af7e88735a0aae38e6fbd137192b516ab5f0fc1a81c4bcc3992e80')
+    ASSET_DTB = Asset(
+        'https://storage.tuxboot.com/kernels/20261110/6.18.54/arm64/dtbs/freescale/imx8mp-evk.dtb',
+        '705508513473bce9bf2b5a742cd186f4f792eb5cf5672ed939ee39e19169b8e5')
+    ASSET_ROOTFS_EXT4 = Asset(
+        'https://storage.tuxboot.com/buildroot/20241119/arm64/rootfs.ext4.zst',
+        'a1acaaae2068df4648d04ff75f532aaa8c5edcd6b936122b6f0db4848a07b465')
 
+    @skipIfMissingCommands('zstd')
     def setUp(self):
         super().setUp()
 
-        self.image_path = self.scratch_file("disk.raw")
-        self.kernel_path = self.scratch_file("linux")
-        self.initrd_path = self.scratch_file("initrd.zstd")
-        self.dtb_path = self.scratch_file("imx8mp-evk.dtb")
-
-        self.archive_extract(self.ASSET_IMAGE)
-        self.extract(self.image_path, self.kernel_path,
-                     self.KERNEL_OFFSET, self.KERNEL_SIZE)
-        self.extract(self.image_path, self.initrd_path,
-                     self.INITRD_OFFSET, self.INITRD_SIZE)
-        self.extract(self.image_path, self.dtb_path,
-                     self.DTB_OFFSET, self.DTB_SIZE)
+        self.kernel_path = self.uncompress(self.ASSET_KERNEL)
+        self.dtb_path = self.ASSET_DTB.fetch()
+        self.rootfs_path = self.uncompress(self.ASSET_ROOTFS_EXT4)
 
     def test_aarch64_imx8mp_evk_usdhc(self):
         self.require_accelerator("tcg")
         self.set_machine('imx8mp-evk')
         self.vm.set_console(console_index=1)
         self.vm.add_args('-kernel', self.kernel_path,
-                         '-initrd', self.initrd_path,
                          '-dtb', self.dtb_path,
-                         '-append', 'root=/dev/mmcblk2p1',
-                         '-drive', f'file={self.image_path},if=sd,bus=2,'
+                         '-append', 'root=/dev/mmcblk2 init=/bin/sh',
+                         '-drive', f'file={self.rootfs_path},if=sd,bus=2,'
                                     'format=raw,id=mmcblk2,snapshot=on')
 
         self.vm.launch()
-        self.wait_for_console_pattern('Welcome to ')
+        self.wait_for_console_pattern('mmc2: new high speed SD card at address')
+        self.wait_for_console_pattern('EXT4-fs (mmcblk2): mounted filesystem')
+        self.wait_for_console_pattern('sh-5.2#')
+
+    def test_aarch64_imx8mp_evk_pcie_virtio_blk(self):
+        self.require_accelerator("tcg")
+        self.set_machine('imx8mp-evk')
+        self.require_device("virtio-blk-pci")
+        self.vm.set_console(console_index=1)
+        self.vm.add_args('-kernel', self.kernel_path,
+                         '-dtb', self.dtb_path,
+                         '-append', 'root=/dev/vda init=/bin/sh',
+                         '-drive', f'file={self.rootfs_path},if=none,'
+                                    'format=raw,id=virtio0,snapshot=on',
+                         '-device',
+                         'virtio-blk-pci,drive=virtio0,iommu_platform=on'
+                         )
+
+        self.vm.launch()
+        self.wait_for_console_pattern('virtio_blk virtio0: [vda]')
+        self.wait_for_console_pattern('EXT4-fs (vda): mounted filesystem')
+        self.wait_for_console_pattern('sh-5.2#')
+
+    def test_aarch64_imx8mp_evk_pcie_e1000(self):
+        self.require_accelerator("tcg")
+        self.require_netdev("user")
+        self.require_device("e1000")
+        self.set_machine('imx8mp-evk')
+        self.vm.set_console(console_index=1)
+        self.vm.add_args('-kernel', self.kernel_path,
+                         '-dtb', self.dtb_path,
+                         '-append', 'root=/dev/mmcblk2 init=/bin/sh',
+                         '-drive', f'file={self.rootfs_path},if=sd,bus=2,'
+                                    'format=raw,id=mmcblk2,snapshot=on',
+                         '-device', 'e1000,netdev=n0',
+                         '-netdev', 'user,id=n0')
+
+        self.vm.launch()
+        self.wait_for_console_pattern('e1000 0000:01:00.0 eth1:')
+        self.wait_for_console_pattern('sh-5.2#')
+        exec_command_and_wait_for_pattern(self,
+                                          "ip link set eth1 up", "#")
+        exec_command_and_wait_for_pattern(self,
+                                          "ip addr add 10.0.2.15/24 dev eth1",
+                                          "#")
+        exec_command_and_wait_for_pattern(self,
+                                          "ping -c 3 10.0.2.2",
+                                          "64 bytes from 10.0.2.2")
 
 if __name__ == '__main__':
     LinuxKernelTest.main()

-- 
2.43.0


