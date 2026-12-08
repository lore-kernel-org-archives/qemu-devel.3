Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 161C1606A338
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=ZApDCvPI;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=B9hDSK8T
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xawfY-00034r-CE; Tue, 08 Dec 2026 09:59:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <francesco@valla.it>)
 id 1xawfL-00033b-Fv
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:59:40 -0500
Received: from delivery.antispam.mailspamprotection.com ([185.56.87.10])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <francesco@valla.it>)
 id 1xawfF-00076h-Sv
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:59:37 -0500
ARC-Seal: i=1; cv=none; a=rsa-sha256;
 d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com;
 s=arckey; t=1796741973; 
 b=0n6AzG7xXmQbai4Sfz711pU0qET3P2zFzHS27SEM9OIz0m09MlHZcovoj4whZ+ktFLnBDI6uZN
 mDEVuheYFjcFvSyZv7Z0ypQHTWm/ZejyAPQW7InRiCEEPOjeHh4OtFvAUFr4AavDDQw8RmHbRz
 iKt4BgVyHxddPsRONMH1TNaf/nJ9Jyg1B5+kXo9YjoQmPMdAuueMayi8rrcOmWPslfmUJwgnKA
 9mE/16bpnvxGnpjRi1/DYa/pcOsw8PWhkMeVjU6Zyx5GUc7KfnI0kgVvmF8WKFCFVUcVegxxlU
 YFnwFocn4TwhGEzedLHVoFlktcU4WLuZsDLJ4L4TRsPCNA==;
ARC-Authentication-Results: i=1;
 outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com;
 smtp.remote-ip=35.214.173.214; 
 iprev=pass (214.173.214.35.bc.googleusercontent.com)
 smtp.remote-ip=35.214.173.214; 
 auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
 dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
 arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed;
 d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com;
 s=arckey; t=1796741973; 
 bh=zdQT6HFQtByTOCaL0hExs+fQ29c6PkES4NXDqRV3tSY=;
 h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
 Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
 b=mn8jnsgsOAc+MHdRQBCzvFY+FbnH+bRPZIpnR0+f3Ub9+X0Gf30U1jjnKYuBMvSmnwcbvnIc+e
 g22qiPcotS0tot+5I1oAvmCea4kLAn8qfqCvkANe9rO+VGWrxscKMMKA7qfozqE13a+I1FiJM0
 0UBNjsh+l+/2kLKHjfJDPXNOJ1n11szaDyshzixo1lHWo+p4DYGeGSRPJzsYY0lw9nB5JSrNnY
 gnj4bFV6LlyOG3plcmXuoC6qDHOj1RApJti5wsPyWfdyDImCaLt46f0KJUfffPQ32RBMfFenko
 0a1/mxxyMZ4gIel+D7PyeU7z1IQXucCCAtgI3qUEYQdTdQ==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
 :Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
 :Date:From:Reply-To:List-Unsubscribe;
 bh=+RReMdi4XcXVd/q/CV4CiipZ/5lLGD9UEUJggq/Px+4=; b=ZApDCvPISLjcfK9g9DWYRIr6IB
 YSkz+xxedKlfse99c/XqtEHoWAqPbsvHz8mj4xy9J/rf/AK4PyncesYXHxBGBi4AdLn3JLXyk1elt
 RzLWnLZ1SD/yzp+iBPsHBWh0SyhEkzAxbmhFlLaHJcbrg4RqIf0PKrl9nbcuQdbdcdP8=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214]
 helo=esm19.siteground.biz)
 by instance-europe-west4-dx93.prod.antispam.mailspamprotection.com with
 esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384 (Exim 4.100.3)
 (envelope-from <francesco@valla.it>) id 1xawfD-00000009kvV-3B5B
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 14:59:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
 s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
 list-subscribe:list-post:list-owner:list-archive;
 bh=+RReMdi4XcXVd/q/CV4CiipZ/5lLGD9UEUJggq/Px+4=; b=B9hDSK8TqLPbF7IJqTD5zuzraZ
 ZumuunHnv0SQiV3ZtCXtrvVGXZt6awyZmh27IGTtxGXShIE1yM74iPxwURuhdNHTFk5yPy/JJfEn1
 0XeZZ7DsppX99tT4f/WwuoAjhlstFxmcXKRfWPNJ5tKhTy0Ni0qbwc2QGYclFtOVxVn4=;
Received: from [79.28.115.6] (port=61843 helo=[192.168.178.175])
 by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.100.3) (envelope-from <francesco@valla.it>)
 id 1xawf5-000000001sy-0W0G; Tue, 08 Dec 2026 14:59:23 +0000
