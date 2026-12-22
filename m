Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763E8606A68A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:00:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K/KRki/S
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoAg-00078I-Ju; Mon, 21 Dec 2026 19:56:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9r-0005LB-2g
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:16 -0500
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9p-0004uJ-0J
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:14 -0500
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-8d1aec63541so105796b3a.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:55:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900911; x=1798505711; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XYUNwsDdxHLRxAh3ZvxtrkWOcWnv0tyGr+0cmcKRNws=;
 b=K/KRki/SEoLAhEeZLM1XW3CGLbXFdIm/tY1MENFtGjF1E1w2rhM8c2VaHpp4AKx3FW
 RwrUghzDX0dqRP2o9lF2MntFNO2iuXOb0zMlCQagxgSPvP9f/Drw8TXaPtMaleas+Xiq
 Ye+AVSw328RaoU4pwNkGjSsBh06mUWQslk8SxpnKQuIkGVgsrL+sC26Ey4AXvFTU8yXO
 H6v5JVupQak50UsY92BAMyVbEkAMB37K2GaO9/ouVrMuZuMxkdcQaFqI+2EfZqhYa5T/
 AsC2qEvaCrWrwpKWrqdpqMJqYs5y3yWbKAYah43Ty+5bXZVr047nqnEFcsOS4Cxffv+Z
 mGOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900911; x=1798505711;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XYUNwsDdxHLRxAh3ZvxtrkWOcWnv0tyGr+0cmcKRNws=;
 b=GQZipe0N5Y2a8LbngC558fgEBNPDlkUrQAUCMsaSKkJTDtVTWwatWaBFwUdZG6nS+i
 wM0fKGOkkxs7arLnog8mQGeSLm8AwKIccSxp8k7qJeYTtQWcfRZNY/lM+662f+iummT8
 oHzLIU/shfakGOBk97GSt/WUv9Pxh+PIN30wDv7SMYnSQRlZloZ34MmmxYx+u92Dw9OW
 JB1cLYPQpaVxUDuS480is0sH14j+PzXctTTR3cLWMaaXdwokIhJWIb6ZbqOQyWwoeOZn
 3KbkcHN8VByQUa/2bOz8An8yaeAsNY8wjuXbaoSF2kuoL+Wdj5ubnwDCSu51FkZTMBKU
 E8IQ==
X-Gm-Message-State: AB4q+uFusBSUQV8ihhPCDsIBuNbHbwucjIdFivnpueHX4SR/lXZel/jh
 XIoHBS7WGNjLc8+qUq76CnewNAkwR/AX41F0r2Sv9cqqM5HtR9hrwErKwV91qlip
X-Gm-Gg: AZFdTZcO5e6EmbR3w9/zD5MzcCuKkAbFXaNGudXv3WrMsfTiI5eFBEGtANJzafsP7Ax
 dL03hHo480rzroh+XAaEICx0JqT8d7QfU+4Iwv4Avmu6XyYYSmBEBplYibZqd3VxbtTUrkUyIvz
 by1uFYq7m+TkZ3GHea19taPI5ikXg9TZb81EIoh3hP1m4iIglofJ9jNjIywkSeswRlAIwbdXzT1
 jhNr7l7WduJor2hZpiuxnTfSZbhoqp/W3FIGjBTO2IKBSq5H/5cw88MP1sS+bMTdwBc6PRHOGSN
 vXCqDqmf1ikX7OwjjSYwS+GRPO+zG71mePIjL3DJDGGNtUC//oncIqeBYeyUkUqE3qoF9BUb/+Y
 WLXmgfy4UzmdWehlLE5zn/uC4UqmdXC9gN6UV3zkJIysHK37Hy0TKTb05/MZI5ziFcmHv/JLpmD
 Jo+9BbXC8IjZ7ftRb+5H+CxpesVPFYuRjdoLacf16Q2zYRFE/PnuJ68kFdlL/Z9nnuhqt/ZwwKn
 FWVOusaI3D/eHnmYRlrUypEGW5r/JY7JpmQPT2gs22huTZMw3YJ/s2pnnN311WyRoDksgnVpvck
 3EpM7MMS1OF826/cKQbs4qK7EXZf3lQf6wtuBJSJGIwnSUmKJD7b83uG1oI5esAAdMk/
X-Received: by 2002:a17:90b:4490:b0:3b8:b72f:440 with SMTP id
 98e67ed59e1d1-3bbbb451434mr454999a91.13.1797900911412; 
 Mon, 21 Dec 2026 16:55:11 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.55.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:55:10 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 33/91] hw/riscv/virt.c: fix base baud in serial_mm_init()
Date: Tue, 22 Dec 2026 10:50:24 +1000
Message-ID: <20261222005122.284896-34-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::434;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x434.google.com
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

We've been using a base baud of 399193 to create the UART devices
while, at the same time, reporting a clock frequency that represents
a 230400 baud rate.

This pattern dates back to the initial RISC-V port and so far seems to
be doing okay.  Linux thinks that we have a 230400 baud serials and
nothing seems of.  Or better yet: no one has complained about a
potential bug in the UART devices since 2018.

All this said, set the UARTs baud rate in serial_mm_init() to match
what Linux has been seeing all this time.

Fixes: 04331d0b56a0 ("RISC-V VirtIO Machine")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261112121553.485439-5-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 include/hw/riscv/virt.h |  2 ++
 hw/riscv/virt.c         | 10 ++++++----
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/include/hw/riscv/virt.h b/include/hw/riscv/virt.h
index 6e4fbf4b647d..63907d736245 100644
--- a/include/hw/riscv/virt.h
+++ b/include/hw/riscv/virt.h
@@ -121,6 +121,8 @@ enum {
 #define VIRT_PLIC_SIZE(__num_context) \
     (VIRT_PLIC_CONTEXT_BASE + (__num_context) * VIRT_PLIC_CONTEXT_STRIDE)
 
+#define RISCV_VIRT_UART_BASE_BAUD  230400
+
 bool virt_is_iommu_sys_enabled(RISCVVirtState *s);
 void riscv_virt_acpi_setup(RISCVVirtState *vms);
 
diff --git a/hw/riscv/virt.c b/hw/riscv/virt.c
index d769730376e4..ca4d5bc05b52 100644
--- a/hw/riscv/virt.c
+++ b/hw/riscv/virt.c
@@ -921,13 +921,15 @@ static void virt_machine_init(MachineState *machine)
         VIRT_PLATFORM_BUS_NUM_IRQS);
 
     serial_mm_init(system_memory, s->memmap[VIRT_UART0].base,
-        0, qdev_get_gpio_in(mmio_irqchip, UART0_IRQ), 399193,
-        serial_hd(0), DEVICE_LITTLE_ENDIAN);
+                   0, qdev_get_gpio_in(mmio_irqchip, UART0_IRQ),
+                   RISCV_VIRT_UART_BASE_BAUD,
+                   serial_hd(0), DEVICE_LITTLE_ENDIAN);
 
     if (serial_hd(1)) {
         serial_mm_init(system_memory, s->memmap[VIRT_UART1].base,
-            0, qdev_get_gpio_in(mmio_irqchip, UART1_IRQ), 399193,
-            serial_hd(1), DEVICE_LITTLE_ENDIAN);
+                       0, qdev_get_gpio_in(mmio_irqchip, UART1_IRQ),
+                       RISCV_VIRT_UART_BASE_BAUD,
+                       serial_hd(1), DEVICE_LITTLE_ENDIAN);
         s->uart1_present = true;
     }
 
-- 
2.56.1


