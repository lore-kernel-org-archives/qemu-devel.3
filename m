Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 100A5606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:02:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdPM1-00057p-Uq; Tue, 15 Dec 2026 05:01:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xdPLz-00056u-Rt; Tue, 15 Dec 2026 05:01:51 -0500
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net ([162.243.164.118])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xdPLy-0000Fk-4M; Tue, 15 Dec 2026 05:01:51 -0500
Received: from prodtpl.icoremail.net (unknown [10.12.1.20])
 by hzbj-icmmx-7 (Coremail) with UTF8SMTP id AQAAfwDn7dELECFrCy0zCA--.7594S2;
 Tue, 15 Dec 2026 18:01:47 +0800 (CST)
Received: from phytium.com.cn (unknown [218.76.62.144])
 by mail (Coremail) with SMTP id AQAAf8DwnnQJECFruv0IAQ--.63356S3;
 Tue, 15 Dec 2026 18:01:45 +0800 (CST)
From: Tao Tang <tangtao1634@phytium.com.cn>
To: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>
Cc: "Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>,
 Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Tao Tang <tangtao1634@phytium.com.cn>
Subject: [PATCH v7 22/28] hw/pci: Validate existing devices when attaching an
 IOMMU
Date: Tue, 15 Dec 2026 18:01:44 +0800
Message-Id: <20261215100144.3410560-1-tangtao1634@phytium.com.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215095517.3401069-1-tangtao1634@phytium.com.cn>
References: <20261215095517.3401069-1-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: AQAAf8DwnnQJECFruv0IAQ--.63356S3
X-CM-SenderInfo: pwdqw3tdrrljuu6sx5pwlxzhxfrphubq/1tbiAQAKBWsgQ8kESAAAsD
Authentication-Results: hzbj-icmmx-7; spf=neutral smtp.mail=tangtao163
 4@phytium.com.cn;
X-Coremail-Antispam: 1Uk129KBjvJXoWxXFWUuw48Zr1fGrW7JF18Zrb_yoWrCFWkpF
 Z8uFW3trW5GF1xJFsxZF18Cr1YqF4vva4rJr1fKa9Ykw17XFZ8t3yYya4Ykw17GrZ8X3W3
 J3WavrZxur4UtFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUj1kv1TuYvTs0mT0YCTnIWj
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A PCI device registered before the IOMMU skips supports_address_space().
Check the devices routed to the new IOMMU, including those on child
buses, and restore the old routing if the association fails.

Keep the existing per-bus entry point and apply its routing boundary
before checking devices. Let other users opt in to the same checks.

Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
---
 include/hw/pci/pci.h | 14 ++++++++++++
 hw/pci/pci.c         | 52 ++++++++++++++++++++++++++++++++++++++++----
 2 files changed, 62 insertions(+), 4 deletions(-)

diff --git a/include/hw/pci/pci.h b/include/hw/pci/pci.h
index 359331102fd..e80c867dfa3 100644
--- a/include/hw/pci/pci.h
+++ b/include/hw/pci/pci.h
@@ -877,6 +877,20 @@ int pci_iommu_unregister_iotlb_notifier(PCIDevice *dev, uint32_t pasid,
  */
 void pci_setup_iommu(PCIBus *bus, const PCIIOMMUOps *ops, void *opaque);
 
+/**
+ * pci_setup_iommu_checked: Attach an IOMMU and check existing devices
+ *
+ * @bus: the #PCIBus being updated
+ * @ops: the #PCIIOMMUOps
+ * @opaque: passed to callbacks of the @ops structure
+ * @errp: error handle
+ *
+ * Return true on success. On failure, restore the previous routing,
+ * set @errp and return false.
+ */
+bool pci_setup_iommu_checked(PCIBus *bus, const PCIIOMMUOps *ops,
+                             void *opaque, Error **errp);
+
 /**
  * pci_setup_iommu_per_bus: Initialize specific IOMMU handlers for a PCIBus
  *
diff --git a/hw/pci/pci.c b/hw/pci/pci.c
index 7b6b4509e5f..a835cc05b2a 100644
--- a/hw/pci/pci.c
+++ b/hw/pci/pci.c
@@ -151,14 +151,19 @@ static void pci_set_master(PCIDevice *d, bool enable)
     d->is_master = enable; /* cache the status */
 }
 
