Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69DA606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 22:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=FUp0zaqo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfla1-0000hi-04; Mon, 21 Dec 2026 17:10:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xflZz-0000fw-Mj
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 17:10:03 -0500
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xflZw-0000U4-EO
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 17:10:03 -0500
Received: by mail-yw1-x1134.google.com with SMTP id
 00721157ae682-8b8dd58ed59so1955287b3.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 14:10:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797890999; x=1798495799; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nC/DKTfyGZ3VVzLIcyJ+G/8rkCa51yKhgRC47AIpL5k=;
 b=FUp0zaqo1eelxZHYkj0qMRwZsCqnUIZwTTRYNaMFyB2qj/pzBSBlK6rfZq6FPkKc7K
 RLRHo1ZTuGdOJWgnkT32LvLN6dEIL10wA8SBfTJfC+pfumy3F5dxbYU8D8fOvmj+ohRz
 mj5apjPH+gZdsJMk4vrTsGWe/a9zhPgTS5MG0w1tJtEjnAvlrhHJztANZDKFksB8vOw5
 Cx7Xg6k1hkXy8dl+HtKFZXefpXUNdo5dM/ybyFaMNH1ATAwjzvAA5YFRfQs0ejXZ4J5j
 +nUIyq/vf2y5NUO173TpWuCS0JRh3lFiOaGpSaixiotIRXKaURQN/yiHyKoK832tTVYG
 O84Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797890999; x=1798495799;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nC/DKTfyGZ3VVzLIcyJ+G/8rkCa51yKhgRC47AIpL5k=;
 b=LpGK4CadkrjS2EkDxZRJsc0lIrY2gh7KSskXZKjswxesmHK6Eb46N+ux821d8252Py
 hhn3urBH5H8hPBvSmSqjGNJWbO+BzusPVdRlbfhHUINKFqq4ZSbk9TIq1iriqOnD25EX
 36/iY0Vs8hkKZDlBXjmEhuPIvMqxRUTkXjtYH/kiJ++kedjMctW1Bj9D49DG+JHBYHp6
 ogmsfr5HytGjmb8+IBFlaik2d4EsejYP2bqvLNlZrKfk2N2YAYQLd3i+SkjMUa7ySaWy
 dAmCp5bgDit3dZAniKhSSYu+URBCDQmUUe72jcDGU1TaXCl7tB1oT7YSfRCAZYuPuLl6
 SeOQ==
X-Gm-Message-State: AB4q+uEatkXB7KzdCA2JqlJm1scAz2PY+vPzjaDfkSvy5NkOYX7I04Rx
 nPH6YjGUGDZqZlPcAmk/xxIVKEIQ1Y/LDPKAGUV68ce7QkoYwJr5v9TYu+Nnzj2UgWw=
X-Gm-Gg: AZFdTZehfk7F8Ccfofjr2ETToUqtCUkSty0s4KCEne7MARcNQ6MVhKhBPi2IfXLdlMl
 CAwKb1gXFUwNek8Qh5vT7RdKJmU44U8SFsVeWzSyv5tBvkOH3fAvUXU0JPpdQ9PRVrYmMKDd5Ev
 YoKVZQl2g/j2IAXS4+bgWlQQGHvOgyx3Ng7z+lJzIw+x7cZ3rYMpqWBT97Eysz8j1jYTTVL+NHh
 SSm8YU185dZF4sH38QeJ1kxIbMSMLC8q7gNUtL1RCLUVlnj8Gqh3JTevBwg2NHeGhKCoMDeghNQ
 sbHFhou/7P245HqdlZsW2nnih6jXpvEz+yFXWkyZGl5B9FUABQeq/o/tQ9ztLxJZfiU3k6MT4oL
 LwY+8TssPTxfYwdwRSQ8fGPAfMIUGxR9RNVry8qQeMRa2LOwVMKTwyTez6nTYr5PWsl4DOW5CFk
 nYjdpZGo1BmJo886GcRAy5DrUWBX/6Gkpe2IA6M35c5s5xbJ+GCQGxCH8wp0tpYj4ZRszikQR4N
 RR0pLT4y0VocnGIFUdyXYTycjs2HwFqFsg0lTGtzOktqRyBYZXbzvOvCJhjBkjOZosvz4nl+7TG
 HikIzLLk7w/L/mrhvPmT+wDADG1v2HCscD/2XxJEr+/W2GGlK0L4WY+LAu/slaqSif98YigWw8Z
 KXWfnMN0cAx4G4krK5vx6Rzf2wmgw4TWgbqdQArgaUZvmtAtISYA=
