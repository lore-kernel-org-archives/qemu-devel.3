Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 131F2606A32F
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxNK-0002F9-Fd; Tue, 08 Dec 2026 10:45:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <outgoing@sr.ht>)
 id 1xaxM5-0008Fo-8H; Tue, 08 Dec 2026 10:43:51 -0500
Received: from mail-a.sr.ht ([46.23.81.152])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <outgoing@sr.ht>)
 id 1xaxLy-00034f-Fs; Tue, 08 Dec 2026 10:43:47 -0500
DKIM-Signature: a=rsa-sha256; bh=PXvnmgROiuNqcq2mSEGYpn92OoROv+xJqNag8NT9zXg=; 
 c=simple/simple; d=git.sr.ht;
 h=From:Date:Subject:Reply-to:In-Reply-To:To:Cc; q=dns/txt; s=20240113;
 t=1796744608; v=1;
 b=R3Lyhn8e2ExuwUuLDpMGkstXSuMO9SsuKQuIIGvxElFcOwqq50OhieZh0rrLCkoKi4vHi2/h
 JCbkAg6QRXI23T4YilLIzhO1ir2OGI1Tu8oaczWx5Ry2SPzH7lSfBxIwk1c2SksvESyoAKN6MMX
 kEV57My3YAV4/S5vu0x2Kdh6+G0+K8rZDpqcGCw7K1edhWjJ9cjbfanVQn9gZ16mdLf0iM1sl7H
 y+p9g9euPdrJolOnoxVtoudYcwncwJ2DdmD6W3bs0Mu/BTxbLFaa76VN4+boGUGpXLEj2TcYy5K
 Coq9dU19PN2h1mZ5GbutisorpndnewzW5JifP3iCfw6sA==
Received: from git.sr.ht (unknown [46.23.81.155])
 by mail-a.sr.ht (Postfix) with ESMTPSA id 3B7752341A;
 Tue, 08 Dec 2026 15:43:28 +0000 (UTC)
From: ~mohammadodeh <mohammadodeh@git.sr.ht>
Date: Sun, 27 Sep 2026 10:32:38 +0300
Subject: [PATCH qemu v3 3/7] hw/arm: Add STM32L496G-DISCO machine
Message-ID: <179674460733.22433.6969676084491424800-3@git.sr.ht>
X-Mailer: git.sr.ht
In-Reply-To: <179674460733.22433.6969676084491424800-0@git.sr.ht>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair@alistair23.me>,
 Alexandre Iooss <erdnaxe@crans.org>, Fabiano Rosas <farosas@suse.de>,
 Hanna Reitz <hreitz@redhat.com>, Kevin Wolf <kwolf@redhat.com>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Samuel Tardieu <sam@rfc1149.net>, Mohammad Odeh <mohammad.odeh@exalt.ps>,
 Ramzi Qaabar <ramzi.qaabar@exalt.ps>, Sara Touqan <sara.touqan@exalt.ps>,
 Sarah Younis <sarah.younis@exalt.ps>, qemu-arm@nongnu.org,
 qemu-block@nongnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=46.23.81.152; envelope-from=outgoing@sr.ht;
 helo=mail-a.sr.ht
X-Spam_score_int: 17
X-Spam_score: 1.7
X-Spam_bar: +
X-Spam_report: (1.7 / 5.0 requ) BAYES_00=-1.9, DATE_IN_PAST_96_XX=3.405,
 DKIM_INVALID=0.1, DKIM_SIGNED=0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Reply-To: ~mohammadodeh <Mohammad.Odeh@exalt.ps>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DATE_IN_PAST_96_XX,
	DKIM_INVALID,DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mohammad Odeh <mohammad.odeh@exalt.ps>

Model the STM32L496xG memory layout, including the SRAM2 alias
that follows SRAM1. Wire the board MX25R6435F to QuadSPI.

