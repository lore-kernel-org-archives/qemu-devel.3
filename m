Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A08A606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 20:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=DnyTM5oA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeIIz-0006d3-JF; Thu, 17 Dec 2026 15:42:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alexander.hansen@9elements.com>)
 id 1xeEED-000566-6F
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:21:38 -0500
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alexander.hansen@9elements.com>)
 id 1xeEE4-0006z1-Ua
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:21:08 -0500
Received: by mail-lf1-x136.google.com with SMTP id
 2adb3069b0e04-5c39c3bb0d3so570058e87.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 08:20:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=9elements.com; s=google; t=1797524452; x=1798129252; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=VQ+mCy5BuCETdx3q0oDWpKKDpwoYeT99yU04B/xer28=;
 b=DnyTM5oAnaI9S6emjQJ2G0V3zLJVEqEo9D4d5JPPzsIbD2I3sYzT0kJAaTkelNSb8m
 n8vOyeqLt3eUZR7QFTHSYQDwClPe9Rsxeby+hz8+LKqXU1aAaXvdJBQjeeOhi7n9WsMI
 Ku5MswUKZZC71aeaWrH1Ossvr5ofd8yhEtOJc5PRgKStP6tXJzRy3+ubZ2gMgNhpgQyF
 PQnGM5EX78ER0/TFOGa1H4xt7ChZWtZhWgriPCGxIoqQJx2gO0zoP81qt0yREK9p+MQG
 Swk7axFH6B15HnH2IR2dNJn4RC0U4y5lvd4MxFDICD+8djB407sAobOwJfBUUfcUC1oM
 akyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797524452; x=1798129252;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VQ+mCy5BuCETdx3q0oDWpKKDpwoYeT99yU04B/xer28=;
 b=o6b1RavmvAVv/3wRr6W6zQevwza39YuhKAdgKUOt1xbksaLJvOh2uWuZxTv2q1lA7o
 P82Q3PkttalUtrllyjn2rXbCPv7DZqvBMucNrW/zcfApwLTg/tQtSFwYijkONLjrPJTy
 vcHFiMloiRi4hY1IjSLLUBLezO7EklI8Vdv7RPk0bD/9OmVwKXWi3W3Bm0RP7ihnUK4g
 1RwbXI+/1gDefRq2kK0rSwAsM5acJJp0smbdczMTWVgrWBwd7YI7dmoLkLlySzKZyVgt
 ya5BjvOkfb1HHbMeckzjzaey6j7pxi0pc9NjXm+ZUxiyI/sv4WcbkHNQIWyddzoTBBDd
 j+TA==
X-Gm-Message-State: AB4q+uGUO3tBl5t7Bp5wJaum9lkaCn96mKyUPiaYPDlPNeJIh/E3Rqjg
 5Rn4C+Slrd0zWMJ4U5MROEzREKjYug5sCYP997byJD2jEjqCG71VP5RaHSlErBnJwVNNy+uh8ny
 4R4Nx
X-Gm-Gg: AZFdTZfodoAFTlYQQZCu2UaI2QGB2AKWB+lcFyAUYk6J/3NHOxNMPVBHXZn8c8Zo7hH
 xmTETuEOEBCpZgZFU0CqxKP3Pqut8KCPyGpQcok19xD00ygB1SJzrEpO/bc84+i9cZxLdzYpOGQ
 mxybGQIHaaEkxVN8BI+lsDajgQ5Yh3W52VfDE5KW2N2CcCYH56ky7a2ofH8/39Qe7WTXEec0pnB
 7b2YqZOSX9UeTj+g3FuRbMGeTLaCpuFbh2aFHD/2QU/ss1tZjzyEA8EpN/X2gG2FF47PV/Hpw+v
 +lBTkI/CUEY1IzfEXPIeJxLmiTGgrtMsNYjHZoBY2bfdAHelS/Np8aqD1bG6T135SCnaYn+/GwR
 Cp2SiQbHyECmYclfkNOxQU1hUysFoEe6z3FlRbkHL+/HHi1R9Q8mkTPOFo1QC2M1l3XTUzieVMC
 eTOcFHVaxJflJAhLjIrSX9H8yVJqHmo73lc0lG68vZT061fwGfoNWT7ItjNqndQ2izKp7ajWusz
 45pirxhZ5v0aryrRvcRlOCxCV5CZCzSkzfKtn3iqe0aRG9eO3wZk2nHChiN4o3T1R+KCHmo4f2E
 oCS+xQ0ys+6p7ANWDr84HKNRWAB464YnvMo1mHmHGNvqkTizsrv33yI7QDiyUDfjlvHs/Arm83k
 =
