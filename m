Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D6C606A332
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:33:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=spacecubics-com.20260707.gappssmtp.com header.i=@spacecubics-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bpdlMvnr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQap-00039L-G0; Fri, 04 Dec 2026 05:32:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxz@spacecubics.com>)
 id 1xZQam-00038B-UT
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:32:40 -0500
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <maxz@spacecubics.com>)
 id 1xZQak-000055-88
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:32:40 -0500
Received: by mail-dl1-x1234.google.com with SMTP id
 a92af1059eb24-1b5adf7eacdso1276379c88.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 02:32:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=spacecubics-com.20260707.gappssmtp.com; s=20260707; t=1796380357;
 x=1796985157; darn=nongnu.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8TdnDqtVgWY3jdwmrAGtJPZkn0FEkgDhqXhkltx6Vc8=;
 b=bpdlMvnriRPFvSzMEM3trCDIPhYfpRIVDDcl33Yh4qr5JtOKq59JcSC6cQ4xi4ZE3z
 fQWegEH1VNzVLFV0jlUYDaK3WKoNy4/ZfkX5xN4BI+7re37TwVipWUeqQ419exwCKNEb
 sb7puIdFFsg1vl2NNNb+fbSI/v95d/0eWOQoY/ak6IR8NMZS2WVB312p+07Tmx846ISz
 DMPvFgGiSKwUBlnYsEH0wNfbQljt0WL9dnaVDDt5eVjp+OOxVDv2DVKbgWp1gokRnYUe
 4AlEUcEPae3/j2kiQbLdh6ii7lC614xexvAcYjmnf+k0YIC80knqvgl5ZB37AwHubB43
 mz/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796380357; x=1796985157;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8TdnDqtVgWY3jdwmrAGtJPZkn0FEkgDhqXhkltx6Vc8=;
 b=JJguQgAFgI2cxogQ6EEJBR6xwuJKJPPzDlRIievsXlACZvQy4O/eNtrEOou5GhsJh5
 Ruhki/XnVSHBGz5/t+vaS1d1rFdUt9p7SlB8jYZyjFolZ1JSlvZfaPBv7fO8eZtb68Mx
 jHL6hz+9LyqCe50eG5buPX8jD5xDKGxRR7Kjfw8e4LMicf6oxpMwarqqz+nEBnt3MyD6
 SHeniVT+5PJSGvBlNQYPFlFQ8Jdj4lDmL7PsLcDa+L5S+7cPevAlwc4vtowxtUM/gsnY
 xfoixPlL4UDPx9HYxgTAmWjCxNiAgX6aMwftbr0tGpykZiX9o7aTi1lt9hojUBiYuqw8
 V2MQ==
X-Gm-Message-State: APuU4Z/Lg1GDxJzx7fkgweqaoZaxt/Fv5tqSQwDuLDOhLu8fRWRzqGLM
 qiWrYt3frNdESqsxkkM1PQQ7EdAwgQKXguJhK7OFYjwDcqLK6VgETXnFj0Hcc0Th2l1t85DYKak
 CrecA
X-Gm-Gg: AZFdTZeGqlmyzM2EBa5/FVQyin+2TJu3P4pQ60eAcWRF5NY+e0WrVe1V1UEEBsZsmP6
 bH4U9b9b2jzyVCwCtykcYG6kEu56nz9fGHZ3TuGO+lwC24fk1mvTdbLoGD2iAeZTqL9G5MgDgQ/
 13YNjn3n/oO7b0EtBHJAVLhCocUHFGmsvBasIV3TiQThTKmyjF1jg7S2ShYaYvRpk4YMHeR9Ycg
 44Vsf20x+3vRcxywQcgRxI8QwdIGn/kXbEvnRbs/Zb25WCHpO5jWe9zD7NkxsVE+ZDB5Z55+Lcu
 f4fUi9AsnGHI/N+6Ciqe/18/UH07/xfjSDkhqDztndBKhPZavmw4tR0SSnIsv6f8yAkqzKsFzV6
 6pXuBezlpbfnUrtDUU8Ed+BK+IVj/c7n/c9VOKS8vbF+KXbIlS4STH9ApBlz/qTzVRTiOpQlTvj
 Q2is6WWjYx5oK4NdNTGIq6d2QdvxL4rQ30NE2z5/RYp8aD4UzWR+fpWkLPdHwdWg+F5qVOJAovv
 KWUPrNjJw1Qe1UbMjmZmiTnnkpC/hDu0+OBcSVwEPsAAUHEHncQaurFIT9jw6tdGM75xEi9c1o8
 6y9Gq9cw43VUaSuPs6tJpCmxFG4ahw7c6o1pKBIqZ8bxl9VxAmA8pb1paopqjO5NZphSdta1H/3
 SvfdqAUEWzP71W5mVsA+u
