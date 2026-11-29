Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770DC606A325
	for <qemu-devel@archiver.kernel.org>; Sun, 29 Nov 2026 17:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=JlVnhxuX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXiPa-0000zt-BW; Sun, 29 Nov 2026 12:10:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xXiPX-0000yi-Sm
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 12:09:59 -0500
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xXiPV-0005e4-80
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 12:09:59 -0500
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-8b4cd576f2aso68470867b3.0
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 09:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1795972196; x=1796576996; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vyF3/kzV3O1q7jjDD58BkdnbYUlXeLTew5EMFvL29Yc=;
 b=JlVnhxuXoEHBiWTfeoXhhgkVKZooxKOw1rh3yOcXrXf/lb6Wv9JPVfH2kVaq+tCWyN
 jcY4LFG08q1cdmQL9JmrFPPgXTMKEeKur5iMOGV8RjKXarbHDFwY/yqOTslmR4K111CC
 qLiq5cmN3td7Aa3QVjkzjhEQY5MQ0UoaVjq7+ZAKgUUIU7e1INYuNXncQWhXx1+DesJx
 XiCaqJUVwhkSEsAXeKwUhZMuQNTtuYsqnKXewzzzMVcWd82NQsf7H20IrroMj9mh7SKp
 OqDZPt5KbBVga5HFmTsB1s90ck8wTovcdYTmevtkatOvOP0YWZYnQ6bQrEnA9+HltCAn
 0fQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795972196; x=1796576996;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vyF3/kzV3O1q7jjDD58BkdnbYUlXeLTew5EMFvL29Yc=;
 b=Ax54meVueeVEyE+rCFmTksLF0l4ItpJVqkBA8ZV2HVBdr3JTo8Q4U4HSgKo5A02sJ7
 Lf0ZYGwKn7/ghad1j1GwzdRSxiYk3jZ+j05Q9NntpkUa3oVf0sjrBunvMCNXtYB8/hvZ
 xfB4oStGaM0iz8MZjXODCUgEQ+un4JM6avV0X9R6UMSltmjnLdxj2k9nA5A4Z6KgmZLQ
 eGeBQcpzsYp/e3fJ6g2cPgmebQ6WQH+ld28QMD3RoMwcwbHWjNe/UqoLOAMvDAlOpWU9
 UBBBP0T+jM935yTYaf81v3WXDYuhOiM6PN9RKWNaE372xOv7GJd9qXQJnuUaozMvCPbF
 k5+g==
X-Gm-Message-State: APuU4Z8Ym/TOa6sfLeHLi2NqMmkBB36PCzILecOXi8Pg+10OfiPJu9zv
 6hR2l/hl5mU+Q89gtIArTnZJaSqhVwwHvjIpkMtYi9Wt6TewSenByRUrwa96rCvGjhU=
X-Gm-Gg: AZFdTZchYxcnKFkgImJcWBL0GnYilXI7o1uhb7g+DYUOI6p5k5QBNCKt0LrqxJ+SNaF
 eYp/D0GPkRhTnNzGzSybx5OWWplzsyd47tDJhB0jj+dPNC8WtFSDuhPILz+s4eDP+WdL3MnV0PN
 gqOIB4sgXT6cDHBUeojY9YZ/4mD/u4LCS3jGbYsQisM+k7s6SgwE1uBP2Kbf49+rf1K7tFg7NQC
 34cDTFNvUarrlHbtsA0DVrKIErSMnYvYOmtabmqfnf/IqJP4KvgraLActJOtYJ0YiqXGpF7jwWK
 73L/B3wi2tQOsgWrbe115NCz4hfYe3QFOiUIx9H8Un87dXtTQNFKYjbd0z1zGaDy+V6phWpAfEE
 mH0WcBvx/s5nsLo9VmsXi9Ndq3867Y4xWLTGWE4G5i7e1A4U/C9gmdvG67fw4xc2ifLHjipsINg
 oZtQ6mpKEqpwI6eZ81CXThbPXFz1HORK1z+RkupDYZPen8nECVL4856dyniMn5aLHyLVmFXxfa3
 JWcz6PVoeMBgm6uwEfQruXQCu9YeIMjECo0KQa9AfV3FpgzUJFRbyWJGc8aNDINylOu0r34MAsk
 0guCtt/4Fy6Tih6bV1K8mUqCIik5st6NYumkvVIAwxq4Tn6c2lnWBYgeGEQCVPzLFVj4KDC6yQj
 GW7xt35kH