X-Received: by 2002:a05:600c:871a:b0:4bd:8c0a:3193 with SMTP id
 5b1f17b1804b1-4bd9e0a5ed6mr42801235e9.9.1797522366519; 
 Thu, 17 Dec 2026 07:46:06 -0800 (PST)
Received: from localhost.localdomain ([188.111.3.154])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bd030cesm218347625e9.0.2026.12.17.07.46.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 07:46:06 -0800 (PST)
From: <alexander.hansen@9elements.com>
To: qemu-devel@nongnu.org
Cc: eblot@meta.com, titusr@google.com, clg@kaod.org,
 Alexander Hansen <alexander.hansen@9elements.com>,
 Patrick Leis <venture@google.com>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 qemu-arm@nongnu.org
Subject: [PATCH v9 2/2] hw/i2c: support PCA9544
Date: Thu, 17 Dec 2026 16:45:34 +0100
Message-ID: <20261217154534.641025-3-alexander.hansen@9elements.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217154534.641025-1-alexander.hansen@9elements.com>
References: <20261217154534.641025-1-alexander.hansen@9elements.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::136;
 envelope-from=alexander.hansen@9elements.com; helo=mail-lf1-x136.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexander Hansen <alexander.hansen@9elements.com>

Who to explain it better than the manufacturer:

```
The PCA9544A is a 1-of-4 bidirectional translating multiplexer,
controlled via the I2C-bus. The SCL/SDA upstream pair fans out to four
SCx/SDx downstream pairs, or channels. Only one SCx/SDx channel is
selected at a time, determined by the contents of the programmable
control register.
```

The difference to the previously supported devices in this family is
that the PCA9544 is the first mux-type device while the others are
switch-type devices. At most one downstream channel can be connected at
the same time. [1]

Tested:
```
QTEST_QEMU_BINARY=build/qemu-system-arm \
    build/tests/qtest/qos-test -p /arm/imx25-pdk/imx.i2c/i2c-bus/pca9544/pca9544-tests/channel-select

QTEST_QEMU_BINARY=build/qemu-system-arm \
    build/tests/qtest/qos-test -p /arm/imx25-pdk/imx.i2c/i2c-bus/pca9544/pca9544-tests/last-byte-wins

QTEST_QEMU_BINARY=build/qemu-system-arm \
    build/tests/qtest/qos-test -p /arm/imx25-pdk/imx.i2c/i2c-bus/pca9544/pca9544-tests/interrupt-status

QTEST_QEMU_BINARY=build/qemu-system-arm \
    build/tests/qtest/qos-test -p /arm/imx25-pdk/imx.i2c/i2c-bus/pca9544/pca9544-tests/interrupt-output
```

References:
[1] https://www.nxp.com/docs/en/data-sheet/PCA9544A.pdf

Cc: Patrick Leis <venture@google.com> (maintainer:pca954x)
Cc: Emmanuel Blot <eblot@meta.com>
Cc: Titus Rwantare <titusr@google.com>
Cc: "Cédric Le Goater" <clg@kaod.org> (maintainer:ASPEED BMCs)
Cc: Fabiano Rosas <farosas@suse.de> (maintainer:qtest, gitlab:@farosas)
Cc: Laurent Vivier <lvivier@redhat.com> (maintainer:qtest, gitlab:@lvivier)
Cc: Paolo Bonzini <pbonzini@redhat.com> (reviewer:qtest, gitlab:@bonzini)
Cc: qemu-arm@nongnu.org (open list:ASPEED BMCs)
Cc: qemu-devel@nongnu.org (open list:All patches CC here)

