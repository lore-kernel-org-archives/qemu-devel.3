Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C8B606A32D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mFHhBmTD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTLv-0004AL-HD; Tue, 15 Dec 2026 09:18:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLi-000456-Kv
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:17:51 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLf-0005EO-OE
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:17:50 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so8361175e9.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797344265; x=1797949065; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=tBbtlF1mLqyDikTTixlg4N4lTLSWgeOLXxS+h/ELDLU=;
 b=mFHhBmTDuEAupzOghip/fYXwEqVsTnofy0+IhiWEQkCKCnNeEsuvgSopa44CGNtelK
 c+Z1D7zKLT9OD9QylKrMjX1ERQQ5cCjONp/ORoAgGAvQWcJzud0miOh4jlPjPbV0j21X
 Oig168qo3crJfil1dkTUMbg/ZUe2YNJX5FaMhFUfNYi1eOxikUUXoD7vx3xibKgDHzu8
 2dcZzCahuC1O5zDMVhVSp/Hl26C1qFpDfIGN34rCcAj0QvjvS8Pxpf/xNLD7Cx6/A+lb
 COkvGRSg9SWKG2wh4pOmd9m0xRQ6LJOyM0vycueIM8YRhTZ2GWzf2Y8Xxs4YhYSbP8bk
 64HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344265; x=1797949065;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tBbtlF1mLqyDikTTixlg4N4lTLSWgeOLXxS+h/ELDLU=;
 b=JtOxVcLpPvxJOxe+it2nl+5pS9QeoRNi+7w4Lwc5HXuboYVAFqQbFW0pxITzo8WiJH
 lxT88NnrcIV2vNVbdFeJgRWSHFV30Qi3U/iOitpXFRzcgkZ64yGRPQ74ztdjPgUZC4zH
 df7EsyrBHngzYFAQFGC8wqnDXUiN/SmSac4jzWzm7BV6EGherlzYpQ8q3yYBdxEi+3Vp
 3YLPYI7PUoNuF+nRkD90L3SraQwWpHtpPlDbLoCl1UJZXH3Aa0PKdpXE5gk3Y6fOsne/
 Lhnzjh2GzKW6TPg2DJJ8q1RVFhweE843zADsP6xwJZp+bN4jtdqWisE0XFdlz81TAen6
 arTg==
X-Gm-Message-State: AB4q+uHFHtUKrwDPds/EdNBfSGnt+kQTW6lm/fELo/SSmjKS9Zg1Fm2m
 0MgDDTL1C6o6QczK/E7sHPwMlPro5+7vofTveG0Hj1nJSQUnO8xSeWD+LAjT5ha67nRya1rgSsf
 3zQqdu4c=
X-Gm-Gg: AZFdTZdc9LTcHK1ekRFgVNLbaBHth3CWnKXRP3hKZWqqMRlGH9MCCn/EeX/SNk3jd3w
 9h6//8gGNpf9dJzV/GaM2Y2qMIZ1mB5yertNRNdGErrKu2pwQGfDrUkRAqD1FNCxGTDouQfcGKD
 XKGejdW5pg6iHnSdU/alYBcLcH2/jRYBgUofB4mCqmCNIOROkHrZz/hyCh+aONvw6tgUfNVQ8HR
 WyQdDjtEa7ssCNZxP4LAhQN1GEvXdJKNjObeaLb1tvCrV7qAsoSma3P2DxOXpqSNXZns5zJmaP1
 jfj6y8N8qC1rXhkjx+/Mu7p1/NNEt5xWFgq3tkAYSlFNn1m7JtJybzYu9mK8V8sYsSAD2O8RSRR
 4jd1PUWkoBs52UJGGmw0/3yrwWuU/tWV1NGyOLlXgZTLQeL2y4LUH6+Rvq1d4tyK2zoLUmPPcCW
 3Jz/tDH/LUcGYN6sQH0pRx2fLXDWJ/ruaQwGl+Ie+n5SGhVs9PzboOEmzOolxfz8XtVpXFfO2JF
 s3Pp5tXDt2SAaWNWCFIxUUhkbnNuzompxmKuXr/WpK4jcw0RHqQnzant205KmOqJ/+DJBX7TcGs
 pZCnmqcuL4ZRGiD7J5XeaOWmI0XYXAIxKe41DqGYpq4AK2MiYBI4yGMcfQCPHcnGv24VVCBwX7s
 xNI468ISgeWOzOkwco3F32GCgT4uD6rfT6xSKOJvVjmns6OHqiP5+crSKbE7IpN1MstheuSD4/E
 MUeiG8NNd9MhoQWxFCFqyxCb0AvkqQYegdggm3UDJySfbvThXwQIk=
X-Received: by 2002:a05:600c:350c:b0:4bb:6a5a:7839 with SMTP id
 5b1f17b1804b1-4bc368cb0f6mr178737745e9.34.1797344265615; 
 Tue, 15 Dec 2026 06:17:45 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb891csm53949185e9.3.2026.12.15.06.17.44
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 06:17:45 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@linaro.org>
Subject: [PATCH v2 09/10] hw/char/pl011: Drain TX FIFO when no backend
 connected
Date: Tue, 15 Dec 2026 15:17:33 +0100
Message-ID: <20261215141734.52419-10-mohamed.mediouni@linaro.org>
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


