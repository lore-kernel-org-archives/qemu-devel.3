Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F12606A33E
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 16:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=JXehdTHR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeEj3-00031q-Ae; Thu, 17 Dec 2026 11:53:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alexander.hansen@9elements.com>)
 id 1xeE2Y-0000sU-Ho
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:09:11 -0500
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alexander.hansen@9elements.com>)
 id 1xeE2V-000659-Lm
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:09:10 -0500
Received: by mail-ed1-x52d.google.com with SMTP id
 4fb4d7f45d1cf-6b547d6c07bso1166656a12.1
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 08:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=9elements.com; s=google; t=1797523745; x=1798128545; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lvWVvWPf2ea7aRV3NaywXK7UyulDxxMm1fkjJCWhb4Q=;
 b=JXehdTHRzhOtMrEoob4P1Xr/GxzTt2pp4eWt3kvC4SJIkRJ+jDcn8VYqo/KDo8QE3p
 fnC+jFurA3Sqf8XuUHUD/nNaqgN2QHScPFfV3A2xdFrmDyDSUVbVC640dS6TW6RCA8Ep
 fKdRqXv5jV6FR6Gvk/o4gKB4r7vnCXypS+QeFNyvC4oFr83cNKVasWAWHI05QuA88z+K
 2Sr2aG9lQ1Mpzukm1Rp/Wwx5k3+Dsbgc/vxzbL407uZGHUtlHquOAhwTybuXApCrycsW
 xdMlktddgJLdIH4lQrxYMMfhBGc2NBfNtm8sMLqleGfdFZ1qWkgrJZ+8ibFhcDcTDAUp
 W3Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797523745; x=1798128545;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lvWVvWPf2ea7aRV3NaywXK7UyulDxxMm1fkjJCWhb4Q=;
 b=Hsl8A1DCmfHg94unQ1FMTyVAsXlBoso3XwSnxB34yaGuh3GGfJrxgQJFoRkMwuGyLi
 Dm6toorVf3TKqY2cvE780hhRYn+EPd6GMJC0xwLYz7Qx7mGSWNKPBJvmH9VH/zjx+Axc
 1TeU6xHacA5tn+SPIoGOojjgY45WDkP58VFaurwGCfl+EIKrU5NuSgGhBcdPJIVERgr7
 VfWO2moXqlZVZqlGGuEz6l/D9SgXbuN6/nCsNuyNccueBp7udcyHJ7eUi+iDOqrjtMbZ
 DrAyem3lRUApT1VKd0YQyP2Sj7sxE1LNxoNeY7uaMuS7sYeRIAH0qmGXCY2eFRPE92tr
 OC2w==
X-Gm-Message-State: AB4q+uGyZnwWvt0k1OZUV7uAIhrjNazywm+KzSdnXcw3oa6iF8D/Wg0c
 nbWdLLrawWU2FY3//MVpdRLw8PMz6XSkioB26ey6O8qzzlyTA/X4Q6hGUdHXfYQ5x3SXFHQ5FLL
 55yjM
X-Gm-Gg: AZFdTZdzVeWHX3UauBWm42Y8OdvX6kuENhu3jjlgLcgi0D6NqxHudSHaNQL1KTmerU4
 BrHfgiurInTnjGAjAM4ALQ/e/0EDQuI1Rs7MMDwjLFGjipnhFJx1l+k+Qs1SS+36BFxQv3mD/z6
 CIRE6ZIZQz5Srdwl2k8rvsQdmjOnO5JO8yEHVxVN3D18SmzU1Lz58mXtQsGWNrUEwdlWHVkgqNf
 6Zfn7UTiOIpE4yiTsolV2ai0B1qkZfuwcWXVp5Dp+NmNwf+C+KhErqU6H3H0DWjsLwAmHMf/AUC
 kBAHPI7OGIuuMNxGuQaBpQey8/xdHAJh04f4aZ4RQVICitVRzXmfXh3oSmFpw5tPPeNi3C9qgCz
 kZXElqUVlgzMqxyie4whoQjUwmsMQawt4sQ5miDmg5Q3LZE/EgqlKR7Frezr9fx31zj9SebSxKG
 kEJCfPFLzHJpogu7UJtHdFiWb39iUQnMdXRNWwIAxc2SqVYh7MBrfDVJxM21zjKjSjWlDXJKsaC
 x+afw9kBX8Gz4PYN6tPo9DW2G8aMBdS7649bwDwCmy3CCccfOgk9V9ZWBpPQ0OH/2E2yOfFl/O9
 Ukx7y10eg7F0r1GkDotPFqwBI1lwP6dtEccQBxs05dMZ/+TnfWJVVKrwZ2wsiEfC1ma5R9bZcQU
 =
X-Received: by 2002:a05:600c:37c9:b0:4bc:8888:bef1 with SMTP id
 5b1f17b1804b1-4bd9e0bbad7mr36695135e9.17.1797522364266; 
 Thu, 17 Dec 2026 07:46:04 -0800 (PST)
