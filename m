Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC3F606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 16:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTUZN7PB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfK5v-0006Yr-N4; Sun, 20 Dec 2026 11:49:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <163wangjack@gmail.com>)
 id 1xfK5V-0006FB-9W
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 11:48:48 -0500
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <163wangjack@gmail.com>)
 id 1xfK5T-0002E5-0g
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 11:48:45 -0500
Received: by mail-pg1-x533.google.com with SMTP id
 41be03b00d2f7-ce420ef6a49so431852a12.0
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 08:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797785321; x=1798390121; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fO5KG2xbnkt+d6xcVDXkWVn+TSwRCD+bOHpec2wEHHA=;
 b=NTUZN7PBHFIZXeZxhquVGcl60XJvMJhx7ESTQRoCHba+cNZqJ2Rt4dx8AzwVjVJIjN
 SfkK4DvlPjG3keV2nI5nnPcLHWg9pHapTN1x1mbKtGW4pd2NbsqcorYrRw48t+Z+PK1a
 y2WY8iOlOKbXyznD2tAUKSW05eXdV2RFINJ2JsrbNVBR0cSn3hUVbU0uDQAEQrOEFUbv
 p26/fY/cp+/wzPZUpiIluRwkxL1hHts8mPR3jy+qcJ+/KHUzrhtTqhY7M7oCm4WAGPxk
 qEvcP/zCqGFrz4EcO7TH/4lViK7k6vwejO/vnQJ5+iZTT+iAJ6ghZi31U17+P2mKp3Dx
 SQMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797785321; x=1798390121;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fO5KG2xbnkt+d6xcVDXkWVn+TSwRCD+bOHpec2wEHHA=;
 b=DvHLZQZP8NRXnXMXx46lkYdYpRFMGIKX7iRlDP7I+cqcE3RRdn1Ay2+LbiiZsdD2fP
 epDsgKRZtuQTPM5727LBR8Mtbv4YOMVj6imT7Q+wO+exFx2rOFlle9+iN8MQ3oXK8A4A
 BpYhgKfT1l/HMLvN5c9br1O26DDTfx7CEuzftQyjhXMqu1+BYMHKR2MCmMeXdH67eucy
 XhGDUqX1j9ZkPxGUVNOAB0L2TicDZBkJ32DZpkIMizVHlt9Dc5M1VW4U+XJXlDDD0+TB
 RTb/2XWzqD32m7eEfMpG4jXi3hE0zYL5NqH9nwkO3FOj+d4wmLWGeBRuV44nKr9r6Bsq
 MKGA==
X-Gm-Message-State: AB4q+uEYWBmHLkvQlQ58ku0ApHIHbCAgW3kpHarGMiE8K1L4zxIoUDrU
 rQd/3Cp88E2DjI03nXCpMiGk/7/LDX6CUbip52y9PAYUNalrRtmz6FaflKlBw01/xqzccg==
X-Gm-Gg: AZFdTZffVNtZbQCghGUPO4sMzz5cbRn9EKCtP3J/E5hfOwRkgetIEI1Ah+tmhOkiGuy
 EjEyVGVBfv7sK7vH3uhkPjTAgbxGOmnGRTPSESYx2wbzyEaW8rYhK3RbSWBgEWJnA2ej6fSItRC
 rQTGnEX/Nz0O2rttjL7EOAsmuJ/b00604ABkvt95xegEYv51mI+3aGERgIOWzM5cNcKHJdCq60q
 KEtYw1xDenh5ZUW3qXZQBsG1J9GndCLPxiQPXbO0Tx2mRu7wx/mNDQrT7oTPZHwB1Crs1uA+hYP
 PB7R1hx0zAAU9KafxcRqZWgynCVIN9XBrH/zYRw0UJ+q1IoaxMov57ToJhBW+HI87DADUHkaZ1r
 DQXbKgO+qZOgxywrtDM+njOWU9hU5BJWZkdxhHpa9ll9gv2mDLom06k6tMNlnWhV928rSarZ0aa
 NBuyEQx1ECgl7TaCoYu0hvjqEYXSEt+amCa1lxoVmqJWugtrh41+wCyRzrDsUkeD6aQ/0dy6Aw/
 VmSHKWsvfw9eAGUPoiDzLmZAzyVdgF2v4kjXQgF4k83vF4N7+H93iEvvCa3sWETHTby1tDXFoBE
 0DKvYJGFhTIF2hqKmj9Ykp65zr/wX01KNDg+VaWmEOyyGpqlfGQJ52f/gT92GJORYeIUw+/daRY
 3CVoizda8g+kMciWfr/a8e0t/
