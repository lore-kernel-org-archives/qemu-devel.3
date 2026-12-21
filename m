Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86DAC606A330
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 22:12:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=YkL/EivS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfla0-0000gl-Ag; Mon, 21 Dec 2026 17:10:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xflZw-0000cR-RL
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 17:10:00 -0500
Received: from mail-yw1-x1132.google.com ([2607:f8b0:4864:20::1132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xflZu-0000LR-If
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 17:10:00 -0500
Received: by mail-yw1-x1132.google.com with SMTP id
 00721157ae682-8b91030a189so1763557b3.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 14:09:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797890997; x=1798495797; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cd1SQHKNSf9JO/IJWDmpR69CbJhF2EjBTX9OE06/lFU=;
 b=YkL/EivSybu82yoLFF+kwPBzai0iMfzFB8wCjDby9x99v0aBcZbDmppUU7zRlorxfY
 UIxyXLRhaELHy6u6tjjf0VnauRbqIoMqfDwU/wb+Q100mEQScKh8Ex8NhnsBoPrdz6Qq
 71BKOu4lmK7MuvuTjpFYVb4cc1s0tQZvlJXPkB9timSSsgiTkgTI/Krp00lncRv8Lcuw
 tox+cFrLaHLnv41biBpG4Db4A/yJ7J88SRelcmTFQrarTqvKuqJJ0y0bRCwzLy/+tXry
 X0x5MVX8/LKVosbwOXUQNUbfPb0UMTBB4jIuZ7wR+D57TH3vqbGvviTVK8L67tlEtp+C
 Zf8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797890997; x=1798495797;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cd1SQHKNSf9JO/IJWDmpR69CbJhF2EjBTX9OE06/lFU=;
 b=I4/Q9WJpdw76YlGlY/ULNILRYk68ToLD9/1Y+R81W8FxxWI2lhF/4xQO53qdEpCqbx
 l+2uKEGcAFmSWQYBhE4x5FDvKSLQNv5DIpaiJ9d3RRdTlOJyY/BfNjkuJOcUUPpJZmuv
 CgUaJYXztakOOjJVdFJ7QPk7NFb0ZvyyOu34ZNCsfA9vKd4iX6xlKT90lldfhAoG/ksH
 GXqs/LzsWMtGGkmmSew4zg76xs3492fky47S0lFVz/KnHwxZiUNCYjpausjdPe9E3EZ0
 ip55ys4OsDpCKx2+nhSfHCAhcDSLN3i7Q5l95Xw7qgNYTIWKx0Bmv6y+ZiEhfEzqDkTV
 OXJA==
X-Gm-Message-State: AB4q+uGRH38RmUmF7NmIi8mnKUAvUfIdwrMjxz6FgNzILcxi9GZ8hWWb
 6rrQG+Mx5iUSX/kDRavu9nHEQtNYcLi2WNEv2a0PelLo1mOZtzWFJK8/JAWa/ql1qMs=
X-Gm-Gg: AZFdTZcrbFBp12mWa4AiZ9ba3BhenhqHJc0SccDWFmpEOn33BQKYXZSVD3vWgZVEndp
 D2eSGGITM/2tIRChA9X0XcFW44HZnVNyZc4gfqAjOVUeB3bQbONOjVbBvXhyi9deSMxWkGmDmV+
 JNYXIzk93IMejOIsR9CPEcJf6LiuK6G0kJVuSt4+3ZyRM12phvnWiQUQ0u/uSP77ZaFwyBaxyjJ
 aYptPl2nbDmVFLuzgCE40JMZRJ1/QljYw58bo4uPE1fh6OwvVCtuqVaiS4fWmUedrEQ2Y2TRmyK
 Lam0J8o1g1eMnzugr3DsoWXLiADp9sXL6aREXza2/AtUjZSpSgLz6PPi+Gx1snSOOFj73MlgOSd
 RBBARRmbqDFjNH9wCmyWivOy1L6aIMlx1+6ijKaxEI9HdMbb2ARyKIi+zQN24zEbE8NMWpC+Bt0
 NGqKTqdh6d3HiA9dvSAepwPMRoRbP762kcB4Aqr7TLODqeU16rq+foQpADm5eRI9fU2cnm52a7K
 NmgB1Q4fA0HyPC7M1zPcack+T7glyMncCBp6KQckX7kuRQHYAlbml0BpqBMNEQmx1iFAAAtf9o/
 vuMS9TjzZlSMt4SGXnAy31Go9x7KaswNtuiUmOaLplhEklrqodO9UZCSrX2FZPRfTbQZXugBgYo
 wW81J7AQIYWkpzHTJt5koOMQfaaKGY64=
X-Received: by 2002:a05:690c:294:b0:8b9:4f5:9ea1 with SMTP id
 00721157ae682-8b904f5b56bmr12911917b3.20.1797890997386; 
 Mon, 21 Dec 2026 14:09:57 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:ab11:99cd:85e4:d8b2])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8f6cbab58sm26919177b3.8.2026.12.21.14.09.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 14:09:57 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Mon, 21 Dec 2026 16:09:34 -0600
