Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA7A606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GJEiRekW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaVg-0001g5-B1; Fri, 18 Dec 2026 11:08:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaV5-0000zs-CN
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:08 -0500
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUx-00019C-Od
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:02 -0500
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so12842925e9.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610078; x=1798214878; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0aHaCCiFQuLhOaMNCGnXEZN6uu/fFTYJ2kIpAPrc0G0=;
 b=GJEiRekWJAtOJD+IVt+wMzCi8Dqk/AUcpEXtRfRixDxbXKx2/XHuhD5h0WUzGZ5pmZ
 CaEuMGRGnK2KHeEODeiEMoxqEEuetWL1BW/BNRcf374xk/xjB7w1onIL7sqjARl7idlv
 DsuHXlHg5J6kMsgrDsnetU1xc9QQlI4Qp8AxdNN5nVjvfWeIoZZPrTGRlWxMzaUZd8D2
 U0/8bJ8sySBp1NTyWinevXo+x2iVkaHmb6XKddD4a+hLRilv3ln+VtGBRhM2yz1HiJB0
 7xiONpeXZk5nBczKnBS2eeeZeECA/2szJBTwkNao4TVachE1J0E9tfnJ4jfasaiBvTVW
 zPUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610078; x=1798214878;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0aHaCCiFQuLhOaMNCGnXEZN6uu/fFTYJ2kIpAPrc0G0=;
 b=dFn8V+sxAq5u20+D7ZceD5/qNTFwA5C+HZKg8PfO3uFWRc1Kv0LML9dAlER2ONeyGO
 0n7bUH8Yp+g+uTrHTtq6OPbzxP3tjN8ObabA/VVjkdRe900ZeBnzpQx9BBFUxVNr6TC9
 Tq2kqL6XqcYU8uw9ikZkZ5/NfsddzW5st2ZUAgMjjNmXDM+rukclhuFGcLiT7dJM3+VV
 fnhaYgRJx5+atBlHVFvMTM9QHio45cPo7lOtSuATW6fCtEbjp2wG/d5ulyAZnbYUpkDj
 OnkVqE5iSMIwdTFFU35BfTe9nIU8u2/5F23ADylHaJxg0HENxVEn2T4nD60Sb/cwKKTO
 LFlg==
X-Gm-Message-State: AB4q+uHiXU4BvYJU23Hxg3ddkCUjS6FwaPTInVfzeRVEnOzgk+quWtDx
 xutkwLsuGtHFZP3C7uYAH64S0sDGmJW2Cx/KJxqAv3BuPmjnckR2GNTqtT21oqZejJ46siFecET
 cL8YFiMM=
X-Gm-Gg: AZFdTZe8DTw0CxNxqgyeCFbZ1/nbOxXDqmz0SMhih2eL0EaygigMFtTeMfDotApTTge
 QO7lh3A9Tv2YOmxeaD3L6Vf1myCucfnEsMRpnaV7ZSzzySWbWyN1SMF/bqxHJ23aNwLSKl4eN8E
 GZjSok1GLagmFadD2BVxcyi2SO8hiDO9ih8j3lRhstuOGbrJPoAAh4cokCcaq4gTMtwDncJa6X5
 Tsk1vJu3VHtUW2j+V1OsYkwpY6B3aNVFkR0DShTHW1iwFkyB10+oWvZ0/XZJyIKqplshoLsJm8q
 5BzH6827vIpRt16y4dGjeZ8kbiyZjBMYTQXRTFUiXlWOn4SN7XtxkKy6siYoqdpal2ULErQa7Fx
 NxVCYokvx9hiSgeMypLKUoWhHMQOAXhBVkVNWuZvEJTFETXCAxLnF9ZmPPf44Sp74tk9mWYYuD6
 GWlsErx4JhgMd6H/IqIkCh90JgQOk3V1+j7zbkS6bxF38snJCYHBQC8LMP4nLMVjzqF2WUfUwhu
 xbRlda3NZ3kvz2lh7m61VQGybUpjBqITAyw4mMxdwlppeI7YYfjC3to6PrQtST//5ngyQAoYZGu
 onQRMvJjHtoEwA57OjjOktrJsCbKpEMMfwxuH5zsl2QvVscrk96YPmVhLA30qJ7eRR82AcQVgw1
 yCZbiEvdmruF1xNmHewifn00J337EMfET5ahzL9u4+p0Rx5zSz1la9LdnS9fU3xxlDYOZ4+Au8P
 yf
X-Received: by 2002:a05:600c:840c:b0:4bc:2434:ccba with SMTP id
 5b1f17b1804b1-4bd9e0b3f6dmr109724945e9.5.1797610078079; 
 Fri, 18 Dec 2026 08:07:58 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.07.57
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:07:57 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 21/42] hw/arm: Add Space Cubics SC-OBC Module A1 board
Date: Fri, 18 Dec 2026 16:07:15 +0000
Message-ID: <20261218160736.656188-22-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x333.google.com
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

