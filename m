Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D9EE606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i0hVMqH7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYgur-0006f8-Oc; Wed, 02 Dec 2026 04:46:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguL-0006Tj-Vb
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:45:53 -0500
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguF-0004W6-Uz
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:45:46 -0500
Received: by mail-pj1-x1036.google.com with SMTP id
 98e67ed59e1d1-3b59eb092f9so1346368a91.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 01:45:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796204739; x=1796809539; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4Dx1+0NCERbeX6QqhtKK5WyaCqyCIXY66Hm33VAhwMY=;
 b=i0hVMqH7ZkZKD6DkMvwFn15PgUkl/A/wlx9byxLvnJCI3AfNzrB+RmkZZKyDPmqy6B
 J0QVAIH4CHYwubXt1CKt13ogXuhkrga0x+zLGCNqhHUVaApesrqjymd0CPmTYIsvza37
 Si0S/pyFprraG+fNjT5H7sxCQgUMVbgrCLjqdFRs5EJCN4YcDo/GEWJcpATdDFJ0tqjk
 cLjKV6NTBXc0aJahdt27/FfwG8HlWEQ7uuYyQDkdkr3AFv0vs5CdtK3fxlgW+a72FdC8
 rbb90NUVtGdLuC3ID+jioQltP2Gl8Kh+it2oMKudTo0xEe1ngi5hFRB5u368nPhT9ZU6
 UuCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796204739; x=1796809539;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4Dx1+0NCERbeX6QqhtKK5WyaCqyCIXY66Hm33VAhwMY=;
 b=uX1q/E6YIF0I1J72le8QqAtNo+KBVvXn52Q/zsHWlZ4w5XUZeIkd/8DkF9znsE9ZAL
 j7mfqDxloRJjWegHdWKTnMhOhvYZLpyPGORv0WxjAKGKrYqvSgzLFGxaleJMC37Na187
 VsLeWCXAspKoIYMtRaa0sYEjhzQ88llxUUjuCmRJ+7N83qJ8/4QepC6QXdIUacD6Y7tK
 OAYOdlkBAvIlh9m89GBobqjlkL78ExP0q4sCApWkTOKC43wOh4Pyp+Yjjr+WoUQoZytE
 uh86Qqm5ZN7/6NgoKICMTTiZZCtX+PuTr7w9SU1v84oAkk2yQP5Xr07RnzkTxjxlVDKf
 Vbcw==
X-Gm-Message-State: APuU4Z/eeJh/Cw+KcrB2yzfVHvklHGtQhA5P9t0nBu2euBWx2Vqc78mD
 b1ofvILhyDH18HN1RaQV2LwT/CEb51sCbIkhIXb+G8xIthk1av2SBGpo
X-Gm-Gg: AZFdTZc1J7pr9Y8py5+mwZo6zIRix6jX4fNrcU79RxQ2AqU1f23JYE6onPv7SE+ZIeN
 YnBAPdnWJsTYDA77gOYMJFSxNtL7lnWWVDbAWaD96WhuwaICbr4KJfZIObXqVgXNtbbs1awDxlB
 ncYVcgp72tkpEDYCYLClIoz/ql3ovVM1m9MwUYl/iYNgJoq+YdLk9eqR1TMdCOZR6U9gVoBJ9j+
 GSZRn+BxHnN3eTQ8jTTdWz6uQouNE69yQ08UneLoQAH7Bfi3t0PmDWu5U0AYk177y/vGd2mVeIe
 aJ++se1OxEok0FLqQVO+s3vmJZwDQq+EDGMbWYbYWOFoyUkKjXAwuDRIUB5EyTyuNmNrrPjNbY3
 M+Ywlf8kPlwri37MPvKI4KLFG5DtZ089gO8RTls/wWKMxrOGMVlYxi/bOEhprv4oPtMqfEk9ZVl
 hVyKmUO/ZLxwqRoyeSIz31K7wslRAhfYnM2JVDygjKaHswv8Xkqo4lmt1IJOEHjlym2PLnOcf4/
 E4IyY9bgAvvsa+AW3yk8DFbxowXFonuQk0x3YgmUC7iWYt8XhCq/Vb94uRJ/XC3xlNwu74ClKhj
 /Lu8EVkqNVKRIQwXwDs3uqWT3PowN8dgd5NywtNVVFqYqgUVwelkLQ94cF/jY18SwD8TI56Zf+H
 FGomdVd50NrHfjO/Vz0H/d3mkHWy+KB0=
X-Received: by 2002:a17:90b:4d89:b0:3b5:29e:11aa with SMTP id
 98e67ed59e1d1-3b5029e14b7mr11659830a91.43.1796204738876; 
 Wed, 02 Dec 2026 01:45:38 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm24414884a91.0.2026.12.02.01.45.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:45:38 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:45:19 +0000
Subject: [PATCH 01/10] hw/char/avr_usart: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-1-v1-1-4c01e5a91154@gmail.com>
References: <20261202-char-resettable-1-v1-0-4c01e5a91154@gmail.com>
In-Reply-To: <20261202-char-resettable-1-v1-0-4c01e5a91154@gmail.com>
To: qemu-devel@nongnu.org
Cc: Michael Rolnik <mrolnik@gmail.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Antony Pavlov <antonynpavlov@gmail.com>, Laurent Vivier <laurent@vivier.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Chigot?= <chigot@adacore.com>, 
 Frederic Konrad <konrad.frederic@yahoo.fr>, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1036;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1036.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
avr_usart_reset_hold() and calling device_cold_reset() internally.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/avr_usart.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/hw/char/avr_usart.c b/hw/char/avr_usart.c
index 30e135a..9a7bd87 100644
--- a/hw/char/avr_usart.c
+++ b/hw/char/avr_usart.c
@@ -90,9 +90,9 @@ static void update_char_mask(AVRUsartState *usart)
     }
 }
 
-static void avr_usart_reset(DeviceState *dev)
+static void avr_usart_reset_hold(Object *obj, ResetType type)
 {
-    AVRUsartState *usart = AVR_USART(dev);
+    AVRUsartState *usart = AVR_USART(obj);
     usart->data_valid = false;
     usart->csra = 0b00100000;
     usart->csrb = 0b00000000;
@@ -270,7 +270,7 @@ static void avr_usart_pr(void *opaque, int irq, int level)
     s->enabled = !level;
 
     if (!s->enabled) {
-        avr_usart_reset(DEVICE(s));
+        device_cold_reset(DEVICE(s));
     }
 }
 
@@ -292,14 +292,15 @@ static void avr_usart_realize(DeviceState *dev, Error **errp)
     qemu_chr_fe_set_handlers(&s->chr, avr_usart_can_receive,
                              avr_usart_receive, NULL, NULL,
                              s, NULL, true);
-    avr_usart_reset(dev);
+    device_cold_reset(dev);
 }
 
 static void avr_usart_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, avr_usart_reset);
+    rc->phases.hold = avr_usart_reset_hold;
     device_class_set_props(dc, avr_usart_properties);
     dc->realize = avr_usart_realize;
 }

-- 
2.53.0


