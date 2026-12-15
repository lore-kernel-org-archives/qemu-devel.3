Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95028606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:16:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdPaW-0004z8-MX; Tue, 15 Dec 2026 05:16:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xdPY7-0007cQ-S0; Tue, 15 Dec 2026 05:14:24 -0500
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net ([162.243.164.118])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xdPY3-0005ql-AI; Tue, 15 Dec 2026 05:14:22 -0500
Received: from prodtpl.icoremail.net (unknown [10.12.1.20])
 by hzbj-icmmx-6 (Coremail) with UTF8SMTP id AQAAfwCXn1vzEiFrf9BpAg--.28566S2; 
 Tue, 15 Dec 2026 18:14:11 +0800 (CST)
Received: from phytium.com.cn (unknown [218.76.62.144])
 by mail (Coremail) with SMTP id AQAAf8DwSXTkEiFrmgEJAQ--.63824S3;
 Tue, 15 Dec 2026 18:13:57 +0800 (CST)
From: Tao Tang <tangtao1634@phytium.com.cn>
To: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>,
 Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>,
 Tao Tang <tangtao1634@phytium.com.cn>
Subject: [PATCH v7 23/28] hw/arm/smmuv3: Select sec-sid from PCI property and
 validate SECURE_IMPL
Date: Tue, 15 Dec 2026 18:13:56 +0800
Message-Id: <20261215101356.3430424-1-tangtao1634@phytium.com.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215095517.3401069-1-tangtao1634@phytium.com.cn>
References: <20261215095517.3401069-1-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: AQAAf8DwSXTkEiFrmgEJAQ--.63824S3
X-CM-SenderInfo: pwdqw3tdrrljuu6sx5pwlxzhxfrphubq/1tbiAQAKBWsgQ8kEqwAAsg
Authentication-Results: hzbj-icmmx-6; spf=neutral smtp.mail=tangtao163
 4@phytium.com.cn;
X-Coremail-Antispam: 1Uk129KBjvJXoWxKr4rGryrZw13tF17uFy7GFg_yoW3CFWUpF
 W8ZasIqrW8GFn7Aa9Iqw4293W5Xan3WF1rtryfKas5Cry7Jrn5tr4vkw1avryDGrWDZa13
 ZayIqFW5ur17A3DanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUj1kv1TuYvTs0mT0YCTnIWj
 DUYxn0WfASr-VFAU7a7-sFnT9fnUUIcSsGvfJ3UbIYCTnIWIevJa73UjIFyTuYvj4RJUUU
 UUUUU
Received-SPF: pass client-ip=162.243.164.118;
 envelope-from=tangtao1634@phytium.com.cn;
 helo=zg8tmtyylji0my4xnjqumte4.icoremail.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Read each PCI device's sec-sid property in smmu-common and cache the
corresponding SEC_SID in SMMUDevice::sec_sid, defaulting to Non-secure
when the property is unset. Refresh the cached value when a replacement
device reuses the same BDF.

Add a SMMUv3-specific compatibility check through
PCIIOMMUOps.supports_address_space(). Reject sec-sid=secure when
SMMU_S_IDR1.SECURE_IMPL is 0 or SMMUv3 acceleration is enabled.
Initialize the ID registers before the parent attaches the SMMU so
PCI can check devices registered before attachment. Use the checked
setup path for machine-created SMMUs as well. Propagate errors through
errp so incompatible PCI hotplug requests fail without terminating QEMU.

Typically, SEC_SID is a system-defined attribute (e.g. sideband or tied-off)
rather than something a PCIe endpoint can freely toggle in pre-RME scenario.
So this PCI sec-sid property is used as a static platform/testing knob to
drive the SMMU bank selection.

Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
---
 include/hw/arm/smmu-common.h |  6 ++++++
 hw/arm/smmu-common.c         | 39 +++++++++++++++++++++++++++++++++---
 hw/arm/smmuv3-accel.c        |  2 +-
 hw/arm/smmuv3.c              | 31 +++++++++++++++++++++++++++-
 4 files changed, 73 insertions(+), 5 deletions(-)

