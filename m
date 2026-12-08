Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F032606A33F
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:01:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=w3nzog1l;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=YlmLjXY5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xawfv-0003CI-Tx; Tue, 08 Dec 2026 10:00:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <francesco@valla.it>)
 id 1xawfL-00033a-Fk
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:59:40 -0500
Received: from delivery.antispam.mailspamprotection.com ([185.56.87.13])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <francesco@valla.it>)
 id 1xawfF-00073t-Mp
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:59:38 -0500
ARC-Seal: i=1; cv=none; a=rsa-sha256;
 d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com;
 s=arckey; t=1796741973; 
 b=iawF5S+5ol/z4dPd4mrhwI3yXJpuYpzpr66J9TVG3KK+Xz2c3oFw6pcsSolbfE85nzTqhXwgy5
 nnEw5JYeQEeIUDyGoXcFOPNqpwFUyOr9RMm/6PEgzHRZBd4r6NKnqNlRd+mH+xypeJZMl4j2jO
 lYWISChS/0iJdgc/2Y20ecO0SE/RGu1EXFlHmlJ3Sqk90R0hnaV0SzB50nrfLlHsCDCHIMdtdl
 jZAnZniMp1L+2iU7ZJ4QgKxlD9bglV2eoQejmT28QYTZMPi3eR2D7DlTYSmnm5u0cnxrn/UAkv
 mz9T3+ez+6ja4qPXEzIXsRAcBA1eohcUFUhaABHtSeWPTw==;
ARC-Authentication-Results: i=1;
 outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com;
 smtp.remote-ip=35.214.173.214; 
 iprev=pass (214.173.214.35.bc.googleusercontent.com)
 smtp.remote-ip=35.214.173.214; 
 auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
 dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
 arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed;
 d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com;
 s=arckey; t=1796741973; 
 bh=repmFEs4iIPyuzpGz0BN765dRD97JpF5NS92TKKBWL0=;
 h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
 Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
 b=oV8hq9WZAvCSsN40jtfwL0mvPKXHJaQXF9EWm/nFpusEGYUTP5DxZ1WjJ5ZUyKHfbEt21kKuoc
 1BPpKcjz8h7T5ueYEZLnMTU/EnQauPR+p/MvVPLlUlaqnz/vXYwe3aRJymZhXnVKp4w3ZKJfrg
 AJZtl5RDj+VQoqY79gTDqif3ncAsqBS+9BtsYaqXC6AaFmiiDEmVFKjhlhYQbfhiKk1nqkfTH8
 gVEv0kbd0jFW1/t+oW7UM1ggB9x3/f37apcdMhauGZ1TLx++VN/VLa0/9dPxdRU3xYsoBLbVuL
 o2/KX5952NGEWYy9bfA3rZqOIOhq2OPG9Iw+iKBTlwTkfA==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
 :Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
 :Date:From:Reply-To:List-Unsubscribe;
 bh=kdo/lyPesGKQ2olbNvAjJSWHAECzj/eZAG5IhzFegc0=; b=w3nzog1lpOl8C3OIhtbKBnf5ga
 SbsbEJzXOejSUo6pBJboyM/9xIPGZOJnuQlq078wkcIRN8thGj2K3+UCyFNnO4mTQb5vYd4QF4JKn
 I37SCqdUpvZQiiD7xGbjx5PzqatgLEdwBKN06020MdK8hOGLDGswbL98qUrT88zJ5ZYU=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214]
 helo=esm19.siteground.biz)
 by instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com with
 esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384 (Exim 4.100.3)
 (envelope-from <francesco@valla.it>) id 1xawfD-0000000BSuB-0TnA
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 14:59:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
 s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
 list-subscribe:list-post:list-owner:list-archive;
 bh=kdo/lyPesGKQ2olbNvAjJSWHAECzj/eZAG5IhzFegc0=; b=YlmLjXY54slrixTqYneIsNeQbX
 hc3mcvzP8UQb6lrNcVFKyHVkbV9H4tl2DCsDPuKN4ukMGZwiA2/WfHzkLWckttaXihdglczgk4JaV
 2Z8Sjxqw9A8tk9MeEbV7V876vrW8WHzI6nNeSrXedBSY4xNzpjIQbY/ZQyJ5dRiGq1QM=;
Received: from [79.28.115.6] (port=61843 helo=[192.168.178.175])
 by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.100.3) (envelope-from <francesco@valla.it>)
 id 1xawf4-000000001sy-1bCS; Tue, 08 Dec 2026 14:59:22 +0000
