Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA35606A335
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxNU-0002u3-H0; Tue, 08 Dec 2026 10:45:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <outgoing@sr.ht>)
 id 1xaxM3-0008E2-6w; Tue, 08 Dec 2026 10:43:49 -0500
Received: from mail-a.sr.ht ([46.23.81.152])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <outgoing@sr.ht>)
 id 1xaxLy-00035U-EC; Tue, 08 Dec 2026 10:43:45 -0500
DKIM-Signature: a=rsa-sha256; bh=jRATDNXky10iPbVPYQ2dnxeHqjN4tzZCFOYUbIdBVoQ=; 
 c=simple/simple; d=git.sr.ht;
 h=From:Date:Subject:Reply-to:In-Reply-To:To:Cc; q=dns/txt; s=20240113;
 t=1796744608; v=1;
 b=JnA6A9uZasjzdeZCiNsr+eF0sfRqyt+FfwQAWhERrq2SSSGlj4BjG8Z7zcE4JmPOwDqiXOtX
 cCga5nvxraeWWxHD30NJo1rNLbA8czm5Vp5hUDSFEZF5KhhEEPTY5/WnliQdKpyWtvGFxxPcOSd
 vztENILjZ8IXfTECnozoTG+tgEnqlWWYrPRgeD7AZx9wpgwcSDgb3L50vjyhOkbq0B3HeCdUGhm
 2O1SyoJG1KQ2jfEVhkSVD1GHS5tzyFU+j2MGP9sdsgzkknIKzYXIY+VA/baBQ9W8MXsp8f/MMES
 j/IU4237WcL8JSNivrrUNy1lY/7b3dQ4eODwYdKeTC4SA==
Received: from git.sr.ht (unknown [46.23.81.155])
 by mail-a.sr.ht (Postfix) with ESMTPSA id 6C9CC2341B;
 Tue, 08 Dec 2026 15:43:28 +0000 (UTC)
From: ~mohammadodeh <mohammadodeh@git.sr.ht>
Date: Sun, 27 Sep 2026 10:32:38 +0300
Subject: [PATCH qemu v3 4/7] hw/arm: Attach QuadSPI flash to B-L475E-IOT01A
Message-ID: <179674460733.22433.6969676084491424800-4@git.sr.ht>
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

Connect the on-board MX25R6435F to the existing QuadSPI controller.
Allow an MTD drive to back the flash.

Signed-off-by: Mohammad Odeh <mohammad.odeh@exalt.ps>
---
 docs/system/arm/b-l475e-iot01a.rst |  1 +
 hw/arm/Kconfig                     |  1 +
 hw/arm/b-l475e-iot01a.c            | 21 +++++++++++++++++++++
 3 files changed, 23 insertions(+)

diff --git a/docs/system/arm/b-l475e-iot01a.rst b/docs/system/arm/b-l475e-iot=
01a.rst
index 31a40e3b3b..b231f18cc6 100644
--- a/docs/system/arm/b-l475e-iot01a.rst
+++ b/docs/system/arm/b-l475e-iot01a.rst
@@ -20,6 +20,7 @@ Currently B-L475E-IOT01A machines support the following dev=
ices:
 - STM32L4x5 RCC (Reset and clock control)
 - STM32L4x5 GPIOs (General-purpose I/Os)
 - STM32L4x5 USARTs, UARTs and LPUART (Serial ports)
+- QuadSPI controller in indirect mode with MX25R6435F flash
 - optional 8x8 led display (based on DM163 driver)
=20
 Missing devices
diff --git a/hw/arm/Kconfig b/hw/arm/Kconfig
index 5faa5d4ee1..7b11842370 100644
--- a/hw/arm/Kconfig
+++ b/hw/arm/Kconfig
@@ -387,6 +387,7 @@ config B_L475E_IOT01A
     default y
     depends on TCG && ARM
     select STM32L4X5_SOC
+    select SSI_M25P80
     imply DM163
=20
 config STM32L496G_DISCO
diff --git a/hw/arm/b-l475e-iot01a.c b/hw/arm/b-l475e-iot01a.c
index de19212ab8..0e33a7e2c6 100644
--- a/hw/arm/b-l475e-iot01a.c
+++ b/hw/arm/b-l475e-iot01a.c
@@ -25,6 +25,7 @@
 #include "qemu/osdep.h"
 #include "qapi/error.h"
 #include "hw/core/boards.h"
+#include "hw/core/irq.h"
 #include "hw/core/qdev-properties.h"
 #include "qemu/error-report.h"
 #include "hw/arm/boot.h"
@@ -32,6 +33,8 @@
 #include "hw/arm/stm32l4x5_soc.h"
 #include "hw/gpio/stm32l4x5_gpio.h"
 #include "hw/display/dm163.h"
+#include "hw/ssi/ssi.h"
+#include "system/blockdev.h"
=20
 /* B-L475E-IOT01A implementation is inspired from netduinoplus2 and arduino =
*/
=20
@@ -70,6 +73,23 @@ typedef struct Bl475eMachineState {
     DM163State dm163;
 } Bl475eMachineState;
=20
+static void bl475e_init_quadspi_flash(DeviceState *qspi)
+{
+    BusState *bus =3D qdev_get_child_bus(qspi, "ssi");
+    DeviceState *flash =3D qdev_new("mx25r6435f");
+    DriveInfo *dinfo =3D drive_get(IF_MTD, 0, 0);
+    qemu_irq flash_cs;
+
+    if (dinfo) {
+        qdev_prop_set_drive_err(flash, "drive", blk_by_legacy_dinfo(dinfo),
+                                &error_fatal);
+    }
+    qdev_realize_and_unref(flash, bus, &error_fatal);
+    flash_cs =3D qdev_get_gpio_in_named(flash, SSI_GPIO_CS, 0);
+    qdev_connect_gpio_out_named(qspi, "cs", 0, flash_cs);
+    qemu_set_irq(flash_cs, 1);
+}
+
 static void bl475e_init(MachineState *machine)
 {
     Bl475eMachineState *s =3D B_L475E_IOT01A(machine);
@@ -80,6 +100,7 @@ static void bl475e_init(MachineState *machine)
     object_initialize_child(OBJECT(machine), "soc", &s->soc,
                             TYPE_STM32L4X5XG_SOC);
     sysbus_realize(SYS_BUS_DEVICE(&s->soc), &error_fatal);
+    bl475e_init_quadspi_flash(DEVICE(&s->soc.quadspi));
=20
     sc =3D STM32L4X5_SOC_GET_CLASS(&s->soc);
     armv7m_load_kernel(s->soc.armv7m.cpu, machine->kernel_filename, 0,
--=20
2.49.1


