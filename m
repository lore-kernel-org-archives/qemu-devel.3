Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0BF8606A31C
	for <qemu-devel@archiver.kernel.org>; Sun, 29 Nov 2026 17:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=BYBwwAj5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXiPh-00012A-Cz; Sun, 29 Nov 2026 12:10:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xXiPa-0000zv-Iz
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 12:10:03 -0500
Received: from mail-yw1-x1131.google.com ([2607:f8b0:4864:20::1131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xXiPX-0005pZ-6N
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 12:10:02 -0500
Received: by mail-yw1-x1131.google.com with SMTP id
 00721157ae682-8b30cbfa628so68703357b3.0
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 09:09:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1795972198; x=1796576998; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qp1RFZZpAFBdjUHuUh30g0zvAoHdkl7n/Rn8XmCf2g8=;
 b=BYBwwAj5qF1zIfslAfm91dNt46Cm7YCKlgaUTZHIYfzhwXcNK9SYVQ37nvzjsxKCzw
 w7dqg1k9ILSKi48r4F9fFlv/q/PkDnOPXoG1x3UxRKqH9IP4JewaNWs/fAYbMe1Be8iq
 5pzuIwGeIRWSqCse3t31jBgiOmVh8kWasTefW+F0uIaJS3tsuEXKgXYQXhHaLYNSgtVn
 zhY8wjU67Hor6YgyiteVTsl4ZECd199FDoM8VNqc9HOEWQG5/YMDnYp5Ye4We+s4JHzG
 dCABeNcfShK4L+/e+K2N21WVcKTm2EyFFRX+ubOzE2JntYZKzTRrEhkM38uzolh0Bumi
 HvkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795972198; x=1796576998;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qp1RFZZpAFBdjUHuUh30g0zvAoHdkl7n/Rn8XmCf2g8=;
 b=ZIIcHb9j7xMdLPUE627ghOa4JBZ5kPmVWEINsr6AA/dX7aIuAu6rEdb3maPDd4Ov33
 5Tfz49upcOoSF7ZfaUXhkHU01dFm1a6G3Y9a5FA6LrY3UcLPRTCIgU9Ksl4vOfm/fGLn
 zmK6V9wJ8jXcLYn5sMDMuIoTbtmkqcu3WbbQyzcGOjvmDYTYg2k0Wsq6IS2+YbtcHfnw
 /iGeKART/d0MclO0GKUwAScMHUZIJCvbXFUBibQo0UMJC4TTUZT57ItxkDr98C2+Vlx8
 Acfcdq42HmMctkAVNAno1IghIS5U+L15vnrp3u3C6h+KDmK7CYWPj1ElMvTU0FCqbVW+
 iv9Q==
X-Gm-Message-State: APuU4Z9Jf4nFO1QUR67SSxV2xsd3ihAeR6/mNQHNvs2xIrxI7Q6NKHFl
 IRX745dB3iaXD0uf3wsU8l8xVZ89lJEfRREtp1d84IkmtH1jo8R5wrsOWT6axNnYRsM=
X-Gm-Gg: AZFdTZf6GxALmFfv+TwT5thIc1dAuq+ngd+8aWoVXJ5ILbD90GiW+QuTRTTukyUsbyC
 Zg5HdBRAjCZbZ01eI6pcAiUVKPGUgBpo40w4TfVIyGLWhUYzibuK5pmVKDiKQx4yp5ob0l73Lm7
 P66lLWh7cxeMoMexxsZ5fYgDTuqH0wdIiOKda0cxX0D57Q+ratESEyQwRbknfhx0slM6lnYNJlF
 5ojKVneF+gKg2z2hxJp+IcyKYeE/ppkdpmSXuXr8B24DCfMXzQ0VzRQJ8MOShsniPQVF8ub5FeR
 VELdH9vE+OMmi3gopqDC2Afqh1fYX6A48DdoUCeA1ecdhWfeylHGhDShEOVbNZ0mzB46xK1FVNK
 iHqc0xK2V47AIJPMEa4j59KvLHNKzY8UyDh1HTJom66yBFcm12AZVPg2JVvGhLVsuNhmtIQc+Nj
 O/6YdfpXPfoDGXCmF/wf7QPquSrUy5ksqpe/Gq7r+81zoCdhTNM5WtTmS6Lw7zYxk5a+rmQ205y
 a9gOM0Cjm6EX1/hZfN+Ra2CXIkqAj73EBek4EGOFXOGlikQsmnbjPqteES5UUsWuLaUSwp/M54O
 /MQsWwLp+8A1oOaFr1S8NJWihC3F6jHdHSNQ+GNywLjzTHjeMdbX6ghGLD0hDG6aAMScPMSaKO8
 NMFwkuAnV
X-Received: by 2002:a05:690c:6b8a:b0:8b4:f747:bcc5 with SMTP id
 00721157ae682-8b5204a89cbmr122434357b3.30.1795972198177; 
 Sun, 29 Nov 2026 09:09:58 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:c9dd:5601:d0c8:5eb6])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b52028d160sm120348927b3.10.2026.11.29.09.09.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 09:09:57 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Sun, 29 Nov 2026 11:09:23 -0600
