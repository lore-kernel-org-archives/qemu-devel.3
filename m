Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5336E606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=imEwaseP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSK5-0003wm-JI; Tue, 15 Dec 2026 08:12:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJu-0003p6-4d
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:11:55 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJs-0002Iw-BK
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:11:53 -0500
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bc1c8e8e73so4900195e9.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 05:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797340311; x=1797945111; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=tBbtlF1mLqyDikTTixlg4N4lTLSWgeOLXxS+h/ELDLU=;
 b=imEwasePD6fJpRPuD9EbXr1cdFIKFrIHgjsaPcyTvvPbTMj6OM3iiyhpxGtN3HqPJp
 OF2o7CAkAOMSlvahyvP4lV1cOxTqJ1rTwU1Xul687xl90J8x8j4CKIJcCx6PvK68WRbg
 OKwFkXGdlmsAejEwPIqVomJoPki92oWuIJk6U+8omqVkl7qk4e5OPNNF7Q8cmE36m9X7
 ke6Q27u2M4iq0XVop4utI/tHGoNJhRnijQNAXNJ9iULWNq9QFA1QtEfZ6Er0KP6rajay
 CavYEVJ5AYP1W1iZndyTEDxsWf5K8ycAkiuP/KSiifHFDYyycLRivnLAOwlBibhxbigf
 tAlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797340311; x=1797945111;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tBbtlF1mLqyDikTTixlg4N4lTLSWgeOLXxS+h/ELDLU=;
 b=oQhjLdRaZKDQsa2DJdPD/BeUDn8FJLpJ7rXajUCOelV1lg1QBIBRNslaYMJm8X2Lvm
 wDsfTUKl3GTGxgArKfZE0q57VaSQT3Ma5mGQkZMF4lCvJ9R92FUbOLf25LVHlpNX5Eg/
 stttVXB2sKHe1qhLCG0913JmWmg7crx163nSWSMN7L4CJyxMaxg6nxiB26HaslDo6TP6
 fPLtZBP/4NB0MFk/tkd2FPt539oXuUvQITI1gIfsWwxGnq2FSm53J7dzkZRHxpgFMyYk
 vmIuyQHxr0JCJ5EcA3herVAMhWBD3m+crqdeybAo1bSK+D1si/F8n7W4o6+VneDKeUdO
 HUnw==
X-Gm-Message-State: AB4q+uFOsaJ5u30BToruyx4hGVXKtOORGnKX918HWFog8PnY7yRk0l1j
 +2j2VovoHS0dLUkK4zmCOZIX4Or7QGD1oM/RBitGfyL7z7M5Bfz4rlj/zLM0k3PW86dWnAy4To+
 HXkg07N0=
X-Gm-Gg: AZFdTZc4lFw6vwFqPlVn7JcWhUDIc6KEbq6Ig3mMn4Eyt5TD9z1Sa/xNEoVF74fEzq/
 2nSq8Be2i+PrEB4s9XMcOMSzWcVdxaNpjUtf2AFewhL0F8I53jI8cJjMgaVmwso0rzCVtxtNtFN
 YtDKy42iEd1dOL/yPHUtAO28F7t72sAopcZWUcVUmM8o+pHO+WWwHhwVW0qLjL18i/7OuPEeKaV
 t8oyBiqBgjRG+iZExnH/kywfGFDkEeottzlKe26dCc0OT6hze5kV/H/ugenmXSYAQDJfyUCFIn5
 mkhtWvA/BHvSXdnHzy2oF45ocAs6x5xu1j4G1Af/aitLLJZlqQBRhJDoU0B3Yx4usxj3DjhGkPU
 fne5cnN74SKKxOB0C48u45BlDciaA3TOwOmGfPp9a7u6O855ZH14Q+MzphqHVxBxOquIMjA6Y9t
 yWKZxEF7rPX7OZWThQw+t04ivid6yt5Qn54Z8+lHzc3YyxOpkSZU6T00xhVQRqhgFdepPMJAFCD
 R+4ZHF/kUpTvHldeEBPI4JOKhv50Jeve2H/e3nDgsZ7IQPI3WyIRqOjl/LVqo/1jqhQRK1wzylu
 bW4t5YjwVCi4z5ZJj7y5Q7yWBCelEHwHcVQ3AhoxiutrJeBVc6z19j0kk81ovZ9jShlLHTzN4yk
 x6TEkpSDUBccZE4nUV4xpyYjGYhV6mXRC/FsU898uKwWrG8ZSk0Kee1tQXh4eRYdvzh8tLAxB+8
 EQkKJgOvWzj53PPgXhVnB9Yw6G1TbQe8d2WzXIM2oEb6rpsH1ZMDg=