The SC-OBC Module A1 is an on-board computer module for CubeSats. Its
processing system is implemented in an Artix-7 FPGA, which hosts a
Cortex-M3 with 4 MiB of main memory (HRMEM) and a set of peripherals.
Modelling it allows firmware for the module to be developed and tested
without hardware.

Add the module as the scobc-a1 machine. It models the default FPGA image
provided by Space Cubics, which defines the system peripherals as well
as the user customizable mission bus between 0x5000_0000 and
0x6000_0000. The HRMEM is mirrored at 0x6000_0000. Apart from the
console UART, all devices are currently left unimplemented.

Reviewed-by: Alex Bennée <alex.bennee@linaro.org>
Signed-off-by: Maximilian Zimmermann <maxz@spacecubics.com>
Message-id: 20261204-add-scobc-a1-board-v2-1-99f33808e2cb@spacecubics.com
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 MAINTAINERS                  |   7 ++
 docs/system/arm/scobc-a1.rst |  52 +++++++++++++
 docs/system/target-arm.rst   |   1 +
 hw/arm/scobc_a1.c            | 137 +++++++++++++++++++++++++++++++++++
 hw/arm/Kconfig               |   8 ++
 hw/arm/meson.build           |   1 +
 6 files changed, 206 insertions(+)
 create mode 100644 docs/system/arm/scobc-a1.rst
 create mode 100644 hw/arm/scobc_a1.c

diff --git a/MAINTAINERS b/MAINTAINERS
index f8db68ff4c7..99ec3022930 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1096,6 +1096,13 @@ F: hw/gpio/zaurus.c
 F: docs/system/arm/collie.rst
 F: tests/functional/arm/test_collie.py
 
+Space Cubics SC-OBC Module A1
+M: Maximilian Zimmermann <maxz@spacecubics.com>
+L: qemu-arm@nongnu.org
+S: Maintained
+F: hw/arm/scobc_a1.c
+F: docs/system/arm/scobc-a1.rst
+
 Stellaris
 M: Peter Maydell <peter.maydell@linaro.org>
 L: qemu-arm@nongnu.org
diff --git a/docs/system/arm/scobc-a1.rst b/docs/system/arm/scobc-a1.rst
new file mode 100644
index 00000000000..36413b2be9b
--- /dev/null
+++ b/docs/system/arm/scobc-a1.rst
@@ -0,0 +1,52 @@
+.. SPDX-License-Identifier: GPL-2.0-or-later
+
+Space Cubics SC-OBC Module A1 (``scobc-a1``)
+============================================
+
+The Space Cubics OBC Module A1 (SC-OBC Module A1) is an on-board computer
+module for spacecraft, particularly 3U CubeSats. It is based on a Xilinx
+Artix-7 FPGA, which implements an Arm Cortex-M3 as the main CPU.
+
+The module must be mounted on a base I/O board. The ``scobc-a1`` machine
+models only Rev. 2 of the module running the default FPGA image provided by
+Space Cubics. The base board and its devices are not modelled.
+
+The peripherals between ``0x5000_0000`` and ``0x6000_0000`` form the mission
+bus, which users can customize by building their own FPGA image.
+
+Zephyr board documentation is available at
+https://docs.zephyrproject.org/latest/boards/sc/scobc_a1/doc/index.html.
+
+Supported devices
+"""""""""""""""""
+
+- Cortex-M3 CPU core
+- 4 MiB HRMEM main memory
+- HRMEM mirror (``0x6000_0000``)
+- Xilinx UART Lite console UART (``0x4f01_0000``)
+
+Missing devices
+"""""""""""""""
+
+The following devices are present in the memory map but not implemented:
+
+- QSPI controllers for configuration flash, data flash and FRAM
+- CAN controller
+- HRMEM ECC and scrubbing registers
+- System registers
+- I2C controllers
+- System monitor (FPGA watchdog, SEM controller, XADC and board health
+  monitor)
+- General purpose timer
+- Mission bus UARTs, I2C, SPI and GPIO controllers
+
+Boot options
+""""""""""""
+
+The machine only supports direct boot into HRMEM. A firmware image
+can be loaded with the ``-kernel`` option, for example a Zephyr application
+built for the ``scobc_a1`` board:
+
+.. code-block:: bash
+
+  $ qemu-system-arm -M scobc-a1 -nographic -kernel zephyr.elf
diff --git a/docs/system/target-arm.rst b/docs/system/target-arm.rst
index 260cd7e4d6b..71f9e1a3cb2 100644
--- a/docs/system/target-arm.rst
+++ b/docs/system/target-arm.rst
@@ -98,6 +98,7 @@ Board-specific documentation
    arm/raspi
    arm/collie
    arm/sx1
