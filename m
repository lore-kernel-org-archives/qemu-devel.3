Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA026606A330
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:57:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIl08Xp4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYyrS-0006PG-P3; Wed, 02 Dec 2026 23:56:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyr9-0006Jk-0t
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:55:44 -0500
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyqv-0006eM-6x
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:55:33 -0500
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8a4c72951b8so8759233b3a.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:55:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273727; x=1796878527; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iKvVm99lPpSsfRDD+FEk3pltnI1qkFIKysbDjsTUX6s=;
 b=nIl08Xp4zcnMcujBmlQLO/5mR6RcShFaWrvOi9QOQfJJdPheN6tdXQQDr8VlZ6qR6m
 fhUIZQVpE3a+XVTj6vH5qfADB1Orja9dHUNpQn0BzfoW8iNzlqxYUJQoJGrlgEt6LA9F
 4FN7fIf4vWkDP6wxqAw8GtyQ8ZAAZ7M4sDR7vuT0X9hwQdh+PZ59dBwRpR/Dm42Xx0K0
 5WppA68xJy2P7sKTm6i+chjjkzaU7h6bQ9srRZ7dxROXG/hxnw026pJ8fMrGAZbFw4Ee
 5D9xDKQul9V0GRskr7voEm8lWsKlL7jn7vREq2rWNjffKj9NlMmzQRErHlhZ4BGTgFCf
 irxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273727; x=1796878527;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iKvVm99lPpSsfRDD+FEk3pltnI1qkFIKysbDjsTUX6s=;
 b=OJPZw88IZ7eZu9GUYw6ErX1mZsfrJ5LUEu2rsFrhKo2wmZAyR8x/9+fjLdO3G0rh+P
 +Q0/ws9Mrpz5vH2WYEy/sPR+x71NPkh9uBm1TgI4LshZ3T5YORSRPJH0JcmO7d6Ee486
 XidzfEKYWZiBiBf8KXcaNaEgl2NLEzwoJQedqxMT1ooLkFK0MEvUz0PDrCyKMF4pZMsk
 270ySi1ISjYnXVaiFSer0Qp2xGeAeiV1BBrPsS/t44svk1XYxwn6No5mjt1PkqIJu9QF
 vr2IiV7QeM+zfx08Mcv/ajE4FoVG4hhqmQ0XA3zIvNAjNQUXTfnMAq/18t1xnZgmBkEJ
 tj3w==
X-Gm-Message-State: APuU4Z8FB5rNYw5/jMGOZrqEVCRncLml9jyZqTOBAd0Bjmpk9GWXRvFv
 MiV/Kec/CtUn5fMUZqTMC1NtWsUtAspb5ERFSEr2uKkCGSwnOiS3skt4
X-Gm-Gg: AZFdTZcDQua5xhOwNjWG98XPkkRRwUSFY2AnEcXO+8YgbQJwxmhCFOaA42M+zMkf81T
 kB/fqwFgZSC0W+2bx+ctvsztYC4ef35p+cc3Bmd/ci33aISp1DTqj1PBTOzMkpg0ldDoSNBaPk7
 tVHbqB/Th49fKQU5t5DKaur8Dv/2DRX0w3KJhJlvKk/VeyVqmbZtlCcQhQM5L9u0F/f/Zr01jw7
 p2nio+M60kEP5uWWfiP3Vx8fLJL9CvRpOxbwA+4/8X9iEx8thL2MeS7R13MsU9IT9HW2Gsu3mS4
 sB14YQsQhTSYwT3yu/t6GahQN1jGC+/kC2MyiYvo4ZFeDG/LN+TMB4tJ/SQVDJaXFyhhIpiDn10
 skS4/ZtFY0XrZkpJnO6kJplhkbtozp456mh4UaKZc/ehNHF5cmu8abmGt5FETYm0w27RJYmAFws
 5+PXXNW+bc8UP2Pur5PMtgNYHg1I5vRgi3DEdyhgAkm3byVNomdldkKbX0Vop649WGX0ckgE/FY
 aqojce5olE6vQWW925oPbGz8lN/oX4e8jx83aS7apmUgdcSD0W2IFmI/4zzBtvblp14CWEUrCDm
 qcgNAspSJBMNsCE+4wwe31lgD3kDOyLlEWRhhd6tXFnObti8utMWLQbV77jc3cA+DMf2cx8tpJG
 R39Iez4DP1NA4p0e+c4whaPRkoNiMMrQcxHfyfcUoRD+07k7Kl8gU
X-Received: by 2002:a05:6a20:ef0e:b0:3f9:7db7:735d with SMTP id
 adf61e73a8af0-4014bc55759mr38160431637.36.1796273727103; 
 Wed, 02 Dec 2026 20:55:27 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e4aca2sm23022489b3a.32.2026.12.02.20.55.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:55:26 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:55:22 +0000
Subject: [PATCH 01/13] hw/timer/a9gtimer: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-arm-v1-1-b93988d6d1d2@gmail.com>
References: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
In-Reply-To: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Joel Stanley <joel@jms.id.au>, Alistair Francis <alistair@alistair23.me>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert a9gtimer from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/a9gtimer.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/a9gtimer.c b/hw/timer/a9gtimer.c
index 3a086915c8..ac589b8215 100644
--- a/hw/timer/a9gtimer.c
+++ b/hw/timer/a9gtimer.c
@@ -276,9 +276,9 @@ static const MemoryRegionOps a9_gtimer_ops = {
     .endianness = DEVICE_NATIVE_ENDIAN,
 };
 
-static void a9_gtimer_reset(DeviceState *dev)
+static void a9_gtimer_hold_reset(Object *obj, ResetType type)
 {
-    A9GTimerState *s = A9_GTIMER(dev);
+    A9GTimerState *s = A9_GTIMER(obj);
     int i;
 
     s->counter = 0;
@@ -380,10 +380,11 @@ static const Property a9_gtimer_properties[] = {
 static void a9_gtimer_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = a9_gtimer_realize;
     dc->vmsd = &vmstate_a9_gtimer;
-    device_class_set_legacy_reset(dc, a9_gtimer_reset);
+    rc->phases.hold = a9_gtimer_hold_reset;
     device_class_set_props(dc, a9_gtimer_properties);
 }
 

-- 
2.53.0