Received: from localhost.localdomain ([188.111.3.154])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bd030cesm218347625e9.0.2026.12.17.07.46.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 07:46:03 -0800 (PST)
From: <alexander.hansen@9elements.com>
To: qemu-devel@nongnu.org
Cc: eblot@meta.com, titusr@google.com, clg@kaod.org,
 Alexander Hansen <alexander.hansen@9elements.com>,
 Patrick Leis <venture@google.com>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 qemu-arm@nongnu.org
Subject: [PATCH v9 1/2] hw/i2c: pca954x: last-byte-wins, activate on STOP
Date: Thu, 17 Dec 2026 16:45:33 +0100
Message-ID: <20261217154534.641025-2-alexander.hansen@9elements.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217154534.641025-1-alexander.hansen@9elements.com>
References: <20261217154534.641025-1-alexander.hansen@9elements.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::52d;
 envelope-from=alexander.hansen@9elements.com; helo=mail-ed1-x52d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexander Hansen <alexander.hansen@9elements.com>

Instead of activating channels on the first byte written, save the last
control byte and activate on a STOP condition.

This is confirmed by the following datasheet sections which contain the
similar information for all 4 devices [1],[2],[3],[4].

Handling of multiple bytes:

- PCA9544A Section 6.2
- PCA9545  Section 8.6.2
- PCA9546A Section 8.6.2
- PCA9548A Section 8.6.2
> Following the successful acknowledgment of the slave address, the bus
  master sends a byte to the PCA9545A, which is stored in the control
  register (see Figure 8-8). If multiple bytes are received by the
  PCA9545A, it saves the last byte received.

STOP condition is used to activate the selected channel.

- PCA9544A Section 6.2.1
- PCA9545  Section 8.6.3
- PCA9546A Section 8.6.3
- PCA9548A Section 8.6.2
> When a channel is selected, the channel becomes active after a stop
  condition has been placed on the I2C bus.

Tested:

```
QTEST_QEMU_BINARY=build/qemu-system-arm \
    build/tests/qtest/qos-test -p /arm/imx25-pdk/imx.i2c/i2c-bus/pca9545/pca9545-tests/channel-select

QTEST_QEMU_BINARY=build/qemu-system-arm \
    build/tests/qtest/qos-test -p /arm/imx25-pdk/imx.i2c/i2c-bus/pca9545/pca9545-tests/last-byte-wins

QTEST_QEMU_BINARY=build/qemu-system-arm \
    build/tests/qtest/qos-test -p /arm/imx25-pdk/imx.i2c/i2c-bus/pca9545/pca9545-tests/interrupt-status

QTEST_QEMU_BINARY=build/qemu-system-arm \
    build/tests/qtest/qos-test -p /arm/imx25-pdk/imx.i2c/i2c-bus/pca9545/pca9545-tests/interrupt-output
```

References:
[1] https://www.nxp.com/docs/en/data-sheet/PCA9544A.pdf
[2] https://www.ti.com/lit/ds/symlink/pca9545a.pdf
[3] https://www.ti.com/lit/ds/symlink/pca9546a.pdf
[4] https://www.ti.com/lit/ds/symlink/pca9548a.pdf

Cc: Patrick Leis <venture@google.com> (maintainer:pca954x)
Cc: Emmanuel Blot <eblot@meta.com>
Cc: Titus Rwantare <titusr@google.com>
Cc: "Cédric Le Goater" <clg@kaod.org> (maintainer:ASPEED BMCs)
Cc: Fabiano Rosas <farosas@suse.de> (maintainer:qtest, gitlab:@farosas)
Cc: Laurent Vivier <lvivier@redhat.com> (maintainer:qtest, gitlab:@lvivier)
Cc: Paolo Bonzini <pbonzini@redhat.com> (reviewer:qtest, gitlab:@bonzini)
Cc: qemu-arm@nongnu.org (open list:ASPEED BMCs)
Cc: qemu-devel@nongnu.org (open list:All patches CC here)

Suggested-by: Emmanuel Blot <eblot@meta.com>
AI-used-for: code, tests
Signed-off-by: Alexander Hansen <alexander.hansen@9elements.com>
---
 hw/i2c/i2c_mux_pca954x.c   | 46 ++++++++++++++++++++++++--------------
 tests/qtest/pca9545-test.c | 11 +++++++++
 2 files changed, 40 insertions(+), 17 deletions(-)

diff --git a/hw/i2c/i2c_mux_pca954x.c b/hw/i2c/i2c_mux_pca954x.c
index 597e57d99a..bc50b7be0e 100644
--- a/hw/i2c/i2c_mux_pca954x.c
+++ b/hw/i2c/i2c_mux_pca954x.c
@@ -64,12 +64,15 @@ typedef struct Pca954xState {
  * struct Pca954xClass - The pca954x class object.
  * @nchans: The number of i2c channels this device has.
  * @has_irq: Whether the part implements interrupt logic.
+ * @parent_event: Hook for our parent event handler.
  */
 typedef struct Pca954xClass {
     SMBusDeviceClass parent;
 
     uint8_t nchans;
     bool has_irq;
+
+    int (*parent_event)(I2CSlave *s, enum i2c_event event);
 } Pca954xClass;
 
 #define TYPE_PCA954X "pca954x"
@@ -123,11 +126,7 @@ static void pca954x_enable_channel(Pca954xState *s, uint8_t enable_mask)
      * enable it, otherwise disable, hide it.
      */
     for (i = 0; i < mc->nchans; i++) {
-        if (enable_mask & (1 << i)) {
-            s->enabled[i] = true;
-        } else {
-            s->enabled[i] = false;
-        }
+        s->enabled[i] = enable_mask & (1 << i);
     }
 }
 
