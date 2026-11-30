Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09925606A32C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rK7ZSKnC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXzRO-0005Ha-Nq; Mon, 30 Nov 2026 06:21:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXzRD-0005GU-OK
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:20:52 -0500
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXzRB-0001ou-1u
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:20:51 -0500
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8b5c3288e6cso4047677b3a.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 03:20:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796037646; x=1796642446; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Xd+GlKUtH1NVVuqO8Lus1VCQSoUV/f2EMKQrAMzxpaA=;
 b=rK7ZSKnC1xM/jW1RZODRjiNJiAg3JNIRTh/bkQ1zznmHNO5k8PZMejxgLVUt0gHPSp
 HkF6wmP7FvsXHRS1bBy70/WG5rpghGAHJjeGrsvs10pGDvbxBLSGgXhP25IE0tWANGkv
 geIEtb0JtNx3NbgfohcAEOEt1geEf7FEjVoKD5GWPoqcEORiKjBx+McSX4Rk1cQ1oXva
 qGaxQwf+gy0yxNNybGoRgW8/ckBqlMO9TgLypOfgAnaZ7aTVtBjCp6vJGNfl4Pv/zoAM
 /Yo8aoDl9F2wrPAqKk4yGq3nhTIgVY5JoGyNVXcPKO2cXfwLuEYku/r7i+cqPwWttKF7
 fJcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796037646; x=1796642446;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Xd+GlKUtH1NVVuqO8Lus1VCQSoUV/f2EMKQrAMzxpaA=;
 b=xs160YcdM8EFwlyXq0vWkgkPjqX8k1XEdyo0dQIymBqyO+OJHkZhmb4qWDc67NVm8y
 gBxA0z9yL+2rCScIuX5kQ/5UGnBGA3O/DQcgMD97uwWSoyP2vsuTTLlfdDiFmTumQ292
 2seAf9J09ytW0RxmneD5EteOIHrRwo9wwoYwuyIM24RxzavckBn3slSMeaxYw8AI4cEQ
 8Ht88g5woX3trAGSF+dwXWBRQ+QIHi97GUtsNm9U/Yt4zfOQMB+YyoBWDPo5/sRP66V2
 /egneD/4eKBaU11yZZvUgufopb36lBBIltCz8V/WZNrA9+ZOfnKLPW7m4C/RO+dhKsMM
 vfWA==
X-Gm-Message-State: APuU4Z+hKiy1JwunzzKKnvcparKltkZI8TxS2/e5dtJrA4mpjJOLk8SA
 O8QtRIG2tRvxvLct5LYTkhWZo/6k4BiiBAePmn/f+l9qM/FIVFT9DrdT1eOr+J9H
X-Gm-Gg: AZFdTZc2+O58Y9/OC6iFnNG3WJ6BgBBEeoTEINCdWY3PnIH07Oxsv7eiZ55ORm1BWSu
 B+qEdvSWWEzpUqJntco3V83mqOP4hMqNVN6DQYc7FhRg8Jjq1BmgpEOjVjIxM4bnlTitQjAlTyr
 Hq7kXtNScEeGYqqVRQfvJxMK4RPEgqjBcL4gFLkZi73fu9bf1IaReQzA6nzPG56YG/ilcW3xCY2
 TaZ4EGP1mD9jV84480ovHJoNlpMfjzU6lvjiNCT9wn6lRvCRqkIfmKkWtmY2DMyAiSfUrlVUYzh
 IqaJmqZtPBYGvEZaj/IbLyxQrj49+bBDtUyRDl6irpWN/V8kK4/CSo4A2JfjWw3te7RTG3tg/Ly
 1S5GSlD/vD/pHOi1KiC6vUMJyPMGl06MCpYQX9qQjifsOnqgRBOmI9nisYDdcczsneASm1aOR05
 U/OfzGIklVnuNI3A2x7V3lMATHXA7acsAfwwerVBxvSNoN0kQmDurNd5C3+4t5uoR9mKbORUc14
 LZxbDNnQjb2Z80PyqIRrA/j74T0Xv291qQBLov6x/sLxgi1HPyYBCYzn25UtgLR6tW/Yd+Xd8Nd
 1h6GXdFTzxxz9/XK1gr1n4uh8DsieLVlbMcb2gUpQTOjoX5Da+W9IPoQ0FlAd1Tq8XOOnUGQqBV
 dLXjF+UXzLN9DVQQbiC4id8f/H1RDf6s=
X-Received: by 2002:a05:6372:a705:b0:3e2:8f64:e500 with SMTP id
 adf61e73a8af0-4014ec4259fmr28096851637.62.1796037645539; 
 Mon, 30 Nov 2026 03:20:45 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cfc8829sm17847014a12.8.2026.11.30.03.20.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 03:20:45 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 11:20:40 +0000
Subject: [PATCH 2/5] hw/watchdog/k230_wdt: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-watchdog-resettable-v1-2-e6616b35ad64@gmail.com>
References: <20261130-watchdog-resettable-v1-0-e6616b35ad64@gmail.com>
In-Reply-To: <20261130-watchdog-resettable-v1-0-e6616b35ad64@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::430;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x430.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
k230_wdt_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/watchdog/k230_wdt.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/watchdog/k230_wdt.c b/hw/watchdog/k230_wdt.c
index fba2013..91c8480 100644
--- a/hw/watchdog/k230_wdt.c
+++ b/hw/watchdog/k230_wdt.c
@@ -46,9 +46,9 @@ static void k230_wdt_timeout(void *opaque)
     ptimer_run(s->timer, 1);
 }
 
-static void k230_wdt_reset(DeviceState *dev)
+static void k230_wdt_reset_hold(Object *obj, ResetType type)
 {
-    K230WdtState *s = K230_WDT(dev);
+    K230WdtState *s = K230_WDT(obj);
 
     trace_k230_wdt_reset_device();
 
@@ -276,9 +276,10 @@ static void k230_wdt_realize(DeviceState *dev, Error **errp)
 static void k230_wdt_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = k230_wdt_realize;
-    device_class_set_legacy_reset(dc, k230_wdt_reset);
+    rc->phases.hold = k230_wdt_reset_hold;
     dc->vmsd = &vmstate_k230_wdt;
     dc->desc = "K230 watchdog timer";
     set_bit(DEVICE_CATEGORY_WATCHDOG, dc->categories);

-- 
2.53.0


