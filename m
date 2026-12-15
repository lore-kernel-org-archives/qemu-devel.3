Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 586A0606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=r1/C9mLr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTLu-00048L-Ah; Tue, 15 Dec 2026 09:18:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLh-00044j-CE
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:17:49 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLf-0005Dq-Nb
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:17:49 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so10268275e9.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:17:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797344265; x=1797949065; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NyQAQQ2ZiGE4S4X0qeBi0d8qjFPiHj6gGCBAumVgReg=;
 b=r1/C9mLrijwBMBhs+Zkeq4uykw8i+4CchanjhiL4Hpn2Nah4UqIrtbmGS3oNPDJQLd
 lQvcq9n9pgVJOuZ1FYKt9HbFJKyF1RHFcdMmE3qkbvDweF0cWskY3KtkEhwXfHQZsb/I
 iFDo5gihgXc3YOc0pw9Tvio/VDsX8x6Phz8IcLrfWi2yFVHiLusJApeZrRWgI1zDnIG+
 g94WRnyJBTOLGMGdaeojlQxazoksKAgbhQAYYHdBGOcXKc6MlFTVkXmVSGzeqD1/BmaC
 j256wW9CteHs0jafSWoQ7rz+E3mhwKg//f7fHBpSflW9D7moDA1ynAXNP/JXqq6TUnFE
 p6Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344265; x=1797949065;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NyQAQQ2ZiGE4S4X0qeBi0d8qjFPiHj6gGCBAumVgReg=;
 b=PnQXq+8C6cdopHfLYXjW/UiTB49Db1g1zxD/O9nyTsV3BBD7MXPuyF+386DatitGGX
 74hMKgXB4Z+oQpC2k8yjiQyd3R7xIr8fH+5RZpLqrwDDg96eheqLU+6S4Ehwe6xdKKJn
 711J32r14t7CA2YpSogRz9mS0v0Cr93lLh1ttMV8O6gflqy/ANWaJl79jRIFlPyl4pUg
 TqTf+FOS0yMrDsWpq47VLQUoBNmzVU2fyFeCowg7B7PVTXyjnwWUr3jRzJ29CFlWTSUo
 23DRKjPqvbKFKeSg+8kgSOFawRGzTD8iWlRYKJeYXnp7/qnMIsVZ/b0gDY8w19uQoYFN
 Krig==
X-Gm-Message-State: AB4q+uFoailyiX5ttYByi4dAH8ZRBZFz9uwiC+u2+tqrPVUWWe2sx9cH
 1SsixCfawPyfu/w7EMt9/gqERZJI+f/oRLWjbzksJMoExrjT+3Tz/g9RrJYSMrkS6cwhg/r4RSp
 NMzUlDZ4=
X-Gm-Gg: AZFdTZdzStqtClqfmZ+x20yX49UATt7mol3Rmd1onJHrKGpOHbPO+efduSuA9A2dYNN
 fcK4jEIAs1cCHbOHf9Vk4o+WgVhfdCN8gOd6KIFQrAkEfxZ8ultHIQF57TQ+KEOowSUQQLIWQGG
 n/NHQbeUGIvAbsnfwYe6fhcqfj1Z7jG/NtCZVQ4uu504S2+SOmrdrgjVDtjZhaLxU5W1jjJZHan
 KdmYp1a+7rEbUaiXjf5bBdC56d3o86QC2I4lvpjXmrRvsXGwhOO9BqJWY4dQQEDE1weLfFJjWGa
 k2RtuAZwfpTqmeEgkxpt7WFhY4TTRJwYp+xqYS6A4Pbf4FjC6D3mKeo4P9qKwBp94q4L0Xn+3r+
 cqCd1bUbaDcr3jqhC1De+YhfxgRqcw04n9VUZ6nn2MAYlNNjVQpxcuL6vBi0HepzD66MqSjL0gP
 BqsQXJ1mDW1KHIDaNELturMMxjnHx015AcDDuE3RAn0mJFik4BSz8hrAzP73M9A4OW5LZ9WZCFz
 PFzgwa+aEgP9D4z0JC3OuNTQY7sz5SjowsR8qw5TlLA1Ri+KhMrVkqen3px+xmGckXG9ZYDVLfn
 P3OnrlN+Grs0CTQBGUHs2hY2CL23i1AEAudHpdz3T5aEs/Vr+zMVjhaBFaLEjKhxm62TgxMn8yO
 pji13sZQ+T+JXbAVI50VlZBv8II/NTxBUipY3M1FvYgD8Z4dTtpjz4yJLQbFfxdyTjPutRsxKBK
 Rarberf9RF/20Uk2nFWSlpP9606EjoSIW0bjhU4xOVk4TeetKN7NE=