X-Received: by 2002:a05:690c:60c3:b0:8b7:d155:19a8 with SMTP id
 00721157ae682-8b8e32116ddmr25336887b3.9.1797890999281; 
 Mon, 21 Dec 2026 14:09:59 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:ab11:99cd:85e4:d8b2])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8f6cbab58sm26919177b3.8.2026.12.21.14.09.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 14:09:59 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Mon, 21 Dec 2026 16:09:36 -0600
Subject: [PATCH v3 4/9] hw/misc: Add a model for Spacemit K3 syscons
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-spacemit_k3-v3-4-aa515cbd887b@oss.tenstorrent.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1134;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x1134.google.com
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a model for syscons in the Spacemit K3 SoC that implement Clocks,
Reset, DDR Control and other miscellaneous functionality.

Minimal functionality is implemented for each device so that the
spacemit-k3 machine can boot up till U-Boot/EDK2.

Acked-by: Alistair Francis <alistair.francis@wdc.com>
Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
Tested-by: Zixin Wang <w1355457260@gmail.com>
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 MAINTAINERS                          |   2 +
 hw/misc/meson.build                  |   1 +
 hw/misc/spacemit_k3_syscon.c         | 311 +++++++++++++++++++++++++++++++++++
 hw/misc/trace-events                 |   8 +
 include/hw/misc/spacemit_k3_syscon.h |  72 ++++++++
 5 files changed, 394 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 61627d1239..670f326660 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1867,8 +1867,10 @@ Spacemit Machines
 M: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
 L: qemu-riscv@nongnu.org
 S: Supported
+F: hw/misc/spacemit_*.c
 F: hw/ssi/fsl_qspi.c
 F: hw/ufs/spacemit_*.c
+F: include/hw/misc/spacemit_*.h
 F: include/hw/ssi/fsl_qspi.h
 F: target/riscv/tcg/spacemit_csr.c
 
diff --git a/hw/misc/meson.build b/hw/misc/meson.build
index 7a071af82b..558fde8ff5 100644
--- a/hw/misc/meson.build
+++ b/hw/misc/meson.build
@@ -169,6 +169,7 @@ specific_ss.add(when: 'CONFIG_MIPS_ITU', if_true: files('mips_itu.c'))
 
 specific_ss.add(when: 'CONFIG_RISCV_MIPS_CMGCR', if_true: files('riscv_cmgcr.c'))
 specific_ss.add(when: 'CONFIG_RISCV_MIPS_CPC', if_true: files('riscv_cpc.c'))
+specific_ss.add(when: 'CONFIG_SPACEMIT', if_true: files('spacemit_k3_syscon.c'))
 if igvm.found()
    system_ss.add(when: 'CONFIG_FW_CFG_DMA', if_true: files('vmlaunchupdate.c'))
 endif