X-Received: by 2002:a05:701b:4282:10b0:1b2:6a01:f55e with SMTP id
 a92af1059eb24-1b5d712d32bmr1756897c88.34.1796380356916; 
 Fri, 04 Dec 2026 02:32:36 -0800 (PST)
Received: from 184.0.42.10.in-addr.arpa (58-189-220-39f1.hyg1.eonet.ne.jp.
 [58.189.220.39]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d644171bsm6195699c88.7.2026.12.04.02.32.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 02:32:36 -0800 (PST)
From: Maximilian Zimmermann <maxz@spacecubics.com>
Date: Fri, 04 Dec 2026 19:30:37 +0900
Subject: [PATCH v2 2/3] hw/arm/scobc_a1: Add mission bus UARTs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-add-scobc-a1-board-v2-2-99f33808e2cb@spacecubics.com>
References: <20261204-add-scobc-a1-board-v2-0-99f33808e2cb@spacecubics.com>
In-Reply-To: <20261204-add-scobc-a1-board-v2-0-99f33808e2cb@spacecubics.com>
To: qemu-devel@nongnu.org
Cc: Maximilian Zimmermann <maxz@spacecubics.com>, 
 =?utf-8?q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Peter Maydell <peter.maydell@linaro.org>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org
X-Mailer: b4 0.15.2
Received-SPF: none client-ip=2607:f8b0:4864:20::1234;
 envelope-from=maxz@spacecubics.com; helo=mail-dl1-x1234.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001, WEIRD_QUOTING=0.001 autolearn=ham autolearn_force=no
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
	USER_AGENT_GIT,WEIRD_QUOTING autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The default FPGA image provides six Xilinx UART Lite instances on the
mission bus, which firmware uses to talk to devices on the base I/O
board and the rest of the spacecraft.

Replace the unimplemented devices with UART Lite models at 0x5000_0000
to 0x5005_0000, connected to IRQ 16 to 21. Factor out the UART creation
into a helper shared with the console UART. The mission UARTs are
connected to serial1 to serial6, after the console UART on serial0.

Reviewed-by: Alex Bennée <alex.bennee@linaro.org>
Signed-off-by: Maximilian Zimmermann <maxz@spacecubics.com>
---
 docs/system/arm/scobc-a1.rst | 12 +++++++++++-
 hw/arm/scobc_a1.c            | 42 ++++++++++++++++++++++++++++--------------
 2 files changed, 39 insertions(+), 15 deletions(-)

diff --git a/docs/system/arm/scobc-a1.rst b/docs/system/arm/scobc-a1.rst
index 36413b2be9..86fc3707db 100644
--- a/docs/system/arm/scobc-a1.rst
+++ b/docs/system/arm/scobc-a1.rst
@@ -24,6 +24,7 @@ Supported devices
 - 4 MiB HRMEM main memory
 - HRMEM mirror (``0x6000_0000``)
 - Xilinx UART Lite console UART (``0x4f01_0000``)
+- 6 Xilinx UART Lite mission bus UARTs (``0x5000_0000`` - ``0x5005_0000``)
 
 Missing devices
 """""""""""""""
@@ -38,7 +39,16 @@ The following devices are present in the memory map but not implemented:
 - System monitor (FPGA watchdog, SEM controller, XADC and board health
   monitor)
 - General purpose timer
-- Mission bus UARTs, I2C, SPI and GPIO controllers
+- Mission bus I2C, SPI and GPIO controllers
+
+Serial ports
+""""""""""""
+
+The UARTs are connected to the ``-serial`` options in the following order:
+
+- ``serial0``: console UART (``0x4f01_0000``)
+- ``serial1`` - ``serial6``: mission bus UART 1 - 6 (``0x5000_0000`` -
+  ``0x5005_0000``)
 
 Boot options
 """"""""""""
diff --git a/hw/arm/scobc_a1.c b/hw/arm/scobc_a1.c
index 877bc2e41f..e7bec640a4 100644
--- a/hw/arm/scobc_a1.c
+++ b/hw/arm/scobc_a1.c
@@ -43,11 +43,29 @@ OBJECT_DECLARE_SIMPLE_TYPE(SCOBCA1MachineState, SCOBC_A1_MACHINE)
 #define SCOBC_A1_UART_BASE    0x4f010000
 #define SCOBC_A1_UART_IRQ     0
 
+/* Mission bus UARTs of the default FPGA image */
+#define SCOBC_A1_NUM_MISSION_UARTS 6
+#define SCOBC_A1_MISSION_UART_BASE 0x50000000
+#define SCOBC_A1_MISSION_UART_IRQ  16
+
+static void scobc_a1_create_uart(DeviceState *armv7m, hwaddr base, int irq,
+                                 Chardev *chr)
+{
+    DeviceState *uart;
+
+    uart = qdev_new(TYPE_XILINX_UARTLITE);
+    qdev_prop_set_enum(uart, "endianness", ENDIAN_MODE_LITTLE);
+    qdev_prop_set_chr(uart, "chardev", chr);
+    sysbus_realize_and_unref(SYS_BUS_DEVICE(uart), &error_fatal);
+    sysbus_mmio_map(SYS_BUS_DEVICE(uart), 0, base);
+    sysbus_connect_irq(SYS_BUS_DEVICE(uart), 0,
+                       qdev_get_gpio_in(armv7m, irq));
+}
+
 static void scobc_a1_init(MachineState *machine)
 {
     MachineClass *mc = MACHINE_GET_CLASS(machine);
     SCOBCA1MachineState *s = SCOBC_A1_MACHINE(machine);
-    DeviceState *uart;
 
     /* Check the amount of memory is compatible with the board */
     if (machine->ram_size != mc->default_ram_size) {
@@ -79,13 +97,9 @@ static void scobc_a1_init(MachineState *machine)
                              OBJECT(get_system_memory()), &error_abort);
     sysbus_realize(SYS_BUS_DEVICE(&s->armv7m), &error_fatal);
 
-    uart = qdev_new(TYPE_XILINX_UARTLITE);
-    qdev_prop_set_enum(uart, "endianness", ENDIAN_MODE_LITTLE);
-    qdev_prop_set_chr(uart, "chardev", serial_hd(0));
-    sysbus_realize_and_unref(SYS_BUS_DEVICE(uart), &error_fatal);
-    sysbus_mmio_map(SYS_BUS_DEVICE(uart), 0, SCOBC_A1_UART_BASE);
-    sysbus_connect_irq(SYS_BUS_DEVICE(uart), 0,
-                       qdev_get_gpio_in(DEVICE(&s->armv7m), SCOBC_A1_UART_IRQ));
+    /* Console UART */
+    scobc_a1_create_uart(DEVICE(&s->armv7m), SCOBC_A1_UART_BASE,
+                         SCOBC_A1_UART_IRQ, serial_hd(0));
 
     /* System peripherals */
     create_unimplemented_device("scobc-a1.qspi-config", 0x40000000, 0x10000);
@@ -99,12 +113,12 @@ static void scobc_a1_init(MachineState *machine)
     create_unimplemented_device("scobc-a1.timer", 0x4f050000, 0x10000);
 
     /* Mission AXI bus peripherals (as defined in standard FPGA image) */
-    create_unimplemented_device("scobc-a1.uartlite1", 0x50000000, 0x10000);
-    create_unimplemented_device("scobc-a1.uartlite2", 0x50010000, 0x10000);
-    create_unimplemented_device("scobc-a1.uartlite3", 0x50020000, 0x10000);
-    create_unimplemented_device("scobc-a1.uartlite4", 0x50030000, 0x10000);
-    create_unimplemented_device("scobc-a1.uartlite5", 0x50040000, 0x10000);
-    create_unimplemented_device("scobc-a1.uartlite6", 0x50050000, 0x10000);
+    for (int i = 0; i < SCOBC_A1_NUM_MISSION_UARTS; i++) {
+        scobc_a1_create_uart(DEVICE(&s->armv7m),
+                             SCOBC_A1_MISSION_UART_BASE + i * 0x10000,
+                             SCOBC_A1_MISSION_UART_IRQ + i,
+                             serial_hd(1 + i));
+    }
     create_unimplemented_device("scobc-a1.i2c1", 0x50060000, 0x10000);
     create_unimplemented_device("scobc-a1.i2c2", 0x50070000, 0x10000);
     create_unimplemented_device("scobc-a1.qspi", 0x50080000, 0x10000);

-- 
2.55.0


