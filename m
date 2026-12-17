Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 843C060A2603
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 16:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KZ2YKF0v
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeDvv-00046t-Qe; Thu, 17 Dec 2026 11:02:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xeDvu-00046M-4r
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:02:18 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xeDvo-0002pO-Lv
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:02:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797523329;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=LAoJ54EFtJqj8O1Az/QnWN+a1lmv0AKBmTH+nQ0NMhY=;
 b=KZ2YKF0vL5/HmshqCdHKgi5OZfJEynt3TMsgMoEk2SXGVeIPIIq7wj6k4K0yuTM4fRuQuM
 Z/lpYZymPsqzE+xJaM7n96SKjLb+Vi4SnKMKpAxm75fgRYXgKazFjpkWvyM1X196Pyu4fR
 EchqQqQL2AphFwCaw8L4O4eGCf+JwoM=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-253-eNFZQWQAM_WfEKpwfo3SIg-1; Thu,
 17 Dec 2026 15:23:17 +0000
X-MC-Unique: eNFZQWQAM_WfEKpwfo3SIg-1
X-Mimecast-MFC-AGG-ID: eNFZQWQAM_WfEKpwfo3SIg_1797520997
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 04CA51800548; Thu, 17 Dec 2026 15:23:17 +0000 (UTC)
Received: from circe.redhat.com (unknown [10.44.32.26])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 6F619180034D; Thu, 17 Dec 2026 15:23:15 +0000 (UTC)
From: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
To: qemu-devel@nongnu.org
Cc: "Gustavo A." <gustavogyn@gmail.com>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
Subject: [PULL 11/15] vfio/pci: Wait for NVIDIA GB202 FSP readiness after reset
Date: Thu, 17 Dec 2026 16:22:37 +0100
Message-ID: <20261217152241.75079-12-clg@redhat.com>
In-Reply-To: <20261217152241.75079-1-clg@redhat.com>
References: <20261217152241.75079-1-clg@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gustavo A." <gustavogyn@gmail.com>

A GB202 card (RTX 5090, 10de:2b85) assigned to a guest can come up
with a blank console. Tested on a Linux 7.3 host (x86_64, KVM + VFIO)
passing through an RTX 5090 to a Linux/Windows 11 guest (UEFI/OVMF).
Seen on both cold VM boot and guest warm reboot when huge BAR
mappings (1G BAR1) let the guest reach the GPU fast enough to race
the GPU's firmware boot.

According to NVIDIA's open-gpu-kernel-modules driver [1], on
Blackwell the boot FSM runs the Firmware Security Processor (FSP)
out of chip reset, and until the FSP has completed boot it keeps
the card's BARs firewalled. A guest that reaches the card in this
window gets blocked accesses.

Wait for the FSP/GPU firmware during the reset exit phase, once any
shared bus resets from the hold phase have finished.

For matching devices, poll config space until MMIO is unblocked.
Then temporarily enable memory decoding with a 1-byte raw config
write to preserve the high byte of PCI_COMMAND. Poll BAR0 until the
firmware reports ready, then restore PCI_COMMAND. If an error or
timeout occurs, log it and keep the VM running.

The wait is bounded at 5s, matching the timeout in NVIDIA's driver.
It can be disabled by a new "x-no-nvidia-fsp-wait" property.

[1] https://github.com/NVIDIA/open-gpu-kernel-modules/

Link: https://github.com/NVIDIA/open-gpu-kernel-modules/blob/e6a2e01579fbbd1ca2ed43fef2ee2589e9bd8bd9/src/nvidia/src/kernel/gpu/fsp/arch/blackwell/kern_fsp_gb202.c
Link: https://github.com/NVIDIA/open-gpu-kernel-modules/blob/e6a2e01579fbbd1ca2ed43fef2ee2589e9bd8bd9/src/nvidia/src/kernel/gpu/bif/arch/blackwell/kernel_bif_gb202.c
AI-used-for: code (prototype)
Signed-off-by: Gustavo A. <gustavogyn@gmail.com>
Reviewed-by: Cédric Le Goater <clg@redhat.com>
Link: https://lore.kernel.org/qemu-devel/179668815252.363858.10003438535287970294@gmail.com
Signed-off-by: Cédric Le Goater <clg@redhat.com>
---
 hw/vfio/pci.h        |   2 +
 hw/vfio/pci-quirks.c | 118 +++++++++++++++++++++++++++++++++++++++++++
 hw/vfio/pci.c        |  16 ++++++
 hw/vfio/trace-events |   1 +
 4 files changed, 137 insertions(+)

