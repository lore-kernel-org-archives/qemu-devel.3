Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2081E606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VbMLdQmH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSK8-00040b-PA; Tue, 15 Dec 2026 08:12:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJt-0003p5-Pu
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:11:55 -0500
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJr-0002Ia-Ln
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:11:53 -0500
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so5081525e9.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 05:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797340310; x=1797945110; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NyQAQQ2ZiGE4S4X0qeBi0d8qjFPiHj6gGCBAumVgReg=;
 b=VbMLdQmH6kY8P0LsmXu0wuwy1nMOs6DHip9+H3f0kD2EArLs5VW0H1lp9bg6QpGNef
 WjB6ea/SNBQBqLfQacPCXoEDahTvVuFkfc88J9INsEJiQ0jxFTXpLPeCsPLKOQJHi7rt
 n34AMPR4RVLc/dTE2VV102e7WDcefkIqbAndUFJJcmX5kVV3PqE8Lrjk4nbuyj3TySwr
 XwI8MDNqPpuDvfYNcyaCQXPVH8N3uqX5+BTZtcFCzOHH7mMOjRpJUdh0Y9ulOGLVE/w8
 t0iqka9+d1icdU8vpkXoSgMqQx2P4OHCrXVUibgkw7xz8mNpxtEA/90GJwgbroW0c/30
 Wb+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797340310; x=1797945110;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NyQAQQ2ZiGE4S4X0qeBi0d8qjFPiHj6gGCBAumVgReg=;
 b=vbVbgdXVjpFV5YvR9PWfZFUg1FZlRenrDZYmgETjrMJjBQ8fWBvI1QgiF0nFYynU7F
 J5gA1kYgPktWX7O4s+ISMy8wp06z5o1cycK4/LLyRbPbAtK2AuXJzhlOWUNhseVvJh2f
 iXpllxpSEk4ETpdjg2Bhx6lMnz97vLi4CdCIKkn0RkQr0Q7Zqg4xjftNNyngJcdGb4rA
 9hfPsMMtcZai9sELsC476C5I/EVGGi07mAguAOfqAH5vAecRYDbH8hRsEvtspNzD/e9h
 PieDfOS3PMjJjNeQnOLgjk5Tl0aqLQwdHT7J4oGtCzmmsx+kedHAmcZJFAdPTIomID9v
 uxPg==
X-Gm-Message-State: AB4q+uEcgiJ7NRviPnyPJwgdpovFRqGsIbKILjIJqzAD8tKfpqSoTL/B
 kG8dyGZa0cY/Y0LJjO9r58Kt2MF4yp+HTYkxlRxYUMIDFFE+97oKYIm5ttWoyWrPp7SYXtdzijJ
 1rd6MQQU=
X-Gm-Gg: AZFdTZdzktZ03cF8vMSsc9Ks8Qaa2ILOHB0OtApu6/SShZp4/YvifWbPFpWjjUGQ87b
 rYFhNrREGIUfYJuRsxhjyrAVCwlTmRrHBlW7yLxGqq9tBj3Bo+IeoWfRhw+nADoPPtoSLQU2Bgr
 lJfnp9iYii1X3Zc2VGZj0JnppEFZDN/lQZyH46CNC0dgE+fA/iBJYO9x9wBWh7CPXHct2nckmwt
 yQVdpfXqbu0aS/vx1xJuyGjmNHONnq1saJA4oGMUCI26cSJrI49nDYxiIwGoBaV3MqzYz6+HOJm
 dyLQTL6NdxUthBWnNMaj3cEtf6pMuoJafp/JwLE9qH8kX21+tB14F3dS6Z8JycxHHGT27pgCpP7
 GpRFfR35yYFSr1izowGqCbmcIOy8qoXTq2meG44xtcXT2iCkgqC2QJqqkqxQIDgQM2ZVgMwAIFu
 jyvhlxgbNtWzlxTTaY86Q3JiS9FbhcsfkmFgS2QrlQIy0LXj237c4PUW8qpGl6swtbkYrmcuJ9E
 0ZcOXL1QJguEH65M3dZAoCV8TldqqHSBGTka+gcV8mV4nev7sr2tesp8fkwi/aexLf7MesNMRKa
 9l0aZt7jXhP1RcHBe/Hy5Hn+FzluvZLYTPwKb4f6GikyjCC8S+1LwVagQ6DvHdCjUNRYkNofARs
 NFNVFDM+DRJN3JN8JGVZYGj5yhNcMaxuQoyal2nlJ3IJ0T5HYFB9YkAUV5a4Em0wBJ2Uao8wrN3
 OLmPEkO99M4yc/Q3ENEeUTmucKFsw9uk0wpA+pzoOhyfTSkRzhteo=
X-Received: by 2002:a05:600c:a205:b0:4bc:38f2:701d with SMTP id
 5b1f17b1804b1-4bc38f27151mr117769755e9.12.1797340309790; 
 Tue, 15 Dec 2026 05:11:49 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb8a17sm45105065e9.5.2026.12.15.05.11.49
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 05:11:49 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@linaro.org>
Subject: [PATCH 6/8] hw/char/pl011: Consider TX FIFO overrun error
Date: Tue, 15 Dec 2026 14:11:39 +0100
Message-ID: <20261215131141.45430-7-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
References: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x333.google.com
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


