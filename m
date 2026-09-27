Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B6F5606A335
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxMm-00016d-GZ; Tue, 08 Dec 2026 10:44:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <outgoing@sr.ht>)
 id 1xaxMA-0008Mt-0A; Tue, 08 Dec 2026 10:43:54 -0500
Received: from mail-a.sr.ht ([46.23.81.152])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <outgoing@sr.ht>)
 id 1xaxM6-0004Dd-PJ; Tue, 08 Dec 2026 10:43:53 -0500
DKIM-Signature: a=rsa-sha256; bh=wqect5o1xNm5yjnKY+3L8ZWfod4Rv9Aq1ykWVRUw+c8=; 
 c=simple/simple; d=git.sr.ht;
 h=From:Date:Subject:Reply-to:In-Reply-To:To:Cc; q=dns/txt; s=20240113;
 t=1796744608; v=1;
 b=ExUMU31SfYoWYCdm0nKu+bhp3W5Jv3pxukv6ZbIUkJnST0uO8W6bKVxJpKuO3zJ1VcBc/svE
 wpD7ZAMAqi5+mqU/QIq7Oxi4mKZP/mBa0Bm5imNnEqKgACP3CTHKIFGWlDutQ+/aKHjUdZDRwFV
 QmOAYajcc1RxwiRFKioLmaIIpZzwIeHBQ7GiL8nDCy7ikhouNxx+2CZROPopZXspSLGyyXJ99ij
 zWD4ziLMiDZQPe2vWE3LojBGW9u7sD+XTlF+5TBkuJOgBT3ss+sxvUN9PDdIt9iQDtEHbiGGijh
 c91So1vrkcvO9vtbWeuDR+EP+OZ67ZyBk6n/si2B//c1A==
Received: from git.sr.ht (unknown [46.23.81.155])
 by mail-a.sr.ht (Postfix) with ESMTPSA id 821E72341C;
 Tue, 08 Dec 2026 15:43:28 +0000 (UTC)
From: ~mohammadodeh <mohammadodeh@git.sr.ht>
Date: Sun, 27 Sep 2026 10:32:38 +0300
Subject: [PATCH qemu v3 5/7] hw/arm: Add GPIOI to the STM32L496 SoC
Message-ID: <179674460733.22433.6969676084491424800-5@git.sr.ht>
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mohammad Odeh <mohammad.odeh@exalt.ps>

Select the GPIO port count per SoC. Create the GPIOI clock and
route port I through SYSCFG only on the L496.

Signed-off-by: Mohammad Odeh <mohammad.odeh@exalt.ps>
---
 hw/arm/stm32l4x5_soc.c                    | 33 +++++++++++--------
 hw/misc/stm32l4x5_rcc.c                   | 40 +++++++++++++++--------
 hw/misc/stm32l4x5_syscfg.c                | 19 +++++++++--
 include/hw/arm/stm32l4x5_soc.h            |  3 +-
 include/hw/gpio/stm32l4x5_gpio.h          |  3 +-
 include/hw/misc/stm32l4x5_rcc.h           |  4 +++
 include/hw/misc/stm32l4x5_rcc_internals.h |  9 ++++-
 include/hw/misc/stm32l4x5_syscfg.h        |  1 +
 8 files changed, 80 insertions(+), 32 deletions(-)

