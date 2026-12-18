Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCDB606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g5fz0kcH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVyK-00038H-Pj; Fri, 18 Dec 2026 06:18:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxm-0002qO-Gz
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:29 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxi-0000vG-C8
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592641;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=vCfJ+WeXYuZ1VfA3K2t73qZlrOI0J95TLAVrMrg+2ug=;
 b=g5fz0kcHKcnm/pYXWwlnvJohU13ymxIRT080wjMcSkvtj4GkMNsGk4J2SYhoexf6Dd0C/g
 kK5YSCCMla+m3tUuTgLinTSg2wGWunGlEVnqJ6d8g8yvjFMbCxAbKq311nsXirE9WePDbA
 rEmIhqWFtmUfpn7qB2VMn0m9Bnlt6WU=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-68-i_6bbuZFP9O_LIuNyCWT3A-1; Fri,
 18 Dec 2026 11:17:16 +0000
X-MC-Unique: i_6bbuZFP9O_LIuNyCWT3A-1
X-Mimecast-MFC-AGG-ID: i_6bbuZFP9O_LIuNyCWT3A_1797592635
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id D30721800366
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:17:15 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id D45C4180047A; Fri, 18 Dec 2026 11:17:14 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH 08/27] system: mark parents of secure objects as secure
Date: Fri, 18 Dec 2026 11:16:45 +0000
Message-ID: <20261218111704.1516266-9-berrange@redhat.com>
In-Reply-To: <20261218111704.1516266-1-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The initial marking of secure objects only considered user
creatable leaf node classes for accelerators, machines and
devices.

Implicitly if a leaf node is declared secure, then all its
parents must also be considered secure. Make this inference
explicit by annotating all parents too.

Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 accel/accel-common.c           | 1 +
 hw/arm/smmu-common.c           | 1 +
 hw/arm/virt.c                  | 1 +
 hw/audio/hda-codec.c           | 1 +
 hw/audio/intel-hda.c           | 2 ++
 hw/block/xen-block.c           | 1 +
 hw/char/virtio-serial-bus.c    | 1 +
 hw/core/bus.c                  | 1 +
 hw/core/machine.c              | 1 +
 hw/core/qdev.c                 | 1 +
 hw/core/sysbus.c               | 2 ++
 hw/display/vga-pci.c           | 1 +
 hw/display/virtio-gpu-base.c   | 3 ++-
 hw/display/virtio-gpu-pci.c    | 3 ++-
 hw/display/virtio-vga.c        | 1 +
 hw/i2c/core.c                  | 1 +
 hw/i386/pc.c                   | 1 +
 hw/i386/x86-iommu.c            | 1 +
 hw/i386/x86.c                  | 1 +
 hw/ide/ide-dev.c               | 1 +
 hw/ide/pci.c                   | 1 +
 hw/input/ps2.c                 | 3 ++-
 hw/input/virtio-input-hid.c    | 1 +
 hw/input/virtio-input.c        | 1 +
 hw/isa/isa-bus.c               | 1 +
 hw/loongarch/virt.c            | 1 +
 hw/net/e1000.c                 | 1 +
 hw/pci-bridge/pcie_root_port.c | 1 +
 hw/pci/pci.c                   | 1 +
 hw/pci/pci_bridge.c            | 1 +
 hw/pci/pci_host.c              | 1 +
 hw/pci/pcie_host.c             | 1 +
 hw/pci/pcie_port.c             | 2 ++
 hw/ppc/spapr.c                 | 1 +
 hw/ppc/spapr_vio.c             | 1 +
 hw/s390x/ap-device.c           | 1 +
 hw/s390x/ccw-device.c          | 1 +
 hw/s390x/event-facility.c      | 1 +
 hw/s390x/s390-ccw.c            | 1 +
 hw/s390x/s390-virtio-ccw.c     | 1 +
 hw/s390x/virtio-ccw-input.c    | 2 ++
 hw/s390x/virtio-ccw-md.c       | 1 +
 hw/s390x/virtio-ccw.c          | 1 +
 hw/scsi/scsi-bus.c             | 1 +
 hw/scsi/scsi-disk.c            | 1 +
 hw/scsi/vhost-scsi-common.c    | 1 +
 hw/scsi/virtio-scsi.c          | 1 +
 hw/usb/bus.c                   | 1 +
 hw/usb/dev-hid.c               | 1 +
 hw/usb/dev-smartcard-reader.c  | 1 +
 hw/usb/dev-storage.c           | 1 +
 hw/usb/hcd-xhci-pci.c          | 1 +
 hw/vfio/pci.c                  | 1 +
 hw/virtio/vhost-user-base.c    | 3 ++-
 hw/virtio/vhost-vsock-common.c | 1 +
 hw/virtio/virtio-bus.c         | 1 +
 hw/virtio/virtio-input-pci.c   | 2 ++
 hw/virtio/virtio-md-pci.c      | 1 +
 hw/virtio/virtio-pci.c         | 4 ++++
 hw/virtio/virtio.c             | 1 +
 hw/xen/xen-bus.c               | 1 +
 hw/xen/xen-pvh-common.c        | 1 +
 qom/object.c                   | 2 ++
 system/memory.c                | 2 ++
 64 files changed, 78 insertions(+), 4 deletions(-)

diff --git a/accel/accel-common.c b/accel/accel-common.c
index 00a400243f0..aad7aa2463c 100644
--- a/accel/accel-common.c
+++ b/accel/accel-common.c
@@ -125,6 +125,7 @@ static const TypeInfo accel_types[] = {
         .class_size     = sizeof(AccelClass),
         .instance_size  = sizeof(AccelState),
         .abstract       = true,
+        .secure         = true,
     },
 };
 