X-Received: by 2002:a05:6a21:398e:b0:42f:2d4f:1e00 with SMTP id
 adf61e73a8af0-42f2d4f2217mr26349637.1.1797785321200; 
 Sun, 20 Dec 2026 08:48:41 -0800 (PST)
Received: from localhost.localdomain ([223.160.192.192])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d363218sm3754739a12.29.2026.12.20.08.48.34
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sun, 20 Dec 2026 08:48:40 -0800 (PST)
From: Jack Wang <163wangjack@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Chao Liu <chao.liu@processmission.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Junze Cao <caojunze424@gmail.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH v3 2/2] hw/riscv/k230: wire up the RMU device
Date: Mon, 21 Dec 2026 00:48:17 +0800
Message-ID: <20261220164817.24633-3-163wangjack@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220164817.24633-1-163wangjack@gmail.com>
References: <20261220164817.24633-1-163wangjack@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::533;
 envelope-from=163wangjack@gmail.com; helo=mail-pg1-x533.google.com
X-Spam_score_int: -13
X-Spam_score: -1.4
X-Spam_bar: -
X-Spam_report: (-1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 FROM_STARTS_WITH_NUMS=0.738, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_STARTS_WITH_NUMS,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Instantiate and map the K230 RMU device at 0x91101000 in the K230 SoC,
replacing the previous unimplemented stub. Connect both K230 watchdogs via
the RMU "wdt0"/"wdt1" QOM links, update docs/system/riscv/k230.rst and
MAINTAINERS, and add the k230-rmu-test qtest.

Signed-off-by: Jack Wang <163wangjack@gmail.com>
---
 MAINTAINERS                 |   1 +
 docs/system/riscv/k230.rst  |   1 +
 hw/riscv/Kconfig            |   1 +
 hw/riscv/k230.c             |  14 ++-
 include/hw/riscv/k230.h     |   2 +
 tests/qtest/k230-rmu-test.c | 186 ++++++++++++++++++++++++++++++++++++
 tests/qtest/meson.build     |   3 +-
 7 files changed, 204 insertions(+), 4 deletions(-)
 create mode 100644 tests/qtest/k230-rmu-test.c

diff --git a/MAINTAINERS b/MAINTAINERS
index d496d28331..b08e4d5c83 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1910,6 +1910,7 @@ F: include/hw/dma/k230_gsdma.h
 F: include/hw/misc/k230_decomp_gzip.h
 F: tests/functional/riscv64/test_k230.py
 F: tests/qtest/k230-ddr-test.c
+F: tests/qtest/k230-rmu-test.c
 F: tests/qtest/k230-wdt-test.c
 F: tests/qtest/k230-gsdma-test.c
 F: tests/qtest/k230-decomp-gzip-test.c
diff --git a/docs/system/riscv/k230.rst b/docs/system/riscv/k230.rst
index 237611eddf..80a3f7d01e 100644
--- a/docs/system/riscv/k230.rst
+++ b/docs/system/riscv/k230.rst
@@ -19,6 +19,7 @@ The ``k230`` machine supports the following devices:
 * Core Local Interruptor (CLINT)
 * Platform-Level Interrupt Controller (PLIC)
 * 2 K230 Watchdog Timer
+* K230 Reset Management Unit (RMU)
 * 5 UART
 * K230 DDRC CFG and DDR PHY
 * System Direct Memory Access (SDMA)
diff --git a/hw/riscv/Kconfig b/hw/riscv/Kconfig
index 807fcaaf28..cbb84e4eef 100644
--- a/hw/riscv/Kconfig
+++ b/hw/riscv/Kconfig
@@ -185,6 +185,7 @@ config K230
     select SERIAL_MM
     select UNIMP
     select K230_WDT
+    select K230_RMU
     select K230_GSDMA
     select K230_DECOMP_GZIP
 
diff --git a/hw/riscv/k230.c b/hw/riscv/k230.c
index 1e4ca38579..59cefadcd4 100644
--- a/hw/riscv/k230.c
+++ b/hw/riscv/k230.c
@@ -115,6 +115,7 @@ static void k230_soc_init(Object *obj)
     s->ddr_cfg.phy = &s->ddr_phy;
     object_initialize_child(obj, "k230-wdt0", &s->wdt[0], TYPE_K230_WDT);
     object_initialize_child(obj, "k230-wdt1", &s->wdt[1], TYPE_K230_WDT);
+    object_initialize_child(obj, "k230-rmu", &s->rmu, TYPE_K230_RMU);
     object_initialize_child(obj, "k230-gsdma", &s->gsdma, TYPE_K230_GSDMA);
     object_initialize_child(obj, "k230-decomp-gzip", &s->decomp_gzip,
                             TYPE_K230_DECOMP_GZIP);
@@ -227,6 +228,16 @@ static void k230_soc_realize(DeviceState *dev, Error **errp)
     sysbus_connect_irq(SYS_BUS_DEVICE(&s->wdt[1]), 0,
                        qdev_get_gpio_in(DEVICE(s->c908_plic), K230_WDT1_IRQ));
 
+    /* RMU */
+    object_property_set_link(OBJECT(&s->rmu), "wdt0",
+                             OBJECT(&s->wdt[0]), &error_abort);
+    object_property_set_link(OBJECT(&s->rmu), "wdt1",
+                             OBJECT(&s->wdt[1]), &error_abort);
+    if (!sysbus_realize(SYS_BUS_DEVICE(&s->rmu), errp)) {
+        return;
+    }
+    sysbus_mmio_map(SYS_BUS_DEVICE(&s->rmu), 0, memmap[K230_DEV_RMU].base);
+
     /* Gsdma */
     if (!sysbus_realize(SYS_BUS_DEVICE(&s->gsdma), errp)) {
         return;
@@ -310,9 +321,6 @@ static void k230_soc_realize(DeviceState *dev, Error **errp)
     create_unimplemented_device("cmu", memmap[K230_DEV_CMU].base,
                                 memmap[K230_DEV_CMU].size);
 
-    create_unimplemented_device("rmu", memmap[K230_DEV_RMU].base,
-                                memmap[K230_DEV_RMU].size);
-
     create_unimplemented_device("boot", memmap[K230_DEV_BOOT].base,
                                 memmap[K230_DEV_BOOT].size);
 
diff --git a/include/hw/riscv/k230.h b/include/hw/riscv/k230.h
index 8679d09891..5ced153e7e 100644
--- a/include/hw/riscv/k230.h
+++ b/include/hw/riscv/k230.h
@@ -21,6 +21,7 @@
 #include "hw/watchdog/k230_wdt.h"
 #include "hw/dma/k230_gsdma.h"
 #include "hw/misc/k230_decomp_gzip.h"
+#include "hw/misc/k230_rmu.h"
 
 #define C908_CPU_HARTID   (0)
 
@@ -38,6 +39,7 @@ typedef struct K230SoCState {
     K230DDRCfgState ddr_cfg;
     K230DDRPhyState ddr_phy;
     K230WdtState wdt[2];
+    K230RmuState rmu;
     K230GSDMAState gsdma;
     K230DecompGzipState decomp_gzip;
     MemoryRegion sram;
diff --git a/tests/qtest/k230-rmu-test.c b/tests/qtest/k230-rmu-test.c
new file mode 100644
index 0000000000..afbe42ee3a
--- /dev/null
+++ b/tests/qtest/k230-rmu-test.c
@@ -0,0 +1,186 @@
+/*
+ * QTest for the K230 Reset Management Unit.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#include "qemu/osdep.h"
+#include "qemu/bitops.h"
+#include "libqtest.h"
+#include "hw/misc/k230_rmu.h"
+
+#define K230_RMU_BASE  0x91101000ULL
+#define K230_WDT0_BASE 0x91106000ULL
+#define K230_WDT_TORR  0x04
+
+static inline uint32_t rd(QTestState *qts, uint64_t off)
+{
+    return qtest_readl(qts, K230_RMU_BASE + off);
+}
+
+static inline void wr(QTestState *qts, uint64_t off, uint32_t val)
+{
+    qtest_writel(qts, K230_RMU_BASE + off, val);
+}
+
+/* Per-bit "Reset" column from K230 TRM ch. 2.1.5 (*_rst_done resets to 0). */
+static void test_reset_values(void)
+{
+    QTestState *qts = qtest_init("-machine k230");
+
+    g_assert_cmphex(rd(qts, K230_RMU_CPU0_CTRL),  ==, 0x00000000);
+    g_assert_cmphex(rd(qts, K230_RMU_CPU1_CTRL),  ==, 0x00000001);
+    g_assert_cmphex(rd(qts, K230_RMU_AI_CTRL),    ==, 0x00000000);
+    g_assert_cmphex(rd(qts, K230_RMU_PERI0_CTRL), ==, 0x000ff0ff);
+    g_assert_cmphex(rd(qts, K230_RMU_PERI1_CTRL), ==, 0x007e7fff);
+    g_assert_cmphex(rd(qts, K230_RMU_HISYS_CTRL), ==, 0x00000000);
+    g_assert_cmphex(rd(qts, K230_RMU_SRAM_CTRL),  ==, 0x00000002);
+    g_assert_cmphex(rd(qts, K230_RMU_ISP_CTRL),   ==, 0x0000039f);
+
+    g_assert_cmphex(rd(qts, K230_RMU_CPU0_TIM),   ==, 0x00fff880);
+    g_assert_cmphex(rd(qts, K230_RMU_USB_TIM),    ==, 0x0008d288);
+
+    qtest_quit(qts);
+}
+
+static void test_tim_storage(void)
+{
+    QTestState *qts = qtest_init("-machine k230");
+
+    g_assert_cmphex(rd(qts, K230_RMU_MCTL_TIM), ==, 0x00000304);
+    wr(qts, K230_RMU_MCTL_TIM, 0x12345678);
+    g_assert_cmphex(rd(qts, K230_RMU_MCTL_TIM), ==, 0x12345678);
+
+    qtest_quit(qts);
+}
+
+static void test_reserved_bits(void)
+{
+    QTestState *qts = qtest_init("-machine k230");
+    uint32_t before = rd(qts, K230_RMU_ISP_CTRL);
+
+    wr(qts, K230_RMU_ISP_CTRL, before | BIT(15));
+    g_assert_cmphex(rd(qts, K230_RMU_ISP_CTRL) & BIT(15), ==, 0);
+
+    qtest_quit(qts);
+}
+
+static void test_cpu_write_enable(void)
+{
+    QTestState *qts = qtest_init("-machine k230");
+
+    wr(qts, K230_RMU_CPU0_CTRL, K230_RMU_CPU_RESET);
+    g_assert_cmphex(rd(qts, K230_RMU_CPU0_CTRL), ==, 0);
+
+    wr(qts, K230_RMU_CPU0_CTRL,
+       K230_RMU_CPU_RESET | (K230_RMU_CPU_RESET << K230_RMU_WE_SHIFT));
+    g_assert_cmphex(rd(qts, K230_RMU_CPU0_CTRL), ==, K230_RMU_CPU_DONE);
+
+    qtest_quit(qts);
+}
+
+static void test_hw_done_and_w1c(void)
+{
+    QTestState *qts = qtest_init("-machine k230");
+    uint32_t v;
+
+    wr(qts, K230_RMU_HISYS_CTRL, BIT(0));
+    v = rd(qts, K230_RMU_HISYS_CTRL);
+    g_assert_cmphex(v & BIT(4), ==, BIT(4));
+    g_assert_cmphex(v & BIT(0), ==, 0);
+
+    wr(qts, K230_RMU_HISYS_CTRL, BIT(4));
+    g_assert_cmphex(rd(qts, K230_RMU_HISYS_CTRL) & BIT(4), ==, 0);
+
+    qtest_quit(qts);
+}
+
+static void test_repeat_reset(void)
+{
+    QTestState *qts = qtest_init("-machine k230");
+
+    for (int i = 0; i < 3; i++) {
+        wr(qts, K230_RMU_AI_CTRL, BIT(0));
+        g_assert_cmphex(rd(qts, K230_RMU_AI_CTRL) & BIT(31), ==, BIT(31));
+        wr(qts, K230_RMU_AI_CTRL, BIT(31));
+        g_assert_cmphex(rd(qts, K230_RMU_AI_CTRL) & BIT(31), ==, 0);
+    }
+
+    qtest_quit(qts);
+}
+
+static void test_flush_auto_clear(void)
+{
+    QTestState *qts = qtest_init("-machine k230");
+
+    wr(qts, K230_RMU_CPU0_CTRL,
+       K230_RMU_CPU_FLUSH | (K230_RMU_CPU_FLUSH << K230_RMU_WE_SHIFT));
+    g_assert_cmphex(rd(qts, K230_RMU_CPU0_CTRL) & K230_RMU_CPU_FLUSH, ==, 0);
+
+    qtest_quit(qts);
+}
+
+static void test_sw_done_storage(void)
+{
+    QTestState *qts = qtest_init("-machine k230");
+
+    wr(qts, K230_RMU_PERI0_CTRL, BIT(12) | BIT(13));
+    g_assert_cmphex(rd(qts, K230_RMU_PERI0_CTRL), ==, (BIT(12) | BIT(13)));
+
+    qtest_quit(qts);
+}
+
+/* CPU1 reset bit0 does not self-clear: assert and deassert are separate. */
+static void test_cpu1_two_step(void)
+{
+    QTestState *qts = qtest_init("-machine k230");
+
+    wr(qts, K230_RMU_CPU1_CTRL,
+       K230_RMU_CPU_RESET | (K230_RMU_CPU_RESET << K230_RMU_WE_SHIFT));
+    g_assert_cmphex(rd(qts, K230_RMU_CPU1_CTRL), ==,
+                    K230_RMU_CPU_RESET | K230_RMU_CPU_DONE);
+
+    wr(qts, K230_RMU_CPU1_CTRL, K230_RMU_CPU_RESET << K230_RMU_WE_SHIFT);
+    g_assert_cmphex(rd(qts, K230_RMU_CPU1_CTRL), ==, K230_RMU_CPU_DONE);
+
+    wr(qts, K230_RMU_CPU1_CTRL,
+       K230_RMU_CPU_DONE | (K230_RMU_CPU_DONE << K230_RMU_WE_SHIFT));
+    g_assert_cmphex(rd(qts, K230_RMU_CPU1_CTRL), ==, 0);
+
+    qtest_quit(qts);
+}
+
+static void test_wdt_reset_propagation(void)
+{
+    QTestState *qts = qtest_init("-machine k230");
+    uint32_t peri0 = rd(qts, K230_RMU_PERI0_CTRL);
+
+    qtest_writel(qts, K230_WDT0_BASE + K230_WDT_TORR, 0xf);
+    g_assert_cmphex(qtest_readl(qts, K230_WDT0_BASE + K230_WDT_TORR), ==, 0xf);
+
+    /* Assert active-low WDT0 reset (1 -> 0) and then deassert. */
+    wr(qts, K230_RMU_PERI0_CTRL, peri0 & ~K230_RMU_PERI0_WDT0_RST);
+    g_assert_cmphex(qtest_readl(qts, K230_WDT0_BASE + K230_WDT_TORR), ==, 0);
+
+    wr(qts, K230_RMU_PERI0_CTRL, peri0);
+    g_assert_cmphex(rd(qts, K230_RMU_PERI0_CTRL), ==, peri0);
+
+    qtest_quit(qts);
+}
+
+int main(int argc, char **argv)
+{
+    g_test_init(&argc, &argv, NULL);
+
+    qtest_add_func("/k230/rmu/reset_values",   test_reset_values);
+    qtest_add_func("/k230/rmu/tim_storage",    test_tim_storage);
+    qtest_add_func("/k230/rmu/reserved_bits",  test_reserved_bits);
+    qtest_add_func("/k230/rmu/cpu_we",         test_cpu_write_enable);
+    qtest_add_func("/k230/rmu/cpu1_two_step",  test_cpu1_two_step);
+    qtest_add_func("/k230/rmu/hw_done_w1c",    test_hw_done_and_w1c);
+    qtest_add_func("/k230/rmu/repeat_reset",   test_repeat_reset);
+    qtest_add_func("/k230/rmu/flush",          test_flush_auto_clear);
+    qtest_add_func("/k230/rmu/sw_done",        test_sw_done_storage);
+    qtest_add_func("/k230/rmu/wdt_reset_prop", test_wdt_reset_propagation);
+
+    return g_test_run();
+}
diff --git a/tests/qtest/meson.build b/tests/qtest/meson.build
index 7a96b49cd5..51c383a6f6 100644
--- a/tests/qtest/meson.build
+++ b/tests/qtest/meson.build
@@ -328,7 +328,8 @@ qtests_riscv64 = ['riscv-csr-test'] + \
    config_all_devices.has_key('CONFIG_RISCV_IOMMU') ?
    ['iommu-riscv-test'] : []) + \
   (config_all_devices.has_key('CONFIG_K230') ?
-   ['k230-ddr-test', 'k230-wdt-test', 'k230-gsdma-test', 'k230-decomp-gzip-test'] : []) + \
+   ['k230-ddr-test', 'k230-rmu-test', 'k230-wdt-test',
+    'k230-gsdma-test', 'k230-decomp-gzip-test'] : []) + \
    ['milkv-duo-test']
 
 qtests_hexagon = ['boot-serial-test', 'hexagon-config-test', 'l2vic-test',
-- 
2.53.0


