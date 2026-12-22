Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5AD606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MLl5v9WZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoAX-00069X-Au; Mon, 21 Dec 2026 19:55:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9l-00056p-MV
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:12 -0500
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9j-0004B4-ON
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:09 -0500
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8e9cec84da4so189697b3a.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900906; x=1798505706; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8dXDjj9+OLfxtQdh0eTNjUtJs/RbhRAc1lPMdpINK9Q=;
 b=MLl5v9WZT/TOCSUBxi0CEW9lZPSBF2FP83yS1wWP8D4cSgxrIdFUH6hnwHDcMJwOPH
 dVbsOFBjkItmdfGgD9DqUhKwnFyrMJUxj0fBAfpdaclVEw6Ztd4fxgyamhWlfLoApnKy
 mfk5FtSPbTakI/58YIBHPwF3dpRGcyPLwXQcxEd4NX++j4OX8XvJfIevLXcL7kCyWYGq
 /lCvDBqBPzMn9XELlIB9A73t6rr/faabqywme35DrNRp1GqYFngXoHe0GBtf3xnsBAOU
 TcgK/i/iDvhm3WETb2DEtEI6PduB70slERUceMONkfc4YHTET64cS3quF7MmbwAP/4eD
 BeVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900906; x=1798505706;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8dXDjj9+OLfxtQdh0eTNjUtJs/RbhRAc1lPMdpINK9Q=;
 b=QCbfXDBbyYfyWhYSGfdaKo1dmIhy6A+ifLN2FIUJNByUIfWdAKIgm9y4iFJ1GYUcU2
 5TZqSWYtez/HrBC2ZvpjM9ds3B6SrvloHElSrnafp6OJvs/A0BpOZYxr/+3wRkKxyggE
 4sISGErzPc2GIqhMCOb/F+ZxxShoIUhlvV+HsLe/C3P5T9ZC35EwuleI8nVRGmbqYAWo
 3Ce9ddzW3sJjsGcKxEZrrxXoPtyfCcc5KWKvNWbsmEQ5L3D6HIHYyb030wWjOcacORR/
 I8gEskgv+2pbwUm4twJb+nl84ijn95oyjGvthzAelRvlfNi3fMDmg/XYMD1YMw2mtGla
 Dedw==
X-Gm-Message-State: AB4q+uGfDXPSziFsFR9KztZCk8vdIpdPJtDHQPyrkjLvtfLC+er4SQto
 L2pEV2bxlFNB83IrHlsiNNjFX+xTqMKGxQF1HyyoRuhyPiQxBz3Tn2rcAyOzBjzY
X-Gm-Gg: AZFdTZfzvl5zE0Ape9GLdAzGydfOcz5JpuC/3pQJfNPkV5YBasCL19bx8YU7CKsctuF
 3MDHBuHgHpekNINl3tJgJprjRZJDCp3xxKsc4vPD8v/G835WpD32hV/tw4Tcn6JjXDxTkCUJiFp
 b209oacOaeoxnuilBLe29lt9DQY5AzD5vqz6rMlKrLIQ/lTWiiZ/TNTqjl2uH8AOdBfiol22Kht
 gzufgMzeWnZNQsq6m7yvApveYQqJRE0L9tcEWgSLUjBEO3BAdCnQNRTVGZxBehseFgmi7Va9c7x
 S5ocELgS6F06yKVfAjgDkA/CHSBeD6Edy5JaGRDSiLS3oI1JXX0nU74ipGKxNjaWrFC8yJqDoZa
 DflQQp67LaPg2Q5vfKI2UkaaJ5BKfRSlmLtiHcU94CF5lWoVRKzUZqroIpLgMCSkW7GPO1q9AXq
 AsPeMCnD/58V195Fy0uhooimU1ixD7ikwxD5/JVrb2JU/uQPCftAx2VfNvwOxFqyLoKtb/Nacv7
 udjqoscsZNvKop/CZPHtRBeguXdzhM5XfxY7y0BzWe0mWKuI0NtN+S+mcQGO/4M8ZnWIKJEtMr7
 RbB055KWHA8NC7XsO58zvA2qo6DQv6lmX/TgVPlYLrBGMR2Ayzi1jKN97D7r6E7O3rrL
X-Received: by 2002:a05:6a00:3ccb:b0:8c7:eda4:ba4f with SMTP id
 d2e1a72fcca58-8f274c08948mr368405b3a.2.1797900906310; 
 Mon, 21 Dec 2026 16:55:06 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.55.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:55:05 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 31/91] hw/riscv: make UART FDT helper consider baud rate
Date: Tue, 22 Dec 2026 10:50:22 +1000
Message-ID: <20261222005122.284896-32-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42e;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x42e.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

riscv_create_fdt_uart() is defaulting to a 3.6864 Mhz clock, which Linux
will interpret as a 230400 base baud serial.