Signed-off-by: Mohammad Odeh <mohammad.odeh@exalt.ps>
---
 MAINTAINERS                          |  7 ++
 docs/system/arm/stm32.rst            |  1 +
 docs/system/arm/stm32l496g-disco.rst | 44 +++++++++++++
 docs/system/target-arm.rst           |  1 +
 hw/arm/Kconfig                       |  7 ++
 hw/arm/meson.build                   |  1 +
 hw/arm/stm32l496g-disco.c            | 95 ++++++++++++++++++++++++++++
 hw/arm/stm32l4x5_soc.c               | 34 ++++++++--
 include/hw/arm/stm32l4x5_soc.h       |  7 +-
 9 files changed, 191 insertions(+), 6 deletions(-)
 create mode 100644 docs/system/arm/stm32l496g-disco.rst
 create mode 100644 hw/arm/stm32l496g-disco.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 7a820703f8..7e114f0698 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1123,6 +1123,13 @@ F: hw/ssi/stm32l4x5_quadspi.c
 F: include/hw/*/stm32l4x5_*.h
 F: tests/qtest/stm32l4x5*
=20
+STM32L496G-DISCO
+M: Mohammad Odeh <zephyr@exalt.ps>
+L: qemu-arm@nongnu.org
+S: Maintained
+F: hw/arm/stm32l496g-disco.c
+F: docs/system/arm/stm32l496g-disco.rst
+
 STM32VLDISCOVERY
 M: Alexandre Iooss <erdnaxe@crans.org>
 L: qemu-arm@nongnu.org
diff --git a/docs/system/arm/stm32.rst b/docs/system/arm/stm32.rst
index 23b03f9029..70746f8e79 100644
--- a/docs/system/arm/stm32.rst
+++ b/docs/system/arm/stm32.rst
@@ -23,6 +23,7 @@ The following machines are based on this Arm Cortex-M4F chi=
p :
 - ``netduinoplus2``     Netduino Plus 2 board with STM32F405RGT6 microcontro=
ller
 - ``olimex-stm32-h405`` Olimex STM32 H405 board with STM32F405RGT6 microcont=
roller
 - ``b-l475e-iot01a``     :doc:`B-L475E-IOT01A IoT Node </system/arm/b-l475e-=
iot01a>` board with STM32L475VG microcontroller
+- ``stm32l496g-disco``   :doc:`STM32L496G-DISCO Discovery Kit </system/arm/s=
tm32l496g-disco>` board with STM32L496AG microcontroller
=20
 There are many other STM32 series that are currently not supported by QEMU.
=20
diff --git a/docs/system/arm/stm32l496g-disco.rst b/docs/system/arm/stm32l496=
g-disco.rst
new file mode 100644
index 0000000000..00900c09e6
--- /dev/null
+++ b/docs/system/arm/stm32l496g-disco.rst
@@ -0,0 +1,44 @@
+.. SPDX-License-Identifier: GPL-2.0-or-later
+
+STM32L496G-DISCO Discovery Kit (``stm32l496g-disco``)
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
+
+The STM32L496G-DISCO Discovery Kit uses an STM32L496AG microcontroller with
+an Arm Cortex-M4F core, 1 MiB of internal flash, 256 KiB of SRAM1, and 64 KiB
+of SRAM2. SRAM2 is accessible at both ``0x10000000`` and ``0x20040000``.
+The second address places SRAM2 directly after SRAM1.
+
+Supported devices
+-----------------
+
+The machine initially supports the devices shared with the STM32L4x5 model:
+
+- Cortex-M4F processor
+- Internal flash and SRAM
+- Reset and clock control
+- EXTI and system configuration controllers
+- GPIO ports A through H
+- USART1, USART2, USART3, UART4, UART5, and LPUART1
+- QuadSPI controller in indirect mode
+- MX25R6435F QuadSPI flash
+
+Missing devices
+---------------
+
+The following board features are not currently modeled:
+
+- GPIO port I
+- Timers, RTC, watchdogs, ADC, and DAC
+- I2C, SPI, SDMMC, USB, and FMC controllers
+- On-board display, joystick, and sensors
+
+Boot options
+------------
+
+USART2 is the console used by the Zephyr board configuration. It is QEMU's
+second serial backend, so start a Zephyr image with:
+
+.. code-block:: bash
+
+   qemu-system-arm -M stm32l496g-disco -kernel zephyr.elf \
+     -nographic -serial null -serial stdio
diff --git a/docs/system/target-arm.rst b/docs/system/target-arm.rst
index 260cd7e4d6..c7d9947655 100644
--- a/docs/system/target-arm.rst
+++ b/docs/system/target-arm.rst
@@ -82,6 +82,7 @@ Board-specific documentation
    arm/aspeed
    arm/bananapi_m2u.rst
    arm/b-l475e-iot01a.rst
+   arm/stm32l496g-disco.rst
    arm/sabrelite
    arm/digic
    arm/cubieboard
diff --git a/hw/arm/Kconfig b/hw/arm/Kconfig
index 94a01c412b..5faa5d4ee1 100644
--- a/hw/arm/Kconfig
+++ b/hw/arm/Kconfig
@@ -389,6 +389,13 @@ config B_L475E_IOT01A
     select STM32L4X5_SOC
     imply DM163
=20
+config STM32L496G_DISCO
+    bool
+    default y
+    depends on TCG && ARM
+    select STM32L4X5_SOC
+    select SSI_M25P80
+
 config STM32L4X5_SOC
     bool
     select ARM_V7M
diff --git a/hw/arm/meson.build b/hw/arm/meson.build
index f3c1b0e00f..bc6d8ff86b 100644
--- a/hw/arm/meson.build
+++ b/hw/arm/meson.build
@@ -35,6 +35,7 @@ arm_common_ss.add(when: 'CONFIG_STM32F100_SOC', if_true: fi=
les('stm32f100_soc.c'
 arm_common_ss.add(when: 'CONFIG_STM32F205_SOC', if_true: files('stm32f205_so=
c.c'))
 arm_common_ss.add(when: 'CONFIG_STM32F405_SOC', if_true: files('stm32f405_so=
c.c'))
 arm_common_ss.add(when: 'CONFIG_B_L475E_IOT01A', if_true: files('b-l475e-iot=
01a.c'))
+arm_common_ss.add(when: 'CONFIG_STM32L496G_DISCO', if_true: files('stm32l496=
g-disco.c'))
 arm_common_ss.add(when: 'CONFIG_STM32L4X5_SOC', if_true: files('stm32l4x5_so=
c.c'))
 arm_common_ss.add(when: 'CONFIG_XLNX_ZYNQMP_ARM', if_true: files('xlnx-zynqm=
p.c', 'xlnx-zcu102.c'))
 arm_common_ss.add(when: 'CONFIG_XLNX_VERSAL', if_true: files('xlnx-versal.c'=
, 'xlnx-versal-virt.c'))
diff --git a/hw/arm/stm32l496g-disco.c b/hw/arm/stm32l496g-disco.c
new file mode 100644
index 0000000000..2b16e1fa4a
--- /dev/null
+++ b/hw/arm/stm32l496g-disco.c
@@ -0,0 +1,95 @@
+/*
+ * STM32L496G-DISCO Discovery Kit machine
+ *
+ * Copyright (c) 2026 EXALT Technologies
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+/*
+ * The reference used is the STMicroelectronics UM2160 user manual for the
+ * Discovery kit with STM32L496AG MCU and the RM0351 reference manual.
+ */
+
+#include "qemu/osdep.h"
+#include "qapi/error.h"
+#include "hw/arm/armv7m.h"
+#include "hw/arm/boot.h"
+#include "hw/arm/stm32l4x5_soc.h"
+#include "hw/core/boards.h"
+#include "hw/core/qdev-properties.h"
+#include "hw/core/irq.h"
+#include "hw/ssi/ssi.h"
+#include "system/blockdev.h"
+
+#define TYPE_STM32L496G_DISCO MACHINE_TYPE_NAME("stm32l496g-disco")
+OBJECT_DECLARE_SIMPLE_TYPE(Stm32l496gDiscoMachineState,
+                           STM32L496G_DISCO)
+
+typedef struct Stm32l496gDiscoMachineState {
+    MachineState parent_obj;
+
+    Stm32l4x5SocState soc;
+} Stm32l496gDiscoMachineState;
+
+static void stm32l496g_disco_init(MachineState *machine)
+{
+    Stm32l496gDiscoMachineState *s =3D STM32L496G_DISCO(machine);
+    const Stm32l4x5SocClass *sc;
+    DeviceState *flash;
+    DriveInfo *dinfo;
+    BusState *bus;
+    qemu_irq flash_cs;
+
+    object_initialize_child(OBJECT(machine), "soc", &s->soc,
+                            TYPE_STM32L496XG_SOC);
+    sysbus_realize(SYS_BUS_DEVICE(&s->soc), &error_fatal);
+
+    bus =3D qdev_get_child_bus(DEVICE(&s->soc.quadspi), "ssi");
+    flash =3D qdev_new("mx25r6435f");
+    dinfo =3D drive_get(IF_MTD, 0, 0);
+    if (dinfo) {
+        qdev_prop_set_drive_err(flash, "drive", blk_by_legacy_dinfo(dinfo),
+                                &error_fatal);
+    }
+    qdev_realize_and_unref(flash, bus, &error_fatal);
+
+    flash_cs =3D qdev_get_gpio_in_named(flash, SSI_GPIO_CS, 0);
+    qdev_connect_gpio_out_named(DEVICE(&s->soc.quadspi), "cs", 0,
+                                flash_cs);
+    qemu_set_irq(flash_cs, 1);
+
+    sc =3D STM32L4X5_SOC_GET_CLASS(&s->soc);
+    armv7m_load_kernel(s->soc.armv7m.cpu, machine->kernel_filename, 0,
+                       sc->flash_size);
+}
+
+static void stm32l496g_disco_machine_init(ObjectClass *oc, const void *data)
+{
+    MachineClass *mc =3D MACHINE_CLASS(oc);
+    static const char *machine_valid_cpu_types[] =3D {
+        ARM_CPU_TYPE_NAME("cortex-m4"),
+        NULL
+    };
+
+    mc->desc =3D "STM32L496G-DISCO Discovery Kit (Cortex-M4)";
+    mc->init =3D stm32l496g_disco_init;
+    mc->valid_cpu_types =3D machine_valid_cpu_types;
+
+    /* SRAM is allocated by the SoC. */
+    mc->default_ram_size =3D 0;
+}
+
+static void stm32l496g_disco_machine_register_types(void)
+{
+    static const TypeInfo machine_type =3D {
+        .name =3D TYPE_STM32L496G_DISCO,
+        .parent =3D TYPE_MACHINE,
+        .instance_size =3D sizeof(Stm32l496gDiscoMachineState),
+        .class_init =3D stm32l496g_disco_machine_init,
+    };
+
+    type_register_static(&machine_type);
+}
+
+type_init(stm32l496g_disco_machine_register_types)
diff --git a/hw/arm/stm32l4x5_soc.c b/hw/arm/stm32l4x5_soc.c
index d91d18e88b..249001121d 100644
--- a/hw/arm/stm32l4x5_soc.c
+++ b/hw/arm/stm32l4x5_soc.c
@@ -1,5 +1,5 @@
 /*
- * STM32L4x5 SoC family
+ * STM32L4x5 and STM32L4x6 SoC model
  *
  * Copyright (c) 2023-2024 Arnaud Minier <arnaud.minier@telecom-paris.fr>
  * Copyright (c) 2023-2024 In=C3=A8s Varhol <ines.varhol@telecom-paris.fr>
@@ -35,9 +35,7 @@
=20
 #define FLASH_BASE_ADDRESS 0x08000000
 #define SRAM1_BASE_ADDRESS 0x20000000
-#define SRAM1_SIZE (96 * KiB)
 #define SRAM2_BASE_ADDRESS 0x10000000
-#define SRAM2_SIZE (32 * KiB)
=20
 #define EXTI_ADDR 0x40010400
 #define SYSCFG_ADDR 0x40010000
@@ -189,17 +187,25 @@ static void stm32l4x5_soc_realize(DeviceState *dev_soc,=
 Error **errp)
     memory_region_add_subregion(system_memory, FLASH_BASE_ADDRESS, &s->flash=
);
     memory_region_add_subregion(system_memory, 0, &s->flash_alias);
=20
-    if (!memory_region_init_ram(&s->sram1, OBJECT(dev_soc), "SRAM1", SRAM1_S=
IZE,
+    if (!memory_region_init_ram(&s->sram1, OBJECT(dev_soc), "SRAM1",
+                                sc->sram1_size,
                                 errp)) {
         return;
     }
     memory_region_add_subregion(system_memory, SRAM1_BASE_ADDRESS, &s->sram1=
);
=20
-    if (!memory_region_init_ram(&s->sram2, OBJECT(dev_soc), "SRAM2", SRAM2_S=
IZE,
+    if (!memory_region_init_ram(&s->sram2, OBJECT(dev_soc), "SRAM2",
+                                sc->sram2_size,
                                 errp)) {
         return;
     }
     memory_region_add_subregion(system_memory, SRAM2_BASE_ADDRESS, &s->sram2=
);
+    if (sc->sram2_alias_addr) {
+        memory_region_init_alias(&s->sram2_alias, OBJECT(dev_soc),
+                                 "sram2-alias", &s->sram2, 0, sc->sram2_size=
);
+        memory_region_add_subregion(system_memory, sc->sram2_alias_addr,
+                                    &s->sram2_alias);
+    }
=20
     object_initialize_child(OBJECT(dev_soc), "armv7m", &s->armv7m, TYPE_ARMV=
7M);
     armv7m =3D DEVICE(&s->armv7m);
@@ -456,11 +462,15 @@ static void stm32l4x5_soc_class_init(ObjectClass *klass=
, const void *data)
 {
=20
     DeviceClass *dc =3D DEVICE_CLASS(klass);
+    Stm32l4x5SocClass *ssc =3D STM32L4X5_SOC_CLASS(klass);
=20
     dc->realize =3D stm32l4x5_soc_realize;
     /* Reason: Mapped at fixed location on the system bus */
     dc->user_creatable =3D false;
     /* No vmstate or reset required: device has no internal state */