AI-used-for: code, tests
Signed-off-by: Alexander Hansen <alexander.hansen@9elements.com>
---
 MAINTAINERS                      |   1 +
 hw/i2c/i2c_mux_pca954x.c         |  49 +++++++++++-
 include/hw/i2c/i2c_mux_pca954x.h |   1 +
 tests/qtest/meson.build          |   1 +
 tests/qtest/pca9544-test.c       | 131 +++++++++++++++++++++++++++++++
 5 files changed, 179 insertions(+), 4 deletions(-)
 create mode 100644 tests/qtest/pca9544-test.c

diff --git a/MAINTAINERS b/MAINTAINERS
index e35c8d865a..2e5806e0eb 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2887,6 +2887,7 @@ M: Patrick Leis <venture@google.com>
 S: Maintained
 F: hw/i2c/i2c_mux_pca954x.c
 F: include/hw/i2c/i2c_mux_pca954x.h
+F: tests/qtest/pca9544-test.c
 
 pcf8574
 S: Orphan
diff --git a/hw/i2c/i2c_mux_pca954x.c b/hw/i2c/i2c_mux_pca954x.c
index bc50b7be0e..4e404e1488 100644
--- a/hw/i2c/i2c_mux_pca954x.c
+++ b/hw/i2c/i2c_mux_pca954x.c
@@ -37,6 +37,10 @@
 #define PCA9548_CHANNEL_COUNT 8
 #define PCA9545_CHANNEL_COUNT 4
 #define PCA9546_CHANNEL_COUNT 4
+#define PCA9544_CHANNEL_COUNT 4
+
+#define PCA9544A_CONTROL_WRITABLE 0x07
+#define PCA9544A_CONTROL_ENABLE 0x4
 
 /*
  * struct Pca954xState - The pca954x state object.
@@ -65,6 +69,7 @@ typedef struct Pca954xState {
  * @nchans: The number of i2c channels this device has.
  * @has_irq: Whether the part implements interrupt logic.
  * @parent_event: Hook for our parent event handler.
+ * @is_mux: Whether it is a mux or switch device.
  */
 typedef struct Pca954xClass {
     SMBusDeviceClass parent;
@@ -72,6 +77,8 @@ typedef struct Pca954xClass {
     uint8_t nchans;
     bool has_irq;
 
+    bool is_mux;
+
     int (*parent_event)(I2CSlave *s, enum i2c_event event);
 } Pca954xClass;
 
@@ -116,17 +123,27 @@ static bool pca954x_match(I2CSlave *candidate, uint8_t address,
     return broadcast;
 }
 
-static void pca954x_enable_channel(Pca954xState *s, uint8_t enable_mask)
+static void pca954x_enable_channel(Pca954xState *s, uint8_t control)
 {
     Pca954xClass *mc = PCA954X_GET_CLASS(s);
     int i;
 
+    if (mc->is_mux) {
+        uint8_t selected = control & (mc->nchans - 1);
+        bool enabled = control & PCA9544A_CONTROL_ENABLE;
+
+        for (i = 0; i < mc->nchans; i++) {
+            s->enabled[i] = enabled && i == selected;
+        }
+        return;
+    }
+
     /*
-     * For each channel, check if their bit is set in enable_mask and if yes,
+     * For each channel, check if their bit is set in control and if yes,
      * enable it, otherwise disable, hide it.
      */
     for (i = 0; i < mc->nchans; i++) {
-        s->enabled[i] = enable_mask & (1 << i);
+        s->enabled[i] = control & (1 << i);
     }
 }
 
@@ -134,7 +151,17 @@ static void pca954x_write(Pca954xState *s, uint8_t data)
 {
     Pca954xClass *c = PCA954X_GET_CLASS(s);
 
-    s->control = c->has_irq ? data & ((1 << c->nchans) - 1) : data;
+    uint8_t data_writable = data;
+
+    if (c->is_mux) {
+        data_writable = data & PCA9544A_CONTROL_WRITABLE;
+    }
+
+    if (c->has_irq) {
+        data_writable &= ((1 << c->nchans) - 1);
+    }
+
+    s->control = data_writable;
 
     trace_pca954x_write_bytes(data);
 }
@@ -209,6 +236,7 @@ static void pca954x_enter_reset(Object *obj, ResetType type)
     Pca954xState *s = PCA954X(obj);
     /* Reset will disable all channels. */
     pca954x_write(s, 0);
+
     s->int_status = 0;
     qemu_set_irq(s->int_out, 1); /* INT released */
 
@@ -224,6 +252,14 @@ I2CBus *pca954x_i2c_get_bus(I2CSlave *mux, uint8_t channel)
     return pca954x->bus[channel];
 }
 