X-Received: by 2002:a05:600c:c4ac:b0:4bc:1aec:987d with SMTP id
 5b1f17b1804b1-4bd8b92cbf0mr45587505e9.14.1797344264752; 
 Tue, 15 Dec 2026 06:17:44 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb891csm53949185e9.3.2026.12.15.06.17.43
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 06:17:44 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@linaro.org>
Subject: [PATCH v2 08/10] hw/char/pl011: Consider TX FIFO overrun error
Date: Tue, 15 Dec 2026 15:17:32 +0100
Message-ID: <20261215141734.52419-9-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
References: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x335.google.com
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

From: Philippe Mathieu-Daudé <philmd@linaro.org>

When transmission is disabled, characters are still queued
to the FIFO which eventually overruns. Report that error
condition in the status register.

Signed-off-by: Philippe Mathieu-Daudé <philmd@linaro.org>
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/char/pl011.c      | 22 ++++++++++++++++++++++
 hw/char/trace-events |  2 ++
 2 files changed, 24 insertions(+)

diff --git a/hw/char/pl011.c b/hw/char/pl011.c
index 7afca32f60..ad17ad11c3 100644
--- a/hw/char/pl011.c
+++ b/hw/char/pl011.c
@@ -61,6 +61,9 @@ DeviceState *pl011_create(hwaddr addr, qemu_irq irq, Chardev *chr)
 /* Data Register, UARTDR */
 #define DR_BE   (1 << 10)
 
+/* Receive Status Register/Error Clear Register, UARTRSR/UARTECR */
+#define RSR_OE  (1 << 3)
+
 /* Interrupt status bits in UARTRIS, UARTMIS, UARTIMSC */
 #define INT_OE (1 << 10)
 #define INT_BE (1 << 9)
@@ -157,6 +160,18 @@ static inline unsigned pl011_get_fifo_depth(PL011State *s)
     return pl011_is_fifo_enabled(s) ? PL011_FIFO_DEPTH : 1;
 }
 
+static bool pl011_is_tx_fifo_full(PL011State *s)
+{
+    bool fifo_enabled = pl011_is_fifo_enabled(s);
+    bool tx_fifo_full = fifo_enabled
+                        ? fifo8_is_full(&s->xmit_fifo)
+                        : !fifo8_is_empty(&s->xmit_fifo);
+
+    trace_pl011_fifo_tx_is_full(fifo_enabled ? "FIFO" : "CHAR", tx_fifo_full);
+
+    return tx_fifo_full;
+}
+
 static inline void pl011_reset_rx_fifo(PL011State *s)
 {
     s->read_count = 0;
@@ -290,6 +305,13 @@ static void pl011_write_txdata(PL011State *s, uint8_t data)
                       "PL011 data written to disabled TX UART\n");
     }
 
+    if (pl011_is_tx_fifo_full(s)) {
+        /* The FIFO is already full. Content remains valid. */
+        trace_pl011_fifo_tx_overrun();
+        s->rsr |= RSR_OE;
+        return;
+    }
+
     trace_pl011_fifo_tx_put(data);
     pl011_loopback_tx(s, data);
     fifo8_push(&s->xmit_fifo, data);
diff --git a/hw/char/trace-events b/hw/char/trace-events
index e17622e69d..236ea7ddee 100644
--- a/hw/char/trace-events
+++ b/hw/char/trace-events
@@ -67,9 +67,11 @@ pl011_can_receive(uint32_t lcr, unsigned rx_fifo_used, unsigned rx_fifo_depth, u
 pl011_fifo_enable(bool enable) "enable:%u"
 pl011_fifo_rx_put(uint32_t c, unsigned read_count, unsigned rx_fifo_depth) "RX FIFO push char [0x%02x] %d/%u depth used"
 pl011_fifo_rx_full(void) "RX FIFO now full, RXFF set"
+pl011_fifo_tx_is_full(const char *desc, bool full) "mode:%s full:%u"
 pl011_fifo_tx_put(uint8_t byte) "TX FIFO push char [0x%02x]"
 pl011_fifo_tx_xmit_used(unsigned sent) "TX FIFO used %u chars"
 pl011_fifo_tx_xmit_consumed(unsigned sent) "TX FIFO consumed %u chars"
+pl011_fifo_tx_overrun(void) "TX FIFO overrun"
 pl011_baudrate_change(unsigned int baudrate, uint64_t clock, uint32_t ibrd, uint32_t fbrd) "new baudrate %u (clk: %" PRIu64 "hz, ibrd: %" PRIu32 ", fbrd: %" PRIu32 ")"
 pl011_receive(size_t size) "recv %zd chars"
 
-- 
2.54.0 (Apple Git-157)