diff --git a/hw/misc/spacemit_k3_syscon.c b/hw/misc/spacemit_k3_syscon.c
new file mode 100644
index 0000000000..6ee60347df
--- /dev/null
+++ b/hw/misc/spacemit_k3_syscon.c
@@ -0,0 +1,311 @@
+/*
+ * Spacemit K3 Syscons
+ *
+ * Control clocks, resets, ddr and misc functionality
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * Copyright 2026 Tenstorrent
+ * Authors: Anirudh Srinivasan
+ */
+
+#include "qemu/osdep.h"
+#include "qapi/error.h"
+#include "migration/vmstate.h"
+#include "qemu/log.h"
+#include "qemu/module.h"
+#include "hw/core/qdev-properties.h"
+#include "system/address-spaces.h"
+#include "system/dma.h"
+#include "crypto/hash.h"
+#include "hw/core/cpu.h"
+#include "hw/misc/spacemit_k3_syscon.h"
+#include "trace.h"
+
+#define TO_REG(offset) (offset >> 2)
+
+/* CPU Config register offsets */
+#define BOOT_PIN_SELECT 0x20
+
+/* Syscon APMU register offsets */
+#define APMU_RCPU_CLK_RES_CTRL 0x14c
+
+/* Syscon MPMU register offsets */
+#define MPMU_POSR 0x10
+
+static uint64_t spacemit_k3_syscon_mpmu_read(void *opaque, hwaddr offset,
+                                             unsigned size)
+{
+    uint64_t ret = 0;
+
+    switch (offset) {
+    case MPMU_POSR:
+        ret = 0xff000000;
+        break;
+    default:
+        qemu_log_mask(LOG_UNIMP, "%s: unimplemented read (size %u, offset 0x%"
+                      HWADDR_PRIx ")\n", TYPE_SPACEMIT_K3_SYSCON_MPMU_UNIT,
+                      size, offset);
+        return ret;
+    }
+
+    trace_spacemit_k3_syscon_mpmu_read(offset, size, ret);
+    return ret;
+}
+
+static void spacemit_k3_syscon_mpmu_write(void *opaque, hwaddr offset,
+                                  uint64_t value, unsigned size)
+{
+    qemu_log_mask(LOG_UNIMP, "%s: unimplemented write (size %u, offset 0x%"
+                  HWADDR_PRIx ", value 0x%" PRIx64 ")\n",
+                  TYPE_SPACEMIT_K3_SYSCON_MPMU_UNIT, size, offset, value);
+    return;
+}
+
+static uint64_t spacemit_k3_syscon_apmu_read(void *opaque, hwaddr offset,
+                                             unsigned size)
+{
+    uint64_t ret = 0;
+
+    switch (offset) {
+    case APMU_RCPU_CLK_RES_CTRL:
+        ret = BIT(23);
+        break;
+    default:
+        qemu_log_mask(LOG_UNIMP, "%s: unimplemented read (size %u, offset 0x%"
+                      HWADDR_PRIx ")\n", TYPE_SPACEMIT_K3_SYSCON_APMU_UNIT,
+                      size, offset);
+        return ret;
+    }
+
+    trace_spacemit_k3_syscon_apmu_read(offset, size, ret);
+    return ret;
+}
+
+static void spacemit_k3_syscon_apmu_write(void *opaque, hwaddr offset,
+                                  uint64_t value, unsigned size)
+{
+    trace_spacemit_k3_syscon_apmu_write(offset, size, value);
+}
+
+static uint64_t spacemit_k3_ddrc_read(void *opaque, hwaddr offset,
+                                      unsigned size)
+{
+    SpacemitK3DDRCState *s = opaque;
+    uint64_t ret;
+
+    /*
+     * Register offsets and names are not known
+     * Values here are set based on what
+     * DDR fw polls for and what bits it expects
+     * to be set.
+     */
+    switch (offset) {
+    case 0x10014:
+        ret = 1;
+        break;
+    case 0x10514:
+        ret = 1;
+        break;
+    case 0x10c84:
+        ret = 1;
+        break;
+    case 0x60001c:
+        ret = 1;
+        break;
+    case 0xb40010:
+        ret = s->b40010;
+        break;
+    case 0xb400c8:
+        ret = 7;
+        break;
+    default:
+        ret = 0;
+        break;
+    }
+
+    return ret;
+}
+
+static void spacemit_k3_ddrc_write(void *opaque, hwaddr offset,
+                                  uint64_t value, unsigned size)
+{
+    SpacemitK3DDRCState *s = opaque;
+
+    switch (offset) {
+    case 0xb400c4:
+        s->b40010 = value == 0 ? 1 : 0;
+        break;
+    }
+}
+
+static uint64_t spacemit_k3_cpu_config_read(void *opaque, hwaddr offset,
+                                            unsigned size)
+{
+    SpacemitK3CPUConfigState *s = SPACEMIT_K3_CPU_CONFIG(opaque);
+    uint64_t ret = s->regs[TO_REG(offset)];
+
+    trace_spacemit_k3_cpu_config_read(offset, size, ret);
+    return ret;
+}
+
+static void spacemit_k3_cpu_config_write(void *opaque, hwaddr offset,
+                                  uint64_t value, unsigned size)
+{
+    SpacemitK3CPUConfigState *s = SPACEMIT_K3_CPU_CONFIG(opaque);
+
+    trace_spacemit_k3_cpu_config_write(offset, size, value);
+
+    s->regs[TO_REG(offset)] = value;
+}
+
+static const MemoryRegionOps spacemit_k3_syscon_mpmu_ops = {
+    .read = spacemit_k3_syscon_mpmu_read,
+    .write = spacemit_k3_syscon_mpmu_write,
+    .endianness = DEVICE_LITTLE_ENDIAN,
+    .valid = {
+        .min_access_size = 4,
+        .max_access_size = 4,
+    },
+};
+
+static const MemoryRegionOps spacemit_k3_syscon_apmu_ops = {
+    .read = spacemit_k3_syscon_apmu_read,
+    .write = spacemit_k3_syscon_apmu_write,
+    .endianness = DEVICE_LITTLE_ENDIAN,
+    .valid = {
+        .min_access_size = 4,
+        .max_access_size = 4,
+    },
+};
+
+static const MemoryRegionOps spacemit_k3_ddrc_ops = {
+    .read = spacemit_k3_ddrc_read,
+    .write = spacemit_k3_ddrc_write,
+    .endianness = DEVICE_LITTLE_ENDIAN,
+    .valid = {
+        .min_access_size = 4,
+        .max_access_size = 4,
+    },
+};
+
+static const MemoryRegionOps spacemit_k3_cpu_config_ops = {
+    .read = spacemit_k3_cpu_config_read,
+    .write = spacemit_k3_cpu_config_write,
+    .endianness = DEVICE_LITTLE_ENDIAN,
+    .valid = {
+        .min_access_size = 4,
+        .max_access_size = 4,
+    },
+};
+
+static void spacemit_k3_syscon_mpmu_init(Object *obj)
+{
+    SpacemitK3SysconMPMUState *s = SPACEMIT_K3_SYSCON_MPMU_UNIT(obj);
+    SysBusDevice *dev = SYS_BUS_DEVICE(obj);
+
+    memory_region_init_io(&s->mmio, obj, &spacemit_k3_syscon_mpmu_ops, s,
+                          TYPE_SPACEMIT_K3_SYSCON_MPMU_UNIT,
+                          SPACEMIT_K3_SYSCON_MPMU_SIZE);
+    sysbus_init_mmio(dev, &s->mmio);
+}
+
+static void spacemit_k3_syscon_apmu_init(Object *obj)
+{
+    SpacemitK3SysconAPMUState *s = SPACEMIT_K3_SYSCON_APMU_UNIT(obj);
+    SysBusDevice *dev = SYS_BUS_DEVICE(obj);
+
+    memory_region_init_io(&s->mmio, obj, &spacemit_k3_syscon_apmu_ops, s,
+                          TYPE_SPACEMIT_K3_SYSCON_APMU_UNIT,
+                          SPACEMIT_K3_SYSCON_APMU_SIZE);
+    sysbus_init_mmio(dev, &s->mmio);
+}
+
+static void spacemit_k3_ddrc_init(Object *obj)
+{
+    SpacemitK3DDRCState *s = SPACEMIT_K3_DDRC(obj);
+    SysBusDevice *dev = SYS_BUS_DEVICE(obj);
+
+    memory_region_init_io(&s->mmio, obj, &spacemit_k3_ddrc_ops, s,
+                          TYPE_SPACEMIT_K3_DDRC, SPACEMIT_K3_DDRC_SIZE);
+    sysbus_init_mmio(dev, &s->mmio);
+}
+
+static void spacemit_k3_cpu_config_init(Object *obj)
+{
+    SpacemitK3CPUConfigState *s = SPACEMIT_K3_CPU_CONFIG(obj);
+    SysBusDevice *dev = SYS_BUS_DEVICE(obj);
+
+    memory_region_init_io(&s->mmio, obj, &spacemit_k3_cpu_config_ops, s,
+                          TYPE_SPACEMIT_K3_CPU_CONFIG,
+                          SPACEMIT_K3_CPU_CONFIG_SIZE);
+    sysbus_init_mmio(dev, &s->mmio);
+}
+
+static void spacemit_k3_ddrc_reset_hold(Object *obj, ResetType type)
+{
+    SpacemitK3DDRCState *s = SPACEMIT_K3_DDRC(obj);
+
+    s->b40010 = 0;
+}
+
+static void spacemit_k3_ddrc_class_init(ObjectClass *oc,
+                                               const void *data)
+{
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
+
+    rc->phases.hold = spacemit_k3_ddrc_reset_hold;
+}
+
+static void spacemit_k3_cpu_config_reset_hold(Object *obj, ResetType type)
+{
+    SpacemitK3CPUConfigState *s = SPACEMIT_K3_CPU_CONFIG(obj);
+
+    memset(s->regs, 0, sizeof(s->regs));
+    s->regs[TO_REG(BOOT_PIN_SELECT)] = s->boot_mode;
+}
+
+static const Property spacemit_k3_cpu_config_properties[] = {
+    DEFINE_PROP_UINT32("boot-mode", SpacemitK3CPUConfigState, boot_mode,
+                       0x10000200),
+};
+
+static void spacemit_k3_cpu_config_class_init(ObjectClass *klass,
+                                              const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
+
+    device_class_set_props(dc, spacemit_k3_cpu_config_properties);
+    rc->phases.hold = spacemit_k3_cpu_config_reset_hold;
+}
+
+static const TypeInfo spacemit_k3_syscon_types[] = {
+    {
+        .name = TYPE_SPACEMIT_K3_SYSCON_MPMU_UNIT,
+        .parent = TYPE_SYS_BUS_DEVICE,
+        .instance_size = sizeof(SpacemitK3SysconMPMUState),
+        .instance_init = spacemit_k3_syscon_mpmu_init,
+    },
+    {
+        .name = TYPE_SPACEMIT_K3_SYSCON_APMU_UNIT,
+        .parent = TYPE_SYS_BUS_DEVICE,
+        .instance_size = sizeof(SpacemitK3SysconAPMUState),
+        .instance_init = spacemit_k3_syscon_apmu_init,
+    },
+    {
+        .name = TYPE_SPACEMIT_K3_DDRC,
+        .parent = TYPE_SYS_BUS_DEVICE,
+        .instance_size = sizeof(SpacemitK3DDRCState),
+        .instance_init = spacemit_k3_ddrc_init,
+        .class_init = spacemit_k3_ddrc_class_init,
+    },
+    {
+        .name = TYPE_SPACEMIT_K3_CPU_CONFIG,
+        .parent = TYPE_SYS_BUS_DEVICE,
+        .instance_size = sizeof(SpacemitK3CPUConfigState),
+        .instance_init = spacemit_k3_cpu_config_init,
+        .class_init = spacemit_k3_cpu_config_class_init,
+    },
+};
+DEFINE_TYPES(spacemit_k3_syscon_types);
diff --git a/hw/misc/trace-events b/hw/misc/trace-events
index 6c425ce8da..ec7072f309 100644
--- a/hw/misc/trace-events
+++ b/hw/misc/trace-events
@@ -474,3 +474,11 @@ restore_host_x86_igvm(void) ""
 # tt_atlantis_prcm.c
 tt_atlantis_prcm_read(uint32_t domain, uint64_t offset, uint64_t data) "domain 0x%02x offset 0x%" PRIx64 " data 0x%" PRIx64
 tt_atlantis_prcm_write(uint32_t domain, uint64_t offset, uint64_t data) "domain 0x%02x offset 0x%" PRIx64 " data 0x%" PRIx64
