Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 073EF606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 07:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FP42/V8s
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfBVG-0008Ul-Pe; Sun, 20 Dec 2026 02:38:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <agarwaljayesh03@gmail.com>)
 id 1xfBVG-0008UV-3C
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 02:38:46 -0500
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <agarwaljayesh03@gmail.com>)
 id 1xfBVD-0002z0-SL
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 02:38:45 -0500
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8e8253e8cc1so1462650b3a.1
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 23:38:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797752322; x=1798357122; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=pBygDPpuuDOGMm0SNuCaRJiSUoW8dSBuf+XnhWq4byI=;
 b=FP42/V8sDuihN8eM3T7qjpd09ec6M9pNmK2enbGqmYKSIs4zo/MQGJAuaotv9cKAes
 gBk0ygzRpyOcVEYF4JW1BZ9jPk5shuIcHcKy6nrTIuithzCPWdosRf8KaskyvIuKPU/2
 YKuMkctYI2xJ3s/Z8ZOX7XL86cJiHNvMX8q8mljlpj0zH7m9T1S+aWR25WlMCmtH5doQ
 a1GJ0qYD7YUJbrSYEfArLZfYBxnIgF4jqHMpmPM6JfQ6U1wApUSPcEpmAoQ01Lmf9K3f
 BqfeeR5K2OM0nCLyx1tS7oKhPLqY4XPAtyge+qdRFZFnACuiabW6nmj7V90uIa7jX4qh
 RlSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797752322; x=1798357122;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pBygDPpuuDOGMm0SNuCaRJiSUoW8dSBuf+XnhWq4byI=;
 b=iB0YkhWR/ROmLor/7EiB8YZNfV4MGfWmjBVix5JLYc1Ca/fkpqThF1ApAGPjaKlgrr
 mYP1N5cYaRLjKpWjVVXCmozE8Bk9bLZrx8vujj4DuhB6i+LLUk7iO4FSYpyHe0GZeSVZ
 RT97ib1up6foDqrrLYbYHtfwqQAwJ+sSVHIy/QvgQKP/XiwDgV2j92sDtGYnONbhRdJe
 U828Yy44pThYoKJvlu6shZ+vMwTbFoNoXE/22NLnSuu/gj+1M+65FWBTm7/hO7jflkIv
 uPPxKGIrNBW6qk04yPV3E9Xqg6aS8n2ELhvx1fyrkRIYS+eIgjQko5i1ed1KgEtRuiIW
 VKcA==
X-Gm-Message-State: AB4q+uEs6vIRUgtDSVrzJPSWQk3syYZAnZfq6rzwARREtcsikRt1lyvG
 v26fS/i1Vj0G4mMqV2fDJq4XCuAVW2daXmxBn4SU0j74pks8SxJGV4dw4dSB/X12DJs=
X-Gm-Gg: AZFdTZeUBSzcWLb4qrKncud28TzreaWyg0T9TDFlAIWmz/WqM7+CKijIkONGuHeOzSn
 igJiJfzn7fj/ZXp/urjHTstlhKPMf3P3UK8KnJfhLDqvm0+ffLWorZkmLmjBw3zYeR0BxH67oCE
 lDoWKwiPebTZeSN0wMK+VfKixSJ9wJ+P3YgIbO4wpnrmmKjgUIJMgdAOlMVdU7xd3MVkp59scVR
 Nq+nsB8WIMypazjCfvFsycnBlDtExI8idbbbsFFbAlarJZuP17HjJ0TDfl4/XNaewEwNRUv7JvB
 QNaLikKfpAno3u5vovk3lY0WZLlEnC/V8XKpINsQziDkJ/jKJxUq6M2OSBbxqKmYQxSi3cGf/am
 I9+Wj/Sv3hLh27b6wbeuRSd9Y47a8uDQK5U/Sqe0wD/7WPKcruStXXXdcW+QbBosU0MPz3mQK+J
 trGmTLATBLxvgPbfbwmRyoONNn3RMvFVKT/FdM3+b/wzxES1XUEzIuzcnbJKEcSGZSFFeXHyTa7
 54GeVkK8EN7tzDXaocJiPDKf4h7Ae7ARoCrt0luN3jyiKj053uMNHyqH+av/QqVtgZExKz/DXzk
 0PuGkuB4+M1JiSIeKfAiXgqPQdDKVBvishB7BKvHZHIgT1X8fhmQ3vwwH5sS7WNyff4gF6hKOQf
 1QH3wDwY8mu829iPPSaHwTBprqdW2bg==
X-Received: by 2002:a05:6a00:13a9:b0:8e9:301c:89d1 with SMTP id
 d2e1a72fcca58-8f245ecbd3amr2488445b3a.1.1797752321786; 
 Sat, 19 Dec 2026 23:38:41 -0800 (PST)
