Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C97B606A324
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AnxaI0jL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdmYi-0002vg-Qt; Wed, 16 Dec 2026 05:48:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xdmYh-0002uO-12
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:48:31 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xdmYe-0000ow-Qc
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:48:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797418108;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=+S3KN0Up7Kvz6O74imBPG8CKhY4KmBN8ENiOQODcE3g=;
 b=AnxaI0jLqmV1TVIqvC1IdZPwqAQAqBvttXs8DaDdO/xKy27ufEPBtq1OUDTMV4pe7PHugf
 gra3SIXm+EZ7HkxUpg0/Utl56Nh71MOyGVOu96aCus3Ypa62bIooaM3DA5Cw2h0Gk/tfuF
 h5ZM5J3+5i65SL+RCd5csGbk34R+v6A=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-685-zNbWZhxvN1eun5J1pZUEcA-1; Wed,
 16 Dec 2026 10:48:23 +0000
X-MC-Unique: zNbWZhxvN1eun5J1pZUEcA-1
X-Mimecast-MFC-AGG-ID: zNbWZhxvN1eun5J1pZUEcA_1797418102
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id AB1701800476; Wed, 16 Dec 2026 10:48:22 +0000 (UTC)
Received: from circe.redhat.com (unknown [10.44.32.40])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 17AC119560A3; Wed, 16 Dec 2026 10:48:20 +0000 (UTC)
From: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: Jamin Lin <jamin_lin@aspeedtech.com>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
Subject: [PULL 14/16] hw/usb/hcd-ehci-pci-aspeed: Add the AST2700 PCIe EHCI
Date: Wed, 16 Dec 2026 11:47:42 +0100
Message-ID: <20261216104744.4051142-15-clg@redhat.com>
In-Reply-To: <20261216104744.4051142-1-clg@redhat.com>
References: <20261216104744.4051142-1-clg@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jamin Lin <jamin_lin@aspeedtech.com>

The AST2700 PCIe EHCI (1a03:2603, rev 0x72, subsystem 1a03:2603) has
an MSI capability at 0x50 and uses INTA. It supports 64-bit
addressing.

Add it as a new type, "aspeed-usb-ehci", based on the EHCI PCI device.
The new type sets the IDs and the interrupt pin, adds the MSI
capability, and turns on caps-64bit-addr by default.

The guest decides whether to use MSI. If MSI is on, the device sends
an MSI each time the EHCI raises an interrupt. If MSI is off, the
device uses INTA. If the board has no MSI support, the device uses
INTA only.

Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>
Reviewed-by: Cédric Le Goater <clg@kaod.org>
Link: https://lore.kernel.org/qemu-devel/20261207035648.3758449-4-jamin_lin@aspeedtech.com
Signed-off-by: Cédric Le Goater <clg@redhat.com>
---
 hw/usb/hcd-ehci-pci-aspeed.c | 118 +++++++++++++++++++++++++++++++++++
 hw/arm/Kconfig               |   1 +
 hw/usb/Kconfig               |   4 ++
 hw/usb/meson.build           |   1 +
 4 files changed, 124 insertions(+)
 create mode 100644 hw/usb/hcd-ehci-pci-aspeed.c