From: Francesco Valla <francesco@valla.it>
Date: Tue, 08 Dec 2026 15:58:59 +0100
Subject: [PATCH 3/4] virtio: Add vhost-user-can and vhost-user-can-pci devices
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-vhost-user-can-v1-3-d9c0399c4cd4@valla.it>
References: <20261208-vhost-user-can-v1-0-d9c0399c4cd4@valla.it>
In-Reply-To: <20261208-vhost-user-can-v1-0-d9c0399c4cd4@valla.it>
To: qemu-devel@nongnu.org
Cc: Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Timos Ampelikiotis <t.ampelikiotis@virtualopensystems.com>, 
 Matias Ezequiel Vara Larsen <mvaralar@redhat.com>, 
 Cornelia Huck <cohuck@redhat.com>, Pavel Pisa <pisa@cmp.felk.cvut.cz>, 
 Francisco Iglesias <francisco.iglesias@amd.com>, 
 Vikram Garhwal <vgarhw@gmail.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9696; i=francesco@valla.it;
 h=from:subject:message-id; bh=repmFEs4iIPyuzpGz0BN765dRD97JpF5NS92TKKBWL0=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkS0q77/dObOgS3TBRbHMT93WHVF4clcyq2n8gufG7H8
 KmX/f/9jlIWBjEuBlkxRZaQdTfu7Zlr/i1tA+MjmDmsTCBDGLg4BWAiSVwM/z0P/Ql9eJdF52Hv
 BtEeA90S4zUxytu7b0kxbTmn9mBLuBwjw1ndnJZ7dbOmSD5d/9qi6fXErXqru1glTeSWcPm0zGQ
 wYwUA
X-Developer-Key: i=francesco@valla.it; a=openpgp;
 fpr=CC70CBC9AA13257C6CCED8669601767CA07CA0EA
X-AntiAbuse: This header was added to track abuse,
 please include it with any abuse report
X-AntiAbuse: Primary Hostname - esm19.siteground.biz
X-AntiAbuse: Original Domain - nongnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - valla.it
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-SGantispam-id: 6c5351a09f88f3371a61010796bafd66
X-AntiAbuse: ID - 6c5351a09f88f3371a61010796bafd66
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xawfD-0000000BSuB-0TnA-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; 
 iprev=pass (214.173.214.35.bc.googleusercontent.com)
 smtp.remote-ip=35.214.173.214; 
 auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
 dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
 arc=none
Received-SPF: pass client-ip=185.56.87.13; envelope-from=francesco@valla.it;
 helo=delivery.antispam.mailspamprotection.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add vhost-user-can devices to support CAN virtualization through a
vhost-user backend.

Since CAN is typically already buffered (e.g.: a Linux guest would
already have a transmit queue provided by SocketCAN), the virtqueue size
is kept relatively small (64).