diff --git a/hw/vfio/pci.h b/hw/vfio/pci.h
index 17e356aef060..51d31025f5cf 100644
--- a/hw/vfio/pci.h
+++ b/hw/vfio/pci.h
@@ -179,6 +179,7 @@ struct VFIOPCIDevice {
     bool no_kvm_msi;
     bool no_kvm_msix;
     bool no_geforce_quirks;
+    bool no_nvidia_fsp_wait;
     bool no_kvm_ioeventfd;
     bool no_vfio_ioeventfd;
     bool enable_ramfb;
@@ -279,6 +280,7 @@ void vfio_bar_quirk_setup(VFIOPCIDevice *vdev, int nr);
 void vfio_bar_quirk_exit(VFIOPCIDevice *vdev, int nr);
 void vfio_bar_quirk_finalize(VFIOPCIDevice *vdev, int nr);
 void vfio_setup_resetfn_quirk(VFIOPCIDevice *vdev);
+void vfio_pci_gb202_wait_ready(VFIOPCIDevice *vdev);
 bool vfio_add_virt_caps(VFIOPCIDevice *vdev, Error **errp);
 void vfio_rom_quirk_setup(VFIOPCIDevice *vdev);
 void vfio_quirk_reset(VFIOPCIDevice *vdev);
diff --git a/hw/vfio/pci-quirks.c b/hw/vfio/pci-quirks.c
index da5836edeb21..c789c105b981 100644
--- a/hw/vfio/pci-quirks.c
+++ b/hw/vfio/pci-quirks.c
@@ -18,6 +18,7 @@
 #include "qemu/main-loop.h"
 #include "qemu/module.h"
 #include "qemu/range.h"
+#include "qemu/timer.h"
 #include "qapi/error.h"
 #include "qapi/visitor.h"
 #include <sys/ioctl.h>
@@ -1354,6 +1355,123 @@ out:
     return ret;
 }
 