X-Received: by 2002:a05:690c:e21b:10b0:8b5:942b:1995 with SMTP id
 00721157ae682-8b5942b24c4mr23613747b3.45.1795972196054; 
 Sun, 29 Nov 2026 09:09:56 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:c9dd:5601:d0c8:5eb6])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b52028d160sm120348927b3.10.2026.11.29.09.09.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 09:09:55 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Sun, 29 Nov 2026 11:09:21 -0600
Subject: [PATCH v2 2/9] hw/ufs: Add Spacemit K3 UFS controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-spacemit_k3-v2-2-462c078463e9@oss.tenstorrent.com>
References: <20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com>
In-Reply-To: <20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Jeuk Kim <jeuk20.kim@samsung.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, mps@arvanta.net, 
 tgamblin@baylibre.com, w1355457260@gmail.com
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::112c;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x112c.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement a UFS controller for Spacemit K3 that is built on top of the
existing sysbus-ufs controller. The K3 has a standard UFS controller
with a vendor region with PHY registers overlayed at 0x1b00 within the
sysbus-ufs device's standard register region.

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 MAINTAINERS              |   1 +
 hw/ufs/meson.build       |   1 +
 hw/ufs/spacemit_k3_ufs.c | 109 +++++++++++++++++++++++++++++++++++++++++++++++
 hw/ufs/spacemit_k3_ufs.h |  27 ++++++++++++
 hw/ufs/trace-events      |   4 ++
 5 files changed, 142 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index a9dbb39815..89e40885a0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1858,6 +1858,7 @@ Spacemit Machines
 M: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
 L: qemu-riscv@nongnu.org
 S: Supported
+F: hw/ufs/spacemit_*.c
 F: target/riscv/tcg/spacemit_csr.c
 
 Tenstorrent Machines
diff --git a/hw/ufs/meson.build b/hw/ufs/meson.build
index a84627b96a..a8ba27fe16 100644
--- a/hw/ufs/meson.build
+++ b/hw/ufs/meson.build
@@ -1,3 +1,4 @@
 system_ss.add(when: 'CONFIG_UFS', if_true: files('ufs.c', 'lu.c'))
 system_ss.add(when: 'CONFIG_UFS_PCI', if_true: files('ufs-pci.c'))
 system_ss.add(when: 'CONFIG_UFS_SYSBUS', if_true: files('ufs-sysbus.c'))