diff --git a/hw/arm/stm32l4x5_soc.c b/hw/arm/stm32l4x5_soc.c
index 249001121d..4a01b47aee 100644
--- a/hw/arm/stm32l4x5_soc.c
+++ b/hw/arm/stm32l4x5_soc.c
@@ -111,7 +111,7 @@ static const struct {
     uint32_t moder_reset;
     uint32_t ospeedr_reset;
     uint32_t pupdr_reset;
-} stm32l4x5_gpio_cfg[NUM_GPIOS] =3D {
+} stm32l4x5_gpio_cfg[STM32L4X6_NUM_GPIO_PORTS] =3D {
     { 0x48000000, 0xABFFFFFF, 0x0C000000, 0x64000000 },
     { 0x48000400, 0xFFFFFEBF, 0x00000000, 0x00000100 },
     { 0x48000800, 0xFFFFFFFF, 0x00000000, 0x00000000 },
@@ -120,6 +120,7 @@ static const struct {
     { 0x48001400, 0xFFFFFFFF, 0x00000000, 0x00000000 },
     { 0x48001800, 0xFFFFFFFF, 0x00000000, 0x00000000 },
     { 0x48001C00, 0x0000000F, 0x00000000, 0x00000000 },
+    { 0x48002000, 0x00FFFFFF, 0x00000000, 0x00000000 },
 };
=20
 static const hwaddr usart_addr[] =3D {
@@ -137,6 +138,7 @@ static const hwaddr uart_addr[] =3D {
 static void stm32l4x5_soc_initfn(Object *obj)
 {
     Stm32l4x5SocState *s =3D STM32L4X5_SOC(obj);
+    const Stm32l4x5SocClass *sc =3D STM32L4X5_SOC_GET_CLASS(obj);
=20
     object_initialize_child(obj, "exti", &s->exti, TYPE_STM32L4X5_EXTI);
     for (unsigned i =3D 0; i < NUM_EXTI_OR_GATES; i++) {
@@ -148,7 +150,7 @@ static void stm32l4x5_soc_initfn(Object *obj)
     object_initialize_child(obj, "quadspi", &s->quadspi,
                             TYPE_STM32L4X5_QUADSPI);
=20
-    for (unsigned i =3D 0; i < NUM_GPIOS; i++) {
+    for (unsigned i =3D 0; i < sc->num_gpio_ports; i++) {
         g_autofree char *name =3D g_strdup_printf("gpio%c", 'a' + i);
         object_initialize_child(obj, name, &s->gpio[i], TYPE_STM32L4X5_GPIO);
     }
@@ -223,8 +225,18 @@ static void stm32l4x5_soc_realize(DeviceState *dev_soc, =
Error **errp)
         return;
     }
=20
+    /* Realize RCC before GPIOs so the optional GPIOI clock is available. */
+    qdev_prop_set_bit(DEVICE(&s->rcc), "has-gpioi",
+                      sc->num_gpio_ports =3D=3D STM32L4X6_NUM_GPIO_PORTS);
+    busdev =3D SYS_BUS_DEVICE(&s->rcc);
+    if (!sysbus_realize(busdev, errp)) {
+        return;
+    }
+    sysbus_mmio_map(busdev, 0, RCC_BASE_ADDRESS);
+    sysbus_connect_irq(busdev, 0, qdev_get_gpio_in(armv7m, RCC_IRQ));
+
     /* GPIOs */
-    for (unsigned i =3D 0; i < NUM_GPIOS; i++) {
+    for (unsigned i =3D 0; i < sc->num_gpio_ports; i++) {
         g_autofree char *name =3D g_strdup_printf("%c", 'A' + i);
         dev =3D DEVICE(&s->gpio[i]);
         qdev_prop_set_string(dev, "name", name);
@@ -247,6 +259,8 @@ static void stm32l4x5_soc_realize(DeviceState *dev_soc, E=
rror **errp)
=20
     /* System configuration controller */
     busdev =3D SYS_BUS_DEVICE(&s->syscfg);
+    qdev_prop_set_uint32(DEVICE(&s->syscfg), "num-gpio-ports",
+                         sc->num_gpio_ports);
     qdev_connect_clock_in(DEVICE(&s->syscfg), "clk",
         qdev_get_clock_out(DEVICE(&(s->rcc)), "syscfg-out"));
     if (!sysbus_realize(busdev, errp)) {
@@ -254,7 +268,7 @@ static void stm32l4x5_soc_realize(DeviceState *dev_soc, E=
rror **errp)
     }
     sysbus_mmio_map(busdev, 0, SYSCFG_ADDR);
=20
-    for (unsigned i =3D 0; i < NUM_GPIOS; i++) {
+    for (unsigned i =3D 0; i < sc->num_gpio_ports; i++) {
         for (unsigned j =3D 0; j < GPIO_NUM_PINS; j++) {
             pin_index =3D GPIO_NUM_PINS * i + j;
             qdev_connect_gpio_out(DEVICE(&s->gpio[i]), j,
@@ -316,14 +330,6 @@ static void stm32l4x5_soc_realize(DeviceState *dev_soc, =
Error **errp)
                               qdev_get_gpio_in(DEVICE(&s->exti), i));
     }
=20
-    /* RCC device */
-    busdev =3D SYS_BUS_DEVICE(&s->rcc);
-    if (!sysbus_realize(busdev, errp)) {
-        return;
-    }
-    sysbus_mmio_map(busdev, 0, RCC_BASE_ADDRESS);
-    sysbus_connect_irq(busdev, 0, qdev_get_gpio_in(armv7m, RCC_IRQ));
-
     /* QuadSPI controller */
     dev =3D DEVICE(&s->quadspi);
     qdev_connect_clock_in(dev, "clk",
@@ -447,7 +453,6 @@ static void stm32l4x5_soc_realize(DeviceState *dev_soc, E=
rror **errp)
     /* RESERVED:    0x40024400, 0x7FDBC00 */
=20
     /* AHB2 BUS */
-    /* RESERVED:    0x48002000, 0x7FDBC00 */
     create_unimplemented_device("OTG_FS",    0x50000000, 0x40000);
     create_unimplemented_device("ADC",       0x50040000, 0x400);
     /* RESERVED:    0x50040400, 0x20400 */
@@ -471,6 +476,7 @@ static void stm32l4x5_soc_class_init(ObjectClass *klass, =
const void *data)
=20
     ssc->sram1_size =3D 96 * KiB;
     ssc->sram2_size =3D 32 * KiB;
+    ssc->num_gpio_ports =3D STM32L4X5_NUM_GPIO_PORTS;
 }
=20
 static void stm32l4x5xc_soc_class_init(ObjectClass *oc, const void *data)
@@ -502,6 +508,7 @@ static void stm32l496xg_soc_class_init(ObjectClass *oc, c=
onst void *data)
     ssc->sram1_size =3D 256 * KiB;
     ssc->sram2_size =3D 64 * KiB;
     ssc->sram2_alias_addr =3D 0x20040000;
+    ssc->num_gpio_ports =3D STM32L4X6_NUM_GPIO_PORTS;
 }
=20
 static const TypeInfo stm32l4x5_soc_types[] =3D {
diff --git a/hw/misc/stm32l4x5_rcc.c b/hw/misc/stm32l4x5_rcc.c
index 8509587134..21f8a804c2 100644
--- a/hw/misc/stm32l4x5_rcc.c
+++ b/hw/misc/stm32l4x5_rcc.c
@@ -643,7 +643,6 @@ static void rcc_update_ahb2enr(Stm32l4x5RccState *s)
     /* DCMIEN: reserved for STM32L475xx */
     AHB2ENR_SET_ENABLE(ADC);
     AHB2ENR_SET_ENABLE(OTGFS);
-    /* GPIOIEN: reserved for STM32L475xx */
     AHB2ENR_SET_ENABLE(GPIOA);
     AHB2ENR_SET_ENABLE(GPIOB);
     AHB2ENR_SET_ENABLE(GPIOC);
@@ -652,6 +651,9 @@ static void rcc_update_ahb2enr(Stm32l4x5RccState *s)
     AHB2ENR_SET_ENABLE(GPIOF);
     AHB2ENR_SET_ENABLE(GPIOG);
     AHB2ENR_SET_ENABLE(GPIOH);
+    if (s->has_gpioi) {
+        AHB2ENR_SET_ENABLE(GPIOI);
+    }
=20
     #undef AHB2ENR_SET_ENABLE
 }
@@ -1254,6 +1256,21 @@ static const ClockPortInitArray stm32l4x5_rcc_clocks =
=3D {
 };
=20
=20
+static void rcc_init_clock_mux(Stm32l4x5RccState *s, RccClockMux id)
+{
+    const char *name =3D CLOCK_MUX_INIT_INFO[id].name;
+    RccClockMuxState *mux =3D &s->clock_muxes[id];
+
+    object_initialize_child(OBJECT(s), name, mux, TYPE_RCC_CLOCK_MUX);
+    set_clock_mux_init_info(mux, id);
+
+    if (!CLOCK_MUX_INIT_INFO[id].hidden) {
+        /* Expose the mux output as an RCC output. */
+        g_autofree char *alias =3D g_strdup_printf("%s-out", name);
+        qdev_alias_clock(DEVICE(mux), "out", DEVICE(s), alias);
+    }
+}
+
 static void stm32l4x5_rcc_init(Object *obj)
 {
     Stm32l4x5RccState *s =3D STM32L4X5_RCC(obj);
@@ -1274,18 +1291,8 @@ static void stm32l4x5_rcc_init(Object *obj)
     }
=20
     for (i =3D 0; i < RCC_NUM_CLOCK_MUX; i++) {
-        char *alias;
-
-        object_initialize_child(obj, CLOCK_MUX_INIT_INFO[i].name,
-                                &s->clock_muxes[i],
-                                TYPE_RCC_CLOCK_MUX);
-        set_clock_mux_init_info(&s->clock_muxes[i], i);
-
-        if (!CLOCK_MUX_INIT_INFO[i].hidden) {
-            /* Expose muxes output as RCC outputs */
-            alias =3D g_strdup_printf("%s-out", CLOCK_MUX_INIT_INFO[i].name);
-            qdev_alias_clock(DEVICE(&s->clock_muxes[i]), "out", DEVICE(obj),=
 alias);
-            g_free(alias);
+        if (i !=3D RCC_CLOCK_MUX_GPIOI) {
+            rcc_init_clock_mux(s, i);
         }
     }
=20
@@ -1413,6 +1420,12 @@ static void stm32l4x5_rcc_realize(DeviceState *dev, Er=
ror **errp)
     for (i =3D 0; i < RCC_NUM_CLOCK_MUX; i++) {
         RccClockMuxState *clock_mux =3D &s->clock_muxes[i];
=20
+        if (i =3D=3D RCC_CLOCK_MUX_GPIOI) {
+            if (!s->has_gpioi) {
+                continue;
+            }
+            rcc_init_clock_mux(s, i);
+        }
         connect_mux_sources(s, clock_mux, CLOCK_MUX_INIT_INFO[i].src_mapping=
);
=20
         if (!qdev_realize(DEVICE(clock_mux), NULL, errp)) {
@@ -1431,6 +1444,7 @@ static void stm32l4x5_rcc_realize(DeviceState *dev, Err=
or **errp)
 }
=20
 static const Property stm32l4x5_rcc_properties[] =3D {
+    DEFINE_PROP_BOOL("has-gpioi", Stm32l4x5RccState, has_gpioi, false),
     DEFINE_PROP_UINT64("hse_frequency", Stm32l4x5RccState,
         hse_frequency, HSE_DEFAULT_FRQ),
     DEFINE_PROP_UINT64("sai1_extclk_frequency", Stm32l4x5RccState,
diff --git a/hw/misc/stm32l4x5_syscfg.c b/hw/misc/stm32l4x5_syscfg.c
index 52495610d1..0f0eeb3e00 100644
--- a/hw/misc/stm32l4x5_syscfg.c
+++ b/hw/misc/stm32l4x5_syscfg.c
@@ -28,6 +28,7 @@
 #include "migration/vmstate.h"
 #include "hw/core/clock.h"
 #include "hw/core/qdev-clock.h"
+#include "hw/core/qdev-properties.h"
 #include "qapi/error.h"
 #include "hw/misc/stm32l4x5_syscfg.h"
 #include "hw/gpio/stm32l4x5_gpio.h"
@@ -94,7 +95,7 @@ static void stm32l4x5_syscfg_set_irq(void *opaque, int irq,=
 int level)
     const int exticr_reg =3D line / NUM_LINES_PER_EXTICR_REG;
     const int startbit =3D (line % NUM_LINES_PER_EXTICR_REG) * 4;
=20
-    g_assert(gpio < NUM_GPIOS);
+    g_assert(gpio < s->num_gpio_ports);
     trace_stm32l4x5_syscfg_set_irq(gpio, line, level);
=20
     if (extract32(s->exticr[exticr_reg], startbit, 4) =3D=3D gpio) {
@@ -225,8 +226,6 @@ static void stm32l4x5_syscfg_init(Object *obj)
                           TYPE_STM32L4X5_SYSCFG, 0x400);
     sysbus_init_mmio(SYS_BUS_DEVICE(obj), &s->mmio);
=20
-    qdev_init_gpio_in(DEVICE(obj), stm32l4x5_syscfg_set_irq,
-                      GPIO_NUM_PINS * NUM_GPIOS);
     qdev_init_gpio_out(DEVICE(obj), s->gpio_out, GPIO_NUM_PINS);
     s->clk =3D qdev_init_clock_in(DEVICE(s), "clk", NULL, s, 0);
 }
@@ -238,8 +237,21 @@ static void stm32l4x5_syscfg_realize(DeviceState *dev, E=
rror **errp)
         error_setg(errp, "SYSCFG: clk input must be connected");
         return;
     }
+    if (s->num_gpio_ports < STM32L4X5_NUM_GPIO_PORTS ||
+        s->num_gpio_ports > STM32L4X6_NUM_GPIO_PORTS) {
+        error_setg(errp, "SYSCFG: invalid GPIO port count %" PRIu32,
+                   s->num_gpio_ports);
+        return;
+    }
+    qdev_init_gpio_in(dev, stm32l4x5_syscfg_set_irq,
+                      GPIO_NUM_PINS * s->num_gpio_ports);
 }
=20
+static const Property stm32l4x5_syscfg_properties[] =3D {
+    DEFINE_PROP_UINT32("num-gpio-ports", Stm32l4x5SyscfgState, num_gpio_port=
s,
+                       STM32L4X5_NUM_GPIO_PORTS),
+};
+
 static const VMStateDescription vmstate_stm32l4x5_syscfg =3D {
     .name =3D TYPE_STM32L4X5_SYSCFG,
     .version_id =3D 2,
@@ -266,6 +278,7 @@ static void stm32l4x5_syscfg_class_init(ObjectClass *klas=
s, const void *data)
=20
     dc->vmsd =3D &vmstate_stm32l4x5_syscfg;
     dc->realize =3D stm32l4x5_syscfg_realize;
+    device_class_set_props(dc, stm32l4x5_syscfg_properties);
     rc->phases.hold =3D stm32l4x5_syscfg_hold_reset;
 }
=20
diff --git a/include/hw/arm/stm32l4x5_soc.h b/include/hw/arm/stm32l4x5_soc.h
index e3f7a18197..bb3f820414 100644
--- a/include/hw/arm/stm32l4x5_soc.h
+++ b/include/hw/arm/stm32l4x5_soc.h
@@ -56,7 +56,7 @@ struct Stm32l4x5SocState {
     OrIRQState exti_or_gates[NUM_EXTI_OR_GATES];
     Stm32l4x5SyscfgState syscfg;
     Stm32l4x5RccState rcc;
-    Stm32l4x5GpioState gpio[NUM_GPIOS];
+    Stm32l4x5GpioState gpio[STM32L4X6_NUM_GPIO_PORTS];
     Stm32l4x5UsartBaseState usart[STM_NUM_USARTS];
     Stm32l4x5QuadSpiState quadspi;
     Stm32l4x5UsartBaseState uart[STM_NUM_UARTS];
@@ -76,6 +76,7 @@ struct Stm32l4x5SocClass {
     size_t sram1_size;
     size_t sram2_size;
     hwaddr sram2_alias_addr;
+    uint32_t num_gpio_ports;
 };
=20
 #endif
diff --git a/include/hw/gpio/stm32l4x5_gpio.h b/include/hw/gpio/stm32l4x5_gpi=
o.h
index 6219754129..f140113cd2 100644
--- a/include/hw/gpio/stm32l4x5_gpio.h
+++ b/include/hw/gpio/stm32l4x5_gpio.h
@@ -25,7 +25,8 @@
 #define TYPE_STM32L4X5_GPIO "stm32l4x5-gpio"
 OBJECT_DECLARE_SIMPLE_TYPE(Stm32l4x5GpioState, STM32L4X5_GPIO)
=20
-#define NUM_GPIOS 8
+#define STM32L4X5_NUM_GPIO_PORTS 8
+#define STM32L4X6_NUM_GPIO_PORTS 9
 #define GPIO_NUM_PINS 16
=20
 struct Stm32l4x5GpioState {
diff --git a/include/hw/misc/stm32l4x5_rcc.h b/include/hw/misc/stm32l4x5_rcc.h
index 64ead11b3d..a274bc216c 100644
--- a/include/hw/misc/stm32l4x5_rcc.h
+++ b/include/hw/misc/stm32l4x5_rcc.h
@@ -130,6 +130,9 @@ typedef enum RccClockMux {
     /* - OTHER */
     RCC_CLOCK_MUX_CORTEX_FCLK,
=20
+    /* Optional AHB2 clock, appended to preserve existing mux IDs. */
+    RCC_CLOCK_MUX_GPIOI,
+
     RCC_NUM_CLOCK_MUX
 } RccClockMux;
=20
@@ -231,6 +234,7 @@ struct Stm32l4x5RccState {
     RccClockMuxState clock_muxes[RCC_NUM_CLOCK_MUX];
=20
     qemu_irq irq;
+    bool has_gpioi;
     uint64_t hse_frequency;
     uint64_t sai1_extclk_frequency;
     uint64_t sai2_extclk_frequency;
diff --git a/include/hw/misc/stm32l4x5_rcc_internals.h b/include/hw/misc/stm3=
2l4x5_rcc_internals.h
index 1e044604c8..b30f551b67 100644
--- a/include/hw/misc/stm32l4x5_rcc_internals.h
+++ b/include/hw/misc/stm32l4x5_rcc_internals.h
@@ -147,7 +147,7 @@ REG32(AHB2ENR, 0x4C)
     /* DCMIEN: reserved for STM32L475xx */
     FIELD(AHB2ENR, ADCEN, 13, 1)
     FIELD(AHB2ENR, OTGFSEN, 12, 1)
-    /* GPIOIEN: reserved for STM32L475xx */
+    FIELD(AHB2ENR, GPIOIEN, 8, 1)
     FIELD(AHB2ENR, GPIOHEN, 7, 1)
     FIELD(AHB2ENR, GPIOGEN, 6, 1)
     FIELD(AHB2ENR, GPIOFEN, 5, 1)
@@ -830,6 +830,13 @@ static const ClockMuxInitInfo CLOCK_MUX_INIT_INFO[] =3D {
         },
         FILL_DEFAULT_INIT_DISABLED,
     },
+    [RCC_CLOCK_MUX_GPIOI] =3D {
+        .name =3D "gpioi",
+        .src_mapping =3D {
+            RCC_CLOCK_MUX_SRC_HCLK,
+        },
+        FILL_DEFAULT_INIT_DISABLED,
+    },
     [RCC_CLOCK_MUX_QSPI] =3D {
         .name =3D "qspi",
         .src_mapping =3D {
diff --git a/include/hw/misc/stm32l4x5_syscfg.h b/include/hw/misc/stm32l4x5_s=
yscfg.h
index d83b4c0723..70fbb7a38e 100644
--- a/include/hw/misc/stm32l4x5_syscfg.h
+++ b/include/hw/misc/stm32l4x5_syscfg.h
@@ -38,6 +38,7 @@ struct Stm32l4x5SyscfgState {
=20
     MemoryRegion mmio;
=20
+    uint32_t num_gpio_ports;
     uint32_t memrmp;
     uint32_t cfgr1;
     uint32_t exticr[SYSCFG_NUM_EXTICR];
--=20
2.49.1


