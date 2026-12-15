Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98AEE606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x5Dd/Ez8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSK6-0003xL-6B; Tue, 15 Dec 2026 08:12:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJr-0003mj-QT
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:11:52 -0500
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJp-0002Ht-Rj
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:11:51 -0500
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bd829e7984so7364685e9.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 05:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797340308; x=1797945108; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=KklnP/58fcSbPYnTssZNOCgM6DCi0DVBVswUG5eTC2U=;
 b=x5Dd/Ez8mIxuaqkA7mQbOZM42UqrSryS9SvNFpBgKb4WhfyH7JirE9Y2H2HtBvzrT2
 AixvJ7/4KrPclwzJ2XjheEyshr8cVRmiE8NsjXZM+LGA8yHzrTOKB3tCoE7tMLQzTqnb
 8JJk4lfuM2MSz73SGvghqGOKzQ9/zI626wZ4RjSijYC5VD2i49Kv85htv9r4yTrgro3k
 E/DFhg2NFPlJNtKFqm7VvkhhIAnnffCH3xTJSLlr1iSZaSrSiMmMe/IgSYg9/kZrHFlo
 nV4XN5j6CExM5pFhrQ3tHV8IkmSxSrRD9nEMB0Ir5WHVu+0BxDBXZTmyqRasFPHmKlLP
 LeFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797340308; x=1797945108;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KklnP/58fcSbPYnTssZNOCgM6DCi0DVBVswUG5eTC2U=;
 b=amDpuFEAaBA9i9JLV5FlVrKRoeERGH9BJZyNNBOjMwSp5bq77tTk7cw4sQXw0x71uL
 HbUeoZISLG0V8we4fyLy/0HMhznbMBKtmtqvvFDZomu95v22PbT5Wl2GcbKMpd/9z/C3
 qP2q0yGSgchmkHydOM7WdMtk3gq9Dk6QKFLxbXuN5iJk0iPgrhzobp2pRfjpe/0Z1260
 crCjKycIEOySMWg645XFS2XPrjuXvf3vzffypfsC/ojju5UX1dx+dH2dbEClXkiqEo1i
 sWx/sO+Gc/jHXy9ATRjz2SdFJVsrtp6/6tmD8GTeu3wj7RXqRDHTf1vD5P+ea/IFBd55
 3YIg==
X-Gm-Message-State: AB4q+uHpiyMRYIglHXnNmyMyyc6h0L1Rf/kWUtjzulgpmd3J3pm1hn6p
 +yEpck2KVLCtRZ5tL/JLFsGZg4HzXfgnmdzoC24k1DgRlfS1rft29vkLJ8bGTkbdGXW1NLDbUVp
 as2YbjTk=
X-Gm-Gg: AZFdTZcZgldQ7nREyS+Mu+TW7nAT3DdiAioLg32jf1YCSJJLzEcPS63pC91/D5dctP2
 ioxzurQ0EcCkUzHB1sU14JCddtWB19Ehmi2YuCHDbLx/L1iH8t9Ppu0DGG3ntTZL04Y02IikGZB
 Az1emCAiTdV/c2ry18E3+5tr7GbVqeQuHv/jqZzLuZ1YDFs2WS94lgGjnU71kIbWxEonVTOivpc
 gyKtcDqlpuE/u+4jDEilWHIKeaai1o0M5mqM4jJRCVZD+x6WiT3VzKWFLcyYAo+zGsd1qGr3Tod
 pEmouDqKTColYNf1qDhNlqpZQa30MR17cFFHZHnuXm14suijF/GIZBRQ2nCYD8zYAN7Ap07N9Sv
 RI/9JbQjw1ljH10cNDZ+W/K651TfRhzkjueZUTPrhBYc/hRGm4CEjf3uMzHymX1jfbQmerN0lq8
 4R5iu2a23dcnrHk+ag6Y38a2EUGKd52VJAHmthqc0jBPUaf+7YbhhHsNFXCBTBbenaQ3YmdDRC0
 MLX2mNCCOuGQheBOTQniqB8zg0I8fnXcWE/+txCiI1yqcRh1bt6paJvrfnQ+vbjF/LcL9wiDu8y
 TzWuWyU+RiphzLLjvUBMZll8P1H7qlCSeP6aJb7LDNKUa5h3gCfHpev1V3QHc1qWmh9652psOrh
 o4/tEIH8JU21VIdRAZV7b5olHQDQumcDNflxJd0/XCC5EefFJQJTQUV4Va4J9Rz2v0zy5TAb+Zl
 yMvkV2uPxYjuBPDfUxsaZlY7Kw5fNBJfXROFptfQ1On/1zgInZJCQ=
X-Received: by 2002:a05:600c:c44c:20b0:4bb:6814:7391 with SMTP id
 5b1f17b1804b1-4bd8c1d606fmr29906965e9.25.1797340308107; 
 Tue, 15 Dec 2026 05:11:48 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb8a17sm45105065e9.5.2026.12.15.05.11.47
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 05:11:47 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@linaro.org>
Subject: [PATCH 4/8] hw/char/pl011: Factor pl011_xmit_cb() out as GSource
Date: Tue, 15 Dec 2026 14:11:37 +0100
Message-ID: <20261215131141.45430-5-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
References: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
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