+system_ss.add(when: 'CONFIG_SPACEMIT', if_true: files('spacemit_k3_ufs.c'))
diff --git a/hw/ufs/spacemit_k3_ufs.c b/hw/ufs/spacemit_k3_ufs.c
new file mode 100644
index 0000000000..03a631e45f
--- /dev/null
+++ b/hw/ufs/spacemit_k3_ufs.c
@@ -0,0 +1,109 @@
+/*
+ * Spacemit K3 UFS Controller
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * Copyright 2026 Anirudh Srinivasan
+ */
+
+#include "qemu/osdep.h"
+#include "hw/core/sysbus.h"
+#include "qom/object.h"
+#include "qemu/module.h"
+#include "hw/ufs/spacemit_k3_ufs.h"
+#include "system/memory.h"
+#include "trace.h"
+
+#define K3_UFS_VENDOR_BASE 0x1b00
+#define K3_UFS_VENDOR_SIZE 0x500
+
+#define K3_UFS_TOTAL_SIZE 0x2000
+
+#define K3_UFS_MPHY_PU_PLL_LOCK BIT(31)
+
+#define K3_UFS_MPHY_PU_CTRL 0x4
+
+static uint64_t spacemit_k3_ufs_vendor_read(void *opaque, hwaddr addr,
+                                              unsigned size)
+{
+    uint32_t ret = 0;
+
+    switch (addr) {
+    case K3_UFS_MPHY_PU_CTRL:
+        ret = K3_UFS_MPHY_PU_PLL_LOCK;
+        break;
+    }
+
+    trace_spacemit_k3_ufs_vendor_read(addr, size, ret);
+    return ret;
+}
+
+static void spacemit_k3_ufs_vendor_write(void *opaque, hwaddr addr,
+                                           uint64_t value, unsigned size)
+{
+    trace_spacemit_k3_ufs_vendor_write(addr, size, value);
+}
+
+static const MemoryRegionOps spacemit_k3_ufs_vendor_ops = {
+    .read = spacemit_k3_ufs_vendor_read,
+    .write = spacemit_k3_ufs_vendor_write,
+    .endianness = DEVICE_LITTLE_ENDIAN,
+    .impl = {
+            .min_access_size = 4,
+            .max_access_size = 4,
+        },
+};
+
+static void spacemit_k3_ufs_realize(DeviceState *dev, Error **errp)
+{
+    SpacemitK3UFSState *s = SPACEMIT_K3_UFS(dev);
+    SysBusDevice *sbd = SYS_BUS_DEVICE(dev);
+    SysBusDevice *ufs_sbd = SYS_BUS_DEVICE(&s->ufs);
+
+    memory_region_init(&s->container, OBJECT(s), "k3.ufs",
+                       K3_UFS_VENDOR_BASE + K3_UFS_VENDOR_SIZE);
+    sysbus_init_mmio(sbd, &s->container);
+
+    sysbus_realize(ufs_sbd, errp);
+    memory_region_add_subregion(&s->container, 0,
+                                sysbus_mmio_get_region(ufs_sbd, 0));
+
+    sysbus_pass_irq(sbd, ufs_sbd);
+    s->bus = BUS(&s->ufs.ufs.bus);
+
+    memory_region_init_io(
+        &s->vendor_mem, OBJECT(s), &spacemit_k3_ufs_vendor_ops, s,
+        "k3.ufs.vendor", K3_UFS_VENDOR_SIZE);
+    memory_region_add_subregion_overlap(&s->container, K3_UFS_VENDOR_BASE,
+                                &s->vendor_mem, 1);
+}
+
+static void spacemit_k3_ufs_instance_init(Object *obj)
+{
+
+    SpacemitK3UFSState *s = SPACEMIT_K3_UFS(obj);
+
+    object_initialize_child(obj, "ufs", &s->ufs, TYPE_SYSBUS_UFS);
+}
+
+static void spacemit_k3_ufs_class_init(ObjectClass *oc, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(oc);
+
+    dc->realize = spacemit_k3_ufs_realize;
+}
+
+static const TypeInfo spacemit_k3_ufs_info = {
+    .name = TYPE_SPACEMIT_K3_UFS,
+    .parent = TYPE_SYS_BUS_DEVICE,
+    .instance_size = sizeof(SpacemitK3UFSState),
+    .instance_init = spacemit_k3_ufs_instance_init,
+    .class_init = spacemit_k3_ufs_class_init,
+};
+
+static void spacemit_k3_ufs_register_types(void)
+{
+    type_register_static(&spacemit_k3_ufs_info);
+}
+
+type_init(spacemit_k3_ufs_register_types)
diff --git a/hw/ufs/spacemit_k3_ufs.h b/hw/ufs/spacemit_k3_ufs.h
new file mode 100644
index 0000000000..68b9c13323
--- /dev/null
+++ b/hw/ufs/spacemit_k3_ufs.h
@@ -0,0 +1,27 @@
+/*
+ * Spacemit K3 UFS Controller
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * Copyright 2026 Anirudh Srinivasan
+ */
+
+#ifndef HW_UFS_SPACEMIT_K3_UFS_H
+#define HW_UFS_SPACEMIT_K3_UFS_H
+
+#include "hw/core/sysbus.h"
+#include "hw/ufs/ufs-sysbus.h"
+#include "qom/object.h"
+
+#define TYPE_SPACEMIT_K3_UFS "spacemit.k3.ufs"
+OBJECT_DECLARE_SIMPLE_TYPE(SpacemitK3UFSState, SPACEMIT_K3_UFS)
+
+struct SpacemitK3UFSState {
+    SysBusDevice parent_obj;
+    SysbusUfsState ufs;
+    MemoryRegion container;  /* Main MMIO container */
+    MemoryRegion vendor_mem; /* Vendor regs (0x1b00 onwards) */
+    BusState *bus;
+};
+
+#endif
diff --git a/hw/ufs/trace-events b/hw/ufs/trace-events
index 17acbebd30..81bd9b517f 100644
--- a/hw/ufs/trace-events
+++ b/hw/ufs/trace-events
@@ -61,3 +61,7 @@ ufs_err_mcq_delete_cq_sq_not_deleted(uint8_t sqid, uint8_t cqid) "mcq sq %"PRIu8
 # HID (Host Initiated Defragmentation)
 ufs_hid_defrag_operation(uint8_t op, uint8_t state) "HID defrag operation 0x%"PRIx8", new state 0x%"PRIx8""
 ufs_hid_defrag_progress(uint32_t remaining, uint8_t progress) "HID defrag remaining %"PRIu32", progress %"PRIu8"%%"
+
+# spacemit_k3_ufs.c
+spacemit_k3_ufs_vendor_read(uint64_t offset, uint32_t size, uint64_t data) "offset 0x%" PRIx64 " size %u: data 0x%" PRIx64
+spacemit_k3_ufs_vendor_write(uint64_t offset, uint32_t size, uint64_t data) "offset 0x%" PRIx64 " size %u: data 0x%" PRIx64

-- 
2.43.0