-static bool
-pci_device_supports_iommu_address_space(PCIDevice *dev, Error **errp)
+static bool pci_device_supports_iommu_address_space(PCIDevice *dev,
+                                                    PCIBus *target,
+                                                    Error **errp)
 {
     PCIBus *bus;
     PCIBus *iommu_bus;
     int devfn;
 
     pci_device_get_iommu_bus_devfn(dev, &iommu_bus, &bus, &devfn);
+    /* During attachment, check only devices routed to the new IOMMU. */
+    if (target && iommu_bus != target) {
+        return true;
+    }
     if (iommu_bus && iommu_bus->iommu_ops->supports_address_space) {
         return iommu_bus->iommu_ops->supports_address_space(bus,
                                 iommu_bus->iommu_opaque, devfn, errp);
@@ -1487,7 +1492,7 @@ static PCIDevice *do_pci_register_device(PCIDevice *pci_dev,
     pci_dev->config_write = config_write;
     bus->devices[devfn] = pci_dev;
     pci_dev->version_id = 2; /* Current pci device vmstate version */
-    if (!pci_device_supports_iommu_address_space(pci_dev, errp)) {
+    if (!pci_device_supports_iommu_address_space(pci_dev, NULL, errp)) {
         do_pci_unregister_device(pci_dev);
         bus->devices[devfn] = NULL;
         return NULL;
@@ -3349,6 +3354,42 @@ void pci_setup_iommu(PCIBus *bus, const PCIIOMMUOps *ops, void *opaque)
     bus->iommu_opaque = opaque;
 }
 
+static bool pci_check_iommu_devices(PCIBus *bus, PCIBus *target, Error **errp)
+{
+    PCIBus *child;
+
+    for (int i = 0; i < ARRAY_SIZE(bus->devices); i++) {
+        PCIDevice *dev = bus->devices[i];
+
+        if (dev &&
+            !pci_device_supports_iommu_address_space(dev, target, errp)) {
+            return false;
+        }
+    }
+    QLIST_FOREACH(child, &bus->child, sibling) {
+        if (!pci_check_iommu_devices(child, target, errp)) {
+            return false;
+        }
+    }
+    return true;
+}
+
+bool pci_setup_iommu_checked(PCIBus *bus, const PCIIOMMUOps *ops,
+                             void *opaque, Error **errp)
+{
+    const PCIIOMMUOps *old_ops = bus->iommu_ops;
+    void *old_opaque = bus->iommu_opaque;
+
+    pci_setup_iommu(bus, ops, opaque);
+    if (ops->supports_address_space &&
+        !pci_check_iommu_devices(bus, bus, errp)) {
+        bus->iommu_ops = old_ops;
+        bus->iommu_opaque = old_opaque;
+        return false;
+    }
+    return true;
+}
+
 /*
  * Similar to pci_setup_iommu(), but sets iommu_per_bus to true,
  * indicating that the IOMMU is specific to this bus. This is used by
@@ -3367,8 +3408,11 @@ bool pci_setup_iommu_per_bus(PCIBus *bus, const PCIIOMMUOps *ops,
         error_setg(errp, "An iommu is already attached to this bus");
         return false;
     }
-    pci_setup_iommu(bus, ops, opaque);
     bus->iommu_per_bus = true;
+    if (!pci_setup_iommu_checked(bus, ops, opaque, errp)) {
+        bus->iommu_per_bus = false;
+        return false;
+    }
     return true;
 }
 
-- 
2.34.1