Subject: [PATCH v2 4/9] hw/misc: Add a model for Spacemit K3 syscons
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-spacemit_k3-v2-4-462c078463e9@oss.tenstorrent.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1131;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x1131.google.com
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a model for syscons in the Spacemit K3 SoC that implement Clocks,
Reset, DDR Control and other mischallaneous functionality.

Minimal functionality is implemented for each device so that the
spacemit-k3 machine can boot up till U-Boot/EDK2.

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 MAINTAINERS                          |   2 +
 hw/misc/meson.build                  |   1 +
 hw/misc/spacemit_k3_syscon.c         | 338 +++++++++++++++++++++++++++++++++++
 hw/misc/trace-events                 |   8 +
 include/hw/misc/spacemit_k3_syscon.h |  80 +++++++++
 5 files changed, 429 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 52a9ffbb33..7dfae9f40d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1858,8 +1858,10 @@ Spacemit Machines
 M: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
 L: qemu-riscv@nongnu.org
 S: Supported
+F: hw/misc/spacemit_*.c
 F: hw/ssi/spacemit_*.c
 F: hw/ufs/spacemit_*.c
+F: include/hw/misc/spacemit_*.h
 F: include/hw/ssi/spacemit_*.h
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
index 0000000000..8761fd3a9a
--- /dev/null
+++ b/hw/misc/spacemit_k3_syscon.c
@@ -0,0 +1,338 @@
+/*
+ * Spacemit K3 Syscons
+ *
+ * Control clocks, resets, ddr and misc functionality
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * Copyright 2026 Anirudh Srinivasan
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
+#define BOOT_MODE_VALUE_NOR 0x10000200
+#define BOOT_MODE_VALUE_EMMC 0x10000000
+#define BOOT_MODE_VALUE_NAND 0x10000400
+#define BOOT_MODE_VALUE_UFS 0x10000600
+#define BOOT_MODE_VALUE_USB 0x10001000
+#define BOOT_MODE_VALUE_UART 0x10001800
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
+        break;
+    }
+
+    trace_spacemit_k3_syscon_mpmu_read(offset, size, ret);
+    return ret;
+}
+
+static void spacemit_k3_syscon_mpmu_write(void *opaque, hwaddr offset,
+                                  uint64_t value, unsigned size)
+{
+    trace_spacemit_k3_syscon_mpmu_write(offset, size, value);
+    qemu_log_mask(LOG_UNIMP, "%s: unimplemented write (size %u, offset 0x%"
+                  HWADDR_PRIx ", value 0x%" PRIx64 ")\n",
+                  TYPE_SPACEMIT_K3_SYSCON_MPMU_UNIT, size, offset, value);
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
+        break;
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
+static uint32_t spacemit_k3_boot_mode_value(int boot_mode)
+{
+    static const uint32_t boot_mode_values[] = {
+      [SPACEMIT_K3_BOOT_MODE_EMMC] = BOOT_MODE_VALUE_EMMC,
+      [SPACEMIT_K3_BOOT_MODE_NOR] = BOOT_MODE_VALUE_NOR,
+      [SPACEMIT_K3_BOOT_MODE_NAND] = BOOT_MODE_VALUE_NAND,
+      [SPACEMIT_K3_BOOT_MODE_UFS] = BOOT_MODE_VALUE_UFS,
+      [SPACEMIT_K3_BOOT_MODE_USB] = BOOT_MODE_VALUE_USB,
+      [SPACEMIT_K3_BOOT_MODE_UART] = BOOT_MODE_VALUE_UART,
+    };
+
+    if (boot_mode < 0 || boot_mode >= ARRAY_SIZE(boot_mode_values)) {
+        return BOOT_MODE_VALUE_NOR;
+    }
+
+    return boot_mode_values[boot_mode];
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
+
+    s->b40010 = 0;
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
+    s->regs[TO_REG(BOOT_PIN_SELECT)] =
+        spacemit_k3_boot_mode_value(s->boot_mode);
+}
+
+static const Property spacemit_k3_cpu_config_properties[] = {
+    DEFINE_PROP_INT32("boot-mode", SpacemitK3CPUConfigState, boot_mode,
+                      SPACEMIT_K3_BOOT_MODE_NOR),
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
index 0000000000..873f2c08e1
--- /dev/null
+++ b/include/hw/misc/spacemit_k3_syscon.h
@@ -0,0 +1,80 @@
+/*
+ * Spacemit K3 Syscons
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * Copyright 2026 Anirudh Srinivasan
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
+    int boot_mode;
+};
+
+enum {
+    SPACEMIT_K3_BOOT_MODE_EMMC,
+    SPACEMIT_K3_BOOT_MODE_NOR,
+    SPACEMIT_K3_BOOT_MODE_NAND,
+    SPACEMIT_K3_BOOT_MODE_UFS,
+    SPACEMIT_K3_BOOT_MODE_USB,
+    SPACEMIT_K3_BOOT_MODE_UART,
+};
+
+#endif /* HW_MISC_SPACEMIT_K3_SYSCON_H */

-- 
2.43.0