diff --git a/include/hw/arm/smmu-common.h b/include/hw/arm/smmu-common.h
index 076db405160..e961472370d 100644
--- a/include/hw/arm/smmu-common.h
+++ b/include/hw/arm/smmu-common.h
@@ -133,6 +133,7 @@ typedef struct SMMUDevice {
     void               *smmu;
     PCIBus             *bus;
     int                devfn;
+    SMMUSecSID         sec_sid;
     IOMMUMemoryRegion  iommu;
     AddressSpace       as;
     uint32_t           cfg_cache_hits;
@@ -203,6 +204,8 @@ struct SMMUBaseClass {
     /*< public >*/
 
     DeviceRealize parent_realize;
+    bool (*validate_sec_sid)(struct SMMUState *s, SMMUSecSID sec_sid,
+                            int bus_num, int devfn, Error **errp);
 
 };
 
@@ -220,6 +223,9 @@ SMMUPciBus *smmu_get_sbus(SMMUState *s, PCIBus *bus);
 /* Initialize SMMUDevice handle associated to a SMMUPciBus */
 void smmu_init_sdev(SMMUState *s, SMMUDevice *sdev, PCIBus *bus, int devfn);
 
+bool smmu_supports_address_space(PCIBus *bus, void *opaque, int devfn,
+                                Error **errp);
+
 static inline bool smmu_sec_sid_is_secure(SMMUSecSID sec_sid)
 {
     return sec_sid == SMMU_SEC_SID_S;
diff --git a/hw/arm/smmu-common.c b/hw/arm/smmu-common.c
index beff5d6288b..d7e5fa73fa4 100644
--- a/hw/arm/smmu-common.c
+++ b/hw/arm/smmu-common.c
@@ -21,6 +21,7 @@
 #include "exec/target_page.h"
 #include "hw/core/cpu.h"
 #include "hw/pci/pci_bridge.h"
+#include "hw/pci/pci_device.h"
 #include "hw/core/qdev-properties.h"
 #include "qapi/error.h"
 #include "qemu/jhash.h"
@@ -1031,14 +1032,41 @@ SMMUPciBus *smmu_find_smmu_pcibus(SMMUState *s, uint8_t bus_num)
     return NULL;
 }
 
+static SMMUSecSID smmu_parse_pci_sec_sid(PCIDevice *pdev)
+{
+    if (!pdev || !pdev->sec_sid ||
+        !strcmp(pdev->sec_sid, "non-secure")) {
+        return SMMU_SEC_SID_NS;
+    }
+
+    assert(!strcmp(pdev->sec_sid, "secure"));
+    return SMMU_SEC_SID_S;
+}
+
+bool smmu_supports_address_space(PCIBus *bus, void *opaque, int devfn,
+                                Error **errp)
+{
+    SMMUState *s = opaque;
+    SMMUBaseClass *sbc = ARM_SMMU_GET_CLASS(s);
+    int bus_num = pci_bus_num(bus);
+    PCIDevice *pdev = pci_find_device(bus, bus_num, devfn);
+    SMMUSecSID sec_sid = smmu_parse_pci_sec_sid(pdev);
+
+    return !sbc->validate_sec_sid ||
+           sbc->validate_sec_sid(s, sec_sid, bus_num, devfn, errp);
+}
+
 void smmu_init_sdev(SMMUState *s, SMMUDevice *sdev, PCIBus *bus, int devfn)
 {
     static unsigned int index;
     g_autofree char *name = g_strdup_printf("%s-%d-%d", s->mrtypename, devfn,
                                             index++);
+    PCIDevice *pdev = pci_find_device(bus, pci_bus_num(bus), devfn);
+
     sdev->smmu = s;
     sdev->bus = bus;
     sdev->devfn = devfn;
+    sdev->sec_sid = smmu_parse_pci_sec_sid(pdev);
 
     memory_region_init_iommu(&sdev->iommu, sizeof(sdev->iommu),
                              s->mrtypename, OBJECT(s), name, UINT64_MAX);
@@ -1064,18 +1092,23 @@ static AddressSpace *smmu_find_add_as(PCIBus *bus, void *opaque, int devfn)
 {
     SMMUState *s = opaque;
     SMMUPciBus *sbus = smmu_get_sbus(s, bus);
-    SMMUDevice *sdev;
+    SMMUDevice *sdev = sbus->pbdev[devfn];
 
-    sdev = sbus->pbdev[devfn];
     if (!sdev) {
         sdev = sbus->pbdev[devfn] = g_new0(SMMUDevice, 1);
         smmu_init_sdev(s, sdev, bus, devfn);
+    } else {
+        /* A replacement device at the same BDF may have a new SEC_SID. */
+        PCIDevice *pdev = pci_find_device(bus, pci_bus_num(bus), devfn);
+
+        sdev->sec_sid = smmu_parse_pci_sec_sid(pdev);
     }
 
     return &sdev->as;
 }
 
 static const PCIIOMMUOps smmu_ops = {
+    .supports_address_space = smmu_supports_address_space,
     .get_address_space = smmu_find_add_as,
 };
 
@@ -1171,7 +1204,7 @@ static void smmu_base_realize(DeviceState *dev, Error **errp)
                 return;
             }
         } else {
-            pci_setup_iommu(pci_bus, s->iommu_ops, s);
+            pci_setup_iommu_checked(pci_bus, s->iommu_ops, s, errp);
         }
         return;
     }
