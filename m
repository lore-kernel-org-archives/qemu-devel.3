Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63324606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q6Eu088l
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYr5o-0001IV-5D; Wed, 02 Dec 2026 15:38:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4z-0000je-9M
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:32 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4t-0003gP-Bz
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:26 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8a06cc097c7so8016955b3a.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243839; x=1796848639; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tqvmxHuZ+CfC7tXzUpstqD8NpGvOUGcHWelBMSf6nBM=;
 b=Q6Eu088lCcXH19sCDCGIBrXmWHixRV4QQ9bAMeAxsS/x0JN6UrXtUAPSq51vEooSpL
 aGMbVkhE9uyEaHlb2R1WDBazBpxHhwzIJtMRpeJgEht/zwmmWioT9Tz6H4M00pRxyQzL
 ipfg9gg51qiObeYNRkCVOGeU2IJxkuGzYFXKWFCWyFMxHe3BYvvZ+tobGC7V8DAa/MXJ
 bNVpXmWoRKCTYtL3wjK/WkdY53kPUVqxD143UbMHVHVF2YWaUVfr3IqZkSLneCor1B3O
 rq+UDTLbNPTxFEdepypNfYhVGxwJLj1Mjo57I545frZMxNSQoHhXe7uw1vg4iYw6dkZx
 jr+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243839; x=1796848639;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tqvmxHuZ+CfC7tXzUpstqD8NpGvOUGcHWelBMSf6nBM=;
 b=u8y6Nq03FJZjaW+tRjXYjQhdJG869lSmmQQk0YRxhsVOoTeouozpC0zHEyEJWIaRcF
 YImabMgtrQFpXbbFETAXLJHxHHS0AJL8+YxZ7mmJE8oUKJjK4+IVNO3YmsTvR9MTBxnm
 OAS01E90/CS7XScA+D/+1Jt+Ujhv/wQW5eLQIZL08o4lXTGwb5i1DM5PrEpiXyUiZ23V
 CvpwJo8XpSQBNKnNFBY73m9tfuEb/WP641Jo8zzTV0WPn6YFydSU0XoaNXot2HLuLccv
 rmMGwTx/k28sWMUik//d7GfLSSlN2UpY85xMS0RE7NCelwHhdYrIWT4uV13DQ9gNXU+q
 QR4A==
X-Gm-Message-State: APuU4Z/pVPqxW34sIOmVpkhiEiwcrLfqkIYq4u2Rf+B+8yc61L6+NFTc
 Z5SAE6u6Zr2Jd3FTM6F5CZ9lCFBZ84pIeREDmreKRG7YLZHRY9FaQs1g
X-Gm-Gg: AZFdTZfbgrfGQfL3huQZsueMv8QbHnlZ6tTUeOInhB5d3pIUEjIvPL2zqMI+q4Voh63
 AHBaZCynV0iGd2zxSmO8cNDaKEvqxL8gwfhjS73o4lNVtVhez5Y/xO8xU8UiZy0iqL4zzw9Nh2f
 ty1l9lMsJmDGU1gNOirYvFlZ1D0veN3rm25BN2NTi2wjZvh+4V81zKTqaWBVgiSqvRGcReCVwBE
 z24ZghYrdOrk6wsYBwTTwo6eVUpRC2mnRPf8O2/Gdy7euZpAKbb9bhiZ1cwmYnXNtXQoyKVT75F
 v0YZ2cXC3pKHDXuk+MYIO9IvBxPmcd5byyYDY5KsNVmo/nu0106FMGJXZrasPOA2wWH3jL0NPxI
 YKeNXlloGtvVDDMIA0iFxZ6cznysy1IH01lDqxRlKxQd/ryC701K+YxOzC7/8PVZbUHvNBkaNnO
 UIQL57gatSkmZ4sUCvlA4xMPo8iRGhqayKU4W6luOyQ0F+cA9psJ91QRLHOH9gWlSEf4eRHRPeW
 I7p8NGWYtLwpqkE+MH7HAPW+a9xEtkzTqxcDMX4t8mPT5o+1McrL6wtwLiAfrs7+Ec/7A36Qz/j
 ABtwJrU7LUyWfWdk1Wq8F50d6KBKoI2vBVqw9mDOTozvnbxvrD5sUS3bzDrMYfrFo8rDUkSUWSf
 YhZi24H7liErgWrQ6NSnzn1Ro8sDQbg0=
X-Received: by 2002:a05:6a00:3902:b0:8b4:b88a:c2d4 with SMTP id
 d2e1a72fcca58-8c87d51b319mr46236610b3a.59.1796243838982; 
 Wed, 02 Dec 2026 12:37:18 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:18 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:12 +0000
Subject: [PATCH 07/15] hw/display/jazz_led: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-7-5a38ea0f926c@gmail.com>
References: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
In-Reply-To: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 Aleksandar Rikalo <arikalo@gmail.com>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42c.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
jazz_led_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/jazz_led.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/jazz_led.c b/hw/display/jazz_led.c
index 84fe105840..d21c7b0dd0 100644
--- a/hw/display/jazz_led.c
+++ b/hw/display/jazz_led.c
@@ -287,9 +287,9 @@ static void jazz_led_realize(DeviceState *dev, Error **errp)
     s->con = qemu_graphic_console_create(dev, 0, &jazz_led_ops, s);
 }
 
-static void jazz_led_reset(DeviceState *d)
+static void jazz_led_reset_hold(Object *obj, ResetType type)
 {
-    LedState *s = JAZZ_LED(d);
+    LedState *s = JAZZ_LED(obj);
 
     s->segments = 0;
     s->state = REDRAW_SEGMENTS | REDRAW_BACKGROUND;
@@ -299,10 +299,11 @@ static void jazz_led_reset(DeviceState *d)
 static void jazz_led_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->desc = "Jazz LED display",
     dc->vmsd = &vmstate_jazz_led;
-    device_class_set_legacy_reset(dc, jazz_led_reset);
+    rc->phases.hold = jazz_led_reset_hold;
     dc->realize = jazz_led_realize;
 }
 

-- 
2.53.0


