Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42FDD606A322
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QjmPnjLJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTLt-00048E-8d; Tue, 15 Dec 2026 09:18:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLc-00042t-Ek
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:17:45 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLa-0005CP-IU
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:17:44 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bd8494aa62so7357485e9.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797344261; x=1797949061; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=sy/Q3pls8FK6JQ+M4RCJ4pMSRLhzed+AnQJ72vVMgk8=;
 b=QjmPnjLJ1ex07LUIVWp9KInN57WJJxZ8fAMgKZv2+bY1ZDKElxmq+o41dE9/HKxsfq
 x/e8j3GnWb0KgSX2+DJtVOfdlyt8jTM2dkIwVtR7x0KB31vREQvS7iABfOACW+S9cJJ8
 MrWVJzotOAVFApf6zKMskCWyRAQThnPCQKASUTVpcTcUeupMoh7HbdppB/6aMQPjal2a
 uLt42RIP1jfM4B3tRgk2dIvcd1XJ6C8eqE6z8jahnMqeiH7c6J3GdsPiCsfFMUqWU/oL
 BJKwzMH/8xnB54pDR997w+CGgjeGtX3+ear6L1WGheX+LZAgUilwTzXPmK0NVGaR9wu6
 cn6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344261; x=1797949061;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sy/Q3pls8FK6JQ+M4RCJ4pMSRLhzed+AnQJ72vVMgk8=;
 b=ld+q9xKBakwPeHQu40eLEh9/vKDu0LxpBni7j75fKOVjGAaxKfYb8y0YLzviIYEO12
 5aHtpy+cgw82fttSLhCKCP/VHyCWs4T4OThQpHoObsV3Crc3lanCWPNWQOVZbL4Z4pXL
 vrvM93Yut+3AtjSyxJBwS7fJqlC13e5J83DrNO9DTZSv9q62t/1+gQkRvbalQS/O2Cfd
 wb75iBG30el/Y9ZcutG3iE3yyPTeFxbW3Da5iSW0tIH4dp/LVzYJoxtKlojItYyZXFcZ
 2WD20n+isrewKuMCCxszMH81PtAwG2aAqtO7EYW2duyJ8PcgZopuYnJy54HRX+e/Tt7R
 KvVQ==
X-Gm-Message-State: AB4q+uEcKNyTq5Ig5GUSdzYea4a9vDNSsHQykvQLGaASdpT185W500Qw
 OO48JoTlGVo5Zeq9XM09r50h7YRmljyOwckuRfZVaXcnUdbi+JRzlHYkNp4V7vZZOPvM1jiKqRq
 ZCKZF9lo=
X-Gm-Gg: AZFdTZeplS7eWE6SfQBIunkJiWgxdC/r/bJd9BTIuE3e/Irk90utUO4rgpYppgRrUQP
 Q5uuXXJ6OfKdRrWfiSAriiSN+UGDpzJe/nNWxdIvgv2CuQBN5SjvPofySE5ngOpjVI2bXOdtjAU
 2qcyuaIsG2fecuDXd/AnmzHud67eV9OMExflfHPr0FkUbRZRFF7zNWFP4dAN2WZUlquVQywqNrc
 CQLUDviazF6bG+D+AzeD2jnSHdm1w0gN90763YSoR5HAoATsOrOOKSoL8CgmfVdPVKnlItEy6hD
 lnwBqztv8fPYDcZgRAO7ZDSW5PUTrqWvnM4iQ/IcWYcjddGvuSX2U+wCxW2E3LdvSZfkh5UvXNG
 gBZjyYcixSEOHdMqLMcnAnbjLr0kY8zugfH8jvlPMJD3/bg1QOlbcxvwbi42UXTeRCoWYTUmsMk
 S7Ao1KtqQVkWvkgcrvM6T0QrtRNYeVh4RBLrtW8W4czbwivHgagLj6I1wS5kb9r0KX6j7QKh01D
 q7U7mT4QfsA928Yw1MM7ewpFUcelLQEzGZAux41tJrcqPARNBD2rmfgElgPbRTvF4EoAb2NYCNZ
 LTjovqsnosoZ2rbMkU8yGo+yu5lZNacWFGMp0uN82CXGTGEFZKfl1pJ9onGrDm2extF+g04DtUM
 Z9rH1J5frunlva4f0J6kElq1ArQqBne9T+yIuWrOr3kgROr3nJ1RcixCfo4W6ROsSXwx+zwztho
 MjgZidfzpHAj/NnO0zQ02muykV86JYNpuw8S5IkYrvZWeFx36dH28=
X-Received: by 2002:a05:600c:3ba7:b0:4bc:307f:e98e with SMTP id
 5b1f17b1804b1-4bc3687864cmr163808775e9.10.1797344260804; 
 Tue, 15 Dec 2026 06:17:40 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb891csm53949185e9.3.2026.12.15.06.17.40
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 06:17:40 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@linaro.org>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH v2 04/10] hw/char/pl011: Add transmit FIFO to PL011State
Date: Tue, 15 Dec 2026 15:17:28 +0100
Message-ID: <20261215141734.52419-5-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
References: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x332.google.com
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

