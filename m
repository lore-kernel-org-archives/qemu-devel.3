Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E6B606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F1MjsK/J
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYMdP-0008Nj-7L; Tue, 01 Dec 2026 07:06:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xYMdN-0008NP-Kp
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:06:57 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xYMdL-00030t-36
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:06:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796126815;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=qPInbmJ6pThT6zYLdI683iCI3aOR52wbGVWcpzBGeFU=;
 b=F1MjsK/JBbnfOq0t5fQ8cMBnpQPx6a8DnUl7OL4XnZ6Lna4loYOm6auV7TB9yZ1dYcV7dM
 JawsLdlZTy83Vc3rsicGKLiH9+iNi2iCQJXMxaaXJ3JYcQDZ3JWCZX8LYlukws2TKRkL3Q
 ceglXt7HvpU0Scz1KhG2HBqOAtQOXig=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-696-JLvLPYkvOl6xOCdDYXZHWw-1; Tue,
 1 Dec 2026 12:06:50 +0000
X-MC-Unique: JLvLPYkvOl6xOCdDYXZHWw-1
X-Mimecast-MFC-AGG-ID: JLvLPYkvOl6xOCdDYXZHWw_1796126809
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C7735180251E; Tue,  1 Dec 2026 12:06:48 +0000 (UTC)
Received: from berrange.csb (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 605571955F75; Tue,  1 Dec 2026 12:06:46 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Niek Linnenbank <nieklinnenbank@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>,
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH for 11.2] tests/functional: update to newer sunxi kernels again
Date: Tue,  1 Dec 2026 12:06:44 +0000
Message-ID: <20261201120644.2591936-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The recent update to 6.6.44 kernels did not survive long, before
armbian purged that version from their download site.

Update to the newer 6.18.65 version that is the newest version
published which has 'linux-image-current' kernels for sunxi.

The newer kernels do not detect a gmac device, possibly due to
the driver being disabled.

Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 tests/functional/arm/test_bpim2u.py     | 26 ++++++++++++++-----------
 tests/functional/arm/test_cubieboard.py | 16 +++++++--------
 tests/functional/arm/test_orangepi.py   | 20 +++++++++----------
 tests/functional/arm/test_replay.py     | 12 ++++++------
 4 files changed, 39 insertions(+), 35 deletions(-)

diff --git a/tests/functional/arm/test_bpim2u.py b/tests/functional/arm/test_bpim2u.py
index e6fd80ae9d0..69cb3e6f31f 100755
--- a/tests/functional/arm/test_bpim2u.py
+++ b/tests/functional/arm/test_bpim2u.py
@@ -10,14 +10,16 @@
 from qemu_test import skipBigDataTest
 from qemu_test.utils import image_pow2ceil_expand
 
