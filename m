Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E32606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L5f8zoDD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaWB-00033M-CS; Fri, 18 Dec 2026 11:09:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaV5-0000zr-D0
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:08 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUx-00014m-7e
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:01 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bd8494aa62so18451445e9.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:07:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610077; x=1798214877; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dC6l0TnRUlzkVxSvjaXaJnnovCiNkuLoxo3b8wcgqBI=;
 b=L5f8zoDDGLQ2vwou8T8EX/1MBYi/mmOCKiEurT48vm0f8BygDweH/0EU7cRwyi60Z3
 oLRaoccDcU23QLghrTWWHwFoDChonJE+6nTvFpy2D3rYe5PEcLX40qgYOxghrfKJFEO8
 xOFfd80gUN//IhU+t9CX062Ao/surTDTpKwAhgdJUSVe18CB/j6v9NYRAZekCTCipB5P
 kf+cc8lweivNDiuU9x6aXsMVSz32jvMGOt3g4VT8P5ZPyWdJptmXF7dxvEemPOFOXjiW
 y/2hMQu4crXtVfnA4XqJjx6oy3SchdHcOUk9hq47kF7AWYBjspJN1bH11AVSa1PuLuuH
 lTqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610077; x=1798214877;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dC6l0TnRUlzkVxSvjaXaJnnovCiNkuLoxo3b8wcgqBI=;
 b=exHE9Cto9jPXPjAunl7X/v/3PooKGiIL97wcM2A9+0Oi8k1pQTnaVZvwonQ3RoSiyk
 TJ2WrHpSDeL3Mzhm6a1EevWAW9Eq6NODpEGXCL+1tCO4s6V7/1PvFwLBfJZgX8BWQ+L8
 6NMw5FD23yOLxWrbdYX0gV7a5Zc7OpcmsvHhGn0uG22AdwkorIGC5nUVtHcbiqlFJX/l
 +32FLKGTOJmxIrHMVHZ0x9OeBA9x/JA5DqynsgLCRbh1NvnmtgWjxX8sAS3lVg6V4fay
 rIwhuSFeAlKS3gb9T1lBIaziZNUEzjE/xZp+gOAQuS0rA4Mkr6XlY+e6yuyY0RwhBVx+
 umaw==
X-Gm-Message-State: AB4q+uGu9RZYrGxeZWpoVjxM0OfRezhL+hKurwoNXO+1P2NOfCIwaVhp
 zdrnjbdBILvHq0vrcXLFqn42qNfUZtSwpxXd1XPjfmA7m/JN+Johv/X7W9/En88iylflRj8rbr1
 B49KGsww=
X-Gm-Gg: AZFdTZd8v86cMWTcDYZX6o8IwtIusrfCP78PAgL+qG9vEKtQXyyq1qGPJgKrHDi+Js2
 4gVpFg+Lwsm2TfQSv1sfWCWbkdDTBRzX2WQbvDve8uf5vPcQP/5xLBMkD6UFKEq9d5dlajrMd8y
 1EfDU9Tzedhe+4jLGkTC4A5ow/jYKsiZwtOGrKTGjGupSaQfijlyI25erTDw45B5RTFg+bkO79A
 EluQmjPPJzhBaZczPmBqh9tOcZplJ4ZbqgK8F3h+wxM5JVA8K66Bto3u8kcoiw7QaxK/M8t5/BL
 hssY1wc6wOJ2AqdHUSCwVNw9WBaXHHteTsgPHOir33223qDZzqzOocLhO4SPWNNei6d01uiH5vI
 BNihKIqHOHnmSTipYGZ2padEbYF8J05yGNICuoNmuN6t8Sq5txRjmURTlMpoKV/Mlf2ooas1AzU
 snw5g2pwIeiGYEIc/CuvvxH5hCvg+LYJOSRvq07g/4yOtLIIuZr5nsH6zUi69cS3AB6HfZ+xkND
 0531DAndRtqCkNZFhN6hbeNwrstyz03QyeFj3DKxk49Je8c9oHo1d+xcKOk3pvK3DpmZSajxrN2
 ygULywTUlQN77nI84jCJ0xJ0g8QLeeIrY/Q/yvTkFK3mIyscFKRH9ajD/OWhAbhhpSGblmHTcFA
 ViZqWeFJs+4O9Je0R8+En+oajl/N0JkW+nS0LW2hr3nJdlbs8YrsjaNi+
X-Received: by 2002:a05:600c:4e93:b0:4bc:549a:d69 with SMTP id
 5b1f17b1804b1-4bd9e0aed87mr107459285e9.8.1797610077261; 
 Fri, 18 Dec 2026 08:07:57 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.07.56
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:07:56 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 20/42] hw/arm/omap1: Remove McBSP I2S codec support
Date: Fri, 18 Dec 2026 16:07:14 +0000
Message-ID: <20261218160736.656188-21-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x335.google.com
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

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