X-Received: by 2002:a05:600c:34c7:b0:4bd:812a:58f with SMTP id
 5b1f17b1804b1-4bd8c100c91mr37836915e9.4.1797340310693; 
 Tue, 15 Dec 2026 05:11:50 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb8a17sm45105065e9.5.2026.12.15.05.11.49
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 05:11:50 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@linaro.org>
Subject: [PATCH 7/8] hw/char/pl011: Drain TX FIFO when no backend connected
Date: Tue, 15 Dec 2026 14:11:40 +0100
Message-ID: <20261215131141.45430-8-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
References: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x331.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Philippe Mathieu-Daudé <philmd@linaro.org>

When no character backend is connected, the PL011 frontend
just drains the FIFO.

Signed-off-by: Philippe Mathieu-Daudé <philmd@linaro.org>
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/char/pl011.c      | 13 +++++++++++++
 hw/char/trace-events |  1 +
 2 files changed, 14 insertions(+)

diff --git a/hw/char/pl011.c b/hw/char/pl011.c
index ad17ad11c3..cb24123fda 100644
--- a/hw/char/pl011.c
+++ b/hw/char/pl011.c
@@ -241,6 +241,13 @@ static void pl011_loopback_tx(PL011State *s, uint32_t value)
     pl011_fifo_rx_put(s, value);
 }
 
+static void pl011_drain_tx(PL011State *s)
+{
+    trace_pl011_fifo_tx_drain(fifo8_num_used(&s->xmit_fifo));
+    pl011_reset_tx_fifo(s);
+    s->rsr &= ~RSR_OE;
+}
+
 static gboolean pl011_xmit_cb(void *do_not_use, GIOCondition cond, void *opaque)
 {
     PL011State *s = opaque;
@@ -252,6 +259,12 @@ static gboolean pl011_xmit_cb(void *do_not_use, GIOCondition cond, void *opaque)
     count = fifo8_num_used(&s->xmit_fifo);
     trace_pl011_fifo_tx_xmit_used(count);
 
+    if (!qemu_chr_fe_backend_connected(&s->chr)) {
+        /* Instant drain the fifo when there's no back-end. */
+        pl011_drain_tx(s);
+        return G_SOURCE_REMOVE;
+    }
+
     buf[0] = fifo8_pop(&s->xmit_fifo);
     bytes_consumed = 1;
 
diff --git a/hw/char/trace-events b/hw/char/trace-events
index 236ea7ddee..748880ece4 100644
--- a/hw/char/trace-events
+++ b/hw/char/trace-events
@@ -72,6 +72,7 @@ pl011_fifo_tx_put(uint8_t byte) "TX FIFO push char [0x%02x]"
 pl011_fifo_tx_xmit_used(unsigned sent) "TX FIFO used %u chars"
 pl011_fifo_tx_xmit_consumed(unsigned sent) "TX FIFO consumed %u chars"
 pl011_fifo_tx_overrun(void) "TX FIFO overrun"
+pl011_fifo_tx_drain(unsigned drained) "TX FIFO draining %u chars"
 pl011_baudrate_change(unsigned int baudrate, uint64_t clock, uint32_t ibrd, uint32_t fbrd) "new baudrate %u (clk: %" PRIu64 "hz, ibrd: %" PRIu32 ", fbrd: %" PRIu32 ")"
 pl011_receive(size_t size) "recv %zd chars"
 
-- 
2.54.0 (Apple Git-157)


