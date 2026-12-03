Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B83606A32F
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bIaNUiEl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYz1y-0005Gv-Jh; Thu, 03 Dec 2026 00:06:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz1v-0005Eu-Vo
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:06:52 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz1t-0007tY-Rq
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:06:51 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8a594d313a3so8923279b3a.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:06:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796274408; x=1796879208; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yqjGifhtvGZ4CtKZjvGU0wpSBdohrtcLk/UD+6WW3Qo=;
 b=bIaNUiElvZAanpjvFT3Dn1pW5myjVaGHUj5EfCUZFIWtJ/EfbnZJWb8FprjaL8CLr2
 T8N4Lrbjw3YMeH7/Fpl+R/HWcTAx+y45agEr0IqQSDtSJRWYEH9Hmq5P/y6BX2CR+koa
 WHsQD8KqbYohpBeRh0obRp/VHOB0mAzJMJx7Lq5pn4JkTKZS2trxPNRP5049U8+UHaH6
 kW/SDDudyMKIU6enpbfbUPG/PTrKd+SCeWjiekvslULfdudZ9se6+AanC1Xb3ajMb47N
 RNJE1CPW3ujeNBfe9YWyvzc4Y8bY+xcIrWQAYfkb8TIT5/mtlf7a9Z+lC5Oj2VfTU3XX
 3uZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796274408; x=1796879208;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yqjGifhtvGZ4CtKZjvGU0wpSBdohrtcLk/UD+6WW3Qo=;
 b=LZKYUQqWUTl+gSQf/9f9fNJvR4hV681Gs57t6yMgvhn7FT1aRhYz3Jw4J1skLk3Hwr
 KqYN80o179wJWJmGhd3SxA7DjQ0y61YRtLA6APPFM91oCGTmqG7T+qWHTRGHq/rYMtOG
 EdZMDDjZS2YzirsMLb+p5IhTVo+YJcfhJvP7jwXSXQVHjE4nQtaktNxqV5sNjk3VU5Bj
 kDFM6tZuG8e8vgpNc9MtC8lRnzn4DFXehZRfOVxW+fpuhvEofhN2QEfu7IAYWn515tvX
 /S99GMmGb/cFIdZ8WrS63sfM80j8dEz6NQL5igpSyxarZoBLod4wxkhsXJJ9NmKZFPbo
 BjSw==
X-Gm-Message-State: APuU4Z8HK6bq352nhhlu08KgYHT7JPTaal/7Js2AitqX7kwamyDnF/+9
 q/0m+7HDkLzP+EjW2QoJy1P/Ak2M5iDF+ToyHtonftMpy6PxLPREisKixok60Q==
X-Gm-Gg: AZFdTZdkpgCGly9BRi6u2otFJOQ1o98KdI9HLa/RC0PRRuPjNNBWJfPDC8KHUIp8f+N
 DiUWXGb9RV5GnNVcwYobZN94NxSLFOsHNZbCfN0+avCKaLJZzdC1H/qcmBTpZF4BE6QE7/RDEoY
 acbumSHPszb/ibKAyWDy458aca1zIRBLj+Kf8Qa4Y9GKPg37Yr8Fd5Bswrc6TLEQxQXT9PmLHhf
 KkonkLU6hKOTchSvafznNHDxgtA8XGGUIoyAU8sk477d0Zv8MDLmBJSIEYpoP3aWSydVHRyhH4h
 wYaXwDAZFv+R3XrrP0Yhog0EG9wxGJBorL5LYDGhJqOH4WT00SfwB+rrUGnJRVUs7PYLp4wzHrc
 ypdGYk4u1LET+oDB/jsk1vj3SaoWx+sowP1gl5Gu9po5qhDAx2uaGOjm2ATXDdyGK1POQbZdhy/
 qU1ZKRnJ2WICLkOnrxFrqEIOSZXBpZ6Q5yhtykB6TEqN2U6c/3KDGdiFJptIvqX34yAzSTZ3tW2
 GmwgZa52Y0uBXqjLgwmgwRplG4aXlnMStnZv/qfuCZ+wIB+ERcE/EYm31wwQbLOA0CFmN9JjGUa
 xKYXvIlVjIHB+6OezDrHBILUiPn/QM1BkV1MuPrZnUzAM0mc2oZTiV23AYhzjW9HfB6xj6H9jza
 0vxhE7uzHAu/6WK+Oua/hU2Wk5kmc9CY=
X-Received: by 2002:a05:6a21:32a1:b0:3e2:1823:2b46 with SMTP id
 adf61e73a8af0-40148dca8f7mr56027075637.6.1796274408188; 
 Wed, 02 Dec 2026 21:06:48 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e457d1sm22550837b3a.30.2026.12.02.21.06.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:06:47 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:06:41 +0000
Subject: [PATCH 1/4] hw/intc/heathrow_pic: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-ppc-v1-1-7d74a81b7e9c@gmail.com>
References: <20261203-reset-intc-ppc-v1-0-7d74a81b7e9c@gmail.com>
In-Reply-To: <20261203-reset-intc-ppc-v1-0-7d74a81b7e9c@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-ppc@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x433.google.com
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

Convert heathrow_pic from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/heathrow_pic.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/heathrow_pic.c b/hw/intc/heathrow_pic.c
index b65ec04e47..9e2d616139 100644
--- a/hw/intc/heathrow_pic.c
+++ b/hw/intc/heathrow_pic.c
@@ -161,9 +161,9 @@ static const VMStateDescription vmstate_heathrow = {
     }
 };
 
-static void heathrow_reset(DeviceState *d)
+static void heathrow_hold_reset(Object *obj, ResetType type)
 {
-    HeathrowState *s = HEATHROW(d);
+    HeathrowState *s = HEATHROW(obj);
 
     s->pics[0].level_triggered = 0;
     s->pics[1].level_triggered = 0x1ff00000;
@@ -187,8 +187,9 @@ static void heathrow_init(Object *obj)
 static void heathrow_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
-    device_class_set_legacy_reset(dc, heathrow_reset);
+    rc->phases.hold = heathrow_hold_reset;
     dc->vmsd = &vmstate_heathrow;
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);
 }

-- 
2.53.0


