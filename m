Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9C3606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sEdeR4a/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYyrW-0006Pv-Hz; Wed, 02 Dec 2026 23:56:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrC-0006Jz-9W
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:55:49 -0500
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyqz-0006iV-32
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:55:43 -0500
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8c70c2ab5a2so5599956b3a.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:55:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273728; x=1796878528; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4sfTK6zattHGOyz0K7m+j5uov+93RzlgIGhlTVxpOd0=;
 b=sEdeR4a/mEd9dFTAq6NsH9bWyjp3La+Sooru5qUMw0bqQprOyCWj+DEpXMnVx0qx7Q
 1e5oGPsZVyjmPvk2dWwG5DCerjhkQr1uZ5X8zCSV3+BZQA2K6BPFkeMDvZp+y7WaWaCt
 kyJTNjsL8N0i0wXjUfvHYI+kGMngHQTFD00CMEmheXrLiS7TdggxwR4NtZ27g1jPeLhU
 6RNzs1f1s0n9MF4rmW9qPFfligH5m+z7deUfbvteQ7DrEMhhS1kD2b146pxzEBPMlawL
 pFwi1tXNrNBzfLdUkguE+X/N4zZuJMrE65v70u7FEBp9B1Tph35eCa/XI8NR0P9bLYED
 VczA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273728; x=1796878528;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4sfTK6zattHGOyz0K7m+j5uov+93RzlgIGhlTVxpOd0=;
 b=eDbXGottJTkEFrh2OIg1FI9ulTycrSME/b74BKFTvpcIXb1RkFtb8Yqm06tsg6KuGu
 +jjwt8rLaijRtj07B7Q+ZRQByiZsK5GfVWCIfYEeal6TIRqPEPKtqAQiGEQikd3F0fxG
 f5X29jCe9fzxHxVXPDbkRZXlQOdk770mUbmhB31aSVLpxlHBkoUT7FKz5jUKk1Ox1RVN
 y0PzJB3dWPUg04ytzGF5BttFJVpi6s4dWAqoboUZ68ENWSFAUJApYAVBtU2HAVHLuA1n
 FNk5G3Rb7659PRXQ0yghhxN4JSAuGO95RycZGa21EmiCN6RWcO9IzU3bCgkPfgl4MTng
 zzQw==
X-Gm-Message-State: APuU4Z8JvAj06OcN+Qj/SGyLFTPpox51EYJOs47vM+Ed+F71yqtVAMov
 MHHfHCLj5AHHhpLdMd2Vp213niqdvFxov/8YD6o5cVzt+oETFLr95Ehq
X-Gm-Gg: AZFdTZd42pGaIc9HNz2PORoOLgKRZuCm1Fj1vPJdcCvW2Et7pFYPSk48AXqZbG+25nY
 DIH/kj49ahwh74zkuISK/mYM/oPNaO0Wv+dEEWTz2tLl3zKHLHXSmT/RJiSYuZHoe8MBLo2VQXC
 9stFlhvgSSlET2EziulRJl2Fkk2hdrYu8nLnuh2dvm0FmG8yhot1SszGuihSZ9D6yBs0A34lM/d
 mgRhGK3yZAhjz8VzfnNfEKa366ywFX9rK8k7XwxIbKkkevqKhJJzJXvWMrwuRw06k9NBfHZr7mE
 v3BlM1VLgGYOoO9favtqPNtkoWSGvobeVDiLNwz9MMDWmcsNfbedNvZPRD/yLqQn+ybDoH21EGe
 CqiX08u/YW5DllW8RFUmzTKwQRvlbnIV9dO1YT5ElSfOfP+gYWS1rjArxgdQX8gFzp50wviBXog
 DuZXpz+VukxEe28T4gPri8iVxOfLcvP2OSPwixWCnbzwaR+QmwTdu9+pI3wWpZRCkeVFBZhIijz
 C9AbyK7V2aCQv1H9hEFBtYzj3v0dLG6hRX5BZCnZZypT6+RawIzeloj5PPrydLkNNRbZIIlbzwv
 YwSOMkcePPp/GdHHcUorV6jcLP6Adpt3py7KxrFTmMEiUbNDfBWCe/5bhYq//jY583mc7s1W1Ja
 j0wZJFjrWEVKljfU2/zHkpcVLKKDjwFg=
X-Received: by 2002:a05:6a00:198d:b0:8b6:400d:7cc8 with SMTP id
 d2e1a72fcca58-8c87c672510mr39607271b3a.30.1796273727914; 
 Wed, 02 Dec 2026 20:55:27 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e4aca2sm23022489b3a.32.2026.12.02.20.55.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:55:27 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:55:23 +0000
Subject: [PATCH 02/13] hw/timer/arm_mptimer: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-arm-v1-2-b93988d6d1d2@gmail.com>
References: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
In-Reply-To: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Joel Stanley <joel@jms.id.au>, Alistair Francis <alistair@alistair23.me>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42e.google.com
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

Convert arm_mptimer from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/arm_mptimer.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/arm_mptimer.c b/hw/timer/arm_mptimer.c
index 88158144b2..5c9a59d9cd 100644
--- a/hw/timer/arm_mptimer.c
+++ b/hw/timer/arm_mptimer.c
@@ -227,9 +227,9 @@ static void timerblock_reset(TimerBlock *tb)
     }
 }
 
-static void arm_mptimer_reset(DeviceState *dev)
+static void arm_mptimer_hold_reset(Object *obj, ResetType type)
 {
-    ARMMPTimerState *s = ARM_MPTIMER(dev);
+    ARMMPTimerState *s = ARM_MPTIMER(obj);
     int i;
 
     for (i = 0; i < ARRAY_SIZE(s->timerblock); i++) {
@@ -307,10 +307,11 @@ static const Property arm_mptimer_properties[] = {
 static void arm_mptimer_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = arm_mptimer_realize;
     dc->vmsd = &vmstate_arm_mptimer;
-    device_class_set_legacy_reset(dc, arm_mptimer_reset);
+    rc->phases.hold = arm_mptimer_hold_reset;
     device_class_set_props(dc, arm_mptimer_properties);
 }
 

-- 
2.53.0