The SX1 board never attaches a codec. Last omap_mcbsp_i2s_attach()
caller was removed in commit 6af139c385bf ("hw/arm: Remove 'cheetah'
machine").

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Message-id: 20261216142901.61930-4-philmd@oss.qualcomm.com
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/arm/omap.h   | 27 ---------------
 include/qemu/typedefs.h |  1 -
 hw/arm/omap1.c          | 76 +++--------------------------------------
 3 files changed, 5 insertions(+), 99 deletions(-)

diff --git a/include/hw/arm/omap.h b/include/hw/arm/omap.h
index 9f744ac5e41..28eab483e27 100644
--- a/include/hw/arm/omap.h
+++ b/include/hw/arm/omap.h
@@ -266,33 +266,6 @@ struct omap_mpuio_s;
 
 struct omap_uwire_s;
 
-struct I2SCodec {
-    void *opaque;
-
-    /* The CPU can call this if it is generating the clock signal on the
-     * i2s port.  The CODEC can ignore it if it is set up as a clock
-     * master and generates its own clock.  */
-    void (*set_rate)(void *opaque, int in, int out);
-
-    void (*tx_swallow)(void *opaque);
-    qemu_irq rx_swallow;
-    qemu_irq tx_start;
-
-    int tx_rate;
-    int cts;
-    int rx_rate;
-    int rts;
-
-    struct i2s_fifo_s {
-        uint8_t *fifo;
-        int len;
-        int start;
-        int size;
-    } in, out;
-};
-struct omap_mcbsp_s;
-void omap_mcbsp_i2s_attach(struct omap_mcbsp_s *s, I2SCodec *slave);
-
 /* omap_lcdc.c */
 struct omap_lcd_panel_s;
 void omap_lcdc_reset(struct omap_lcd_panel_s *s);
diff --git a/include/qemu/typedefs.h b/include/qemu/typedefs.h
index 488d2556670..4843e276abc 100644
--- a/include/qemu/typedefs.h
+++ b/include/qemu/typedefs.h
@@ -56,7 +56,6 @@ typedef struct FWCfgState FWCfgState;
 typedef struct GuestPhysBlockList GuestPhysBlockList;
 typedef struct HostMemoryBackend HostMemoryBackend;
 typedef struct I2CBus I2CBus;
-typedef struct I2SCodec I2SCodec;
 typedef struct IgvmCfg IgvmCfg;
 typedef struct IOMMUMemoryRegion IOMMUMemoryRegion;
 typedef struct ISABus ISABus;
diff --git a/hw/arm/omap1.c b/hw/arm/omap1.c
index 0f78cbd4104..46f35fcd222 100644
--- a/hw/arm/omap1.c
+++ b/hw/arm/omap1.c
@@ -2863,7 +2863,6 @@ struct omap_mcbsp_s {
     int tx_req;
     int rx_req;
 
-    I2SCodec *codec;
     QEMUTimer *source_timer;
     QEMUTimer *sink_timer;
 };
@@ -2932,12 +2931,7 @@ static void omap_mcbsp_source_tick(void *opaque)
 
 static void omap_mcbsp_rx_start(struct omap_mcbsp_s *s)
 {
-    if (!s->codec || !s->codec->rts)
-        omap_mcbsp_source_tick(s);
-    else if (s->codec->in.len) {
-        s->rx_req = s->codec->in.len;
-        omap_mcbsp_rx_newdata(s);
-    }
+    omap_mcbsp_source_tick(s);
 }
 
 static void omap_mcbsp_rx_stop(struct omap_mcbsp_s *s)
@@ -2979,12 +2973,7 @@ static void omap_mcbsp_sink_tick(void *opaque)
 
 static void omap_mcbsp_tx_start(struct omap_mcbsp_s *s)
 {
-    if (!s->codec || !s->codec->cts)
-        omap_mcbsp_sink_tick(s);
-    else if (s->codec->out.size) {
-        s->tx_req = s->codec->out.size;
-        omap_mcbsp_tx_newdata(s);
-    }
+    omap_mcbsp_sink_tick(s);
 }
 
 static void omap_mcbsp_tx_done(struct omap_mcbsp_s *s)
@@ -2992,8 +2981,6 @@ static void omap_mcbsp_tx_done(struct omap_mcbsp_s *s)
     s->spcr[1] &= ~(1 << 1);                /* XRDY */
     qemu_irq_lower(s->txdrq);
     omap_mcbsp_intr_update(s);
-    if (s->codec && s->codec->cts)
-        s->codec->tx_swallow(s->codec->opaque);
 }
 
 static void omap_mcbsp_tx_stop(struct omap_mcbsp_s *s)
