Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE24606A31F
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 00:58:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DuJFplK8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaN3Q-0005xM-Kw; Sun, 06 Dec 2026 19:58:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gustavogyn@gmail.com>)
 id 1xaN32-0005oP-Qg
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 19:57:48 -0500
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <gustavogyn@gmail.com>)
 id 1xaN2y-0004mQ-DY
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 19:57:44 -0500
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-38692f62b22so5943907eec.0
 for <qemu-devel@nongnu.org>; Sun, 06 Dec 2026 16:57:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796605058; x=1797209858; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=19fj7t4ZLAKl6KvLJw14rzxzYkOk3SuleEZbWq05QY0=;
 b=DuJFplK82i16rV5JTeroRllEnY2SaVGDrqo+6O/q5xCJszPCtbthJFwrehtVJhER7a
 jyVpmS8S2oE15EZ2+8AMJtBUgaZNGnUuc+471bqSwsKyrVZ5ehmhg0lCoFtMYOcIzDfD
 XjpOS2+1dt0HaeU3izOZ5tw49a6W+21EbK8XUQTrXr+brl9gMhWB6HRpNTOn5YyX++/T
 9ub3xCREG7rzVNqQuC6e29ZVYggcup6xx28a4+yiRDiuugYIJXgHG19ei8T/QV6HbsEd
 u7RFFLQXC6vuvrGqUKOtoXXQWz6DVRb4XbhxtD0cEO6KDdI3ODqrTds47VrNLr/m5i3q
 P4iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796605058; x=1797209858;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=19fj7t4ZLAKl6KvLJw14rzxzYkOk3SuleEZbWq05QY0=;
 b=lI7JIaiyIv9q+UZlB1HzqXnN6a2esp+zrhoW769fVVdNZ7yUVE7c8ZaEnhIki6f/+J
 Fu0yKNw9OZ8PFYGPc0rs+AJdQ4+lexAO+03uo1zhsRg26UF6j25z5L/DxeFF8QJ81O0r
 cd3mequjMVaaPKbWqqUhz6d8q3O2Q3+RnKTxAcK1UnDvn4NK78uL194+hh5n+hK/cnTB
 IbDrIpAIvuS2ixiPaBCi1bfJ3aoiU/LpQMC34vQr9eYGbjv5lQN8fDgHBKyFrU5opykz
 e5wUSCP8q2kkV/xH4R+936ptOo7jtD6Un6IhQtSKcmPCrKqvhWoXU6A2WlFAh6rTPwMN
 TJ0A==
X-Gm-Message-State: AB4q+uHEGN89hqeVkgKZ9DwW5ztwk/cQijUv0ktWcSS4vZYOP+vO2hun
 ZMtvU7v+LPDcSAS2B7/TfyCNzxVkcRYSEGr+3JHEfxF0HJIu1nidC/KcSo1NEw==
X-Gm-Gg: AZFdTZdIPzJD/aUULzIJmZCcr8RV130CawCHQ4hcUECvXgDHMIZL75miar9y0gT4J7E
 8gMfK3rdUZRmDyHxnrBrlc06G6k+Jy086vRifPOM8hAyOeUg5/0frBMIqVWAgiEPO8Kwzr1YSIt
 ltX5XK6Ex0Aol53x+asvdZDU/MAVp1OKNznNJzSCu2WnqD6POruuN6LzB+QZS4nEH4lFW8BVBAU
 JKbrufDBDtD647t6F3KagQdiOlLlLsGCKcX4fD44FeIkKF7ijRVetro8rpOMXwoM+QHOH6nMeUK
 YXpKBm9CQPMRkkw0KfutTFqerALTY/k1kAAXcg1Gv+tgKL1N2iSVBhUz0u/a6Gcmsh/r/NXo2wI
 oa7wWXYUgk0JouvovHdWBMV5OMeFwfL4m7hUQmQurVqEJ/ZIkYXssk+ukKFacBwFp8ncmr2eUwQ
 4HVJfnS3Q5OljZVs1pd5Ls5wuzsW3YZVWQw3CWGEi0kPx9gVqTC/6oW0OR2NjV6Hifnqj3N3UVP
 0CsjLJ5oiepbZi3SAO3uVuDUJdULzfDa9e6tI2KP+91cOIL4rljTKY+XAZsCVza6rvTczsCVzMx
 gHFu6HX6f/sX756BZuc08JYkVKBk8Tnl/qYFZn9K8yRSsENYNFVFeq8uwU4=
X-Received: by 2002:a05:7301:d594:b0:387:55b4:75f8 with SMTP id
 5a478bee46e88-38755b4776fmr8924877eec.39.1796605058451; 
 Sun, 06 Dec 2026 16:57:38 -0800 (PST)
Received: from [127.0.1.1] ([200.9.19.104]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875224312fsm36410634eec.26.2026.12.06.16.57.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 16:57:38 -0800 (PST)
From: "Gustavo A." <gustavogyn@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>,
 =?utf-8?q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Subject: [RFC PATCH v4 3/3] vfio/pci: Wait for NVIDIA GB202 FSP readiness
 after reset
Date: Sun, 06 Dec 2026 21:57:23 -0300
Message-ID: <179660504317.2273589.17190306817725839115@gmail.com>
In-Reply-To: <179660504317.2273589.15106838060069064594@gmail.com>
References: <179660504317.2273589.15106838060069064594@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1330;
 envelope-from=gustavogyn@gmail.com; helo=mail-dy1-x1330.google.com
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

RTX 5090 can show a grey/blank screen on boot in passthrough setup
because GB202's Firmware Security Processor (FSP) can still be
initializing when PCI reset finishes, before guest firmware/drivers
touch the card.

What was changed:
- Hooked into vfio_pci_reset_exit() (after phases.hold, once shared bus
resets finish), skipping when x-no-nvidia-fsp-wait is set, during
incoming CPR, or on non-display / non-RTX 5090 / mdev devices.
- Added a shared 5s QEMU_CLOCK_REALTIME deadline: polls config BAR
firewall 0x2b8 bit 24 to clear, enables PCI_COMMAND_MEMORY if needed via
a 1-byte raw config write (keeping the high byte's kernel-owned
INTx-disable bit intact), polls BAR0 FSP status 0xad00bc == 0xff, and
restores PCI_COMMAND.
- Logs failures via error_report() instead of aborting QEMU, and records
outcomes with the vfio_quirk_nvidia_gb202_reset tracepoint.
- Included x-no-nvidia-fsp-wait to disable the wait for debugging.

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