+   arm/scobc-a1
    arm/stellaris
    arm/stm32
    arm/virt
diff --git a/hw/arm/scobc_a1.c b/hw/arm/scobc_a1.c
new file mode 100644
index 00000000000..877bc2e41f7
--- /dev/null
+++ b/hw/arm/scobc_a1.c
@@ -0,0 +1,137 @@
+/*
+ * Space Cubics SC-OBC Module A1 board
+ *
+ * Copyright (c) 2026 Space Cubics Inc.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "qapi/error.h"
+#include "qemu/cutils.h"
+#include "qemu/units.h"
+#include "qemu/error-report.h"
+#include "system/address-spaces.h"
+#include "system/system.h"
+#include "hw/core/boards.h"
+#include "hw/core/qdev-clock.h"
+#include "hw/core/qdev-properties.h"
+#include "hw/core/sysbus.h"
+#include "hw/arm/armv7m.h"
+#include "hw/arm/boot.h"
+#include "hw/char/xilinx_uartlite.h"
+#include "hw/misc/unimp.h"
+
+struct SCOBCA1MachineState {
+    MachineState parent_obj;
+
+    ARMv7MState armv7m;
+    Clock *cpuclk;
+    MemoryRegion hrmem_mirror;
+};
+
+#define TYPE_SCOBC_A1_MACHINE MACHINE_TYPE_NAME("scobc-a1")
+OBJECT_DECLARE_SIMPLE_TYPE(SCOBCA1MachineState, SCOBC_A1_MACHINE)
+
+/* CPU clock frequency in Hz */
+#define CPUCLK_FRQ 48000000
+
+#define SCOBC_A1_NUM_IRQ 32
+
+#define SCOBC_A1_HRMEM_BASE   0x00000000
+#define SCOBC_A1_HRMEM_MIRROR 0x60000000
+#define SCOBC_A1_UART_BASE    0x4f010000
+#define SCOBC_A1_UART_IRQ     0
+
+static void scobc_a1_init(MachineState *machine)
+{
+    MachineClass *mc = MACHINE_GET_CLASS(machine);
+    SCOBCA1MachineState *s = SCOBC_A1_MACHINE(machine);
+    DeviceState *uart;
+
+    /* Check the amount of memory is compatible with the board */
+    if (machine->ram_size != mc->default_ram_size) {
+        g_autofree char *sz = size_to_str(mc->default_ram_size);
+        error_report("Invalid RAM size, should be %s", sz);
+        exit(EXIT_FAILURE);
+    }
+
+    /* Only direct boot into HRMEM is currently supported */
+    memory_region_add_subregion(get_system_memory(), SCOBC_A1_HRMEM_BASE,
+                                machine->ram);
+
+    /* HRMEM is mirrored at 0x6000_0000 */
+    memory_region_init_alias(&s->hrmem_mirror, OBJECT(s),
+                             "scobc-a1.hrmem-mirror", machine->ram,
+                             0, mc->default_ram_size);
+    memory_region_add_subregion(get_system_memory(), SCOBC_A1_HRMEM_MIRROR,
+                                &s->hrmem_mirror);
+
+    s->cpuclk = clock_new(OBJECT(machine), "cpuclk");
+    clock_set_hz(s->cpuclk, CPUCLK_FRQ);
+
+    object_initialize_child(OBJECT(s), "armv7m", &s->armv7m, TYPE_ARMV7M);
+    qdev_prop_set_string(DEVICE(&s->armv7m), "cpu-type", machine->cpu_type);
+    qdev_prop_set_uint32(DEVICE(&s->armv7m), "num-irq", SCOBC_A1_NUM_IRQ);
+    qdev_prop_set_uint8(DEVICE(&s->armv7m), "num-prio-bits", 3);
+    qdev_connect_clock_in(DEVICE(&s->armv7m), "cpuclk", s->cpuclk);
+    object_property_set_link(OBJECT(&s->armv7m), "memory",
+                             OBJECT(get_system_memory()), &error_abort);
+    sysbus_realize(SYS_BUS_DEVICE(&s->armv7m), &error_fatal);
+
+    uart = qdev_new(TYPE_XILINX_UARTLITE);
+    qdev_prop_set_enum(uart, "endianness", ENDIAN_MODE_LITTLE);
+    qdev_prop_set_chr(uart, "chardev", serial_hd(0));
+    sysbus_realize_and_unref(SYS_BUS_DEVICE(uart), &error_fatal);
+    sysbus_mmio_map(SYS_BUS_DEVICE(uart), 0, SCOBC_A1_UART_BASE);
+    sysbus_connect_irq(SYS_BUS_DEVICE(uart), 0,
+                       qdev_get_gpio_in(DEVICE(&s->armv7m), SCOBC_A1_UART_IRQ));
+
+    /* System peripherals */
+    create_unimplemented_device("scobc-a1.qspi-config", 0x40000000, 0x10000);
+    create_unimplemented_device("scobc-a1.qspi-data", 0x40100000, 0x10000);
+    create_unimplemented_device("scobc-a1.qspi-fram", 0x40200000, 0x10000);
+    create_unimplemented_device("scobc-a1.can", 0x40400000, 0x10000);
+    create_unimplemented_device("scobc-a1.hrmem-regs", 0x40500000, 0x10000);
+    create_unimplemented_device("scobc-a1.sysreg", 0x4f000000, 0x10000);
+    create_unimplemented_device("scobc-a1.i2c0", 0x4f030000, 0x10000);
+    create_unimplemented_device("scobc-a1.sysmon", 0x4f040000, 0x10000);
+    create_unimplemented_device("scobc-a1.timer", 0x4f050000, 0x10000);
+
+    /* Mission AXI bus peripherals (as defined in standard FPGA image) */
+    create_unimplemented_device("scobc-a1.uartlite1", 0x50000000, 0x10000);
+    create_unimplemented_device("scobc-a1.uartlite2", 0x50010000, 0x10000);
+    create_unimplemented_device("scobc-a1.uartlite3", 0x50020000, 0x10000);
+    create_unimplemented_device("scobc-a1.uartlite4", 0x50030000, 0x10000);
+    create_unimplemented_device("scobc-a1.uartlite5", 0x50040000, 0x10000);
+    create_unimplemented_device("scobc-a1.uartlite6", 0x50050000, 0x10000);
+    create_unimplemented_device("scobc-a1.i2c1", 0x50060000, 0x10000);
+    create_unimplemented_device("scobc-a1.i2c2", 0x50070000, 0x10000);
+    create_unimplemented_device("scobc-a1.qspi", 0x50080000, 0x10000);
+    create_unimplemented_device("scobc-a1.gpio", 0x50090000, 0x10000);
+
+    armv7m_load_kernel(s->armv7m.cpu, machine->kernel_filename,
+                       SCOBC_A1_HRMEM_BASE, machine->ram_size);
+}
+
+static void scobc_a1_machine_init(MachineClass *mc)
+{
+    static const char * const valid_cpu_types[] = {
+        ARM_CPU_TYPE_NAME("cortex-m3"),
+        NULL
+    };
+
+    mc->desc = "Space Cubics SC-OBC Module A1 (Cortex-M3)";
+    mc->init = scobc_a1_init;
+    mc->default_cpu_type = ARM_CPU_TYPE_NAME("cortex-m3");
+    mc->valid_cpu_types = valid_cpu_types;
+    mc->max_cpus = 1;
+    mc->default_ram_size = 4 * MiB;
+    mc->default_ram_id = "scobc-a1.hrmem";
+    mc->no_parallel = true;
+    mc->no_floppy = true;
+    mc->no_cdrom = true;
+}
+
+DEFINE_MACHINE_EXTENDED("scobc-a1", MACHINE, SCOBCA1MachineState,
+                        scobc_a1_machine_init, false, false, NULL)
diff --git a/hw/arm/Kconfig b/hw/arm/Kconfig
index 4cfd219522f..852e33fbcca 100644
--- a/hw/arm/Kconfig
+++ b/hw/arm/Kconfig
@@ -183,6 +183,14 @@ config SABRELITE
     select FSL_IMX6
     select SSI_M25P80
 
