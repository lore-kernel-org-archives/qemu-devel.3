Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E101606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fzdlDpi2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaVg-0001jN-NN; Fri, 18 Dec 2026 11:08:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaV7-00010U-6H
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:17 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaV4-0001GQ-Br
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:08 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bd86ee2b3cso16176295e9.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610080; x=1798214880; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Dhh/3QLlcdYSFTMczag7q+JAuVCLL5ZkMIOg9ShSayA=;
 b=fzdlDpi28N6Whl5dBTbWlgJtOz3MyBukZZiwrK062iAdQJ+rZoyS2pq14Icz9SjMzz
 lmAJ3Dgme/SP65Qqz2HB3E25ogHZybU/sKrTOkkmv4U9qutBjwh93mra7lTRqb1BmXBe
 SwqkMsJXQdwxMcyJCNU2mNF0ASX09jXlvl+tdHL20xomUg4aRfp2A4IzCS9pXrEuGVjK
 witk+eM3hL3G0DsZrTJWTClgBIQbUYBdDdR7hs3JWHKDcWRfd6Di1LGHu63VNeSOnQBa
 4Al7ShsceMpAof7atGDZUpLxqb/YPoh6uF63F8SfdkcAnWG9sVNHrGuZSs+cFOSW6KHQ
 ofkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610080; x=1798214880;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Dhh/3QLlcdYSFTMczag7q+JAuVCLL5ZkMIOg9ShSayA=;
 b=BEesuvDcwwBehsk02EIPhAmiWTeFGPkQ6BlTySIQEdCWxzQtT8A4C7T13C51+ejnnH
 Mg5u2b8y19iB/v51Y6hnDw1Qks4M2M/gbxgRUd+/zBF1cc7eJwknHPI9aNFTIOKsv6+m
 +oxDgPQ3O4ApGGPxAWjxkQPGlfGA5sdmxalvO7tLmsqx5xxSkq00yQt5mkt/C9jYR1Xs
 p3Rlq4037mZhWyWS/T+9TXlu0bYGV9j/ZXPkgSx0qoPAtBuA62ZUNpNoYW6JxQF4fDlV
 SjiwYccXI3UmFl6/Qmngt1VjlLSaM8oZLhv/OtVTzVSla0Zvo5P2BFtZjG3i2lWMsbAS
 uBoA==
X-Gm-Message-State: AB4q+uHpN/SgnXU/7Yzy9ThsfG199ezlE66kd17K/AJEn1GwlhN0GQvu
 zfNRzcC8m0pPqIy+fNIVwq/8mXtmL8tRR0QRuBMhLOW2dL763Z+3VTihag3qLJ+k985IBJiwtBl
 KWGhF6IQ=
X-Gm-Gg: AZFdTZcfYNFoMyYh7m2+CIxCEs3Q9LtSYMFPdqCqHBRqo4b6avd1nGJukjjSIjxCuoG
 u7Ay9WHh135P3Ev6L29TfIX8q1bp3nkXGho/PkM9fyFFkVfVFSk+DU/ANlYfvvW/y1PPrqIycCF
 HvwY04mmSZNvlsSBbPKIRe2LEkv2TE95Jpmaq36uMT02ORf6ZeJfH+IZ+gKfGvbVOLKzNoNaWI4
 j1BlegPtdsP7YjWyXRsx5n3v9AdBjy7C6fOBgnS15eIuz4VL9gYk6uxgul5ApwBmsQREpN7zLUu
 x9aOvukfn05kZYpeqiFK2031zRV1OKluXrLu+wNPKS4us1W20GrgQot4n3xiJz21s2W04GZycR0
 a40wXp6G/JmUTPU8Vk7NhLpIjHS21+CMdwuZEUX8Q67Z8AjBkDj4k4fEqZkDpHt1EYW1Bcme/Va
 9sNUXoeRuq78kITIRmK/s1oZgd/FVvkJi/SLJ1aT6rQbNINGrASZEfOQkqdfMNJmzErBw5Jvw3u
 rgVlIeABJxYP+MN4RBf5LWArc0PyvhCkKlqytNE2JiQEbN2IknCArFjAltDnyMocZ4y+z7SQDz0
 4wvi/lIk2Jnexhwue5OM5ICZjNlIb2wyA9DTp55O9FTijAi0sdkK8NrkQZYhl4oGA1DgxPsZ9eW
 KSWEH1lHu7kN2j2+bFwcp3BTGlTXaELJIqI4YiY3t+ktUnEIckdPMIPI=
X-Received: by 2002:a05:600c:4e15:b0:4bd:8449:790b with SMTP id
 5b1f17b1804b1-4bd9e0efb50mr97905895e9.5.1797610079193; 
 Fri, 18 Dec 2026 08:07:59 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.07.58
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:07:58 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 22/42] hw/arm/scobc_a1: Add mission bus UARTs
Date: Fri, 18 Dec 2026 16:07:16 +0000
Message-ID: <20261218160736.656188-23-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x329.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 WEIRD_QUOTING=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,WEIRD_QUOTING autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Maximilian Zimmermann <maxz@spacecubics.com>

The default FPGA image provides six Xilinx UART Lite instances on the
mission bus, which firmware uses to talk to devices on the base I/O
board and the rest of the spacecraft.

Replace the unimplemented devices with UART Lite models at 0x5000_0000
to 0x5005_0000, connected to IRQ 16 to 21. Factor out the UART creation
into a helper shared with the console UART. The mission UARTs are
connected to serial1 to serial6, after the console UART on serial0.

Reviewed-by: Alex Bennée <alex.bennee@linaro.org>
Signed-off-by: Maximilian Zimmermann <maxz@spacecubics.com>
Message-id: 20261204-add-scobc-a1-board-v2-2-99f33808e2cb@spacecubics.com
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 docs/system/arm/scobc-a1.rst | 12 ++++++++++-
 hw/arm/scobc_a1.c            | 42 ++++++++++++++++++++++++------------
 2 files changed, 39 insertions(+), 15 deletions(-)

diff --git a/docs/system/arm/scobc-a1.rst b/docs/system/arm/scobc-a1.rst
index 36413b2be9b..86fc3707db7 100644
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
index 877bc2e41f7..e7bec640a47 100644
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
2.43.0