Received: from LinuxMachine.. ([103.181.174.53])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24623b244sm2633411b3a.12.2026.12.19.23.38.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 23:38:41 -0800 (PST)
From: Jayesh Agarwal <agarwaljayesh03@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, peter.maydell@linaro.org, philmd@oss.qualcomm.com,
 Jayesh Agarwal <agarwaljayesh03@gmail.com>
Subject: [RFC PATCH] hw/arm/bcm2838: Route UART0 and mboxes interrupts to
 legacy controller
Date: Sun, 20 Dec 2026 13:08:33 +0530
Message-ID: <20261220073834.11619-1-agarwaljayesh03@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42e;
 envelope-from=agarwaljayesh03@gmail.com; helo=mail-pf1-x42e.google.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL=0.141, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For the raspi4b, the UART0 and mboxes interrupts are only routed to the
GIC and not to the legacy interrupt controller. Hence the model doesn't
match the hardware as the real BCM2711 routes these interrupts to both
controllers.

A qemu_irq connection follows one output, one input. So also wiring
these to the GIC replaces their connection to the legacy controller.
Note that bcm2835_peripherals.c is common code for all raspi SoCs and
bcm2838.c is Pi4 specific. That is why this problem happens only on
raspi4b.

Add an irq_splitter[] array that is indexed by an enum with one entry
for uart0, one for the mailbox and the count at the end. Each device
gets one splitter. A table in bcm2835_peripherals.c gives each
splitter its device, its legacy bank and the line number. A helper
loops over the splitters, realizes them and connects the device to the
splitter input and connects output 0 to the legacy controller. In
bcm2838.c, a second table holds the GIC SPI numbers and a loop connects
each splitter's output 1 to the GIC. The old direct connections to
legacy and GIC are both removed. For the raspi0-3, output 1 isn't
connected so they behave as before.

Testing:
The raspi4b machine started in the qtest mode:
	qemu-system-aarch64 -M raspi4b -display none -accel qtest -qtest stdio \
		-trace 'bcm2835_ic_*'

Ran following commands:
	irq_intercept_in /machine/soc/peripherals
	writel 0xfe201030 0x101
	writel 0xfe201038 0x20
	writel 0xfe201000 0x41
	writel 0xfe00b89c 0x1
	writel 0xfe00b8a0 0x1008

Before the fix:
    writel 0xfe201000 0x41
    IRQ raise 121
    OK
    writel 0xfe00b8a0 0x1008
    IRQ raise 33
    OK
The GIC gets both the interrupts but the legacy controller gets neither.

After the fix:
    writel 0xfe201000 0x41
    bcm2835_ic_set_gpu_irq GPU irq #57 level 1
    IRQ raise 121
    OK
    writel 0xfe00b8a0 0x1008
    bcm2835_ic_set_cpu_irq CPU irq #1 level 1
    IRQ raise 33
    OK
Both controllers get the interrupts.
Raspi0-3 still reach the legacy controller, and qom-test passes on all
six raspi machines.

Suggested-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Jayesh Agarwal <agarwaljayesh03@gmail.com>
---
Patch 1 link:
https://lore.kernel.org/qemu-devel/20261117193205.8236-1-agarwaljayesh03@gmail.com/

The earlier patch was merged with the commit id a7de87e9.
I asked Peter if I should apply the same fix to the other devices,
to which he suggested an approach with an array of splitter
objects and data driven loop instead of open coding a splitter
per device.

This RFC patch does that for uart0 and the mailbox only.
Is it what you meant by an array of splitter objects and a
data driven loop? If the design is approved, I will apply
this method to fix other devices as well, which are
aux/uart1, sd host, mphi, usb otg(dwc2).

I noticed another thing while testing: the legacy IC and
mphi are mapped to the same address 0xfe00b200-0xfe00b3ff.
Hence even after I have fixed the wiring of uart0, the guest
won't see a difference since it can't reach the IC's registers,
so it can't enable interrupts. Is it a bug or some intentional choice?

 hw/arm/bcm2835_peripherals.c         | 60 +++++++++++++++++++++++++---
 hw/arm/bcm2838.c                     | 17 ++++----
 include/hw/arm/bcm2835_peripherals.h | 12 ++++++
 3 files changed, 76 insertions(+), 13 deletions(-)

diff --git a/hw/arm/bcm2835_peripherals.c b/hw/arm/bcm2835_peripherals.c
index 5ab2bac4b1..d8be77e154 100644
--- a/hw/arm/bcm2835_peripherals.c
+++ b/hw/arm/bcm2835_peripherals.c
@@ -33,6 +33,12 @@
 /* All three I2C controllers share the same IRQ */
 #define ORGATED_I2C_IRQ_COUNT 3
 