+
+# spacemit_k3_syscon.c
+spacemit_k3_syscon_apmu_read(uint64_t offset, unsigned size, uint64_t value) "offset 0x%04" PRIx64 " size %u value 0x%08" PRIx64
+spacemit_k3_syscon_apmu_write(uint64_t offset, unsigned size, uint64_t value) "offset 0x%04" PRIx64 " size %u value 0x%08" PRIx64
+spacemit_k3_syscon_mpmu_read(uint64_t offset, unsigned size, uint64_t value) "offset 0x%04" PRIx64 " size %u value 0x%08" PRIx64
+spacemit_k3_syscon_mpmu_write(uint64_t offset, unsigned size, uint64_t value) "offset 0x%04" PRIx64 " size %u value 0x%08" PRIx64
+spacemit_k3_cpu_config_read(uint64_t offset, unsigned size, uint64_t value) "offset 0x%04" PRIx64 " size %u value 0x%08" PRIx64
+spacemit_k3_cpu_config_write(uint64_t offset, unsigned size, uint64_t value) "offset 0x%04" PRIx64 " size %u value 0x%08" PRIx64
diff --git a/include/hw/misc/spacemit_k3_syscon.h b/include/hw/misc/spacemit_k3_syscon.h
new file mode 100644
index 0000000000..1b45cccd9a
--- /dev/null
+++ b/include/hw/misc/spacemit_k3_syscon.h
@@ -0,0 +1,72 @@
+/*
+ * Spacemit K3 Syscons
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * Copyright 2026 Tenstorrent
+ * Authors: Anirudh Srinivasan
+ */
+
+#ifndef HW_MISC_SPACEMIT_K3_SYSCON_H
+#define HW_MISC_SPACEMIT_K3_SYSCON_H
+
+#include "qom/object.h"
+#include "hw/core/sysbus.h"
+#include "system/memory.h"
+#include <stdint.h>
+
+#define SPACEMIT_K3_CPU_CONFIG_SIZE 0x400
+#define SPACEMIT_K3_SYSCON_MPMU_SIZE 0x10000
+#define SPACEMIT_K3_SYSCON_APMU_SIZE 0x400
+#define SPACEMIT_K3_DDRC_SIZE 0x1000000
+
+#define TYPE_SPACEMIT_K3_SYSCON_MPMU_UNIT "spacemit-k3-syscon-mpmu"
+OBJECT_DECLARE_SIMPLE_TYPE(SpacemitK3SysconMPMUState,
+                           SPACEMIT_K3_SYSCON_MPMU_UNIT)
+#define TYPE_SPACEMIT_K3_SYSCON_APMU_UNIT "spacemit-k3-syscon-apmu"
+OBJECT_DECLARE_SIMPLE_TYPE(SpacemitK3SysconAPMUState,
+                           SPACEMIT_K3_SYSCON_APMU_UNIT)
+#define TYPE_SPACEMIT_K3_DDRC "spacemit-k3-ddrc"
+OBJECT_DECLARE_SIMPLE_TYPE(SpacemitK3DDRCState, SPACEMIT_K3_DDRC)
+#define TYPE_SPACEMIT_K3_CPU_CONFIG "spacemit-k3-cpu-config"
+OBJECT_DECLARE_SIMPLE_TYPE(SpacemitK3CPUConfigState, SPACEMIT_K3_CPU_CONFIG)
+
+
+struct SpacemitK3SysconMPMUState {
+    /*< private >*/
+    SysBusDevice parent_obj;
+    /*< public >*/
+
+    MemoryRegion mmio;
+};
+
+struct SpacemitK3SysconAPMUState {
+    /*< private >*/
+    SysBusDevice parent_obj;
+    /*< public >*/
+
+    MemoryRegion mmio;
+};
+
+struct SpacemitK3DDRCState {
+    /*< private >*/
+    SysBusDevice parent_obj;
+    /*< public >*/
+
+    MemoryRegion mmio;
+
+    /* Register at offset 0xb40010 that stores some state */
+    uint32_t b40010;
+};
+
+struct SpacemitK3CPUConfigState {
+    /*< private >*/
+    SysBusDevice parent_obj;
+    /*< public >*/
+
+    MemoryRegion mmio;
+    uint32_t regs[SPACEMIT_K3_CPU_CONFIG_SIZE >> 2];
+    uint32_t boot_mode;
+};
+
+#endif /* HW_MISC_SPACEMIT_K3_SYSCON_H */

-- 
2.43.0


