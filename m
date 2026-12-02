Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5DC606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oRa2y7Yt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYh3k-0005t2-MD; Wed, 02 Dec 2026 04:55:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3h-0005ns-KO
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:55:29 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3e-0005cw-QH
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:55:29 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8c6c06b3321so10168879b3a.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 01:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796205325; x=1796810125; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PcMSQgb+8bwF4AhRq3UBSSC+m0fHajGFsuy38d5eQTQ=;
 b=oRa2y7YtMgIoJZknon4g3VTnSA7jptmOjhg7ogMCQSerL0EC3HirXb5x/44hfm4DE8
 EYuR6ifBC1T3aK69EqrV99dDaDZWO6EykJIrkQR3lHIIbo4Abc6998heshVw7ZN+K7dg
 FOYuoRKEtHvjmgf8+YFvfZb3fx+633Sh90df6iz6ZZX5L+WCtBqIvTwTyyYdl0qZHeKB
 kS2RkfVQpkFV/WeKIIeW6rczL1t3ekok/TmsX98xqROrhU1YIhtxFKUXLSC68nrelItR
 uQ3IMIqgA0qhHi9FFZUcYTY613ohv++sRkC2F3M9xwD7ZJMNx34XQ6fo2GEwfRJWo80o
 r+oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796205325; x=1796810125;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PcMSQgb+8bwF4AhRq3UBSSC+m0fHajGFsuy38d5eQTQ=;
 b=Id2/dcc47Q2zVuUNQE6GSHUmBCJs7hqQjHl+WKhXzfEGnJ+6eJPMgkbp1kFMLzqQja
 IZzNGIpd61awUudF2wYcFM53fGXqCzmMPJCmCesF+4N8IsgSaaA0jCzmRRGQH6J4fXhK
 pbN6BbYsLEJubzmvY62ifSpJvlmVU977hv5yMCJ72X0b/wxX6Te04z/FbjJ5OQ+4YAiL
 8cb4SD1nkHXZubn7OgZ4aWcjXokh8QlMxT8M7eZ/vz+FVVmwo6QTC4WM82p3FWBt3LDR
 nUsmUn65GBmpdMArKzNz7AxtrE1BKbncHEtPKJtz8AVHcHV31H0+33yhEu6+lIE+3rT6
 yK1Q==
X-Gm-Message-State: APuU4Z+FabgcIjxPIevw25q+mQXCreGc1LUuBazwl+m8PHxoQmqHJT0D
 jRJYBPoXKeVBxBek6towrH7u7KAAnXmm4688YL477Co+MEfHOjqDGzQC
X-Gm-Gg: AZFdTZeAN7eS9bKV4cBVLhvVr8Dr2uwImBPWCFZxHyyntFomEvQnJPM9W/uGfR8EKb+
 NhduEpOeojH/vEFEqfzdNhDP+x99pMnAnPn4XxwJgs+ASN3mEEt5R9CDVB+5YjETK2Vw46fK6x6
 D6Yeitt2CVune8sknZcfwEV6ASYASk1j9uLZerNv1EOXYxyWYOcr2uQpDnHZ8bjouSdIPsuAzeh
 USOWW6IbeefKguj80RVhWheU6v712XlS2WS8EZzlcbRgO0JVDbchZhrxxmnm3MAbcH/SRcsrwDz
 0ZWDp+0ig+W75choS69CoPSIgQxueA0T8e1OSYKvEEKgrEqSC0rKh2yM4miraquhtzLohzun0Rq
 Os6bNSwLtCVyIOVxvuKiXhGwyHnE1lQsqB5X2pVp3v7MygpL1ldOBQ5qj0CDjlenCCDjvwCxv4z
 eRuFDL3fNKWKJF4ZIc3cFisSCtMJxnLhFgDk6ZrkcVsFsLTRLNH8JzvAHrp3eo+yGzQCoq/CjxR
 sJAU8RHhBexn8kPJ1CekDKhCA2N4MnrLjxIeEV+Lb3krZUV6GyeZ8AcboSu6HiL/NOH1JzrV8UH
 Eqlldpd+yQlXJSdV7I09pu6R9jEgy8EbbnahF+gVwPxmJv0/fu0BC7QZtKtJQo8KF7UUORKp/0B
 b6IivjgrKRsiePTD41A8ssXVFshBdMzM=
X-Received: by 2002:a05:6a20:a125:b0:3fa:2e9c:fc84 with SMTP id
 adf61e73a8af0-4014c15bb78mr45949225637.21.1796205325347; 
 Wed, 02 Dec 2026 01:55:25 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c86d821637sm21969079b3a.0.2026.12.02.01.55.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:55:24 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:55:20 +0000
Subject: [PATCH 08/10] hw/char/shakti_uart: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-2-v1-8-5e5744748015@gmail.com>
References: <20261202-char-resettable-2-v1-0-5e5744748015@gmail.com>
In-Reply-To: <20261202-char-resettable-2-v1-0-5e5744748015@gmail.com>
To: qemu-devel@nongnu.org
Cc: Conor Dooley <conor@kernel.org>, 
 Sebastian Huber <sebastian.huber@embedded-brains.de>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-riscv@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Peter Maydell <peter.maydell@linaro.org>, 
 qemu-arm@nongnu.org, Yoshinori Sato <yoshinori.sato@nifty.com>, 
 Cornelia Huck <cohuck@redhat.com>, Eric Farman <farman@linux.ibm.com>, 
 Matthew Rosato <mjrosato@linux.ibm.com>, Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Jason Herne <jjherne@linux.ibm.com>, qemu-s390x@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
shakti_uart_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/shakti_uart.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/char/shakti_uart.c b/hw/char/shakti_uart.c
index d38920a..c28d0ba 100644
--- a/hw/char/shakti_uart.c
+++ b/hw/char/shakti_uart.c
@@ -108,9 +108,9 @@ static const MemoryRegionOps shakti_uart_ops = {
     .valid = {.min_access_size = 1, .max_access_size = 4},
 };
 
-static void shakti_uart_reset(DeviceState *dev)
+static void shakti_uart_reset_hold(Object *obj, ResetType type)
 {
-    ShaktiUartState *s = SHAKTI_UART(dev);
+    ShaktiUartState *s = SHAKTI_UART(obj);
 
     s->uart_baud = SHAKTI_UART_BAUD_DEFAULT;
     s->uart_tx = 0x0;
@@ -164,7 +164,9 @@ static const Property shakti_uart_properties[] = {
 static void shakti_uart_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
-    device_class_set_legacy_reset(dc, shakti_uart_reset);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
+
+    rc->phases.hold = shakti_uart_reset_hold;
     dc->realize = shakti_uart_realize;
     device_class_set_props(dc, shakti_uart_properties);
     set_bit(DEVICE_CATEGORY_INPUT, dc->categories);

-- 
2.53.0