@@ -3017,9 +3004,7 @@ static void omap_mcbsp_req_update(struct omap_mcbsp_s *s)
                 if (~s->pcr & (1 << 7))                 /* SCLKME */
                     rx_rate = cpu_rate /
                             ((s->srgr[0] & 0xff) + 1);  /* CLKGDV */
-            } else
-                if (s->codec)
-                    rx_rate = s->codec->rx_rate;
+            }
         }
 
         if (s->spcr[1] & (1 << 0)) {                    /* XRST */
@@ -3028,9 +3013,7 @@ static void omap_mcbsp_req_update(struct omap_mcbsp_s *s)
                 if (~s->pcr & (1 << 7))                 /* SCLKME */
                     tx_rate = cpu_rate /
                             ((s->srgr[0] & 0xff) + 1);  /* CLKGDV */
-            } else
-                if (s->codec)
-                    tx_rate = s->codec->tx_rate;
+            }
         }
     }
     prev_tx_rate = s->tx_rate;
@@ -3038,9 +3021,6 @@ static void omap_mcbsp_req_update(struct omap_mcbsp_s *s)
     s->tx_rate = tx_rate;
     s->rx_rate = rx_rate;
 
-    if (s->codec)
-        s->codec->set_rate(s->codec->opaque, rx_rate, tx_rate);
-
     if (!prev_tx_rate && tx_rate)
         omap_mcbsp_tx_start(s);
     else if (s->tx_rate && !tx_rate)
@@ -3076,12 +3056,7 @@ static uint64_t omap_mcbsp_read(void *opaque, hwaddr addr,
             omap_mcbsp_rx_done(s);
         } else {
             s->tx_req -= 2;
-            if (s->codec && s->codec->in.len >= 2) {
-                ret = s->codec->in.fifo[s->codec->in.start ++] << 8;
-                ret |= s->codec->in.fifo[s->codec->in.start ++];
-                s->codec->in.len -= 2;
-            } else
-                ret = 0x0000;
+            ret = 0x0000;
             if (!s->tx_req)
                 omap_mcbsp_rx_done(s);
             return ret;
@@ -3171,10 +3146,6 @@ static void omap_mcbsp_writeh(void *opaque, hwaddr addr,
     case 0x06:  /* DXR1 */
         if (s->tx_req > 1) {
             s->tx_req -= 2;
-            if (s->codec && s->codec->cts) {
-                s->codec->out.fifo[s->codec->out.len ++] = (value >> 8) & 0xff;
-                s->codec->out.fifo[s->codec->out.len ++] = (value >> 0) & 0xff;
-            }
             if (s->tx_req < 2)
                 omap_mcbsp_tx_done(s);
         } else {
@@ -3309,16 +3280,6 @@ static void omap_mcbsp_writew(void *opaque, hwaddr addr,
             return;
         if (s->tx_req > 3) {
             s->tx_req -= 4;
-            if (s->codec && s->codec->cts) {
-                s->codec->out.fifo[s->codec->out.len ++] =
-                        (value >> 24) & 0xff;
-                s->codec->out.fifo[s->codec->out.len ++] =
-                        (value >> 16) & 0xff;
-                s->codec->out.fifo[s->codec->out.len ++] =
-                        (value >> 8) & 0xff;
-                s->codec->out.fifo[s->codec->out.len ++] =
-                        (value >> 0) & 0xff;
-            }
             if (s->tx_req < 4)
                 omap_mcbsp_tx_done(s);
         } else {
@@ -3393,33 +3354,6 @@ static struct omap_mcbsp_s *omap_mcbsp_init(MemoryRegion *system_memory,
     return s;
 }
 
-static void omap_mcbsp_i2s_swallow(void *opaque, int line, int level)
-{
-    struct omap_mcbsp_s *s = opaque;
-
-    if (s->rx_rate) {
-        s->rx_req = s->codec->in.len;
-        omap_mcbsp_rx_newdata(s);
-    }
-}
-
-static void omap_mcbsp_i2s_start(void *opaque, int line, int level)
-{
-    struct omap_mcbsp_s *s = opaque;
-
-    if (s->tx_rate) {
-        s->tx_req = s->codec->out.size;
-        omap_mcbsp_tx_newdata(s);
-    }
-}
-
-void omap_mcbsp_i2s_attach(struct omap_mcbsp_s *s, I2SCodec *slave)
-{
-    s->codec = slave;
-    slave->rx_swallow = qemu_allocate_irq(omap_mcbsp_i2s_swallow, s, 0);
-    slave->tx_start = qemu_allocate_irq(omap_mcbsp_i2s_start, s, 0);
-}
-
 /* LED Pulse Generators */
 struct omap_lpg_s {
     MemoryRegion iomem;
-- 
2.43.0


