Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C052606A32C
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LtzLhDcP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSJz-0003qi-Sc; Tue, 15 Dec 2026 08:12:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJq-0003lZ-G2
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:11:51 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJn-0002HP-Oe
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:11:50 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bd829e7984so7364045e9.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 05:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797340306; x=1797945106; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=sy/Q3pls8FK6JQ+M4RCJ4pMSRLhzed+AnQJ72vVMgk8=;
 b=LtzLhDcPCeLx1maXwjBey2zUMRpx1ISdONFaB+SIXPwyfXOt0wi0SNHsBtLyHQFbda
 jqUI2ktQHRXAqIx1dJd1mR8ZYqkKPfwUiMd1uGOJzDuq0N9yroycGTOcBSv7plubBdaK
 Iwsb5oR0xdD2lB/zQlMyM3IQrK07v7DUZVAc4INtAYR4Ez/D5/w/iOkIw5iwqbCLS/k+
 H6Lh8Cp4rLTukJ0IJNhQxni0JL8HpykNKzXo98GhUIzftrRPEn6pphB9q/4KWhBjA8wa
 L8hfXFk+ScYacRIUNCYlgY4SH1faU4g6kO7xGQT86I07Wm4KdWCwpsiHtf2paVZscmh5
 zesw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797340306; x=1797945106;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sy/Q3pls8FK6JQ+M4RCJ4pMSRLhzed+AnQJ72vVMgk8=;
 b=p96au/Qslmi5CXd+I59zVyYZsokXwVZo7NtcdNxx4Dey/DnT/IaHyjzbSkSnRl3sZL
 54bAQIt9dI8a/hiC/Ut/cYCGuOKdVxJT1FOUEMnWD4E1jc8MrigretXAP5s6STvgYKBw
 eUzIvUcTI0zmf4EHUXvDci0pMxXEm6vZTs/RlqC3+/nfH32kvlqgr56PIpXKJmuY6RvP
 +b9dGHCgnCJCRy46UIJkrIip9g+vNmjZrVmI1PGWI7D9ZnISPb4lpHWREQE+ywZM/IKk
 AUH/fD8B3HRx+bCoJ7qmq413ZBMrDshU9okfdxZCdzhHFDuctr4mk2WU7FPGL7MManF1
 JhvA==
X-Gm-Message-State: AB4q+uHtHjJXHeJXCMiFl2oykcN9u1H3bDQKf2hlAQ/1AcJ2LjA0iC6/
 QyWGZH7QcVjT1RO7j1/JPRXo41Dxp0kLjoA5y3ihYD5Yq0nlf0NX6mdC3JAsx1/YruIj3JTNYV1
 6UZz/Zp4=
X-Gm-Gg: AZFdTZfIoCWbYzbuO7fqSnFcCrIiVKlxk4J1hWoZf67dyM27+i6pKlLWFCxfv16+Uz2
 9JsU9ViXp64lPWOdlSR0gp72HMRmZiLXQGBfk+oiAzPrVI8sHZJ2ULIE8EQtdxBpCgFpKowcYK+
 P0xYRj+JAH7/XyjEY/2YZphxc7GgfQlUJvbZmUMPB5Bi3aqma92M5GxUli16MFu+1vDLR2kXTtT
 if6MF0M8HBUl1V0NOHBTQ3bxgKUvCIsZj4FQZneNiTTvT5npVbN5H0nVl/1bVJ60mclzSDarri0
 S1CA3OtVfWuxVWXyMk6a45uoblJO4EpD33NVid8ne6qfYcz0nTRgb3Xu8eXXC2ZlckSrlq7CaVp
 rxvEZ9oc1YSdokbdb4V+4TfIuFydSercJmmjIW1l/pUlFlH1xsJF/kthJsgn3Ki43QWZTOjjF5k
 LF24fGVJ5b/FNvdThp2rSqM/+tOCfKm9AL2tbBRQcH2hqBybjYaMAep+AwCF1pOjV/ez8Hs/XIf
 v79eDK6QFakRxlyusVkLh9TOAOeL77hwqcuO92k8VKKJIKW/vW0OERYtIyUjysXAHWDFZcT7INj
 3wKTaHrhOEKjjYRSPoKX6ycikTPSGCddxkbvncDNuETZ/Yevz41dqTCR+qJs7b7gLBoe3IxiYeD
 1hbb8WE32++lJn7l8kNjCwu/P/sxRg6lJkmzlHk9SymozFgEyzem5n3rjWUI/E1L2OZ03z2koai
 pNmbVnn4ny4THLpqFYaIFCiElJ/aD/mu79NGvo9xQz7tv8jN8DqXU=
X-Received: by 2002:a05:600c:4ec7:b0:4bd:9129:6748 with SMTP id
 5b1f17b1804b1-4bd91296b26mr9416135e9.13.1797340306264; 
 Tue, 15 Dec 2026 05:11:46 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb8a17sm45105065e9.5.2026.12.15.05.11.45
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 05:11:45 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@linaro.org>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH 2/8] hw/char/pl011: Add transmit FIFO to PL011State
Date: Tue, 15 Dec 2026 14:11:35 +0100
Message-ID: <20261215131141.45430-3-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
References: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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