Subject: [PATCH v3 2/9] hw/ufs: Add Spacemit K3 UFS controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-spacemit_k3-v3-2-aa515cbd887b@oss.tenstorrent.com>
References: <20261221-spacemit_k3-v3-0-aa515cbd887b@oss.tenstorrent.com>
In-Reply-To: <20261221-spacemit_k3-v3-0-aa515cbd887b@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, qemu-riscv@nongnu.org, 
 Jeuk Kim <jeuk20.kim@samsung.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, mps@arvanta.net, 
 tgamblin@baylibre.com, w1355457260@gmail.com, 
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::1132;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x1132.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement a UFS controller for Spacemit K3 that is built on top of the
existing sysbus-ufs controller. The K3 has a standard UFS controller
with a vendor region with PHY registers overlayed at 0x1b00 within the
sysbus-ufs device's standard register region.

Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
Tested-by: Zixin Wang <w1355457260@gmail.com>
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 MAINTAINERS              |   1 +
 hw/riscv/Kconfig         |   5 +++
 hw/ufs/meson.build       |   1 +
 hw/ufs/spacemit_k3_ufs.c | 114 +++++++++++++++++++++++++++++++++++++++++++++++
 hw/ufs/spacemit_k3_ufs.h |  28 ++++++++++++
 hw/ufs/trace-events      |   4 ++
 6 files changed, 153 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 49e03f9e2e..ed9f075dbf 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1867,6 +1867,7 @@ Spacemit Machines
 M: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
 L: qemu-riscv@nongnu.org
 S: Supported
+F: hw/ufs/spacemit_*.c
 F: target/riscv/tcg/spacemit_csr.c
 
 Tenstorrent Machines
diff --git a/hw/riscv/Kconfig b/hw/riscv/Kconfig
index 807fcaaf28..61111ee66a 100644
--- a/hw/riscv/Kconfig
+++ b/hw/riscv/Kconfig
@@ -133,6 +133,11 @@ config SIFIVE_U
     select SSI_SD
     select UNIMP
 
+config SPACEMIT
+    bool
+    default y
+    select UFS_SYSBUS
+
 config SPIKE
     bool
     default y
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
index 0000000000..5cc26c4e47
--- /dev/null
+++ b/hw/ufs/spacemit_k3_ufs.c
@@ -0,0 +1,114 @@
+/*
+ * Spacemit K3 UFS Controller
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * Copyright 2026 Tenstorrent
+ * Authors: Anirudh Srinivasan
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
+    qdev_prop_set_uint8(DEVICE(&s->ufs), "num-lanes", 2);
+
+    if (!sysbus_realize(SYS_BUS_DEVICE(ufs_sbd), errp)) {
+        return;
+    }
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
index 0000000000..946a9873bb
--- /dev/null
+++ b/hw/ufs/spacemit_k3_ufs.h
@@ -0,0 +1,28 @@
+/*
+ * Spacemit K3 UFS Controller
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * Copyright 2026 Tenstorrent
+ * Authors: Anirudh Srinivasan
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