+
+    ssc->sram1_size =3D 96 * KiB;
+    ssc->sram2_size =3D 32 * KiB;
 }
=20
 static void stm32l4x5xc_soc_class_init(ObjectClass *oc, const void *data)
@@ -484,6 +494,16 @@ static void stm32l4x5xg_soc_class_init(ObjectClass *oc, =
const void *data)
     ssc->flash_size =3D 1 * MiB;
 }
=20
+static void stm32l496xg_soc_class_init(ObjectClass *oc, const void *data)
+{
+    Stm32l4x5SocClass *ssc =3D STM32L4X5_SOC_CLASS(oc);
+
+    ssc->flash_size =3D 1 * MiB;
+    ssc->sram1_size =3D 256 * KiB;
+    ssc->sram2_size =3D 64 * KiB;
+    ssc->sram2_alias_addr =3D 0x20040000;
+}
+
 static const TypeInfo stm32l4x5_soc_types[] =3D {
     {
         .name           =3D TYPE_STM32L4X5XC_SOC,
@@ -497,6 +517,10 @@ static const TypeInfo stm32l4x5_soc_types[] =3D {
         .name           =3D TYPE_STM32L4X5XG_SOC,
         .parent         =3D TYPE_STM32L4X5_SOC,
         .class_init     =3D stm32l4x5xg_soc_class_init,
+    }, {
+        .name           =3D TYPE_STM32L496XG_SOC,
+        .parent         =3D TYPE_STM32L4X5_SOC,
+        .class_init     =3D stm32l496xg_soc_class_init,
     }, {
         .name           =3D TYPE_STM32L4X5_SOC,
         .parent         =3D TYPE_SYS_BUS_DEVICE,
diff --git a/include/hw/arm/stm32l4x5_soc.h b/include/hw/arm/stm32l4x5_soc.h
index 5b5e817ee7..e3f7a18197 100644
--- a/include/hw/arm/stm32l4x5_soc.h
+++ b/include/hw/arm/stm32l4x5_soc.h
@@ -1,5 +1,5 @@
 /*
- * STM32L4x5 SoC family
+ * STM32L4x5 and STM32L4x6 SoC model
  *
  * Copyright (c) 2023 Arnaud Minier <arnaud.minier@telecom-paris.fr>
  * Copyright (c) 2023 In=C3=A8s Varhol <ines.varhol@telecom-paris.fr>
@@ -39,6 +39,7 @@
 #define TYPE_STM32L4X5XC_SOC "stm32l4x5xc-soc"
 #define TYPE_STM32L4X5XE_SOC "stm32l4x5xe-soc"
 #define TYPE_STM32L4X5XG_SOC "stm32l4x5xg-soc"
+#define TYPE_STM32L496XG_SOC "stm32l496xg-soc"
 OBJECT_DECLARE_TYPE(Stm32l4x5SocState, Stm32l4x5SocClass, STM32L4X5_SOC)
=20
 #define NUM_EXTI_OR_GATES 4
@@ -63,6 +64,7 @@ struct Stm32l4x5SocState {
=20
     MemoryRegion sram1;
     MemoryRegion sram2;
+    MemoryRegion sram2_alias;
     MemoryRegion flash;
     MemoryRegion flash_alias;
 };
@@ -71,6 +73,9 @@ struct Stm32l4x5SocClass {
     SysBusDeviceClass parent_class;
=20
     size_t flash_size;
+    size_t sram1_size;
+    size_t sram2_size;
+    hwaddr sram2_alias_addr;
 };
=20
 #endif
--=20
2.49.1