+typedef struct BCM2835IrqSplitterInfo {
+    SysBusDevice *dev;
+    const char *ic_bank;
+    int ic_irq;
+} BCM2835IrqSplitterInfo;
+
 void create_unimp(BCMSocPeripheralBaseState *ps,
                   UnimplementedDeviceState *uds,
                   const char *name, hwaddr ofs, hwaddr size)
@@ -104,6 +110,15 @@ static void raspi_peripherals_base_init(Object *obj)
                                 &s->systmr_irq_splitter[n], TYPE_SPLIT_IRQ);
     }
 
+    /*
+     * Splitters that divide the device interrupts to both the legacy
+     * controller and the GIC. For raspi0-3, output 1 is not connected.
+     */
+    for (int i = 0; i < BCM2835_IRQ_SPLITTER_COUNT; i++) {
+        object_initialize_child(obj, "irq-splitter[*]", &s->irq_splitter[i],
+                                TYPE_SPLIT_IRQ);
+    }
+
     /* UART0 */
     object_initialize_child(obj, "uart0", &s->uart0, TYPE_PL011);
 
@@ -193,6 +208,41 @@ static void raspi_peripherals_base_init(Object *obj)
                             &s->orgated_i2c_irq_splitter, TYPE_SPLIT_IRQ);
 }
 
+static bool bcm_soc_realize_irq_splitters(BCMSocPeripheralBaseState *s,
+                                          Error **errp)
+{
+    const BCM2835IrqSplitterInfo splitter_info[BCM2835_IRQ_SPLITTER_COUNT] = {
+        [BCM2835_IRQ_SPLITTER_UART0] = {
+            .dev = SYS_BUS_DEVICE(&s->uart0),
+            .ic_bank = BCM2835_IC_GPU_IRQ,
+            .ic_irq = INTERRUPT_UART0,
+        },
+        [BCM2835_IRQ_SPLITTER_MBOX] = {
+            .dev = SYS_BUS_DEVICE(&s->mboxes),
+            .ic_bank = BCM2835_IC_ARM_IRQ,
+            .ic_irq = INTERRUPT_ARM_MAILBOX,
+        },
+    };
+
+    /*
+     * The device's output 0 is connected to the splitter input
+     * and output 0 of the splitter goes to the legacy controller.
+     */
+    for (int i = 0; i < BCM2835_IRQ_SPLITTER_COUNT; i++) {
+        qdev_prop_set_uint32(DEVICE(&s->irq_splitter[i]), "num-lines", 2);
+        if (!qdev_realize(DEVICE(&s->irq_splitter[i]), NULL, errp)) {
+            return false;
+        }
+        sysbus_connect_irq(splitter_info[i].dev, 0,
+                           qdev_get_gpio_in(DEVICE(&s->irq_splitter[i]), 0));
+        qdev_connect_gpio_out(DEVICE(&s->irq_splitter[i]), 0,
+                              qdev_get_gpio_in_named(DEVICE(&s->ic),
+                                                     splitter_info[i].ic_bank,
+                                                     splitter_info[i].ic_irq));
+    }
+    return true;
+}
+
 static void bcm2835_peripherals_realize(DeviceState *dev, Error **errp)
 {
     MemoryRegion *mphi_mr;
@@ -334,9 +384,6 @@ void bcm_soc_peripherals_common_realize(DeviceState *dev, Error **errp)
 
     memory_region_add_subregion(&s->peri_mr, UART0_OFFSET,
                 sysbus_mmio_get_region(SYS_BUS_DEVICE(&s->uart0), 0));
-    sysbus_connect_irq(SYS_BUS_DEVICE(&s->uart0), 0,
-        qdev_get_gpio_in_named(DEVICE(&s->ic), BCM2835_IC_GPU_IRQ,
-                               INTERRUPT_UART0));
 
     /* AUX / UART1 */
     qdev_prop_set_chr(DEVICE(&s->aux), "chardev", serial_hd(1));
@@ -358,9 +405,6 @@ void bcm_soc_peripherals_common_realize(DeviceState *dev, Error **errp)
 
     memory_region_add_subregion(&s->peri_mr, ARMCTRL_0_SBM_OFFSET,
                 sysbus_mmio_get_region(SYS_BUS_DEVICE(&s->mboxes), 0));
-    sysbus_connect_irq(SYS_BUS_DEVICE(&s->mboxes), 0,
-        qdev_get_gpio_in_named(DEVICE(&s->ic), BCM2835_IC_ARM_IRQ,
-                               INTERRUPT_ARM_MAILBOX));
 
     /* Framebuffer */
     vcram_size = object_property_get_uint(OBJECT(s), "vcram-size", &err);
@@ -535,6 +579,10 @@ void bcm_soc_peripherals_common_realize(DeviceState *dev, Error **errp)
                                                  BCM2835_IC_GPU_IRQ,
                                                  INTERRUPT_I2C));
 
