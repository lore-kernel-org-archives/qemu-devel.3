Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B630606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 00:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nyG36Api
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaifr-000834-7A; Mon, 07 Dec 2026 19:03:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gustavogyn@gmail.com>)
 id 1xaifp-00082k-Fq
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 19:03:13 -0500
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <gustavogyn@gmail.com>)
 id 1xaifn-00063Y-CA
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 19:03:13 -0500
Received: by mail-dl1-x1229.google.com with SMTP id
 a92af1059eb24-1b5ade5e0c1so6556271c88.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 16:03:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796688190; x=1797292990; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=egCJJeUyE9yXgmhACpQ445c0D2taejn9j2pxupi1oE8=;
 b=nyG36Api+Sv0m0OMiqtwlLpFLRCNYXvMddwgX4+f3pJKKv8bGU8RLfKQSEw6ZErI2M
 84kgF5sOPBV88Rc80RJJf/X2fw2IjC5AXgH8GyXaAhH+fNPc4Eo1l1kExBAVDwpaVxYr
 kfTR4rmfmCxQTm6IZmmI754NPXswiPh3X24JnPAoS3aNVkFxilOf8qIxh6WnjYtbI91Y
 P7IaTtSgliZjJpSzvJ95tYSJO2Pcc92GlBfvbt5NeXY71EC1bz0OYpXD/234g4Erjch4
 HWp+uIeLv+wkrtVYm4PpgNF1amubfI1bd8ypsMuqItg29M3cpLY3EHuUWqygJ6krfgZA
 3Bcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796688190; x=1797292990;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=egCJJeUyE9yXgmhACpQ445c0D2taejn9j2pxupi1oE8=;
 b=nhtyP31qfmPbD1iLMaqQxhUdOoK/HL/z1R98FlekIY+z31j/riIOihiQdgAKKgXF5C
 LEPA5E33X/P6EuvEzMklUCqm09QKKF/VMvEAZR/sl10G2tcLwSiN7pSaHycIMs+GulJv
 W7YJJ+lndVOVCyC1/tdgleSb3O0BOLhFsDt6mDchyuEf3ASs53AX6ac1e2jVkZhENPcB
 mvwNAfHUi8Zvu+3MNLjUMgGB1hQ+mo67izuoMxLwzBl5EhNZJCETQRoHEc5BdoXVqzNJ
 OhAMl1OUo8kyaDOKsOsEDY+p9EuLJ5lW0k6rdN6sqCTlf87NNEoncqYuCix95EXWdoYD
 UrUA==
X-Gm-Message-State: APuU4Z+wEE1H7m21bZSlzySMj+Jf6zwQmaijKguWs4DHHyZUKxpWw/W/
 HccBztEBJ71Lpm/db+zoQI7urdCdnmQkf1X9RRTUzMfWzJPje4d0xm7vqQqoO+fi
X-Gm-Gg: AZFdTZcyBDpwAVdvNaMB2/tRUNsgFm2KQvHXl+LJLCpFJdMwCbzCL1vhnDBMvk6DMk7
 fuUpA2e6VfzpePlLMsWlmDSusMjIwJ860DxSJHNxoorkyxMGPNWwyD7+JL1tknl27gSlPPOdSj0
 6HM+JvEw3mqvb9WRVZoLayQ3yjXhtX9fF2LRp9INt7HqZynV2bMAs/zz2oLNktSnIh0T29vBM5b
 0g51ZDhhAfatpbItsBvBZu4c49Ll8Rs9rOfbWVlBcz1rb4SUAn4jF2DGITcHr9I8tXi+13NiUht
 tMduZ84hw4O7jXGeEJIBhcVFtpu/w5oCkEUpQS4JLkOJZQPAO9yVXmHeZAVLbzZQSsjriA8iu5D
 qVFcgr5qtMGH/cu/CzJd9Ce4ZLRcpxm5W8pF9GF4e7jO69ZWSflFrNFcg3nEMU52eUXL7tRyUO2
 gTwyra3ST/YV1fm1FTdvY5xn+a/OjzN/0UAk5ZVu8dFr7TMFCkXLG1iZFTbkfkWgeqv3HZ+1XGm
 JiWYiN9vXjF2+Kf/rB8z4ia/Qrb/WW7yIpJCn3CeKOYe55oUambMMlQAAP6cs1Ym/Hsp7LRWX3W
 3whMzmHZvqoxEkyXSvcR418F6IrYs7eBiQ1sKnY2qzM8KC/B+r9xFxCKTnM=