+static void pca9544_class_init(ObjectClass *klass, const void *data)
+{
+    Pca954xClass *s = PCA954X_CLASS(klass);
+    s->nchans = PCA9544_CHANNEL_COUNT;
+    s->has_irq = true;
+    s->is_mux = true;
+}
+
 static void pca9545_class_init(ObjectClass *klass, const void *data)
 {
     Pca954xClass *s = PCA954X_CLASS(klass);
@@ -340,6 +376,11 @@ static const TypeInfo pca954x_info[] = {
         .class_init    = pca954x_class_init,
         .abstract      = true,
     },
+    {
+        .name          = TYPE_PCA9544,
+        .parent        = TYPE_PCA954X,
+        .class_init    = pca9544_class_init,
+    },
     {
         .name          = TYPE_PCA9545,
         .parent        = TYPE_PCA954X,
diff --git a/include/hw/i2c/i2c_mux_pca954x.h b/include/hw/i2c/i2c_mux_pca954x.h
index 19a1050505..781823dc6f 100644
--- a/include/hw/i2c/i2c_mux_pca954x.h
+++ b/include/hw/i2c/i2c_mux_pca954x.h
@@ -3,6 +3,7 @@
 
 #include "hw/i2c/i2c.h"
 
+#define TYPE_PCA9544 "pca9544"
 #define TYPE_PCA9545 "pca9545"
 #define TYPE_PCA9546 "pca9546"
 #define TYPE_PCA9548 "pca9548"
diff --git a/tests/qtest/meson.build b/tests/qtest/meson.build
index 6e2938d913..a45ccc7934 100644
--- a/tests/qtest/meson.build
+++ b/tests/qtest/meson.build
@@ -349,6 +349,7 @@ qos_test_ss.add(
   'ne2000-test.c',
   'tulip-test.c',
   'nvme-test.c',
+  'pca9544-test.c',
   'pca9545-test.c',
   'pca9552-test.c',
   'pca9554-test.c',
diff --git a/tests/qtest/pca9544-test.c b/tests/qtest/pca9544-test.c
new file mode 100644
index 0000000000..8209866b6b
--- /dev/null
+++ b/tests/qtest/pca9544-test.c
@@ -0,0 +1,131 @@
+/*
+ * QTest testcase for the PCA9544 4-channel I2C mux with interrupt logic
+ *
+ * Copyright (c) 2026 9elements
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "libqtest-single.h"
+#include "libqos/qgraph.h"
+#include "libqos/i2c.h"
+
+#define PCA9544_TEST_ID   "pca9544-test"
+#define PCA9544_TEST_ADDR 0x70
+#define PCA9544_TEST_PATH "/machine/peripheral/" PCA9544_TEST_ID
+
+/* INTn and INT are active low: level 0 is asserted. */
+#define INT_ASSERTED   0
+#define INT_RELEASED   1
+
+/*
+ * The mux has no register pointer; reads return the control byte and writes use
+ * the last byte received.
+ */
+static uint8_t pca9544_get(QI2CDevice *dev)
+{
+    uint8_t val;
+
+    qi2c_recv(dev, &val, 1);
+    return val;
+}
+
+static void pca9544_set(QI2CDevice *dev, uint8_t val)
+{
+    qi2c_send(dev, &val, 1);
+}
+
+static void pca9544_set_int(unsigned chan, int level)
+{
+    qtest_set_irq_in(global_qtest, PCA9544_TEST_PATH, "interrupt", chan, level);
+}
+
+static void test_channel_select(void *obj, void *data, QGuestAllocator *alloc)
+{
+    QI2CDevice *dev = (QI2CDevice *)obj;
+
+    g_assert_cmphex(pca9544_get(dev), ==, 0x00);
+
+    pca9544_set(dev, 0x05); /* channel 1 */
+    g_assert_cmphex(pca9544_get(dev), ==, 0x05);
+
+    pca9544_set(dev, 0x07); /* channel 3 */
+    g_assert_cmphex(pca9544_get(dev), ==, 0x07);
+
+    pca9544_set(dev, 0xff); /* RO + reserved bits must read back as zero */
+    g_assert_cmphex(pca9544_get(dev), ==, 0x07);
+
+    pca9544_set(dev, 0x00);
+    g_assert_cmphex(pca9544_get(dev), ==, 0x00);
+}
+
+static void test_last_byte_wins(void *obj, void *data, QGuestAllocator *alloc)
+{
+    QI2CDevice *dev = (QI2CDevice *)obj;
+
+    uint8_t buf[] = { 0x04, 0x05, 0x07 };
+
+    qi2c_send(dev, buf, sizeof(buf));
+    g_assert_cmphex(pca9544_get(dev), ==, 0x07);
+}
+
+/*
+ * The interrupt status is reported in the upper nibble (INT3..INT0).
+ */
+static void test_interrupt_status(void *obj, void *data, QGuestAllocator *alloc)
+{
+    QI2CDevice *dev = (QI2CDevice *)obj;
+
+    pca9544_set_int(1, INT_ASSERTED);
+    g_assert_cmphex(pca9544_get(dev), ==, 0x20);
+
+    pca9544_set(dev, 0x04);
+    pca9544_set_int(3, INT_ASSERTED);
+    g_assert_cmphex(pca9544_get(dev), ==, 0xa4); /* INT3 | INT1 | channel 0 */
+
+    pca9544_set_int(1, INT_RELEASED);
+    g_assert_cmphex(pca9544_get(dev), ==, 0x84); /* INT3 | channel 0 */
+}
+
+/* The INT output is pulled low while any channel interrupt is active. */
+static void test_interrupt_output(void *obj, void *data, QGuestAllocator *alloc)
+{
+    qtest_irq_intercept_out_named(global_qtest, PCA9544_TEST_PATH,
+                                  "interrupt-out");
+
+    /*
+     * Interception starts with no recorded level, so drive an idle input
+     * first to make the mux publish the released state of its output.
+     */
+    pca9544_set_int(0, INT_RELEASED);
+    g_assert_true(get_irq(0));
+
+    pca9544_set_int(0, INT_ASSERTED);
+    g_assert_false(get_irq(0));
+
+    pca9544_set_int(2, INT_ASSERTED);
+    g_assert_false(get_irq(0));
+
+    pca9544_set_int(0, INT_RELEASED);
+    g_assert_false(get_irq(0));
+    pca9544_set_int(2, INT_RELEASED);
+    g_assert_true(get_irq(0));
+}
+
+static void pca9544_register_nodes(void)
+{
+    QOSGraphEdgeOptions opts = {
+        .extra_device_opts = "id=" PCA9544_TEST_ID ",address=0x70"
+    };
+    add_qi2c_address(&opts, &(QI2CAddress) { PCA9544_TEST_ADDR });
+
+    qos_node_create_driver("pca9544", i2c_device_create);
+    qos_node_consumes("pca9544", "i2c-bus", &opts);
+
+    qos_add_test("channel-select", "pca9544", test_channel_select, NULL);
+    qos_add_test("last-byte-wins", "pca9544", test_last_byte_wins, NULL);
+    qos_add_test("interrupt-status", "pca9544", test_interrupt_status, NULL);
+    qos_add_test("interrupt-output", "pca9544", test_interrupt_output, NULL);
+}
+libqos_init(pca9544_register_nodes);
-- 
2.56.1