@@ -136,7 +135,6 @@ static void pca954x_write(Pca954xState *s, uint8_t data)
     Pca954xClass *c = PCA954X_GET_CLASS(s);
 
     s->control = c->has_irq ? data & ((1 << c->nchans) - 1) : data;
-    pca954x_enable_channel(s, s->control);
 
     trace_pca954x_write_bytes(data);
 }
@@ -150,17 +148,7 @@ static int pca954x_write_data(SMBusDevice *d, uint8_t *buf, uint8_t len)
         return -1;
     }
 
-    /*
-     * len should be 1, because they write one byte to enable/disable channels.
-     */
-    if (len > 1) {
-        qemu_log_mask(LOG_GUEST_ERROR,
-            "%s: extra data after channel selection mask\n",
-            __func__);
-        return -1;
-    }
-
-    pca954x_write(s, buf[0]);
+    pca954x_write(s, buf[len - 1]);
     return 0;
 }
 
@@ -199,6 +187,23 @@ static void pca954x_irq_handler(void *opaque, int n, int level)
     qemu_set_irq(s->int_out, s->int_status == 0);
 }
 
+static int pca954x_event(I2CSlave *s, enum i2c_event event)
+{
+    Pca954xState *state = PCA954X(s);
+    Pca954xClass *mc = PCA954X_GET_CLASS(state);
+
+    int res = mc->parent_event(s, event);
+
+    /*
+     * When a channel is selected, it will become active after
+     * a STOP condition has been placed on the I2C-bus.
+     */
+    if (event == I2C_FINISH) {
+        pca954x_enable_channel(state, state->control);
+    }
+    return res;
+}
+
 static void pca954x_enter_reset(Object *obj, ResetType type)
 {
     Pca954xState *s = PCA954X(obj);
@@ -206,6 +211,8 @@ static void pca954x_enter_reset(Object *obj, ResetType type)
     pca954x_write(s, 0);
     s->int_status = 0;
     qemu_set_irq(s->int_out, 1); /* INT released */
+
+    pca954x_enable_channel(s, s->control);
 }
 
 I2CBus *pca954x_i2c_get_bus(I2CSlave *mux, uint8_t channel)
@@ -303,8 +310,13 @@ static void pca954x_class_init(ObjectClass *klass, const void *data)
     ResettableClass *rc = RESETTABLE_CLASS(klass);
     DeviceClass *dc = DEVICE_CLASS(klass);
     SMBusDeviceClass *k = SMBUS_DEVICE_CLASS(klass);
+    Pca954xClass *s = PCA954X_CLASS(klass);
+
+    /* hook our parent event handler */
+    s->parent_event = sc->event;
 
     sc->match_and_add = pca954x_match;
+    sc->event = pca954x_event;
 
     rc->phases.enter = pca954x_enter_reset;
 
diff --git a/tests/qtest/pca9545-test.c b/tests/qtest/pca9545-test.c
index 91f56db92f..c970c384fe 100644
--- a/tests/qtest/pca9545-test.c
+++ b/tests/qtest/pca9545-test.c
@@ -55,6 +55,16 @@ static void test_channel_select(void *obj, void *data, QGuestAllocator *alloc)
     g_assert_cmphex(pca9545_get(dev), ==, 0x00);
 }
 
+static void test_last_byte_wins(void *obj, void *data, QGuestAllocator *alloc)
+{
+    QI2CDevice *dev = (QI2CDevice *)obj;
+
+    uint8_t buf[] = { 0x04, 0x05, 0x07 };
+
+    qi2c_send(dev, buf, sizeof(buf));
+    g_assert_cmphex(pca9545_get(dev), ==, 0x07);
+}
+
 /*
  * The interrupt status is reported in the upper nibble (INT3..INT0) and is
  * latched regardless of which channels are selected (PCA9545A Table 5).
@@ -110,6 +120,7 @@ static void pca9545_register_nodes(void)
     qos_node_consumes("pca9545", "i2c-bus", &opts);
 
     qos_add_test("channel-select", "pca9545", test_channel_select, NULL);
+    qos_add_test("last-byte-wins", "pca9545", test_last_byte_wins, NULL);
     qos_add_test("interrupt-status", "pca9545", test_interrupt_status, NULL);
     qos_add_test("interrupt-output", "pca9545", test_interrupt_output, NULL);
 }
-- 
2.56.1


