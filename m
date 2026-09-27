Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C302606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:17:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQXF-0002lZ-6A; Tue, 01 Dec 2026 11:16:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <outgoing@sr.ht>)
 id 1xYQWd-0002Sw-JV; Tue, 01 Dec 2026 11:16:19 -0500
Received: from mail-a.sr.ht ([46.23.81.152])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <outgoing@sr.ht>)
 id 1xYQWY-0004oF-87; Tue, 01 Dec 2026 11:16:13 -0500
DKIM-Signature: a=rsa-sha256; bh=5jvcAWUPTJiKjeglSd7D/PoDX7nsDpvguYX00w8U9NE=; 
 c=simple/simple; d=git.sr.ht;
 h=From:Date:Subject:Reply-to:In-Reply-To:To:Cc; q=dns/txt; s=20240113;
 t=1796141761; v=1;
 b=gAsGgU2rjD1mFAdAbmyQ3ay1cRGa7SxFa675GIkGwWiG26NIC4q/tjWLI7ICWVlwwBELzMu8
 h4onNEN2h7zyNZidiIwC+OLJp7JG6YH0uSNklJDrZiL3HFmHOOuJ4CnyuvIUvnGxa4yN9ucR1F3
 CGwizedrElJj+oySffCS6JRBn5RHo/8rCIH57sM5A0BJ5lBH340ct+BOwjJ1vvkTaFsh9TbxlgK
 CAjwOviFYSQyehGsflcsWfYJ1VsTqJ6U4rmogQAEKNcN9jN/xMyuhLF8p/weATmTpgvS+2b8+bZ
 h0Qczn6XhRQt4BtPdZc7xyyc2lCattH1EMrrA55ny2W+A==
Received: from git.sr.ht (unknown [46.23.81.155])
 by mail-a.sr.ht (Postfix) with ESMTPSA id AB07123128;
 Tue, 01 Dec 2026 16:16:01 +0000 (UTC)
From: ~mohammadodeh <mohammadodeh@git.sr.ht>
Date: Sun, 27 Sep 2026 10:32:38 +0300
Subject: [PATCH qemu v2 6/7] hw/arm: Configure STM32L4 EXTI lines per SoC
Message-ID: <179614176044.3824.11954491795752883939-6@git.sr.ht>
X-Mailer: git.sr.ht
In-Reply-To: <179614176044.3824.11954491795752883939-0@git.sr.ht>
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DATE_IN_PAST_96_XX,
	DKIM_INVALID,DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mohammad Odeh <mohammad.odeh@exalt.ps>

Keep 40 EXTI lines on L4x5 and expose line 40 on the L496.
Route the new I2C4 wakeup input to NVIC IRQ 83.

Signed-off-by: Mohammad Odeh <mohammad.odeh@exalt.ps>
---
 hw/arm/stm32l4x5_soc.c           | 11 ++++--
 hw/misc/stm32l4x5_exti.c         | 68 ++++++++++++++++++++------------
 include/hw/arm/stm32l4x5_soc.h   |  1 +
 include/hw/misc/stm32l4x5_exti.h |  6 ++-
 4 files changed, 55 insertions(+), 31 deletions(-)

diff --git a/hw/arm/stm32l4x5_soc.c b/hw/arm/stm32l4x5_soc.c
index 4a01b47aee..2052521a25 100644
--- a/hw/arm/stm32l4x5_soc.c
+++ b/hw/arm/stm32l4x5_soc.c
@@ -40,14 +40,13 @@
 #define EXTI_ADDR 0x40010400
 #define SYSCFG_ADDR 0x40010000
=20
-#define NUM_EXTI_IRQ 40
 /* Match exti line connections with their CPU IRQ number */
 /* See Vector Table (Reference Manual p.396) */
 /*
  * Some IRQs are connected to the same CPU IRQ (denoted by -1)
  * and require an intermediary OR gate to function correctly.
  */