We need more flexibility to set a different baud rate for UART devices.
Add an optional 'base_baud' parameter that allows callers to set a baud
rate for the related device.  We're keeping the existing default in case
the caller does not care to provide a base baud.

Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>`
Message-ID: <20261112121553.485439-3-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 include/hw/riscv/fdt-common.h  |  1 +
 hw/riscv/fdt-common.c          | 19 +++++++++++++++++--
 hw/riscv/server_platform_ref.c |  1 +
 hw/riscv/virt.c                |  4 ++--
 4 files changed, 21 insertions(+), 4 deletions(-)

diff --git a/include/hw/riscv/fdt-common.h b/include/hw/riscv/fdt-common.h
index 29bb49bc3954..32f0417ed9f6 100644
--- a/include/hw/riscv/fdt-common.h
+++ b/include/hw/riscv/fdt-common.h
@@ -134,6 +134,7 @@ char *riscv_fdt_get_aplic_nodename(hwaddr addr);
 char *riscv_fdt_get_uart_nodename(hwaddr addr);
 void riscv_create_fdt_uart(void *fdt, const MemMapEntry *uart_mem,
                            int uart_irq, int aia_type,
+                           int base_baud,
                            uint32_t irq_phandle);
 void riscv_create_fdt_rtc(void *fdt, const MemMapEntry *rtc_mem,
                           int rtc_irq, int aia_type,
diff --git a/hw/riscv/fdt-common.c b/hw/riscv/fdt-common.c
index 0c2d159941b4..54ea334719f9 100644
--- a/hw/riscv/fdt-common.c
+++ b/hw/riscv/fdt-common.c
@@ -21,7 +21,11 @@
 #include "hw/pci/pcie_host.h"
 #include "hw/riscv/aia.h"
 
-#define UART_STD_CLOCK_FREQ 3686400 /* 3.6864 MHz */
+ /*
+  * This 3.6864 MHz default clock results in a base
+  * baud of 230400 symbols/second.
+  */
+#define UART_STD_CLOCK_FREQ 3686400
 
 void *riscv_create_board_device_tree(const char *model, const char *compatible,
                                      int *fdt_size)
@@ -816,11 +820,14 @@ char *riscv_fdt_get_uart_nodename(hwaddr addr)
     return g_strdup_printf("/soc/serial@%"HWADDR_PRIx, addr);
 }
 
+/* If base_baud = 0 this function assumes a base baud of 230400.  */
 void riscv_create_fdt_uart(void *fdt, const MemMapEntry *uart_mem,
                            int uart_irq, int aia_type,
+                           int base_baud,
                            uint32_t irq_phandle)
 {
     g_autofree char *name = riscv_fdt_get_uart_nodename(uart_mem->base);
+    uint64_t clock_freq = UART_STD_CLOCK_FREQ;
 
     qemu_fdt_add_subnode(fdt, name);
     qemu_fdt_setprop_string(fdt, name, "compatible", "ns16550a");
@@ -828,7 +835,15 @@ void riscv_create_fdt_uart(void *fdt, const MemMapEntry *uart_mem,
                                  2, uart_mem->base,
                                  2, uart_mem->size);
 
-    qemu_fdt_setprop_cell(fdt, name, "clock-frequency", UART_STD_CLOCK_FREQ);
+    if (base_baud != 0) {
+        /*
+         * The base baud formula is base_baud = clock_freq / 16,
+         * ergo clock_freq = base_baud * 16.
+         */
+        clock_freq = base_baud * 16;
+    }
+
+    qemu_fdt_setprop_cell(fdt, name, "clock-frequency", clock_freq);
     qemu_fdt_setprop_cell(fdt, name, "interrupt-parent", irq_phandle);
 
     if (aia_type == AIA_TYPE_NONE) {
diff --git a/hw/riscv/server_platform_ref.c b/hw/riscv/server_platform_ref.c
index fb770cf6fbb7..5cb55a43a855 100644
--- a/hw/riscv/server_platform_ref.c
+++ b/hw/riscv/server_platform_ref.c
@@ -320,6 +320,7 @@ static void finalize_fdt(RISCVServerRefMachineState *s)
 
     riscv_create_fdt_uart(ms->fdt, &rvserver_ref_memmap[RVSERVER_UART0],
                           RVSERVER_UART0_IRQ, AIA_TYPE_APLIC_IMSIC,
+                          0,
                           irq_mmio_phandle);
     name = riscv_fdt_get_uart_nodename(rvserver_ref_memmap[RVSERVER_UART0].base);
     qemu_fdt_setprop_string(ms->fdt, "/chosen", "stdout-path", name);
diff --git a/hw/riscv/virt.c b/hw/riscv/virt.c
index f61f77bcfa55..d769730376e4 100644
--- a/hw/riscv/virt.c
+++ b/hw/riscv/virt.c
@@ -390,11 +390,11 @@ static void create_fdt_uarts(RISCVVirtState *s, uint32_t irq_mmio_phandle)
 
     if (s->uart1_present) {
         riscv_create_fdt_uart(ms->fdt, &s->memmap[VIRT_UART1],
-                              UART1_IRQ, s->aia_type, irq_mmio_phandle);
+                              UART1_IRQ, 0, s->aia_type, irq_mmio_phandle);
     }
 
     riscv_create_fdt_uart(ms->fdt, &s->memmap[VIRT_UART0], UART0_IRQ,
-                          s->aia_type, irq_mmio_phandle);
+                          s->aia_type, 0, irq_mmio_phandle);
 
     name = riscv_fdt_get_uart_nodename(s->memmap[VIRT_UART0].base);
     qemu_fdt_setprop_string(ms->fdt, "/chosen", "stdout-path", name);
-- 
2.56.1