In order to make the next commit easier to review,
introduce the transmit FIFO, but do not yet use it.

We only migrate the TX FIFO if it is in use.

When migrating from new to old VM:
- if the fifo is empty, migration will still work because
   of the subsection.
- if the fifo is not empty, the subsection will be ignored,
  with the only consequence being that some characters will
  be dropped.

Since the FIFO is created empty, we don't need a migration
pre_load() handler.

Uninline pl011_reset_tx_fifo().

Reviewed-by: Alex Bennée <alex.bennee@linaro.org>
Signed-off-by: Philippe Mathieu-Daudé <philmd@linaro.org>
---
 hw/char/pl011.c         | 37 +++++++++++++++++++++++++++++++++++--
 include/hw/char/pl011.h |  2 ++
 2 files changed, 37 insertions(+), 2 deletions(-)

diff --git a/hw/char/pl011.c b/hw/char/pl011.c
index 5ad9e7358d..04b69c4a36 100644
--- a/hw/char/pl011.c
+++ b/hw/char/pl011.c
@@ -167,11 +167,13 @@ static inline void pl011_reset_rx_fifo(PL011State *s)
     s->flags |= PL011_FLAG_RXFE;
 }
 
-static inline void pl011_reset_tx_fifo(PL011State *s)
+static void pl011_reset_tx_fifo(PL011State *s)
 {
     /* Reset FIFO flags */
     s->flags &= ~PL011_FLAG_TXFF;
     s->flags |= PL011_FLAG_TXFE;
+
+    fifo8_reset(&s->xmit_fifo);
 }
 
 static void pl011_fifo_rx_put(void *opaque, uint32_t value)
@@ -584,6 +586,24 @@ static const VMStateDescription vmstate_pl011_clock = {
     }
 };
 
+static bool pl011_xmit_fifo_state_needed(void *opaque)
+{
+    PL011State* s = opaque;
+
+    return pl011_is_fifo_enabled(s) && !fifo8_is_empty(&s->xmit_fifo);
+}
+
+static const VMStateDescription vmstate_pl011_xmit_fifo = {
+    .name = "pl011/xmit_fifo",
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .needed = pl011_xmit_fifo_state_needed,
+    .fields = (VMStateField[]) {
+        VMSTATE_FIFO8(xmit_fifo, PL011State),
+        VMSTATE_END_OF_LIST()
+    }
+};
+
 static int pl011_post_load(void *opaque, int version_id)
 {
     PL011State* s = opaque;
@@ -638,7 +658,11 @@ static const VMStateDescription vmstate_pl011 = {
     .subsections = (const VMStateDescription * const []) {
         &vmstate_pl011_clock,
         NULL
-    }
+    },
+    .subsections = (const VMStateDescription * []) {
+        &vmstate_pl011_xmit_fifo,
+        NULL
+    },
 };
 
 static const Property pl011_properties[] = {
@@ -652,6 +676,7 @@ static void pl011_init(Object *obj)
     PL011State *s = PL011(obj);
     int i;
 
+    fifo8_create(&s->xmit_fifo, PL011_FIFO_DEPTH);
     memory_region_init_io(&s->iomem, OBJECT(s), &pl011_ops, s, "pl011", 0x1000);
     sysbus_init_mmio(sbd, &s->iomem);
     for (i = 0; i < ARRAY_SIZE(s->irq); i++) {
@@ -682,6 +707,13 @@ static int pl011_be_change(void *opaque)
     return 0;
 }
 
+static void pl011_finalize(Object *obj)
+{
+    PL011State *s = PL011(obj);
+
+    fifo8_destroy(&s->xmit_fifo);
+}
+
 static void pl011_realize(DeviceState *dev, Error **errp)
 {
     PL011State *s = PL011(dev);
@@ -725,6 +757,7 @@ static const TypeInfo pl011_arm_info = {
     .parent        = TYPE_SYS_BUS_DEVICE,
     .instance_size = sizeof(PL011State),
     .instance_init = pl011_init,
+    .instance_finalize = pl011_finalize,
     .class_init    = pl011_class_init,
 };
 
diff --git a/include/hw/char/pl011.h b/include/hw/char/pl011.h
index 5695787650..e806cf97e6 100644
--- a/include/hw/char/pl011.h
+++ b/include/hw/char/pl011.h
@@ -18,6 +18,7 @@
 #include "hw/core/sysbus.h"
 #include "chardev/char-fe.h"
 #include "qom/object.h"
+#include "qemu/fifo8.h"
 
 #define TYPE_PL011 "pl011"
 OBJECT_DECLARE_SIMPLE_TYPE(PL011State, PL011)
@@ -53,6 +54,7 @@ struct PL011State {
     bool migrate_clk;
     bool logged_disabled_uart;
     const unsigned char *id;
+    Fifo8 xmit_fifo;
     /*
      * Since some users embed this struct directly, we must
      * ensure that the C struct is at least as big as the Rust one.
-- 
2.54.0 (Apple Git-157)