-static const int exti_irq[NUM_EXTI_IRQ] =3D {
+static const int exti_irq[STM32L4X6_EXTI_NUM_LINES] =3D {
     6,                      /* GPIO[0]                 */
     7,                      /* GPIO[1]                 */
     8,                      /* GPIO[2]                 */
@@ -74,7 +73,8 @@ static const int exti_irq[NUM_EXTI_IRQ] =3D {
     66,                     /* LPTIM2, Direct          */
     76,                     /* SWPMI1 wakeup, Direct   */
     -1, -1, -1, -1,         /* PVM[1..4] OR gate 1     */
-    78                      /* LCD wakeup, Direct      */
+    78,                     /* LCD wakeup, Direct      */
+    83,                     /* I2C4 wakeup, Direct     */
 };
 #define RCC_BASE_ADDRESS 0x40021000
 #define RCC_IRQ 5
@@ -281,6 +281,7 @@ static void stm32l4x5_soc_realize(DeviceState *dev_soc, E=
rror **errp)
=20
     /* EXTI device */
     busdev =3D SYS_BUS_DEVICE(&s->exti);
+    qdev_prop_set_uint32(DEVICE(&s->exti), "num-lines", sc->num_exti_lines);
     if (!sysbus_realize(busdev, errp)) {
         return;
     }
@@ -317,7 +318,7 @@ static void stm32l4x5_soc_realize(DeviceState *dev_soc, E=
rror **errp)
     }
=20
     /* IRQs that don't require fan-in */
-    for (unsigned i =3D 0; i < NUM_EXTI_IRQ; i++) {
+    for (unsigned i =3D 0; i < sc->num_exti_lines; i++) {
         if (exti_irq[i] !=3D -1) {
             sysbus_connect_irq(busdev, i,
                                qdev_get_gpio_in(armv7m, exti_irq[i]));
@@ -477,6 +478,7 @@ static void stm32l4x5_soc_class_init(ObjectClass *klass, =
const void *data)
     ssc->sram1_size =3D 96 * KiB;
     ssc->sram2_size =3D 32 * KiB;
     ssc->num_gpio_ports =3D STM32L4X5_NUM_GPIO_PORTS;
+    ssc->num_exti_lines =3D STM32L4X5_EXTI_NUM_LINES;
 }
=20
 static void stm32l4x5xc_soc_class_init(ObjectClass *oc, const void *data)
@@ -509,6 +511,7 @@ static void stm32l496xg_soc_class_init(ObjectClass *oc, c=
onst void *data)
     ssc->sram2_size =3D 64 * KiB;
     ssc->sram2_alias_addr =3D 0x20040000;
     ssc->num_gpio_ports =3D STM32L4X6_NUM_GPIO_PORTS;
+    ssc->num_exti_lines =3D STM32L4X6_EXTI_NUM_LINES;
 }
=20
 static const TypeInfo stm32l4x5_soc_types[] =3D {
diff --git a/hw/misc/stm32l4x5_exti.c b/hw/misc/stm32l4x5_exti.c
index 8de4568de7..5d1b8d8422 100644
--- a/hw/misc/stm32l4x5_exti.c
+++ b/hw/misc/stm32l4x5_exti.c
@@ -24,8 +24,10 @@
=20
 #include "qemu/osdep.h"
 #include "qemu/log.h"
+#include "qapi/error.h"
 #include "trace.h"
 #include "hw/core/irq.h"
+#include "hw/core/qdev-properties.h"
 #include "migration/vmstate.h"
 #include "hw/misc/stm32l4x5_exti.h"
=20
@@ -43,17 +45,11 @@
 #define EXTI_PR2    0x34
=20
 #define EXTI_MAX_IRQ_PER_BANK 32
-#define EXTI_IRQS_BANK0  32
-#define EXTI_IRQS_BANK1  8
-
-static const unsigned irqs_per_bank[EXTI_NUM_REGISTER] =3D {
-    EXTI_IRQS_BANK0,
-    EXTI_IRQS_BANK1,
-};
=20
 static const uint32_t exti_romask[EXTI_NUM_REGISTER] =3D {
     0xff820000, /* 0b11111111_10000010_00000000_00000000 */
-    0x00000087, /* 0b00000000_00000000_00000000_10000111 */
+    /* Bit 8 is EXTI40, the I2C4 wakeup line on L496. */
+    0x00000187, /* 0b00000000_00000000_00000001_10000111 */
 };
=20
 static unsigned regbank_index_by_irq(unsigned irq)
@@ -66,14 +62,19 @@ static unsigned regbank_index_by_addr(hwaddr addr)
     return addr >=3D EXTI_IMR2 ? 1 : 0;
 }
=20
-static unsigned valid_mask(unsigned bank)
+static unsigned lines_in_bank(const Stm32l4x5ExtiState *s, unsigned bank)
+{
+    return bank ? s->num_lines - EXTI_MAX_IRQ_PER_BANK : EXTI_MAX_IRQ_PER_BA=
NK;
+}
+
+static unsigned valid_mask(const Stm32l4x5ExtiState *s, unsigned bank)
 {
-    return MAKE_64BIT_MASK(0, irqs_per_bank[bank]);
+    return MAKE_64BIT_MASK(0, lines_in_bank(s, bank));
 }
=20
-static unsigned configurable_mask(unsigned bank)
+static unsigned configurable_mask(const Stm32l4x5ExtiState *s, unsigned bank)
 {
-    return valid_mask(bank) & ~exti_romask[bank];
+    return valid_mask(s, bank) & ~exti_romask[bank];
 }
=20
 static void stm32l4x5_exti_reset_hold(Object *obj, ResetType type)
@@ -81,7 +82,7 @@ static void stm32l4x5_exti_reset_hold(Object *obj, ResetTyp=
e type)
     Stm32l4x5ExtiState *s =3D STM32L4X5_EXTI(obj);
=20
     for (unsigned bank =3D 0; bank < EXTI_NUM_REGISTER; bank++) {
-        s->imr[bank] =3D exti_romask[bank];
+        s->imr[bank] =3D exti_romask[bank] & valid_mask(s, bank);
         s->emr[bank] =3D 0x00000000;
         s->rtsr[bank] =3D 0x00000000;
         s->ftsr[bank] =3D 0x00000000;
@@ -184,28 +185,28 @@ static void stm32l4x5_exti_write(void *opaque, hwaddr a=
ddr,
     switch (addr) {
     case EXTI_IMR1:
     case EXTI_IMR2:
-        s->imr[bank] =3D val64 & valid_mask(bank);
+        s->imr[bank] =3D val64 & valid_mask(s, bank);
         return;
     case EXTI_EMR1:
     case EXTI_EMR2:
-        s->emr[bank] =3D val64 & valid_mask(bank);
+        s->emr[bank] =3D val64 & valid_mask(s, bank);
         return;
     case EXTI_RTSR1:
     case EXTI_RTSR2:
-        s->rtsr[bank] =3D val64 & configurable_mask(bank);
+        s->rtsr[bank] =3D val64 & configurable_mask(s, bank);
         return;
     case EXTI_FTSR1:
     case EXTI_FTSR2:
-        s->ftsr[bank] =3D val64 & configurable_mask(bank);
+        s->ftsr[bank] =3D val64 & configurable_mask(s, bank);
         return;
     case EXTI_SWIER1:
     case EXTI_SWIER2: {
-        const uint32_t set =3D val64 & configurable_mask(bank);
+        const uint32_t set =3D val64 & configurable_mask(s, bank);
         const uint32_t pend =3D set & ~s->swier[bank] & s->imr[bank] &
                               ~s->pr[bank];
         s->swier[bank] =3D set;
         s->pr[bank] |=3D pend;
-        for (unsigned i =3D 0; i < irqs_per_bank[bank]; i++) {
+        for (unsigned i =3D 0; i < lines_in_bank(s, bank); i++) {
             if (extract32(pend, i, 1)) {
                 qemu_irq_pulse(s->irq[i + 32 * bank]);
             }
@@ -214,7 +215,8 @@ static void stm32l4x5_exti_write(void *opaque, hwaddr add=
r,
     }
     case EXTI_PR1:
     case EXTI_PR2: {
-        const uint32_t cleared =3D s->pr[bank] & val64 & configurable_mask(b=
ank);
+        const uint32_t cleared =3D s->pr[bank] & val64 &
+                                 configurable_mask(s, bank);
         /* This bit is cleared by writing a 1 to it */
         s->pr[bank] &=3D ~cleared;
         /* Software triggered interrupts are cleared as well */
@@ -244,17 +246,31 @@ static void stm32l4x5_exti_init(Object *obj)
 {
     Stm32l4x5ExtiState *s =3D STM32L4X5_EXTI(obj);
=20
-    for (size_t i =3D 0; i < EXTI_NUM_LINES; i++) {
-        sysbus_init_irq(SYS_BUS_DEVICE(obj), &s->irq[i]);
-    }
-
     memory_region_init_io(&s->mmio, obj, &stm32l4x5_exti_ops, s,
                           TYPE_STM32L4X5_EXTI, 0x400);
     sysbus_init_mmio(SYS_BUS_DEVICE(obj), &s->mmio);
+}
=20
-    qdev_init_gpio_in(DEVICE(obj), stm32l4x5_exti_set_irq, EXTI_NUM_LINES);
+static void stm32l4x5_exti_realize(DeviceState *dev, Error **errp)
+{
+    Stm32l4x5ExtiState *s =3D STM32L4X5_EXTI(dev);
+
+    if (s->num_lines < STM32L4X5_EXTI_NUM_LINES ||
+        s->num_lines > STM32L4X6_EXTI_NUM_LINES) {
+        error_setg(errp, "EXTI: invalid line count %" PRIu32, s->num_lines);
+        return;
+    }
+    for (size_t i =3D 0; i < s->num_lines; i++) {
+        sysbus_init_irq(SYS_BUS_DEVICE(dev), &s->irq[i]);
+    }
+    qdev_init_gpio_in(dev, stm32l4x5_exti_set_irq, s->num_lines);
 }
=20
+static const Property stm32l4x5_exti_properties[] =3D {
+    DEFINE_PROP_UINT32("num-lines", Stm32l4x5ExtiState, num_lines,
+                       STM32L4X5_EXTI_NUM_LINES),
+};
+
 static const VMStateDescription vmstate_stm32l4x5_exti =3D {
     .name =3D TYPE_STM32L4X5_EXTI,
     .version_id =3D 2,
@@ -277,6 +293,8 @@ static void stm32l4x5_exti_class_init(ObjectClass *klass,=
 const void *data)
     ResettableClass *rc =3D RESETTABLE_CLASS(klass);
=20
     dc->vmsd =3D &vmstate_stm32l4x5_exti;
+    dc->realize =3D stm32l4x5_exti_realize;
+    device_class_set_props(dc, stm32l4x5_exti_properties);
     rc->phases.hold =3D stm32l4x5_exti_reset_hold;
 }
=20
diff --git a/include/hw/arm/stm32l4x5_soc.h b/include/hw/arm/stm32l4x5_soc.h
index bb3f820414..0dcd90125e 100644
--- a/include/hw/arm/stm32l4x5_soc.h
+++ b/include/hw/arm/stm32l4x5_soc.h
@@ -77,6 +77,7 @@ struct Stm32l4x5SocClass {
     size_t sram2_size;
     hwaddr sram2_alias_addr;
     uint32_t num_gpio_ports;
+    uint32_t num_exti_lines;
 };
=20
 #endif
diff --git a/include/hw/misc/stm32l4x5_exti.h b/include/hw/misc/stm32l4x5_ext=
i.h
index 543662c7b9..49b6304b67 100644
--- a/include/hw/misc/stm32l4x5_exti.h
+++ b/include/hw/misc/stm32l4x5_exti.h
@@ -30,7 +30,8 @@
 #define TYPE_STM32L4X5_EXTI "stm32l4x5-exti"
 OBJECT_DECLARE_SIMPLE_TYPE(Stm32l4x5ExtiState, STM32L4X5_EXTI)
=20
-#define EXTI_NUM_LINES 40
+#define STM32L4X5_EXTI_NUM_LINES 40
+#define STM32L4X6_EXTI_NUM_LINES 41
 #define EXTI_NUM_REGISTER 2
=20
 struct Stm32l4x5ExtiState {
@@ -38,6 +39,7 @@ struct Stm32l4x5ExtiState {
=20
     MemoryRegion mmio;
=20
+    uint32_t num_lines;
     uint32_t imr[EXTI_NUM_REGISTER];
     uint32_t emr[EXTI_NUM_REGISTER];
     uint32_t rtsr[EXTI_NUM_REGISTER];
@@ -47,7 +49,7 @@ struct Stm32l4x5ExtiState {
=20
     /* used for edge detection */
     uint32_t irq_levels[EXTI_NUM_REGISTER];
-    qemu_irq irq[EXTI_NUM_LINES];
+    qemu_irq irq[STM32L4X6_EXTI_NUM_LINES];
 };
=20
 #endif
--=20
2.49.1