From: Francesco Valla <francesco@valla.it>
Date: Tue, 08 Dec 2026 15:59:00 +0100
Subject: [PATCH 4/4] tests/qtest: add tests for virtio-can
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-vhost-user-can-v1-4-d9c0399c4cd4@valla.it>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=10266; i=francesco@valla.it;
 h=from:subject:message-id; bh=zdQT6HFQtByTOCaL0hExs+fQ29c6PkES4NXDqRV3tSY=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkS0m73bJr7m8yjnTJ2b9wiv/311aSKsi352TFysZURl
 2/nlCV1lLIwiHExyIopsoSsu3Fvz1zzb2kbGB/BzGFlAhnCwMUpABPxPM/IcPjXr32iGc02QVXt
 MuyPQyVdTx72b6/YLDTJVWXNH0HNvYwM/5fcn9d0daHlrK15K45dV6ySUtzVb7O+K3dLLfe/pe0
 L+AA=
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
X-SGantispam-id: 645fb0ad25be66b9784c1afb93a359fb
X-AntiAbuse: ID - 645fb0ad25be66b9784c1afb93a359fb
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xawfD-00000009kvV-3B5B-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; 
 iprev=pass (214.173.214.35.bc.googleusercontent.com)
 smtp.remote-ip=35.214.173.214; 
 auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
 dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
 arc=none
Received-SPF: pass client-ip=185.56.87.10; envelope-from=francesco@valla.it;
 helo=delivery.antispam.mailspamprotection.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The virtio-can support in QEMU is a simple bridge towards vhost-user, so
just add some basic tests that pass vhost-user messages over the control
socket. This follows what was already done for virtio-scmi and
virtio-gpio.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 MAINTAINERS                     |   1 +
 tests/qtest/libqos/meson.build  |   1 +
 tests/qtest/libqos/virtio-can.c | 174 ++++++++++++++++++++++++++++++++++++++++
 tests/qtest/libqos/virtio-can.h |  35 ++++++++
 tests/qtest/vhost-user-test.c   |  49 +++++++++++
 5 files changed, 260 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index b9901ec3332f..2a53a41d2e2b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2755,6 +2755,7 @@ M: Francesco Valla <francesco@valla.it>
 S: Maintained
 F: include/hw/virtio/vhost-user-can.h
 F: hw/virtio/vhost-user-can*
+F: tests/qtest/libqos/virtio-can.*
 
 virtio-crypto
 M: Gonglei <arei.gonglei@huawei.com>