Tested with:

 - rust-vmm vhost-device-can providing the vhost-user device
   (https://github.com/rust-vmm/vhost-device/tree/main/vhost-device-can)
 - Linux kernel guest with the upstream virtio_can driver

Co-developed-by: Timos Ampelikiotis <t.ampelikiotis@virtualopensystems.com>
Signed-off-by: Timos Ampelikiotis <t.ampelikiotis@virtualopensystems.com>
Signed-off-by: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
Signed-off-by: Francesco Valla <francesco@valla.it>
---
 MAINTAINERS                               |  6 +++
 docs/system/devices/virtio/vhost-user.rst |  3 ++
 hw/virtio/Kconfig                         |  5 ++
 hw/virtio/meson.build                     |  3 ++
 hw/virtio/vhost-user-can-pci.c            | 80 +++++++++++++++++++++++++++++++
 hw/virtio/vhost-user-can.c                | 65 +++++++++++++++++++++++++
 include/hw/virtio/vhost-user-can.h        | 23 +++++++++
 7 files changed, 185 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ad9dfc438988..b9901ec3332f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2750,6 +2750,12 @@ S: Supported
 F: hw/display/vhost-user-media*
 F: include/hw/virtio/vhost-user-media.h
 
+vhost-user-can
+M: Francesco Valla <francesco@valla.it>
+S: Maintained
+F: include/hw/virtio/vhost-user-can.h
+F: hw/virtio/vhost-user-can*
+
 virtio-crypto
 M: Gonglei <arei.gonglei@huawei.com>
 S: Supported
diff --git a/docs/system/devices/virtio/vhost-user.rst b/docs/system/devices/virtio/vhost-user.rst
index acfbd609d0f9..253ac0b9df49 100644
--- a/docs/system/devices/virtio/vhost-user.rst
+++ b/docs/system/devices/virtio/vhost-user.rst
@@ -64,6 +64,9 @@ platform details for what sort of virtio bus to use.
   * - vhost-user-rtc
     - Real time clock
     - `vhost-device-rtc <https://github.com/rust-vmm/vhost-device/tree/main/vhost-device-rtc>`_
+  * - vhost-user-can
+    - CAN (Controller Area Network)
+    - `vhost-device-can <https://github.com/rust-vmm/vhost-device/tree/main/vhost-device-can>`_
 
 The referenced *daemons* are not exhaustive, any conforming backend
 implementing the device and using the vhost-user protocol should work.
diff --git a/hw/virtio/Kconfig b/hw/virtio/Kconfig
index 91cf833407ce..9352daddb212 100644
--- a/hw/virtio/Kconfig
+++ b/hw/virtio/Kconfig
@@ -146,3 +146,8 @@ config VHOST_USER_RTC
     bool
     default y
     depends on VIRTIO && VHOST_USER
+
+config VHOST_USER_CAN
+    bool
+    default y
+    depends on VIRTIO && VHOST_USER
diff --git a/hw/virtio/meson.build b/hw/virtio/meson.build
index b59f455a5114..faaff0094cd2 100644
--- a/hw/virtio/meson.build
+++ b/hw/virtio/meson.build
@@ -28,6 +28,7 @@ if have_vhost
     system_virtio_ss.add(when: 'CONFIG_VHOST_USER_INPUT', if_true: files('vhost-user-input.c'))
     system_virtio_ss.add(when: 'CONFIG_VHOST_USER_SPI', if_true: files('vhost-user-spi.c'))
     system_virtio_ss.add(when: 'CONFIG_VHOST_USER_RTC', if_true: files('vhost-user-rtc.c'))
+    system_virtio_ss.add(when: 'CONFIG_VHOST_USER_CAN', if_true: files('vhost-user-can.c'))
 
     # PCI Stubs
     system_virtio_ss.add(when: ['CONFIG_VIRTIO_PCI', 'CONFIG_VHOST_USER_TEST'],
@@ -46,6 +47,8 @@ if have_vhost
                          if_true: files('vhost-user-spi-pci.c'))
     system_virtio_ss.add(when: ['CONFIG_VIRTIO_PCI', 'CONFIG_VHOST_USER_RTC'],
                          if_true: files('vhost-user-rtc-pci.c'))
+    system_virtio_ss.add(when: ['CONFIG_VIRTIO_PCI', 'CONFIG_VHOST_USER_CAN'],
+                         if_true: files('vhost-user-can-pci.c'))
   endif
   if have_vhost_vdpa
     system_virtio_ss.add(files('vhost-vdpa.c'))
diff --git a/hw/virtio/vhost-user-can-pci.c b/hw/virtio/vhost-user-can-pci.c
new file mode 100644
index 000000000000..ea015e3aa2bf
--- /dev/null
+++ b/hw/virtio/vhost-user-can-pci.c
@@ -0,0 +1,80 @@
+/*
+ * Vhost-user CAN virtio device PCI glue
+ *
+ * Copyright (c) 2024 Timos Ampelikiotis <t.ampelikiotis@virtualopensystems.com>
+ * Copyright (c) 2026 Francesco Valla <francesco@valla.it>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "hw/virtio/vhost-user-can.h"
+#include "hw/virtio/virtio-pci.h"
+
+struct VHostUserCanPCI {
+    VirtIOPCIProxy parent_obj;
+    VHostUserCan vdev;
+};
+
+typedef struct VHostUserCanPCI VHostUserCanPCI;
+
+#define TYPE_VHOST_USER_CAN_PCI "vhost-user-can-pci-base"
+
+DECLARE_INSTANCE_CHECKER(VHostUserCanPCI, VHOST_USER_CAN_PCI,
+                         TYPE_VHOST_USER_CAN_PCI)
+
+static const Property vhost_user_can_pci_properties[] = {
+    DEFINE_PROP_UINT32("vectors", VirtIOPCIProxy, nvectors,
+                       DEV_NVECTORS_UNSPECIFIED),
+};
+
+static void vhost_user_can_pci_realize(VirtIOPCIProxy *vpci_dev, Error **errp)
+{
+    VHostUserCanPCI *dev = VHOST_USER_CAN_PCI(vpci_dev);
+    DeviceState *vdev = DEVICE(&dev->vdev);
+
+    if (vpci_dev->nvectors == DEV_NVECTORS_UNSPECIFIED) {
+        vpci_dev->nvectors = 4;
+    }
+
+    qdev_realize(vdev, BUS(&vpci_dev->bus), errp);
+}
+
+static void vhost_user_can_pci_class_init(ObjectClass *klass, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(klass);
+    VirtioPCIClass *k = VIRTIO_PCI_CLASS(klass);
+    PCIDeviceClass *pcidev_k = PCI_DEVICE_CLASS(klass);
+
+    k->realize = vhost_user_can_pci_realize;
+    set_bit(DEVICE_CATEGORY_MISC, dc->categories);
+    device_class_set_props(dc, vhost_user_can_pci_properties);
+
+    pcidev_k->vendor_id = PCI_VENDOR_ID_REDHAT_QUMRANET;
+    pcidev_k->device_id = 0; /* Set by virtio-pci based on virtio id */
+    pcidev_k->revision = 0x00;
+    pcidev_k->class_id = PCI_CLASS_SERIAL_CANBUS;
+}
+
+static void vhost_user_can_pci_instance_init(Object *obj)
+{
+    VHostUserCanPCI *dev = VHOST_USER_CAN_PCI(obj);
+
+    virtio_instance_init_common(obj, &dev->vdev, sizeof(dev->vdev),
+                                TYPE_VHOST_USER_CAN);
+}
+
+static const VirtioPCIDeviceTypeInfo vhost_user_can_pci_info = {
+    .base_name = TYPE_VHOST_USER_CAN_PCI,
+    .non_transitional_name = "vhost-user-can-pci",
+    .instance_size = sizeof(VHostUserCanPCI),
+    .instance_init = vhost_user_can_pci_instance_init,
+    .class_init = vhost_user_can_pci_class_init,
+};
+
+static void vhost_user_can_pci_register(void)
+{
+    virtio_pci_types_register(&vhost_user_can_pci_info);
+}
+
+type_init(vhost_user_can_pci_register);
diff --git a/hw/virtio/vhost-user-can.c b/hw/virtio/vhost-user-can.c
new file mode 100644
index 000000000000..27e9d0c4ab69
--- /dev/null
+++ b/hw/virtio/vhost-user-can.c
@@ -0,0 +1,65 @@
+/*
+ * Vhost-user CAN virtio device
+ *
+ * Copyright (c) 2024 Timos Ampelikiotis <t.ampelikiotis@virtualopensystems.com>
+ * Copyright (c) 2026 Francesco Valla <francesco@valla.it>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "hw/core/qdev-properties-system.h"
+#include "hw/virtio/vhost-user-base.h"
+#include "hw/virtio/vhost-user-can.h"
+#include "standard-headers/linux/virtio_ids.h"
+#include "standard-headers/linux/virtio_can.h"
+
+static const VMStateDescription vu_can_vmstate = {
+    .name = "vhost-user-can",
+    .unmigratable = 1,
+};
+
+static const Property vcan_properties[] = {
+    DEFINE_PROP_CHR("chardev", VHostUserBase, chardev),
+};
+
+static void vu_can_base_realize(DeviceState *dev, Error **errp)
+{
+    VHostUserBase *vub = VHOST_USER_BASE(dev);
+    VHostUserBaseClass *vubc = VHOST_USER_BASE_GET_CLASS(dev);
+
+    vub->virtio_id = VIRTIO_ID_CAN;
+    vub->num_vqs = 3;
+    vub->config_size = sizeof(struct virtio_can_config);
+
+    vub->vq_size = 64;
+
+    vubc->parent_realize(dev, errp);
+}
+
+static void vu_can_class_init(ObjectClass *klass, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(klass);
+    VHostUserBaseClass *vubc = VHOST_USER_BASE_CLASS(klass);
+
+    dc->vmsd = &vu_can_vmstate;
+    device_class_set_props(dc, vcan_properties);
+    device_class_set_parent_realize(dc, vu_can_base_realize,
+                                    &vubc->parent_realize);
+    set_bit(DEVICE_CATEGORY_MISC, dc->categories);
+}
+
+static const TypeInfo vu_can_info = {
+    .name = TYPE_VHOST_USER_CAN,
+    .parent = TYPE_VHOST_USER_BASE,
+    .instance_size = sizeof(VHostUserCan),
+    .class_init = vu_can_class_init,
+    .secure = true,
+};
+
+static void vu_can_register_types(void)
+{
+    type_register_static(&vu_can_info);
+}
+
+type_init(vu_can_register_types)
diff --git a/include/hw/virtio/vhost-user-can.h b/include/hw/virtio/vhost-user-can.h
new file mode 100644
index 000000000000..bede0b36f056
--- /dev/null
+++ b/include/hw/virtio/vhost-user-can.h
@@ -0,0 +1,23 @@
+/*
+ * Vhost-user CAN virtio device
+ *
+ * Copyright (c) 2024 Timos Ampelikiotis <t.ampelikiotis@virtualopensystems.com>
+ * Copyright (c) 2026 Francesco Valla <francesco@valla.it>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#ifndef QEMU_VHOST_USER_CAN_H
+#define QEMU_VHOST_USER_CAN_H
+
+#include "hw/virtio/vhost-user-base.h"
+#include "qom/object.h"
+
+#define TYPE_VHOST_USER_CAN "vhost-user-can"
+OBJECT_DECLARE_SIMPLE_TYPE(VHostUserCan, VHOST_USER_CAN)
+
+struct VHostUserCan {
+    VHostUserBase parent_obj;
+};
+
+#endif /* QEMU_VHOST_USER_CAN_H */

-- 
2.56.1


