Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0D6606A329
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dEW6ocNd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTLt-00048G-Bv; Tue, 15 Dec 2026 09:18:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLe-00043w-5a
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:17:46 -0500
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLc-0005DG-BR
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:17:45 -0500
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so7146525e9.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797344263; x=1797949063; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=KklnP/58fcSbPYnTssZNOCgM6DCi0DVBVswUG5eTC2U=;
 b=dEW6ocNdLIxNv6RCbt4cyJAi00/oRcnXH5WvUFv1K54S5ZDYpm5fXk/ROQqJ3Ic4gm
 eSm1JNZ8KDAg99MpF4fX0NblNIRJV6sFRQIoTfJYOdfOIbK0crj5EbMQBCVPTyF3qqaT
 tcb7g0wdJPy3ImRrziOv+A330R29sDWkfbpQc0XFiBYzDRe17G8bWvmZIdd36IGE1mpD
 zk1TO266OIZvZx2q95nqiiG6hVKbgXEculqosLNy5X39Y6NaGS0wxC7sRVSq+CaymTqC
 /GXTrhKyh9GsQx6Y5/Hsvf9HvNqMkgsTHaLNemBALtKJYoe6sy7F02xfbkTwiy1XcEOr
 jPaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344263; x=1797949063;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KklnP/58fcSbPYnTssZNOCgM6DCi0DVBVswUG5eTC2U=;
 b=0vPdgHcSlhhpIqSAAF2v8r+aKMAiGi5OD4ELf/qkNv6i5NYNXh37cPEUinGm5IbrCK
 VObdloIIh1Y9nYmEHhoZiPl+TwCA2oFyTmExYmtdZXCOzNk7x5BhQT2IzTpNBTYYjwXr
 Wck6WvBSdjv8We6xbCoxUghM20a5JRIV25f365lHWI8e2coK0yC87GM/TGuqSmqUUOJa
 FjM/6yYpQxSj1yL0Zy6M9fPRz3NdIxNFbZtpEvPaFCYDmrpQ7jpoiLAszVlbjfZH21HU
 eQACYYnAOpfT450R3N6lG5D6nHlW+v8jGbr6j+5x9ZXgoRwwuseFzO0IZCRpCHClRbCC
 B0jg==
X-Gm-Message-State: AB4q+uF/YkHGnljgeiIOk5NFcVkdd2QtVWPr19TFARYkk0TJR/r3EWYd
 9y1+ywEGylCpqs5hOn49V4eSUolGpcszkNgBQoeEDrLw4lpM2lkHlSAK/6GIdCU/f7RgL1EAAOo
 hhUW0mu8=
X-Gm-Gg: AZFdTZdip+pdBEddFrAvJVFT0WdSAZd8xyYxtNEYNTjV8zlTTgjQn1ea1NST5AwsuXV
 LsST1gdIyNYUZYoCvq+ZxdeAYR1+KO/G8X6Lm3u0H9dsd9QSyTEXQbZiUL84hcH/DJbtmYt2+gZ
 FLbDT/9YaN5KPPNXlah4/0gJwvJB5q7rztVeW4irqqIm5dlBfV05Iv9PRRymzQOTxcRyUfDd7hy
 FSs28JRwuUZRXRBhlXFsi+pG0hJMuaGsNHTnG0xBo31vVCuR8ihhpAFJolECn1kuAjh2Sz2v2Bm
 66q6ahWeMKuNMcNvqO71KG+I4THoQP/PeLgQwKNaelf4An16TM+3Usr5TOR+36/nQgC/LmHhIPe
 ewqRFYBE4zZFd0g7Jl6sTDuTLmyiDH0TIKUAuR/+91I7dr2C527FphCin/43BY3zYDEvu3tzcWy
 D0LyGm9GJeohaUKG2FlrL9aYsmCShQbDijAJNotFQpgtUe9qezPnP14ySQLyueGVgPHIfY00O0W
 NczvbGhaFCabIPCka1HtynCfGyF7028v5iQhPu/PvjmWV/dw7HlTg4i5lKUCd4AGJEKZi5jTQvg
 hgkrtRiMVKT9Lu6nREZw9oviRscI6dZUxl06ggH0PQsVGTGYSIbr0lxEywFNc7mHrgVvfeJB0UK
 gVf45kWqM5TsNNG5i7a2t8Qp/3QRhICYinyqfNm2zYcXnoOSLSbidb+7dL8/4Isy7EL2+6c/tES
 iSpVZqkU9zxzCnMOtOgiFgUIYaHuLdA6MdInZBmPHE139eBCSvRdw=
X-Received: by 2002:a05:600c:310f:b0:4bc:450:d973 with SMTP id
 5b1f17b1804b1-4bc3689add8mr175361885e9.13.1797344262949; 
 Tue, 15 Dec 2026 06:17:42 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb891csm53949185e9.3.2026.12.15.06.17.41
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 06:17:42 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@linaro.org>
Subject: [PATCH v2 06/10] hw/char/pl011: Factor pl011_xmit_cb() out as GSource
Date: Tue, 15 Dec 2026 15:17:30 +0100
Message-ID: <20261215141734.52419-7-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
References: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32b;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x32b.google.com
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

Implement pl011_xmit_cb() using the FEWatchFunc prototype
to register it as GSource. While the return value is not
yet used, we return G_SOURCE_REMOVE, meaning the GSource is
removed from the main loop (because we only send one char).

Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Philippe Mathieu-Daudé <philmd@linaro.org>
---
 hw/char/pl011.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/hw/char/pl011.c b/hw/char/pl011.c
index ba589a6d7b..2bc7d1fb06 100644
--- a/hw/char/pl011.c
+++ b/hw/char/pl011.c
@@ -226,8 +226,9 @@ static void pl011_loopback_tx(PL011State *s, uint32_t value)
     pl011_fifo_rx_put(s, value);
 }
 
-static void pl011_xmit(PL011State *s)
+static gboolean pl011_xmit_cb(void *do_not_use, GIOCondition cond, void *opaque)
 {
+    PL011State *s = opaque;
     int bytes_consumed;
     uint8_t buf[PL011_FIFO_DEPTH];
     uint32_t count;
@@ -254,6 +255,13 @@ static void pl011_xmit(PL011State *s)
     }
 
     pl011_update(s);
+
+    return G_SOURCE_REMOVE;
+}
+
+static void pl011_xmit(PL011State *s)
+{
+    (void)pl011_xmit_cb(NULL, G_IO_OUT, s);
 }
 
 static void pl011_write_txdata(PL011State *s, uint8_t data)
@@ -654,6 +662,11 @@ static int pl011_post_load(void *opaque, int version_id)
         s->read_pos = 0;
     }
 
+    if (!fifo8_is_empty(&s->xmit_fifo)) {
+        /* Reschedule another transmission */
+        qemu_chr_fe_add_watch(&s->chr, G_IO_OUT | G_IO_HUP, pl011_xmit_cb, s);
+    }
+
     s->ibrd &= IBRD_MASK;
     s->fbrd &= FBRD_MASK;
 
-- 
2.54.0 (Apple Git-157)