X-Received: by 2002:a05:7022:b1d0:10b0:141:5281:8a41 with SMTP id
 a92af1059eb24-1b5d70c4758mr10935924c88.9.1796688189666; 
 Mon, 07 Dec 2026 16:03:09 -0800 (PST)
Received: from [127.0.1.1] ([200.9.19.104]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6487115sm37244485c88.15.2026.12.07.16.03.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 16:03:09 -0800 (PST)
From: "Gustavo A." <gustavogyn@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>,
 =?utf-8?q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Subject: [PATCH v5 3/3] vfio/pci: Wait for NVIDIA GB202 FSP readiness after
 reset
Date: Mon, 07 Dec 2026 21:02:32 -0300
Message-ID: <179668815252.363858.10003438535287970294@gmail.com>
In-Reply-To: <179668815252.363858.34927632608875240@gmail.com>
References: <179668815252.363858.34927632608875240@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1229;
 envelope-from=gustavogyn@gmail.com; helo=mail-dl1-x1229.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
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
---
 hw/vfio/pci-quirks.c | 118 +++++++++++++++++++++++++++++++++++++++++++
 hw/vfio/pci.c        |  16 ++++++
 hw/vfio/pci.h        |   2 +
 hw/vfio/trace-events |   1 +
 4 files changed, 137 insertions(+)

diff --git a/hw/vfio/pci-quirks.c b/hw/vfio/pci-quirks.c
index a38a0e7..d146658 100644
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
index 2aa6615..8919139 100644
--- a/hw/vfio/pci.c
+++ b/hw/vfio/pci.c
@@ -3814,6 +3814,16 @@ post_reset:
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
@@ -3912,6 +3922,8 @@ static const Property vfio_pci_properties[] = {
     DEFINE_PROP_BOOL("migration-events", VFIOPCIDevice,
                      vbasedev.migration_events, false),
     DEFINE_PROP_BOOL("x-no-mmap", VFIOPCIDevice, vbasedev.no_mmap, false),
+    DEFINE_PROP_BOOL("x-no-nvidia-fsp-wait", VFIOPCIDevice,
+                     no_nvidia_fsp_wait, false),
     DEFINE_PROP_BOOL("x-balloon-allowed", VFIOPCIDevice,
                      vbasedev.ram_block_discard_allowed, false),
     DEFINE_PROP_BOOL("x-no-kvm-intx", VFIOPCIDevice, no_kvm_intx, false),
@@ -3958,6 +3970,7 @@ static void vfio_pci_class_init(ObjectClass *klass, const void *data)
     ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     rc->phases.hold = vfio_pci_reset_hold;
+    rc->phases.exit = vfio_pci_reset_exit;
     device_class_set_props(dc, vfio_pci_properties);
     object_class_property_add_str(klass, "fd", NULL, vfio_pci_set_fd);
     dc->vmsd = &vfio_cpr_pci_vmstate;
@@ -4111,6 +4124,9 @@ static void vfio_pci_class_init(ObjectClass *klass, const void *data)
                                           "host kernel reports ATS as unavailable for this device. "
                                           "'auto' masks ATS only when the host kernel reports "
                                           "ATS as unavailable");
+    object_class_property_set_description(klass, /* 12.0 */
+                                          "x-no-nvidia-fsp-wait",
+                                          "Disable waiting for NVIDIA GB202 FSP firmware readiness after reset");
 }
 
 static const TypeInfo vfio_pci_info = {
diff --git a/hw/vfio/pci.h b/hw/vfio/pci.h
index a863696..473e1ac 100644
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
@@ -260,6 +261,7 @@ void vfio_bar_quirk_setup(VFIOPCIDevice *vdev, int nr);
 void vfio_bar_quirk_exit(VFIOPCIDevice *vdev, int nr);
 void vfio_bar_quirk_finalize(VFIOPCIDevice *vdev, int nr);
 void vfio_setup_resetfn_quirk(VFIOPCIDevice *vdev);
+void vfio_pci_gb202_wait_ready(VFIOPCIDevice *vdev);
 bool vfio_add_virt_caps(VFIOPCIDevice *vdev, Error **errp);
 void vfio_rom_quirk_setup(VFIOPCIDevice *vdev);
 void vfio_quirk_reset(VFIOPCIDevice *vdev);
diff --git a/hw/vfio/trace-events b/hw/vfio/trace-events
index bfdaf22..7c64373 100644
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