+config SCOBC_A1
+    bool
+    default y
+    depends on TCG && ARM
+    select ARM_V7M
+    select UNIMP
+    select XILINX # UART Lite
+
 config STELLARIS
     bool
     default y
diff --git a/hw/arm/meson.build b/hw/arm/meson.build
index f3c1b0e00f1..2401c7811dd 100644
--- a/hw/arm/meson.build
+++ b/hw/arm/meson.build
@@ -16,6 +16,7 @@ arm_common_ss.add(when: 'CONFIG_STELLARIS', if_true: files('stellaris.c'))
 arm_common_ss.add(when: 'CONFIG_STM32VLDISCOVERY', if_true: files('stm32vldiscovery.c'))
 arm_common_ss.add(when: 'CONFIG_ZYNQ', if_true: files('xilinx_zynq.c'))
 arm_common_ss.add(when: 'CONFIG_SABRELITE', if_true: files('sabrelite.c'))
+arm_common_ss.add(when: 'CONFIG_SCOBC_A1', if_true: files('scobc_a1.c'))
 
 arm_common_ss.add(when: 'CONFIG_ARM_V7M', if_true: files('armv7m.c'))
 arm_common_ss.add(when: 'CONFIG_EXYNOS4', if_true: files('exynos4210.c'))
-- 
2.43.0