+#define NVIDIA_GB202_BAR_FIREWALL 0x2b8
+#define NVIDIA_GB202_BAR_BLOCKED BIT(24)
+#define NVIDIA_GB202_FSP_STATUS 0xad00bc
+#define NVIDIA_GB202_FSP_READY 0xff
+
+static int vfio_gb202_poll(VFIODevice *vbasedev, uint8_t region, off_t offset,
+                           uint32_t mask, uint32_t expected, int64_t deadline)
+{
+    for (;;) {
+        int64_t remaining;
+        uint32_t value;
+        int ret;
+
+        ret = vbasedev->io_ops->region_read(vbasedev, region, offset,
+                                            sizeof(value), &value);
+
+        if (ret != sizeof(value)) {
+            return ret < 0 ? ret : -EIO;
+        }
+
+        if ((le32_to_cpu(value) & mask) == expected) {
+            return 0;
+        }
+
+        remaining = deadline - qemu_clock_get_ms(QEMU_CLOCK_REALTIME);
+
+        if (remaining <= 0) {
+            return -ETIMEDOUT;
+        }
+
+        g_usleep(MIN(remaining, 10) * 1000);
+    }
+}
+
+void vfio_pci_gb202_wait_ready(VFIOPCIDevice *vdev)
+{
+    VFIODevice *vbasedev = &vdev->vbasedev;
+    VFIORegion *bar0 = &vdev->bars[0].region;
+    int64_t deadline;
+    uint8_t orig_cmd, cmd;
+    bool restore_decode = false;
+    int ret;
+
+    if (!vfio_pci_is(vdev, PCI_VENDOR_ID_NVIDIA, 0x2b85) || vbasedev->mdev) {
+        return;
+    }
+
+    if (vdev->config_size < NVIDIA_GB202_BAR_FIREWALL + sizeof(uint32_t)) {
+        error_report("vfio %s: config space too small", vbasedev->name);
+        return;
+    }
+
+    if (vdev->bars[0].ioport || !(bar0->flags & VFIO_REGION_INFO_FLAG_READ)) {
+        error_report("vfio %s: BAR0 not readable MMIO", vbasedev->name);
+        return;
+    }
+
+    if (bar0->size < NVIDIA_GB202_FSP_STATUS + sizeof(uint32_t)) {
+        error_report("vfio %s: BAR0 too small", vbasedev->name);
+        return;
+    }
+
+    deadline = qemu_clock_get_ms(QEMU_CLOCK_REALTIME) + 5000;
+    ret = vfio_gb202_poll(vbasedev, VFIO_PCI_CONFIG_REGION_INDEX,
+                          NVIDIA_GB202_BAR_FIREWALL, NVIDIA_GB202_BAR_BLOCKED,
+                          0, deadline);
+
+    if (ret) {
+        goto out;
+    }
+
+    ret = vfio_pci_config_space_read(vdev, PCI_COMMAND, sizeof(orig_cmd),
+                                     &orig_cmd);
+
+    if (ret != sizeof(orig_cmd)) {
+        ret = ret < 0 ? ret : -EIO;
+        goto out;
+    }
+
+    if (!(orig_cmd & PCI_COMMAND_MEMORY)) {
+        cmd = orig_cmd | PCI_COMMAND_MEMORY;
+        ret = vfio_pci_config_space_write(vdev, PCI_COMMAND, sizeof(cmd), &cmd);
+
+        if (ret != sizeof(cmd)) {
+            ret = ret < 0 ? ret : -EIO;
+            goto out;
+        }
+
+        restore_decode = true;
+    }
+
+    ret = vfio_gb202_poll(vbasedev, VFIO_PCI_BAR0_REGION_INDEX,
+                          NVIDIA_GB202_FSP_STATUS, UINT32_MAX,
+                          NVIDIA_GB202_FSP_READY, deadline);
+
+out:
+    if (restore_decode) {
+        int restore_ret;
+
+        restore_ret = vfio_pci_config_space_write(vdev, PCI_COMMAND,
+                                                  sizeof(orig_cmd), &orig_cmd);
+
+        if (restore_ret != sizeof(orig_cmd)) {
+            restore_ret = restore_ret < 0 ? restore_ret : -EIO;
+            error_report("vfio %s: failed to restore PCI memory decode: %s",
+                         vbasedev->name, strerror(-restore_ret));
+        }
+    }
+
+    if (ret) {
+        error_report("vfio %s: GB202 FSP readiness wait failed: %s",
+                     vbasedev->name, strerror(-ret));
+    }
+
+    trace_vfio_quirk_nvidia_gb202_reset(vbasedev->name, ret);
+}
+
 void vfio_setup_resetfn_quirk(VFIOPCIDevice *vdev)
 {
     switch (vdev->vendor_id) {
diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
index db0a58b17878..e23085c09cc9 100644
--- a/hw/vfio/pci.c
+++ b/hw/vfio/pci.c
@@ -1270,6 +1270,16 @@ post_reset:
     vfio_pci_post_reset(vdev);
 }
 
+static void vfio_pci_reset_exit(Object *obj, ResetType type)
+{
+    VFIOPCIDevice *vdev = VFIO_PCI_DEVICE(obj);
+
+    if (!vdev->no_nvidia_fsp_wait && !cpr_is_incoming() &&
+        vfio_is_base_display(vdev)) {
+        vfio_pci_gb202_wait_ready(vdev);
+    }
+}
+
 static void vfio_pci_init(Object *obj)
 {
     PCIDevice *pci_dev = PCI_DEVICE(obj);
@@ -1368,6 +1378,8 @@ static const Property vfio_pci_properties[] = {
     DEFINE_PROP_BOOL("migration-events", VFIOPCIDevice,
                      vbasedev.migration_events, false),
     DEFINE_PROP_BOOL("x-no-mmap", VFIOPCIDevice, vbasedev.no_mmap, false),
+    DEFINE_PROP_BOOL("x-no-nvidia-fsp-wait", VFIOPCIDevice,
+                     no_nvidia_fsp_wait, false),
     DEFINE_PROP_BOOL("x-balloon-allowed", VFIOPCIDevice,
                      vbasedev.ram_block_discard_allowed, false),
     DEFINE_PROP_BOOL("x-no-kvm-intx", VFIOPCIDevice, no_kvm_intx, false),
@@ -1414,6 +1426,7 @@ static void vfio_pci_class_init(ObjectClass *klass, const void *data)
     ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     rc->phases.hold = vfio_pci_reset_hold;
+    rc->phases.exit = vfio_pci_reset_exit;
     device_class_set_props(dc, vfio_pci_properties);
     object_class_property_add_str(klass, "fd", NULL, vfio_pci_set_fd);
     dc->vmsd = &vfio_cpr_pci_vmstate;
@@ -1567,6 +1580,9 @@ static void vfio_pci_class_init(ObjectClass *klass, const void *data)
                                           "host kernel reports ATS as unavailable for this device. "
                                           "'auto' masks ATS only when the host kernel reports "
                                           "ATS as unavailable");
+    object_class_property_set_description(klass, /* 12.0 */
+                                          "x-no-nvidia-fsp-wait",
+                                          "Disable waiting for NVIDIA GB202 FSP firmware readiness after reset");
 }
 
 static const TypeInfo vfio_pci_info = {
diff --git a/hw/vfio/trace-events b/hw/vfio/trace-events
index bfdaf229e42b..7c6437399ba5 100644
--- a/hw/vfio/trace-events
+++ b/hw/vfio/trace-events
@@ -80,6 +80,7 @@ vfio_quirk_ati_bonaire_reset_no_smc(const char *name) "%s"
 vfio_quirk_ati_bonaire_reset_timeout(const char *name) "%s"
 vfio_quirk_ati_bonaire_reset_done(const char *name) "%s"
 vfio_quirk_ati_bonaire_reset(const char *name) "%s"
+vfio_quirk_nvidia_gb202_reset(const char *name, int ret) "%s ret %d"
 vfio_ioeventfd_exit(const char *name, uint64_t addr, unsigned size, uint64_t data) "%s+0x%"PRIx64"[%d]:0x%"PRIx64
 vfio_ioeventfd_handler(const char *name, uint64_t addr, unsigned size, uint64_t data) "%s+0x%"PRIx64"[%d] -> 0x%"PRIx64
 vfio_ioeventfd_init(const char *name, uint64_t addr, unsigned size, uint64_t data, bool vfio) "%s+0x%"PRIx64"[%d]:0x%"PRIx64" vfio:%d"
-- 
2.56.1