diff --git a/hw/arm/smmuv3-accel.c b/hw/arm/smmuv3-accel.c
index 6fac9420cdf..5a0a689ebc9 100644
--- a/hw/arm/smmuv3-accel.c
+++ b/hw/arm/smmuv3-accel.c
@@ -899,7 +899,7 @@ static bool smmuv3_accel_supports_as(PCIBus *bus, void *opaque, int devfn,
         }
         return false;
     }
-    return true;
+    return smmu_supports_address_space(bus, opaque, devfn, errp);
 }
 /*
  * Find or add an address space for the given PCI device.
diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
index 1fd2bed0f23..eda4b67105e 100644
--- a/hw/arm/smmuv3.c
+++ b/hw/arm/smmuv3.c
@@ -1434,6 +1434,32 @@ static inline bool smmu_hw_secure_implemented(SMMUv3State *s)
     return FIELD_EX32(s->bank[SMMU_SEC_SID_S].idr[1], S_IDR1, SECURE_IMPL);
 }
 
+static bool smmuv3_validate_sec_sid(SMMUState *bs, SMMUSecSID sec_sid,
+                                    int bus_num, int devfn, Error **errp)
+{
+    SMMUv3State *s = ARM_SMMUV3(bs);
+
+    if (!smmu_sec_sid_is_secure(sec_sid)) {
+        return true;
+    }
+
+    if (s->accel) {
+        error_setg(errp, "PCI device %02x:%02x.%x: sec-sid=secure "
+                   "is not supported with SMMUv3 acceleration",
+                   bus_num, PCI_SLOT(devfn), PCI_FUNC(devfn));
+        return false;
+    }
+
+    if (!smmu_hw_secure_implemented(s)) {
+        error_setg(errp, "PCI device %02x:%02x.%x: sec-sid=secure "
+                   "requires S_IDR1.SECURE_IMPL=1",
+                   bus_num, PCI_SLOT(devfn), PCI_FUNC(devfn));
+        return false;
+    }
+
+    return true;
+}
+
 static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
 {
     SMMUState *bs = ARM_SMMU(s);
@@ -2392,6 +2418,8 @@ static void smmu_realize(DeviceState *d, Error **errp)
         }
     }
 
+    /* PCI may check existing devices against S_IDR1 during attachment. */
+    smmuv3_init_id_regs(s);
     c->parent_realize(d, &local_err);
     if (local_err) {
         error_propagate(errp, local_err);
@@ -2408,7 +2436,6 @@ static void smmu_realize(DeviceState *d, Error **errp)
     sysbus_init_mmio(dev, &sys->iomem);
 
     smmu_init_irq(s, dev);
-    smmuv3_init_id_regs(s);
 }
 
 static const VMStateDescription vmstate_smmuv3_queue = {
@@ -2522,6 +2549,7 @@ static void smmuv3_class_init(ObjectClass *klass, const void *data)
     DeviceClass *dc = DEVICE_CLASS(klass);
     ResettableClass *rc = RESETTABLE_CLASS(klass);
     SMMUv3Class *c = ARM_SMMUV3_CLASS(klass);
+    SMMUBaseClass *sbc = ARM_SMMU_CLASS(klass);
 
     dc->vmsd = &vmstate_smmuv3;
     resettable_class_set_parent_phases(rc, NULL, NULL, smmu_reset_exit,
@@ -2531,6 +2559,7 @@ static void smmuv3_class_init(ObjectClass *klass, const void *data)
     device_class_set_props(dc, smmuv3_properties);
     dc->hotpluggable = false;
     dc->user_creatable = true;
+    sbc->validate_sec_sid = smmuv3_validate_sec_sid;
 
     object_class_property_set_description(klass, "accel",
         "Enable SMMUv3 accelerator support. Allows host SMMUv3 to be "
-- 
2.34.1