+from unittest import skip
+
 
 class BananaPiMachine(LinuxKernelTest):
 
     ASSET_DEB = Asset(
-        ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
-         'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
-         'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
-        'd960131bed01a8bf48882ff133a37826dfdce84138f9a82e0bea331ba795fe78')
+        ('https://apt.armbian.com/pool/main/l/linux-6.18.65/'
+         'linux-image-current-sunxi_26.11.4_armhf__6.18.65-'
+         'S4700-D7c7d-P2865-C70ca-H4b9e-HKff8b-V014b-Bdf9b-CVEfee3-R448a.deb'),
+        '2884801a24fa8da60b8ee07ec7650c1cc73571a4013c0bf4a986c136bd077715')
 
     ASSET_INITRD = Asset(
         ('https://github.com/groeck/linux-build-test/raw/'
@@ -38,8 +40,8 @@ class BananaPiMachine(LinuxKernelTest):
     def test_arm_bpim2u(self):
         self.set_machine('bpim2u')
         kernel_path = self.archive_extract(
-            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
-        dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/'
+            self.ASSET_DEB, member='boot/vmlinuz-6.18.65-current-sunxi')
+        dtb_path = ('usr/lib/linux-image-6.18.65-current-sunxi/'
                     'sun8i-r40-bananapi-m2-ultra.dtb')
         dtb_path = self.archive_extract(self.ASSET_DEB, member=dtb_path)
 
@@ -57,8 +59,8 @@ def test_arm_bpim2u(self):
     def test_arm_bpim2u_initrd(self):
         self.set_machine('bpim2u')
         kernel_path = self.archive_extract(
-            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
-        dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/'
+            self.ASSET_DEB, member='boot/vmlinuz-6.18.65-current-sunxi')
+        dtb_path = ('usr/lib/linux-image-6.18.65-current-sunxi/'
                     'sun8i-r40-bananapi-m2-ultra.dtb')
         dtb_path = self.archive_extract(self.ASSET_DEB, member=dtb_path)
         initrd_path = self.uncompress(self.ASSET_INITRD)
@@ -84,14 +86,15 @@ def test_arm_bpim2u_initrd(self):
         # Wait for VM to shut down gracefully
         self.vm.wait()
 
+    @skip("latest armbian sunxi kernels appear to be missing gmac driver")
     def test_arm_bpim2u_gmac(self):
         self.set_machine('bpim2u')
         self.require_netdev('user')
 
         deb_path = self.ASSET_DEB.fetch()
         kernel_path = self.archive_extract(
-            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
-        dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/'
+            self.ASSET_DEB, member='boot/vmlinuz-6.18.65-current-sunxi')
+        dtb_path = ('usr/lib/linux-image-6.18.65-current-sunxi/'
                     'sun8i-r40-bananapi-m2-ultra.dtb')
         dtb_path = self.archive_extract(self.ASSET_DEB, member=dtb_path)
         rootfs_path = self.uncompress(self.ASSET_ROOTFS)
@@ -118,7 +121,8 @@ def test_arm_bpim2u_gmac(self):
         exec_command_and_wait_for_pattern(self, 'cat /proc/partitions',
                                                 'mmcblk')
         exec_command_and_wait_for_pattern(self, 'ifconfig eth0 up',
-                                                 'eth0: Link is Up')
+                                                 'eth0: Link is Up',
+                                                 'No such device')
         exec_command_and_wait_for_pattern(self, 'udhcpc eth0',
             'udhcpc: lease of 10.0.2.15 obtained')
         exec_command_and_wait_for_pattern(self, 'ping -c 3 10.0.2.2',
diff --git a/tests/functional/arm/test_cubieboard.py b/tests/functional/arm/test_cubieboard.py
index eeafc26f90d..83c654ad959 100755
--- a/tests/functional/arm/test_cubieboard.py
+++ b/tests/functional/arm/test_cubieboard.py
@@ -13,10 +13,10 @@
 class CubieboardMachine(LinuxKernelTest):
 
     ASSET_DEB = Asset(
-        ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
-         'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
-         'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
-        'd960131bed01a8bf48882ff133a37826dfdce84138f9a82e0bea331ba795fe78')
+        ('https://apt.armbian.com/pool/main/l/linux-6.18.65/'
+         'linux-image-current-sunxi_26.11.4_armhf__6.18.65-'
+         'S4700-D7c7d-P2865-C70ca-H4b9e-HKff8b-V014b-Bdf9b-CVEfee3-R448a.deb'),
+        '2884801a24fa8da60b8ee07ec7650c1cc73571a4013c0bf4a986c136bd077715')
 
     ASSET_INITRD = Asset(
         ('https://github.com/groeck/linux-build-test/raw/'
@@ -38,8 +38,8 @@ class CubieboardMachine(LinuxKernelTest):
     def test_arm_cubieboard_initrd(self):
         self.set_machine('cubieboard')
         kernel_path = self.archive_extract(
-            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
-        dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/' +
+            self.ASSET_DEB, member='boot/vmlinuz-6.18.65-current-sunxi')
+        dtb_path = ('usr/lib/linux-image-6.18.65-current-sunxi/' +
                     'sun4i-a10-cubieboard.dtb')
         dtb_path = self.archive_extract(self.ASSET_DEB, member=dtb_path)
         initrd_path = self.uncompress(self.ASSET_INITRD)
@@ -69,8 +69,8 @@ def test_arm_cubieboard_initrd(self):
     def test_arm_cubieboard_sata(self):
         self.set_machine('cubieboard')
         kernel_path = self.archive_extract(
-            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
-        dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/' +
+            self.ASSET_DEB, member='boot/vmlinuz-6.18.65-current-sunxi')
+        dtb_path = ('usr/lib/linux-image-6.18.65-current-sunxi/' +
                     'sun4i-a10-cubieboard.dtb')
         dtb_path = self.archive_extract(self.ASSET_DEB, member=dtb_path)
 
diff --git a/tests/functional/arm/test_orangepi.py b/tests/functional/arm/test_orangepi.py
index c9cfdbd67aa..2c690a9dcf0 100755
--- a/tests/functional/arm/test_orangepi.py
+++ b/tests/functional/arm/test_orangepi.py
@@ -16,10 +16,10 @@
 class OrangePiMachine(LinuxKernelTest):
 
     ASSET_DEB = Asset(
-        ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
-         'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
-         'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
-        'd960131bed01a8bf48882ff133a37826dfdce84138f9a82e0bea331ba795fe78')
+        ('https://apt.armbian.com/pool/main/l/linux-6.18.65/'
+         'linux-image-current-sunxi_26.11.4_armhf__6.18.65-'
+         'S4700-D7c7d-P2865-C70ca-H4b9e-HKff8b-V014b-Bdf9b-CVEfee3-R448a.deb'),
+        '2884801a24fa8da60b8ee07ec7650c1cc73571a4013c0bf4a986c136bd077715')
 
     ASSET_INITRD = Asset(
         ('https://github.com/groeck/linux-build-test/raw/'
@@ -50,8 +50,8 @@ class OrangePiMachine(LinuxKernelTest):
     def test_arm_orangepi(self):
         self.set_machine('orangepi-pc')
         kernel_path = self.archive_extract(
-            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
-        dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/' +
+            self.ASSET_DEB, member='boot/vmlinuz-6.18.65-current-sunxi')
+        dtb_path = ('usr/lib/linux-image-6.18.65-current-sunxi/' +
                     'sun8i-h3-orangepi-pc.dtb')
         dtb_path = self.archive_extract(self.ASSET_DEB, member=dtb_path)
 
@@ -69,8 +69,8 @@ def test_arm_orangepi(self):
     def test_arm_orangepi_initrd(self):
         self.set_machine('orangepi-pc')
         kernel_path = self.archive_extract(
-            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
-        dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/' +
+            self.ASSET_DEB, member='boot/vmlinuz-6.18.65-current-sunxi')
+        dtb_path = ('usr/lib/linux-image-6.18.65-current-sunxi/' +
                     'sun8i-h3-orangepi-pc.dtb')
         dtb_path = self.archive_extract(self.ASSET_DEB, member=dtb_path)
         initrd_path = self.uncompress(self.ASSET_INITRD)
@@ -100,8 +100,8 @@ def test_arm_orangepi_sd(self):
         self.set_machine('orangepi-pc')
         self.require_netdev('user')
         kernel_path = self.archive_extract(
-            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
-        dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/' +
+            self.ASSET_DEB, member='boot/vmlinuz-6.18.65-current-sunxi')
+        dtb_path = ('usr/lib/linux-image-6.18.65-current-sunxi/' +
                     'sun8i-h3-orangepi-pc.dtb')
         dtb_path = self.archive_extract(self.ASSET_DEB, member=dtb_path)
         rootfs_path = self.uncompress(self.ASSET_ROOTFS)
diff --git a/tests/functional/arm/test_replay.py b/tests/functional/arm/test_replay.py
index ee61f475930..b8015e2ee52 100755
--- a/tests/functional/arm/test_replay.py
+++ b/tests/functional/arm/test_replay.py
@@ -24,10 +24,10 @@ def test_virt(self):
         self.run_rr(kernel_path, kernel_command_line, console_pattern, shift=1)
 
     ASSET_CUBIE_KERNEL = Asset(
-        ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
-         'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
-         'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
-        'd960131bed01a8bf48882ff133a37826dfdce84138f9a82e0bea331ba795fe78')
+        ('https://apt.armbian.com/pool/main/l/linux-6.18.65/'
+         'linux-image-current-sunxi_26.11.4_armhf__6.18.65-'
+         'S4700-D7c7d-P2865-C70ca-H4b9e-HKff8b-V014b-Bdf9b-CVEfee3-R448a.deb'),
+        '2884801a24fa8da60b8ee07ec7650c1cc73571a4013c0bf4a986c136bd077715')
 
     ASSET_CUBIE_INITRD = Asset(
         ('https://github.com/groeck/linux-build-test/raw/'
@@ -37,9 +37,9 @@ def test_virt(self):
     def test_cubieboard(self):
         self.set_machine('cubieboard')
         kernel_path = self.archive_extract(self.ASSET_CUBIE_KERNEL,
-            member='boot/vmlinuz-6.6.44-current-sunxi')
+            member='boot/vmlinuz-6.18.65-current-sunxi')
         dtb_path = self.archive_extract(self.ASSET_CUBIE_KERNEL,
-            member='usr/lib/linux-image-6.6.44-current-sunxi/sun4i-a10-cubieboard.dtb')
+            member='usr/lib/linux-image-6.18.65-current-sunxi/sun4i-a10-cubieboard.dtb')
         initrd_path = self.uncompress(self.ASSET_CUBIE_INITRD)
 
         kernel_command_line = (self.KERNEL_COMMON_COMMAND_LINE +
-- 
2.56.1