diff --git a/tests/qtest/libqos/meson.build b/tests/qtest/libqos/meson.build
index 96f2fc48b4e9..302796495f00 100644
--- a/tests/qtest/libqos/meson.build
+++ b/tests/qtest/libqos/meson.build
@@ -46,6 +46,7 @@ libqos_srcs = files(
         'virtio-iommu.c',
         'virtio-gpio.c',
         'virtio-scmi.c',
+        'virtio-can.c',
         'generic-pcihost.c',
 
         # qgraph machines:
diff --git a/tests/qtest/libqos/virtio-can.c b/tests/qtest/libqos/virtio-can.c
new file mode 100644
index 000000000000..4166fd5e4e9e
--- /dev/null
+++ b/tests/qtest/libqos/virtio-can.c
@@ -0,0 +1,174 @@
+/*
+ * virtio-can nodes for testing
+ *
+ * Copyright (c) Linaro Ltd
+ * Copyright (c) 2026 Francesco Valla <francesco@valla.it>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * Based on virtio-gpio.c, doing basically the same thing.
+ */
+
+#include "qemu/osdep.h"
+#include "standard-headers/linux/virtio_config.h"
+#include "../libqtest.h"
+#include "qemu/module.h"
+#include "qgraph.h"
+#include "virtio-can.h"
+
+static QGuestAllocator *alloc;
+
+static void virtio_can_cleanup(QVhostUserCAN *can)
+{
+    QVirtioDevice *vdev = can->vdev;
+    int i;
+
+    for (i = 0; i < 3; i++) {
+        qvirtqueue_cleanup(vdev->bus, can->queues[i], alloc);
+    }
+    g_free(can->queues);
+}
+
+/*
+ * This handles the VirtIO setup from the point of view of the driver
+ * frontend and therefore doesn't present any vhost specific features
+ * and in fact masks off the re-used bit.
+ */
+static void virtio_can_setup(QVhostUserCAN *can)
+{
+    QVirtioDevice *vdev = can->vdev;
+    uint64_t features;
+    int i;
+
+    features = qvirtio_get_features(vdev);
+    features &= ~QVIRTIO_F_BAD_FEATURE;
+    qvirtio_set_features(vdev, features);
+
+    can->queues = g_new(QVirtQueue *, 3);
+    for (i = 0; i < 3; i++) {
+        can->queues[i] = qvirtqueue_setup(vdev, alloc, i);
+    }
+    qvirtio_set_driver_ok(vdev);
+}
+
+static void *qvirtio_can_get_driver(QVhostUserCAN *v_can,
+                                     const char *interface)
+{
+    if (!g_strcmp0(interface, "vhost-user-can")) {
+        return v_can;
+    }
+    if (!g_strcmp0(interface, "virtio")) {
+        return v_can->vdev;
+    }
+
+    g_assert_not_reached();
+}
+
+static void *qvirtio_can_device_get_driver(void *object,
+                                            const char *interface)
+{
+    QVhostUserCANDevice *v_can = object;
+    return qvirtio_can_get_driver(&v_can->can, interface);
+}
+
+static void qvirtio_can_device_destructor(QOSGraphObject *obj)
+{
+    QVhostUserCANDevice *can_dev = (QVhostUserCANDevice *) obj;
+    virtio_can_cleanup(&can_dev->can);
+}
+
+static void qvirtio_can_device_start_hw(QOSGraphObject *obj)
+{
+    QVhostUserCANDevice *can_dev = (QVhostUserCANDevice *) obj;
+    virtio_can_setup(&can_dev->can);
+}
+
+static void *virtio_can_device_create(void *virtio_dev,
+                                       QGuestAllocator *t_alloc,
+                                       void *addr)
+{
+    QVhostUserCANDevice *virtio_device = g_new0(QVhostUserCANDevice, 1);
+    QVhostUserCAN *interface = &virtio_device->can;
+
+    interface->vdev = virtio_dev;
+    alloc = t_alloc;
+
+    virtio_device->obj.get_driver = qvirtio_can_device_get_driver;
+    virtio_device->obj.start_hw = qvirtio_can_device_start_hw;
+    virtio_device->obj.destructor = qvirtio_can_device_destructor;
+
+    return &virtio_device->obj;
+}
+
+static void qvirtio_can_pci_destructor(QOSGraphObject *obj)
+{
+    QVhostUserCANPCI *can_pci = (QVhostUserCANPCI *) obj;
+    QOSGraphObject *pci_vobj =  &can_pci->pci_vdev.obj;
+
+    virtio_can_cleanup(&can_pci->can);
+    qvirtio_pci_destructor(pci_vobj);
+}
+
+static void qvirtio_can_pci_start_hw(QOSGraphObject *obj)
+{
+    QVhostUserCANPCI *can_pci = (QVhostUserCANPCI *) obj;
+    QOSGraphObject *pci_vobj =  &can_pci->pci_vdev.obj;
+
+    qvirtio_pci_start_hw(pci_vobj);
+    virtio_can_setup(&can_pci->can);
+}
+
+static void *qvirtio_can_pci_get_driver(void *object, const char *interface)
+{
+    QVhostUserCANPCI *v_can = object;
+
+    if (!g_strcmp0(interface, "pci-device")) {
+        return v_can->pci_vdev.pdev;
+    }
+    return qvirtio_can_get_driver(&v_can->can, interface);
+}
+
+static void *virtio_can_pci_create(void *pci_bus, QGuestAllocator *t_alloc,
+                                    void *addr)
+{
+    QVhostUserCANPCI *virtio_pci = g_new0(QVhostUserCANPCI, 1);
+    QVhostUserCAN *interface = &virtio_pci->can;
+    QOSGraphObject *obj = &virtio_pci->pci_vdev.obj;
+
+    virtio_pci_init(&virtio_pci->pci_vdev, pci_bus, addr);
+    interface->vdev = &virtio_pci->pci_vdev.vdev;
+    alloc = t_alloc;
+
+    obj->get_driver = qvirtio_can_pci_get_driver;
+    obj->start_hw = qvirtio_can_pci_start_hw;
+    obj->destructor = qvirtio_can_pci_destructor;
+
+    return obj;
+}
+
+static void virtio_can_register_nodes(void)
+{
+    QPCIAddress addr = {
+        .devfn = QPCI_DEVFN(4, 0),
+    };
+
+    QOSGraphEdgeOptions edge_opts = { };
+
+    /* vhost-user-can-device */
+    edge_opts.extra_device_opts = "id=can0,chardev=chr-vhost-user-test "
+        "-global virtio-mmio.force-legacy=false";
+    qos_node_create_driver_named("vhost-user-can-device", "vhost-user-can",
+                                 virtio_can_device_create);
+    qos_node_consumes("vhost-user-can-device", "virtio-bus", &edge_opts);
+    qos_node_produces("vhost-user-can-device", "vhost-user-can");
+
+    /* vhost-user-can-pci */
+    edge_opts.extra_device_opts =
+        "id=can0,addr=04.0,chardev=chr-vhost-user-test";
+    add_qpci_address(&edge_opts, &addr);
+    qos_node_create_driver("vhost-user-can-pci", virtio_can_pci_create);
+    qos_node_consumes("vhost-user-can-pci", "pci-bus", &edge_opts);
+    qos_node_produces("vhost-user-can-pci", "vhost-user-can");
+}
+
+libqos_init(virtio_can_register_nodes);
diff --git a/tests/qtest/libqos/virtio-can.h b/tests/qtest/libqos/virtio-can.h
new file mode 100644
index 000000000000..4b2e4c5848f1
--- /dev/null
+++ b/tests/qtest/libqos/virtio-can.h
@@ -0,0 +1,35 @@
+/*
+ * libqos virtio-can structures
+ *
+ * Copyright (c) 2026 Francesco Valla <francesco@valla.it>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#ifndef TESTS_LIBQOS_VIRTIO_CAN_H
+#define TESTS_LIBQOS_VIRTIO_CAN_H
+
+#include "qgraph.h"
+#include "virtio.h"
+#include "virtio-pci.h"
+
+typedef struct QVhostUserCAN QVhostUserCAN;
+typedef struct QVhostUserCANPCI QVhostUserCANPCI;
+typedef struct QVhostUserCANDevice QVhostUserCANDevice;
+
+struct QVhostUserCAN {
+    QVirtioDevice *vdev;
+    QVirtQueue **queues;
+};
+
+struct QVhostUserCANPCI {
+    QVirtioPCIDevice pci_vdev;
+    QVhostUserCAN can;
+};
+
+struct QVhostUserCANDevice {
+    QOSGraphObject obj;
+    QVhostUserCAN can;
+};
+
+#endif
diff --git a/tests/qtest/vhost-user-test.c b/tests/qtest/vhost-user-test.c
index b8575d986019..15a0a2862b4f 100644
--- a/tests/qtest/vhost-user-test.c
+++ b/tests/qtest/vhost-user-test.c
@@ -33,6 +33,7 @@
 #include "standard-headers/linux/virtio_net.h"
 #include "standard-headers/linux/virtio_gpio.h"
 #include "standard-headers/linux/virtio_scmi.h"
+#include "standard-headers/linux/virtio_can.h"
 
 #ifdef CONFIG_LINUX
 #include <sys/vfs.h>
@@ -148,6 +149,7 @@ enum {
     VHOST_USER_NET,
     VHOST_USER_GPIO,
     VHOST_USER_SCMI,
+    VHOST_USER_CAN,
 };
 
 typedef struct TestServer {
@@ -1256,3 +1258,50 @@ static void register_vhost_scmi_test(void)
                  "vhost-user-scmi", test_read_guest_mem, &opts);
 }
 libqos_init(register_vhost_scmi_test);
+
+static uint64_t vu_can_get_features(TestServer *s)
+{
+    return 0x1ULL << VIRTIO_F_VERSION_1 |
+        0x1ULL << VIRTIO_CAN_F_CAN_CLASSIC |
+        0x1ULL << VIRTIO_CAN_F_CAN_FD |
+        0x1ULL << VIRTIO_CAN_F_RTR_FRAMES |
+        0x1ULL << VIRTIO_CAN_F_LATE_TX_ACK |
+        0x1ULL << VHOST_USER_F_PROTOCOL_FEATURES;
+}
+
+static void vu_can_get_protocol_features(TestServer *s, CharFrontend *chr,
+                                         VhostUserMsg *msg)
+{
+    /* send back features to qemu */
+    msg->flags |= VHOST_USER_REPLY_MASK;
+    msg->size = sizeof(m.payload.u64);
+    msg->payload.u64 = 1ULL << VHOST_USER_PROTOCOL_F_CONFIG;
+
+    qemu_chr_fe_write_all(chr, (uint8_t *)msg, VHOST_USER_HDR_SIZE + msg->size);
+}
+
+static struct vhost_user_ops g_vu_can_ops = {
+    .type = VHOST_USER_CAN,
+    .queues = 3,
+
+    .append_opts = append_vhost_gpio_opts,
+
+    .get_features = vu_can_get_features,
+    .set_features = vu_net_set_features,
+    .get_protocol_features = vu_can_get_protocol_features,
+};
+
+static void register_vhost_can_test(void)
+{
+    QOSGraphTestOptions opts = {
+        .before = vhost_user_test_setup,
+        .subprocess = true,
+        .arg = &g_vu_can_ops,
+    };
+
+    qemu_add_opts(&qemu_chardev_opts);
+
+    qos_add_test("can/read-guest-mem/memfile",
+                 "vhost-user-can", test_read_guest_mem, &opts);
+}
+libqos_init(register_vhost_can_test);

-- 
2.56.1