+    if (!bcm_soc_realize_irq_splitters(s, errp)) {
+        return;
+    }
+
     create_unimp(s, &s->txp, "bcm2835-txp", TXP_OFFSET, 0x1000);
     create_unimp(s, &s->armtmr, "bcm2835-sp804", ARMCTRL_TIMER0_1_OFFSET, 0x40);
     create_unimp(s, &s->i2s, "bcm2835-i2s", I2S_OFFSET, 0x100);
diff --git a/hw/arm/bcm2838.c b/hw/arm/bcm2838.c
index a88d750f76..7b03042310 100644
--- a/hw/arm/bcm2838.c
+++ b/hw/arm/bcm2838.c
@@ -36,6 +36,11 @@
 
 #define VIRTUAL_PMU_IRQ 7
 
+static const int irq_splitter_spi[BCM2835_IRQ_SPLITTER_COUNT] = {
+    [BCM2835_IRQ_SPLITTER_UART0] = GIC_SPI_INTERRUPT_UART0,
+    [BCM2835_IRQ_SPLITTER_MBOX] = GIC_SPI_INTERRUPT_MBOX,
+};
+
 static void bcm2838_gic_set_irq(void *opaque, int irq, int level)
 {
     BCM2838State *s = (BCM2838State *)opaque;
@@ -176,9 +181,11 @@ static void bcm2838_realize(DeviceState *dev, Error **errp)
                     qdev_get_gpio_in(gicdev, PPI(n, VIRTUAL_PMU_IRQ)));
     }
 
-    /* Connect UART0 to the interrupt controller */
-    sysbus_connect_irq(SYS_BUS_DEVICE(&ps_base->uart0), 0,
-                       qdev_get_gpio_in(gicdev, GIC_SPI_INTERRUPT_UART0));
+    /* Each splitter's output 1 is connected to the GIC */
+    for (int i = 0; i < BCM2835_IRQ_SPLITTER_COUNT; i++) {
+        qdev_connect_gpio_out(DEVICE(&ps_base->irq_splitter[i]), 1,
+                              qdev_get_gpio_in(gicdev, irq_splitter_spi[i]));
+    }
 
     /* Connect AUX / UART1 to the interrupt controller */
     sysbus_connect_irq(SYS_BUS_DEVICE(&ps_base->aux), 0,
@@ -199,10 +206,6 @@ static void bcm2838_realize(DeviceState *dev, Error **errp)
                               qdev_get_gpio_in(gicdev, int_n));
     }
 
-    /* Connect VC mailbox to the interrupt controller */
-    sysbus_connect_irq(SYS_BUS_DEVICE(&ps_base->mboxes), 0,
-                       qdev_get_gpio_in(gicdev, GIC_SPI_INTERRUPT_MBOX));
-
     /* Connect SD host to the interrupt controller */
     sysbus_connect_irq(SYS_BUS_DEVICE(&ps_base->sdhost), 0,
                        qdev_get_gpio_in(gicdev, GIC_SPI_INTERRUPT_SDHOST));
diff --git a/include/hw/arm/bcm2835_peripherals.h b/include/hw/arm/bcm2835_peripherals.h
index b262bdccb7..00cb10bc71 100644
--- a/include/hw/arm/bcm2835_peripherals.h
+++ b/include/hw/arm/bcm2835_peripherals.h
@@ -44,6 +44,17 @@ OBJECT_DECLARE_TYPE(BCMSocPeripheralBaseState, BCMSocPeripheralBaseClass,
 #define TYPE_BCM2835_PERIPHERALS "bcm2835-peripherals"
 OBJECT_DECLARE_SIMPLE_TYPE(BCM2835PeripheralState, BCM2835_PERIPHERALS)
 
+/*
+ * The enum names one entry per device whose interrupt goes to
+ * both controllers (only to legacy in case of raspi0-3), and its last
+ * entry is the count.
+ */
+enum {
+    BCM2835_IRQ_SPLITTER_UART0,
+    BCM2835_IRQ_SPLITTER_MBOX,
+    BCM2835_IRQ_SPLITTER_COUNT,
+};
+
 struct BCMSocPeripheralBaseState {
     /*< private >*/
     SysBusDevice parent_obj;
@@ -55,6 +66,7 @@ struct BCMSocPeripheralBaseState {
 
     BCM2835SystemTimerState systmr;
     SplitIRQ systmr_irq_splitter[BCM2835_SYSTIMER_COUNT];
+    SplitIRQ irq_splitter[BCM2835_IRQ_SPLITTER_COUNT];
     BCM2835MphiState mphi;
     UnimplementedDeviceState txp;
     UnimplementedDeviceState armtmr;
-- 
2.43.0