diff --git a/hw/usb/hcd-ehci-pci-aspeed.c b/hw/usb/hcd-ehci-pci-aspeed.c
new file mode 100644
index 000000000000..e18fc047b5fa
--- /dev/null
+++ b/hw/usb/hcd-ehci-pci-aspeed.c
@@ -0,0 +1,118 @@
+/*
+ * ASPEED PCIe EHCI
+ *
+ * Copyright (c) 2026 ASPEED Technology Inc.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "qapi/error.h"
+#include "hw/core/irq.h"
+#include "hw/core/qdev-properties.h"
+#include "hw/pci/msi.h"
+#include "hw/usb/hcd-ehci.h"
+
+#define TYPE_ASPEED_EHCI_PCI "aspeed-usb-ehci"
+OBJECT_DECLARE_TYPE(AspeedEHCIPCIState, AspeedEHCIPCIClass, ASPEED_EHCI_PCI)
+
+struct AspeedEHCIPCIState {
+    EHCIPCIState parent_obj;
+};
+
+struct AspeedEHCIPCIClass {
+    PCIDeviceClass parent_class;
+
+    void (*parent_realize)(PCIDevice *dev, Error **errp);
+    PCIUnregisterFunc *parent_exit;
+};
+
+#define ASPEED_EHCI_PCI_MSI_CAP 0x50
+
+/* The EHCI core calls this function when its interrupt changes. */
+static void aspeed_ehci_pci_set_irq(void *opaque, int n, int level)
+{
+    PCIDevice *dev = opaque;
+
+    /* MSI */
+    if (msi_enabled(dev)) {
+        if (level) {
+            msi_notify(dev, 0);
+        }
+        return;
+    }
+
+    /* INTx */
+    pci_set_irq(dev, level);
+}
+
+static void aspeed_ehci_pci_init(Object *obj)
+{
+    qdev_prop_set_bit(DEVICE(obj), "caps-64bit-addr", true);
+}
+
+static void aspeed_ehci_pci_realize(PCIDevice *dev, Error **errp)
+{
+    AspeedEHCIPCIClass *ac = ASPEED_EHCI_PCI_GET_CLASS(dev);
+    AspeedEHCIPCIState *s = ASPEED_EHCI_PCI(dev);
+    EHCIState *ehci = &s->parent_obj.ehci;
+    Error *err = NULL;
+    int ret;
+
+    ac->parent_realize(dev, &err);
+    if (err) {
+        error_propagate(errp, err);
+        return;
+    }
+
+    /*
+     * INTx uses INTA. Send the EHCI interrupt to
+     * aspeed_ehci_pci_set_irq(), which picks MSI or INTx.
+     */
+    pci_set_byte(&dev->config[PCI_INTERRUPT_PIN], 1);
+    qemu_free_irq(ehci->irq);
+    ehci->irq = qemu_allocate_irq(aspeed_ehci_pci_set_irq, dev, 0);
+
+    /* If the board has no MSI, use INTx only. */
+    ret = msi_init(dev, ASPEED_EHCI_PCI_MSI_CAP, 1, true, false, NULL);
+    assert(!ret || ret == -ENOTSUP);
+}
+
+static void aspeed_ehci_pci_exit(PCIDevice *dev)
+{
+    AspeedEHCIPCIClass *ac = ASPEED_EHCI_PCI_GET_CLASS(dev);
+
+    msi_uninit(dev);
+    ac->parent_exit(dev);
+}
+
+static void aspeed_ehci_pci_class_init(ObjectClass *klass, const void *data)
+{
+    AspeedEHCIPCIClass *ac = ASPEED_EHCI_PCI_CLASS(klass);
+    PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    DeviceClass *dc = DEVICE_CLASS(klass);
+
+    ac->parent_realize = k->realize;
+    ac->parent_exit = k->exit;
+    k->realize = aspeed_ehci_pci_realize;
+    k->exit = aspeed_ehci_pci_exit;
+    k->vendor_id = PCI_VENDOR_ID_ASPEED;
+    k->device_id = 0x2603;
+    k->revision = 0x72;
+    k->subsystem_vendor_id = PCI_VENDOR_ID_ASPEED;
+    k->subsystem_id = 0x2603;
+    set_bit(DEVICE_CATEGORY_USB, dc->categories);
+}
+
+static const TypeInfo aspeed_ehci_pci_types[] = {
+    {
+        .name          = TYPE_ASPEED_EHCI_PCI,
+        .parent        = TYPE_PCI_EHCI,
+        .instance_size = sizeof(AspeedEHCIPCIState),
+        .instance_init = aspeed_ehci_pci_init,
+        .class_size    = sizeof(AspeedEHCIPCIClass),
+        .class_init    = aspeed_ehci_pci_class_init,
+    },
+};
+
+DEFINE_TYPES(aspeed_ehci_pci_types)
diff --git a/hw/arm/Kconfig b/hw/arm/Kconfig
index e9f796f71848..4cfd219522f5 100644
--- a/hw/arm/Kconfig
+++ b/hw/arm/Kconfig
@@ -567,6 +567,7 @@ config ASPEED_SOC
     select AT24C
     select PCI_EXPRESS_ASPEED
     select USB_EHCI_SYSBUS
+    select USB_EHCI_PCI_ASPEED
     select SDHCI
 
 config MPS2
diff --git a/hw/usb/Kconfig b/hw/usb/Kconfig
index e8c00f813a6a..0403e186a77e 100644
--- a/hw/usb/Kconfig
+++ b/hw/usb/Kconfig
@@ -30,6 +30,10 @@ config USB_EHCI_PCI
     default y if PCI_DEVICES
     select USB_EHCI
 
+config USB_EHCI_PCI_ASPEED
+    bool
+    select USB_EHCI_PCI
+
 config USB_EHCI_SYSBUS
     bool
     select USB_EHCI
diff --git a/hw/usb/meson.build b/hw/usb/meson.build
index 429dcd6a24f7..ef63bcc607b2 100644
--- a/hw/usb/meson.build
+++ b/hw/usb/meson.build
@@ -19,6 +19,7 @@ system_ss.add(when: 'CONFIG_USB_OHCI_PCI', if_true: files('hcd-ohci-pci.c'))
 system_ss.add(when: 'CONFIG_USB_OHCI_SYSBUS', if_true: files('hcd-ohci-sysbus.c'))
 system_ss.add(when: 'CONFIG_USB_EHCI', if_true: files('hcd-ehci.c'))
 system_ss.add(when: 'CONFIG_USB_EHCI_PCI', if_true: files('hcd-ehci-pci.c'))
+system_ss.add(when: 'CONFIG_USB_EHCI_PCI_ASPEED', if_true: files('hcd-ehci-pci-aspeed.c'))
 system_ss.add(when: 'CONFIG_USB_EHCI_SYSBUS', if_true: files('hcd-ehci-sysbus.c'))
 system_ss.add(when: 'CONFIG_USB_XHCI', if_true: files('hcd-xhci.c'))
 system_ss.add(when: 'CONFIG_USB_XHCI_PCI', if_true: files('hcd-xhci-pci.c'))
-- 
2.56.1