diff --git a/hw/arm/smmu-common.c b/hw/arm/smmu-common.c
index 8e40ba603d3..bca9a32e9f0 100644
--- a/hw/arm/smmu-common.c
+++ b/hw/arm/smmu-common.c
@@ -1040,6 +1040,7 @@ static const TypeInfo smmu_base_info = {
     .class_size    = sizeof(SMMUBaseClass),
     .class_init    = smmu_base_class_init,
     .abstract      = true,
+    .secure        = true,
 };
 
 static void smmu_base_register_types(void)
diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 0b11f7e328c..ed3c408244a 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -4435,6 +4435,7 @@ static const TypeInfo virt_machine_info = {
     .name          = TYPE_VIRT_MACHINE,
     .parent        = TYPE_MACHINE,
     .abstract      = true,
+    .secure        = true,
     .instance_size = sizeof(VirtMachineState),
     .class_size    = sizeof(VirtMachineClass),
     .class_init    = virt_machine_class_init,
diff --git a/hw/audio/hda-codec.c b/hw/audio/hda-codec.c
index ee0d18c4caa..05bd35700fe 100644
--- a/hw/audio/hda-codec.c
+++ b/hw/audio/hda-codec.c
@@ -858,6 +858,7 @@ static const TypeInfo hda_audio_info = {
     .instance_size = sizeof(HDAAudioState),
     .class_init    = hda_audio_base_class_init,
     .abstract      = true,
+    .secure        = true,
 };
 
 static void hda_audio_output_class_init(ObjectClass *klass, const void *data)
diff --git a/hw/audio/intel-hda.c b/hw/audio/intel-hda.c
index 514df06885e..bdeff601332 100644
--- a/hw/audio/intel-hda.c
+++ b/hw/audio/intel-hda.c
@@ -1266,6 +1266,7 @@ static const TypeInfo intel_hda_info = {
     .instance_size = sizeof(IntelHDAState),
     .class_init    = intel_hda_class_init,
     .abstract      = true,
+    .secure        = true,
     .interfaces = (const InterfaceInfo[]) {
         { INTERFACE_CONVENTIONAL_PCI_DEVICE },
         { },
@@ -1301,6 +1302,7 @@ static const TypeInfo hda_codec_device_type_info = {
     .parent = TYPE_DEVICE,
     .instance_size = sizeof(HDACodecDevice),
     .abstract = true,
+    .secure = true,
     .class_size = sizeof(HDACodecDeviceClass),
     .class_init = hda_codec_device_class_init,
 };
diff --git a/hw/block/xen-block.c b/hw/block/xen-block.c
index e04190cd26f..19e0d847b61 100644
--- a/hw/block/xen-block.c
+++ b/hw/block/xen-block.c
@@ -701,6 +701,7 @@ static const TypeInfo xen_block_type_info = {
     .parent = TYPE_XEN_DEVICE,
     .instance_size = sizeof(XenBlockDevice),
     .abstract = true,
+    .secure = true,
     .class_size = sizeof(XenBlockDeviceClass),
     .class_init = xen_block_class_init,
 };
diff --git a/hw/char/virtio-serial-bus.c b/hw/char/virtio-serial-bus.c
index cfc48fc1d4a..3854be57311 100644
--- a/hw/char/virtio-serial-bus.c
+++ b/hw/char/virtio-serial-bus.c
@@ -1170,6 +1170,7 @@ static const TypeInfo virtio_serial_port_type_info = {
     .parent = TYPE_DEVICE,
     .instance_size = sizeof(VirtIOSerialPort),
     .abstract = true,
+    .secure = true,
     .class_size = sizeof(VirtIOSerialPortClass),
     .class_init = virtio_serial_port_class_init,
 };
diff --git a/hw/core/bus.c b/hw/core/bus.c
index 53f392fdda8..5d8998cc248 100644
--- a/hw/core/bus.c
+++ b/hw/core/bus.c
@@ -256,6 +256,7 @@ static const TypeInfo bus_info = {
     .parent = TYPE_OBJECT,
     .instance_size = sizeof(BusState),
     .abstract = true,
+    .secure = true,
     .class_size = sizeof(BusClass),
     .instance_init = qbus_initfn,
     .instance_finalize = qbus_finalize,
diff --git a/hw/core/machine.c b/hw/core/machine.c
index 8342a3bb94c..28bc974c452 100644
--- a/hw/core/machine.c
+++ b/hw/core/machine.c
@@ -1791,6 +1791,7 @@ static const TypeInfo machine_info = {
     .name = TYPE_MACHINE,
     .parent = TYPE_OBJECT,
     .abstract = true,
+    .secure = true,
     .class_size = sizeof(MachineClass),
     .class_init    = machine_class_init,
     .class_base_init = machine_class_base_init,
diff --git a/hw/core/qdev.c b/hw/core/qdev.c
index c6540bec56a..8604ede5a53 100644
--- a/hw/core/qdev.c
+++ b/hw/core/qdev.c
@@ -888,6 +888,7 @@ static const TypeInfo device_type_info = {
     .class_base_init = device_class_base_init,
     .class_init = device_class_init,
     .abstract = true,
+    .secure = true,
     .class_size = sizeof(DeviceClass),
     .interfaces = (const InterfaceInfo[]) {
         { TYPE_VMSTATE_IF },
diff --git a/hw/core/sysbus.c b/hw/core/sysbus.c
index fe8f867a8d9..2e531ba0d9f 100644
--- a/hw/core/sysbus.c
+++ b/hw/core/sysbus.c
@@ -353,6 +353,7 @@ static const TypeInfo sysbus_types[] = {
         .parent         = TYPE_DEVICE,
         .instance_size  = sizeof(SysBusDevice),
         .abstract       = true,
+        .secure         = true,
         .class_size     = sizeof(SysBusDeviceClass),
         .class_init     = sysbus_device_class_init,
     },
@@ -361,6 +362,7 @@ static const TypeInfo sysbus_types[] = {
         .parent         = TYPE_SYS_BUS_DEVICE,
         .class_init     = dynamic_sysbus_device_class_init,
         .abstract       = true,
+        .secure         = true,
     }
 };
 
diff --git a/hw/display/vga-pci.c b/hw/display/vga-pci.c
index 8559d7aa8f0..bb13eee8a25 100644
--- a/hw/display/vga-pci.c
+++ b/hw/display/vga-pci.c
@@ -367,6 +367,7 @@ static const TypeInfo vga_pci_type_info = {
     .parent = TYPE_PCI_DEVICE,
     .instance_size = sizeof(PCIVGAState),
     .abstract = true,
+    .secure = true,
     .class_init = vga_pci_class_init,
     .interfaces = (const InterfaceInfo[]) {
         { INTERFACE_CONVENTIONAL_PCI_DEVICE },
diff --git a/hw/display/virtio-gpu-base.c b/hw/display/virtio-gpu-base.c
index 270fbaae102..7a78d1ee834 100644
--- a/hw/display/virtio-gpu-base.c
+++ b/hw/display/virtio-gpu-base.c
@@ -320,7 +320,8 @@ static const TypeInfo virtio_gpu_base_info = {
     .instance_size = sizeof(VirtIOGPUBase),
     .class_size = sizeof(VirtIOGPUBaseClass),
     .class_init = virtio_gpu_base_class_init,
-    .abstract = true
+    .abstract = true,
+    .secure = true,
 };
 module_obj(TYPE_VIRTIO_GPU_BASE);
 module_kconfig(VIRTIO_GPU);
diff --git a/hw/display/virtio-gpu-pci.c b/hw/display/virtio-gpu-pci.c
index 22659ca196b..0b0d926a5b9 100644
--- a/hw/display/virtio-gpu-pci.c
+++ b/hw/display/virtio-gpu-pci.c
@@ -75,7 +75,8 @@ static const TypeInfo virtio_gpu_pci_base_info = {
     .parent = TYPE_VIRTIO_PCI,
     .instance_size = sizeof(VirtIOGPUPCIBase),
     .class_init = virtio_gpu_pci_base_class_init,
-    .abstract = true
+    .abstract = true,
+    .secure = true,
 };
 module_obj(TYPE_VIRTIO_GPU_PCI_BASE);
 module_kconfig(VIRTIO_PCI);
diff --git a/hw/display/virtio-vga.c b/hw/display/virtio-vga.c
index 2ae649c91ae..3b8dedb4b19 100644
--- a/hw/display/virtio-vga.c
+++ b/hw/display/virtio-vga.c
@@ -245,6 +245,7 @@ static const TypeInfo virtio_vga_base_info = {
     .class_size    = sizeof(VirtIOVGABaseClass),
     .class_init    = virtio_vga_base_class_init,
     .abstract      = true,
+    .secure        = true,
 };
 module_obj(TYPE_VIRTIO_VGA_BASE);
 module_kconfig(VIRTIO_VGA);
diff --git a/hw/i2c/core.c b/hw/i2c/core.c
index 54f6bdca882..72645c872ea 100644
--- a/hw/i2c/core.c
+++ b/hw/i2c/core.c
@@ -416,6 +416,7 @@ static const TypeInfo i2c_slave_type_info = {
     .parent = TYPE_DEVICE,
     .instance_size = sizeof(I2CSlave),
     .abstract = true,
+    .secure = true,
     .class_size = sizeof(I2CSlaveClass),
     .class_init = i2c_slave_class_init,
 };
diff --git a/hw/i386/pc.c b/hw/i386/pc.c
index d14a8210641..1432502b898 100644
--- a/hw/i386/pc.c
+++ b/hw/i386/pc.c
@@ -1813,6 +1813,7 @@ static const TypeInfo pc_machine_info = {
     .name = TYPE_PC_MACHINE,
     .parent = TYPE_X86_MACHINE,
     .abstract = true,
+    .secure = true,
     .instance_size = sizeof(PCMachineState),
     .instance_init = pc_machine_initfn,
     .instance_finalize = pc_machine_finalize,
diff --git a/hw/i386/x86-iommu.c b/hw/i386/x86-iommu.c
index 601db5cfea0..264054b703e 100644
--- a/hw/i386/x86-iommu.c
+++ b/hw/i386/x86-iommu.c
@@ -167,6 +167,7 @@ static const TypeInfo x86_iommu_info = {
     .class_init    = x86_iommu_class_init,
     .class_size    = sizeof(X86IOMMUClass),
     .abstract      = true,
+    .secure        = true,
 };
 
 static void x86_iommu_register_types(void)
diff --git a/hw/i386/x86.c b/hw/i386/x86.c
index 5f842351daf..ff6fbae73f3 100644
--- a/hw/i386/x86.c
+++ b/hw/i386/x86.c
@@ -430,6 +430,7 @@ static const TypeInfo x86_machine_info = {
     .name = TYPE_X86_MACHINE,
     .parent = TYPE_MACHINE,
     .abstract = true,
+    .secure = true,
     .instance_size = sizeof(X86MachineState),
     .instance_init = x86_machine_initfn,
     .instance_finalize = x86_machine_finalize,
diff --git a/hw/ide/ide-dev.c b/hw/ide/ide-dev.c
index 3e9ca6e340f..fb68e13bce8 100644
--- a/hw/ide/ide-dev.c
+++ b/hw/ide/ide-dev.c
@@ -255,6 +255,7 @@ static const TypeInfo ide_device_type_info = {
     .parent = TYPE_DEVICE,
     .instance_size = sizeof(IDEDevice),
     .abstract = true,
+    .secure = true,
     .class_size = sizeof(IDEDeviceClass),
     .class_init = ide_device_class_init,
     .instance_init = ide_dev_instance_init,
diff --git a/hw/ide/pci.c b/hw/ide/pci.c
index 7ce1ae67ab2..2f96024857d 100644
--- a/hw/ide/pci.c
+++ b/hw/ide/pci.c
@@ -625,6 +625,7 @@ static const TypeInfo pci_ide_type_info = {
     .instance_size = sizeof(PCIIDEState),
     .instance_init = pci_ide_init,
     .abstract = true,
+    .secure = true,
     .interfaces = (const InterfaceInfo[]) {
         { INTERFACE_CONVENTIONAL_PCI_DEVICE },
         { },
diff --git a/hw/input/ps2.c b/hw/input/ps2.c
index 9d96dddde66..8588f39f993 100644
--- a/hw/input/ps2.c
+++ b/hw/input/ps2.c
@@ -1342,7 +1342,8 @@ static const TypeInfo ps2_info = {
     .instance_size = sizeof(PS2State),
     .class_init    = ps2_class_init,
     .class_size    = sizeof(PS2DeviceClass),
-    .abstract      = true
+    .abstract      = true,
+    .secure        = true,
 };
 
 static void ps2_register_types(void)
diff --git a/hw/input/virtio-input-hid.c b/hw/input/virtio-input-hid.c
index 38c338d836c..48548608079 100644
--- a/hw/input/virtio-input-hid.c
+++ b/hw/input/virtio-input-hid.c
@@ -242,6 +242,7 @@ static const TypeInfo virtio_input_hid_info = {
     .instance_size = sizeof(VirtIOInputHID),
     .class_init    = virtio_input_hid_class_init,
     .abstract      = true,
+    .secure        = true,
 };
 
 /* ----------------------------------------------------------------- */
diff --git a/hw/input/virtio-input.c b/hw/input/virtio-input.c
index 6494cfbbe82..cccbeec1e31 100644
--- a/hw/input/virtio-input.c
+++ b/hw/input/virtio-input.c
@@ -329,6 +329,7 @@ static const TypeInfo virtio_input_info = {
     .class_size    = sizeof(VirtIOInputClass),
     .class_init    = virtio_input_class_init,
     .abstract      = true,
+    .secure        = true,
     .instance_finalize = virtio_input_finalize,
 };
 
diff --git a/hw/isa/isa-bus.c b/hw/isa/isa-bus.c
index 102f4a0e0d8..cd4b82ad6f7 100644
--- a/hw/isa/isa-bus.c
+++ b/hw/isa/isa-bus.c
@@ -236,6 +236,7 @@ static const TypeInfo isa_device_type_info = {
     .parent = TYPE_DEVICE,
     .instance_size = sizeof(ISADevice),
     .abstract = true,
+    .secure = true,
     .class_init = isa_device_class_init,
 };
 
diff --git a/hw/loongarch/virt.c b/hw/loongarch/virt.c
index c67dad095ab..35e7c63cfec 100644
--- a/hw/loongarch/virt.c
+++ b/hw/loongarch/virt.c
@@ -1571,6 +1571,7 @@ static const TypeInfo virt_machine_info = {
     .name           = TYPE_LOONGARCH_VIRT_MACHINE,
     .parent         = TYPE_MACHINE,
     .abstract       = true,
+    .secure         = true,
     .instance_size  = sizeof(LoongArchVirtMachineState),
     .class_init     = virt_class_init,
     .instance_init  = virt_initfn,
diff --git a/hw/net/e1000.c b/hw/net/e1000.c
index 2f540dbb417..2b8b8af662c 100644
--- a/hw/net/e1000.c
+++ b/hw/net/e1000.c
@@ -1719,6 +1719,7 @@ static const TypeInfo e1000_base_info = {
     .instance_init = e1000_instance_init,
     .class_size    = sizeof(E1000BaseClass),
     .abstract      = true,
+    .secure        = true,
     .interfaces = (const InterfaceInfo[]) {
         { INTERFACE_CONVENTIONAL_PCI_DEVICE },
         { },
diff --git a/hw/pci-bridge/pcie_root_port.c b/hw/pci-bridge/pcie_root_port.c
index 7c3e78010b4..d829c4b61a3 100644
--- a/hw/pci-bridge/pcie_root_port.c
+++ b/hw/pci-bridge/pcie_root_port.c
@@ -186,6 +186,7 @@ static const TypeInfo rp_info = {
     .instance_post_init = rp_instance_post_init,
     .class_init    = rp_class_init,
     .abstract      = true,
+    .secure        = true,
     .class_size = sizeof(PCIERootPortClass),
     .interfaces = (const InterfaceInfo[]) {
         { INTERFACE_PCIE_DEVICE },
diff --git a/hw/pci/pci.c b/hw/pci/pci.c
index 57072590b11..abe9e0952bc 100644
--- a/hw/pci/pci.c
+++ b/hw/pci/pci.c
@@ -3491,6 +3491,7 @@ static const TypeInfo pci_device_type_info = {
     .parent = TYPE_DEVICE,
     .instance_size = sizeof(PCIDevice),
     .abstract = true,
+    .secure = true,
     .class_size = sizeof(PCIDeviceClass),
     .class_init = pci_device_class_init,
     .class_base_init = pci_device_class_base_init,
diff --git a/hw/pci/pci_bridge.c b/hw/pci/pci_bridge.c
index e85932e41a9..3eb0917fc29 100644
--- a/hw/pci/pci_bridge.c
+++ b/hw/pci/pci_bridge.c
@@ -497,6 +497,7 @@ static const TypeInfo pci_bridge_type_info = {
     .instance_size = sizeof(PCIBridge),
     .class_init = pci_bridge_class_init,
     .abstract = true,
+    .secure = true,
     .interfaces = (const InterfaceInfo[]) {
         { TYPE_ACPI_DEV_AML_IF },
         { },
diff --git a/hw/pci/pci_host.c b/hw/pci/pci_host.c
index 2a7fdfa5636..5dc9d8493ff 100644
--- a/hw/pci/pci_host.c
+++ b/hw/pci/pci_host.c
@@ -262,6 +262,7 @@ static const TypeInfo pci_host_type_info = {
     .name = TYPE_PCI_HOST_BRIDGE,
     .parent = TYPE_SYS_BUS_DEVICE,
     .abstract = true,
+    .secure = true,
     .class_size = sizeof(PCIHostBridgeClass),
     .instance_size = sizeof(PCIHostState),
     .class_init = pci_host_class_init,
diff --git a/hw/pci/pcie_host.c b/hw/pci/pcie_host.c
index 3717e1a0861..3cf0769d2a4 100644
--- a/hw/pci/pcie_host.c
+++ b/hw/pci/pcie_host.c
@@ -124,6 +124,7 @@ static const TypeInfo pcie_host_type_info = {
     .name = TYPE_PCIE_HOST_BRIDGE,
     .parent = TYPE_PCI_HOST_BRIDGE,
     .abstract = true,
+    .secure = true,
     .instance_size = sizeof(PCIExpressHost),
     .instance_init = pcie_host_init,
 };
diff --git a/hw/pci/pcie_port.c b/hw/pci/pcie_port.c
index 57fcc9079a6..a34e81c55ac 100644
--- a/hw/pci/pcie_port.c
+++ b/hw/pci/pcie_port.c
@@ -200,6 +200,7 @@ static const TypeInfo pcie_port_type_info = {
     .parent = TYPE_PCI_BRIDGE,
     .instance_size = sizeof(PCIEPort),
     .abstract = true,
+    .secure = true,
     .class_init = pcie_port_class_init,
 };
 
@@ -229,6 +230,7 @@ static const TypeInfo pcie_slot_type_info = {
     .parent = TYPE_PCIE_PORT,
     .instance_size = sizeof(PCIESlot),
     .abstract = true,
+    .secure = true,
     .class_init = pcie_slot_class_init,
     .interfaces = (const InterfaceInfo[]) {
         { TYPE_HOTPLUG_HANDLER },
diff --git a/hw/ppc/spapr.c b/hw/ppc/spapr.c
index 54e3cc3cbe4..01d09f05221 100644
--- a/hw/ppc/spapr.c
+++ b/hw/ppc/spapr.c
@@ -4710,6 +4710,7 @@ static const TypeInfo spapr_machine_info = {
     .name          = TYPE_SPAPR_MACHINE,
     .parent        = TYPE_MACHINE,
     .abstract      = true,
+    .secure        = true,
     .instance_size = sizeof(SpaprMachineState),
     .instance_init = spapr_instance_init,
     .instance_finalize = spapr_machine_finalizefn,
diff --git a/hw/ppc/spapr_vio.c b/hw/ppc/spapr_vio.c
index 3f05081bada..d7b2a0d71a6 100644
--- a/hw/ppc/spapr_vio.c
+++ b/hw/ppc/spapr_vio.c
@@ -635,6 +635,7 @@ static const TypeInfo spapr_vio_type_info = {
     .parent = TYPE_DEVICE,
     .instance_size = sizeof(SpaprVioDevice),
     .abstract = true,
+    .secure = true,
     .class_size = sizeof(SpaprVioDeviceClass),
     .class_init = vio_spapr_device_class_init,
 };
diff --git a/hw/s390x/ap-device.c b/hw/s390x/ap-device.c
index 733104403e5..da4f63ed81b 100644
--- a/hw/s390x/ap-device.c
+++ b/hw/s390x/ap-device.c
@@ -27,6 +27,7 @@ static const TypeInfo ap_device_info = {
     .class_size = sizeof(DeviceClass),
     .class_init = ap_class_init,
     .abstract = true,
+    .secure = true,
 };
 
 static void ap_device_register(void)
diff --git a/hw/s390x/ccw-device.c b/hw/s390x/ccw-device.c
index 54766f53e18..fb317fbc15a 100644
--- a/hw/s390x/ccw-device.c
+++ b/hw/s390x/ccw-device.c
@@ -126,6 +126,7 @@ static const TypeInfo ccw_device_info = {
     .class_size = sizeof(CCWDeviceClass),
     .class_init = ccw_device_class_init,
     .abstract = true,
+    .secure = true,
 };
 
 static void ccw_device_register(void)
diff --git a/hw/s390x/event-facility.c b/hw/s390x/event-facility.c
index 184c469bd39..b523ec1e9b8 100644
--- a/hw/s390x/event-facility.c
+++ b/hw/s390x/event-facility.c
@@ -485,6 +485,7 @@ static const TypeInfo sclp_event_type_info = {
     .class_init = event_class_init,
     .class_size = sizeof(SCLPEventClass),
     .abstract = true,
+    .secure = true,
 };
 
 static void register_types(void)
diff --git a/hw/s390x/s390-ccw.c b/hw/s390x/s390-ccw.c
index 10c81a4c893..2835346ddf5 100644
--- a/hw/s390x/s390-ccw.c
+++ b/hw/s390x/s390-ccw.c
@@ -191,6 +191,7 @@ static const TypeInfo s390_ccw_info = {
     .class_size    = sizeof(S390CCWDeviceClass),
     .class_init    = s390_ccw_class_init,
     .abstract      = true,
+    .secure        = true,
 };
 
 static void register_s390_ccw_type(void)
diff --git a/hw/s390x/s390-virtio-ccw.c b/hw/s390x/s390-virtio-ccw.c
index 214445c018f..11a92c3648c 100644
--- a/hw/s390x/s390-virtio-ccw.c
+++ b/hw/s390x/s390-virtio-ccw.c
@@ -949,6 +949,7 @@ static const TypeInfo ccw_machine_info = {
     .name          = TYPE_S390_CCW_MACHINE,
     .parent        = TYPE_MACHINE,
     .abstract      = true,
+    .secure        = true,
     .instance_size = sizeof(S390CcwMachineState),
     .instance_init = s390_machine_initfn,
     .class_size = sizeof(S390CcwMachineClass),
diff --git a/hw/s390x/virtio-ccw-input.c b/hw/s390x/virtio-ccw-input.c
index 532f230617d..1ada4caa15f 100644
--- a/hw/s390x/virtio-ccw-input.c
+++ b/hw/s390x/virtio-ccw-input.c
@@ -96,6 +96,7 @@ static const TypeInfo virtio_ccw_input = {
     .instance_size = sizeof(VirtIOInputCcw),
     .class_init    = virtio_ccw_input_class_init,
     .abstract = true,
+    .secure = true,
 };
 
 static const TypeInfo virtio_ccw_input_hid = {
@@ -103,6 +104,7 @@ static const TypeInfo virtio_ccw_input_hid = {
     .parent        = TYPE_VIRTIO_INPUT_CCW,
     .instance_size = sizeof(VirtIOInputHIDCcw),
     .abstract = true,
+    .secure = true,
 };
 
 static const TypeInfo virtio_ccw_keyboard = {
diff --git a/hw/s390x/virtio-ccw-md.c b/hw/s390x/virtio-ccw-md.c
index 70dbea819ad..bc49578ce42 100644
--- a/hw/s390x/virtio-ccw-md.c
+++ b/hw/s390x/virtio-ccw-md.c
@@ -140,6 +140,7 @@ static const TypeInfo virtio_ccw_md_info = {
     .instance_size = sizeof(VirtIOMDCcw),
     .class_size = sizeof(VirtIOMDCcwClass),
     .abstract = true,
+    .secure = true,
     .interfaces = (const InterfaceInfo[]) {
         { TYPE_MEMORY_DEVICE },
         { }
diff --git a/hw/s390x/virtio-ccw.c b/hw/s390x/virtio-ccw.c
index 11441e56c1a..b169c5fb0e7 100644
--- a/hw/s390x/virtio-ccw.c
+++ b/hw/s390x/virtio-ccw.c
@@ -1291,6 +1291,7 @@ static const TypeInfo virtio_ccw_device_info = {
     .class_init = virtio_ccw_device_class_init,
     .class_size = sizeof(VirtIOCCWDeviceClass),
     .abstract = true,
+    .secure = true,
 };
 
 /* virtio-ccw-bus */
diff --git a/hw/scsi/scsi-bus.c b/hw/scsi/scsi-bus.c
index b4c38c083e1..4381f15fdb6 100644
--- a/hw/scsi/scsi-bus.c
+++ b/hw/scsi/scsi-bus.c
@@ -2031,6 +2031,7 @@ static const TypeInfo scsi_device_type_info = {
     .parent = TYPE_DEVICE,
     .instance_size = sizeof(SCSIDevice),
     .abstract = true,
+    .secure = true,
     .class_size = sizeof(SCSIDeviceClass),
     .class_init = scsi_device_class_init,
     .instance_init = scsi_dev_instance_init,
diff --git a/hw/scsi/scsi-disk.c b/hw/scsi/scsi-disk.c
index ce43ddf6c06..f56d5f7cd72 100644
--- a/hw/scsi/scsi-disk.c
+++ b/hw/scsi/scsi-disk.c
@@ -3267,6 +3267,7 @@ static const TypeInfo scsi_disk_base_info = {
     .instance_size = sizeof(SCSIDiskState),
     .class_size    = sizeof(SCSIDiskClass),
     .abstract      = true,
+    .secure        = true,
 };
 
 #define DEFINE_SCSI_DISK_PROPERTIES()                                   \
diff --git a/hw/scsi/vhost-scsi-common.c b/hw/scsi/vhost-scsi-common.c
index e546a6dc755..479e9bd452d 100644
--- a/hw/scsi/vhost-scsi-common.c
+++ b/hw/scsi/vhost-scsi-common.c
@@ -164,6 +164,7 @@ static const TypeInfo vhost_scsi_common_info = {
     .parent = TYPE_VIRTIO_SCSI_COMMON,
     .instance_size = sizeof(VHostSCSICommon),
     .abstract = true,
+    .secure = true,
 };
 
 static void virtio_register_types(void)
diff --git a/hw/scsi/virtio-scsi.c b/hw/scsi/virtio-scsi.c
index ef5cc7a6ce8..bff31a745e7 100644
--- a/hw/scsi/virtio-scsi.c
+++ b/hw/scsi/virtio-scsi.c
@@ -1448,6 +1448,7 @@ static const TypeInfo virtio_scsi_common_info = {
     .parent = TYPE_VIRTIO_DEVICE,
     .instance_size = sizeof(VirtIOSCSICommon),
     .abstract = true,
+    .secure = true,
     .class_init = virtio_scsi_common_class_init,
 };
 
diff --git a/hw/usb/bus.c b/hw/usb/bus.c
index 5cc5ffec33a..e57373791e8 100644
--- a/hw/usb/bus.c
+++ b/hw/usb/bus.c
@@ -734,6 +734,7 @@ static const TypeInfo usb_device_type_info = {
     .instance_size = sizeof(USBDevice),
     .instance_init = usb_device_instance_init,
     .abstract = true,
+    .secure = true,
     .class_size = sizeof(USBDeviceClass),
     .class_init = usb_device_class_init,
 };
diff --git a/hw/usb/dev-hid.c b/hw/usb/dev-hid.c
index f363449f53e..7fa9a4b0108 100644
--- a/hw/usb/dev-hid.c
+++ b/hw/usb/dev-hid.c
@@ -790,6 +790,7 @@ static const TypeInfo usb_hid_type_info = {
     .parent = TYPE_USB_DEVICE,
     .instance_size = sizeof(USBHIDState),
     .abstract = true,
+    .secure = true,
     .class_init = usb_hid_class_initfn,
 };
 
diff --git a/hw/usb/dev-smartcard-reader.c b/hw/usb/dev-smartcard-reader.c
index d6d684c27c4..210ad2a179c 100644
--- a/hw/usb/dev-smartcard-reader.c
+++ b/hw/usb/dev-smartcard-reader.c
@@ -1801,6 +1801,7 @@ static const TypeInfo ccid_card_type_info = {
     .parent = TYPE_DEVICE,
     .instance_size = sizeof(CCIDCardState),
     .abstract = true,
+    .secure = true,
     .class_size = sizeof(CCIDCardClass),
     .class_init = ccid_card_class_init,
 };
diff --git a/hw/usb/dev-storage.c b/hw/usb/dev-storage.c
index 040cf150518..639b4d29c31 100644
--- a/hw/usb/dev-storage.c
+++ b/hw/usb/dev-storage.c
@@ -607,6 +607,7 @@ static const TypeInfo usb_storage_dev_type_info = {
     .parent = TYPE_USB_DEVICE,
     .instance_size = sizeof(MSDState),
     .abstract = true,
+    .secure = true,
     .class_init = usb_msd_class_initfn_common,
 };
 
diff --git a/hw/usb/hcd-xhci-pci.c b/hw/usb/hcd-xhci-pci.c
index a3615b29fbd..5d0fd851ca3 100644
--- a/hw/usb/hcd-xhci-pci.c
+++ b/hw/usb/hcd-xhci-pci.c
@@ -266,6 +266,7 @@ static const TypeInfo xhci_pci_info = {
     .class_init    = xhci_class_init,
     .instance_init = xhci_instance_init,
     .abstract      = true,
+    .secure        = true,
     .interfaces = (const InterfaceInfo[]) {
         { INTERFACE_PCIE_DEVICE },
         { INTERFACE_CONVENTIONAL_PCI_DEVICE },
diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
index cb7cc011fcc..698c410b87d 100644
--- a/hw/vfio/pci.c
+++ b/hw/vfio/pci.c
@@ -3861,6 +3861,7 @@ static const TypeInfo vfio_pci_device_info = {
     .parent = TYPE_PCI_DEVICE,
     .instance_size = sizeof(VFIOPCIDevice),
     .abstract = true,
+    .secure = true,
     .class_init = vfio_pci_device_class_init,
     .interfaces = (const InterfaceInfo[]) {
         { INTERFACE_PCIE_DEVICE },
diff --git a/hw/virtio/vhost-user-base.c b/hw/virtio/vhost-user-base.c
index 3cb59fc1739..5b059276b47 100644
--- a/hw/virtio/vhost-user-base.c
+++ b/hw/virtio/vhost-user-base.c
@@ -427,7 +427,8 @@ static const TypeInfo vub_types[] = {
         .instance_size = sizeof(VHostUserBase),
         .class_init = vub_class_init,
         .class_size = sizeof(VHostUserBaseClass),
-        .abstract = true
+        .abstract = true,
+        .secure = true,
     }
 };
 
diff --git a/hw/virtio/vhost-vsock-common.c b/hw/virtio/vhost-vsock-common.c
index 4ef037627b5..273e22c1d49 100644
--- a/hw/virtio/vhost-vsock-common.c
+++ b/hw/virtio/vhost-vsock-common.c
@@ -309,6 +309,7 @@ static const TypeInfo vhost_vsock_common_info = {
     .instance_size = sizeof(VHostVSockCommon),
     .class_init = vhost_vsock_common_class_init,
     .abstract = true,
+    .secure = true,
 };
 
 static void vhost_vsock_common_register_types(void)
diff --git a/hw/virtio/virtio-bus.c b/hw/virtio/virtio-bus.c
index 9b545acda31..9bf62a7060e 100644
--- a/hw/virtio/virtio-bus.c
+++ b/hw/virtio/virtio-bus.c
@@ -363,6 +363,7 @@ static const TypeInfo virtio_bus_info = {
     .parent = TYPE_BUS,
     .instance_size = sizeof(VirtioBusState),
     .abstract = true,
+    .secure = true,
     .class_size = sizeof(VirtioBusClass),
     .class_init = virtio_bus_class_init
 };
diff --git a/hw/virtio/virtio-input-pci.c b/hw/virtio/virtio-input-pci.c
index cd356084606..3605f990fde 100644
--- a/hw/virtio/virtio-input-pci.c
+++ b/hw/virtio/virtio-input-pci.c
@@ -117,6 +117,7 @@ static const TypeInfo virtio_input_pci_info = {
     .instance_size = sizeof(VirtIOInputPCI),
     .class_init    = virtio_input_pci_class_init,
     .abstract      = true,
+    .secure        = true,
 };
 
 static const TypeInfo virtio_input_hid_pci_info = {
@@ -124,6 +125,7 @@ static const TypeInfo virtio_input_hid_pci_info = {
     .parent        = TYPE_VIRTIO_INPUT_PCI,
     .instance_size = sizeof(VirtIOInputHIDPCI),
     .abstract      = true,
+    .secure        = true,
 };
 
 static const VirtioPCIDeviceTypeInfo virtio_keyboard_pci_info = {
diff --git a/hw/virtio/virtio-md-pci.c b/hw/virtio/virtio-md-pci.c
index 97ea0ec7b31..ef6e51937fd 100644
--- a/hw/virtio/virtio-md-pci.c
+++ b/hw/virtio/virtio-md-pci.c
@@ -138,6 +138,7 @@ static const TypeInfo virtio_md_pci_info = {
     .instance_size = sizeof(VirtIOMDPCI),
     .class_size = sizeof(VirtIOMDPCIClass),
     .abstract = true,
+    .secure = true,
     .interfaces = (const InterfaceInfo[]) {
         { TYPE_MEMORY_DEVICE },
         { }
diff --git a/hw/virtio/virtio-pci.c b/hw/virtio/virtio-pci.c
index 9ff8b63d090..e776eafa03c 100644
--- a/hw/virtio/virtio-pci.c
+++ b/hw/virtio/virtio-pci.c
@@ -2464,6 +2464,7 @@ static const TypeInfo virtio_pci_info = {
     .class_init    = virtio_pci_class_init,
     .class_size    = sizeof(VirtioPCIClass),
     .abstract      = true,
+    .secure        = true,
 };
 
 static const Property virtio_pci_generic_properties[] = {
@@ -2516,6 +2517,7 @@ virtio_pci_types_register_internal(const VirtioPCIDeviceTypeInfo *t,
         .instance_finalize = t->instance_finalize,
         .class_size    = t->class_size,
         .abstract      = true,
+        .secure        = secure,
         .interfaces    = t->interfaces,
     };
     TypeInfo generic_type_info = {
@@ -2536,6 +2538,7 @@ virtio_pci_types_register_internal(const VirtioPCIDeviceTypeInfo *t,
         base_name = g_strdup_printf("%s-base-type", t->generic_name);
         base_type_info.name = base_name;
         base_type_info.class_init = virtio_pci_generic_class_init;
+        base_type_info.secure = secure;
 
         generic_type_info.parent = base_name;
         generic_type_info.class_init = virtio_pci_base_class_init;
@@ -2674,6 +2677,7 @@ static const TypeInfo virtio_pci_bus_info = {
     .instance_size = sizeof(VirtioPCIBusState),
     .class_size    = sizeof(VirtioPCIBusClass),
     .class_init    = virtio_pci_bus_class_init,
+    .secure        = true,
 };
 
 static void virtio_pci_register_types(void)
diff --git a/hw/virtio/virtio.c b/hw/virtio/virtio.c
index c9f9e5b5116..502b6dab533 100644
--- a/hw/virtio/virtio.c
+++ b/hw/virtio/virtio.c
@@ -4706,6 +4706,7 @@ static const TypeInfo virtio_device_info = {
     .class_init = virtio_device_class_init,
     .instance_finalize = virtio_device_instance_finalize,
     .abstract = true,
+    .secure = true,
     .class_size = sizeof(VirtioDeviceClass),
 };
 
diff --git a/hw/xen/xen-bus.c b/hw/xen/xen-bus.c
index b75ce7f0957..4aba561b5bf 100644
--- a/hw/xen/xen-bus.c
+++ b/hw/xen/xen-bus.c
@@ -1142,6 +1142,7 @@ static const TypeInfo xen_device_type_info = {
     .parent = TYPE_DEVICE,
     .instance_size = sizeof(XenDevice),
     .abstract = true,
+    .secure = true,
     .class_size = sizeof(XenDeviceClass),
     .class_init = xen_device_class_init,
 };
diff --git a/hw/xen/xen-pvh-common.c b/hw/xen/xen-pvh-common.c
index ca3326156f6..4337308c0e3 100644
--- a/hw/xen/xen-pvh-common.c
+++ b/hw/xen/xen-pvh-common.c
@@ -509,6 +509,7 @@ static const TypeInfo xen_pvh_info = {
     .name = TYPE_XEN_PVH_MACHINE,
     .parent = TYPE_MACHINE,
     .abstract = true,
+    .secure = true,
     .instance_size = sizeof(XenPVHMachineState),
     .instance_init = xen_pvh_instance_init,
     .class_size = sizeof(XenPVHMachineClass),
diff --git a/qom/object.c b/qom/object.c
index 9276b7a4351..e9ddc0d7577 100644
--- a/qom/object.c
+++ b/qom/object.c
@@ -3230,6 +3230,7 @@ static void __attribute__((constructor)) register_types(void)
         .name = TYPE_INTERFACE,
         .class_size = sizeof(InterfaceClass),
         .abstract = true,
+        .secure = true,
     };
 
     static const TypeInfo object_info = {
@@ -3237,6 +3238,7 @@ static void __attribute__((constructor)) register_types(void)
         .instance_size = sizeof(Object),
         .class_init = object_class_init,
         .abstract = true,
+        .secure = true,
     };
 
     type_table = g_hash_table_new(g_str_hash, g_str_equal);
diff --git a/system/memory.c b/system/memory.c
index 56c5dd6c8ab..34103b14398 100644
--- a/system/memory.c
+++ b/system/memory.c
@@ -3657,6 +3657,7 @@ static const TypeInfo memory_region_info = {
     .instance_size      = sizeof(MemoryRegion),
     .instance_init      = memory_region_initfn,
     .instance_finalize  = memory_region_finalize,
+    .secure             = true,
 };
 
 static const TypeInfo iommu_memory_region_info = {
@@ -3666,6 +3667,7 @@ static const TypeInfo iommu_memory_region_info = {
     .instance_size      = sizeof(IOMMUMemoryRegion),
     .instance_init      = iommu_memory_region_initfn,
     .abstract           = true,
+    .secure             = true,
 };
 
 static void memory_register_types(void)
-- 
2.56.1


