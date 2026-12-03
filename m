Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C808606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qbKSShtg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYysI-0007J5-Sk; Wed, 02 Dec 2026 23:56:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrI-0006ML-6A
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:55:53 -0500
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrC-0006tQ-DA
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:55:51 -0500
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-8b58d6f67a5so7010274b3a.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:55:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273732; x=1796878532; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nq50P9g7I1zOsCq1yUdiWfO2ZUlrlqjbzEJuqRD43TQ=;
 b=qbKSShtgVfT3un2Z7SCf/kliVfh7LHWT9rGErHRIcMFN8BFh659YIbxADrYKP+fxJt
 rnPXJh0tJ2si1nkWoGOKVzwlkFArJRIovCak65vTnRMNWNwha+EkfV/7EUBcYWo5dQUf
 BmzTXWaVAtyZrhKwbLfw50udRTNFx7EqU97sQtKJ+qZARNFruKw/RsplyHDLgzS6UBJ7
 ymD9c6+lIyKSDiOokawhg0Iup9MI1W4PffU22Zf8Sq79Ns0XswHMAXiacg3xbxtE5OHQ
 HSD2de5MuyomvTokrrrseLrieH/wSXKaQAlTcsg0otA+HB00S71ZSgXe4lSHGDujDmFy
 azhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273732; x=1796878532;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nq50P9g7I1zOsCq1yUdiWfO2ZUlrlqjbzEJuqRD43TQ=;
 b=rBvrpNGqHPvgLWMTIMVkeb0JmFAZhSEBUmW6UduV/hw+yOjv/4/HOvNsLmES38KG5B
 UVsrkWN5LeaC74XOAEnEUh9X+dhHdZi4ixF+O9t0Kixv19L2gzykJ8T3EhY+RFhDU3v/
 DxUYIVS4YfzU1fqjV9TB3BBwOq+UFrXdPPa5OqH+9mlYPe5NntpN1l6gfaCHlbzjKXJ7
 a0i8bSQvaygBt9XxR3jivwJWBU1iFXgKn6sTgjjrq6Z0bmCS0Too6sDRFo/hbH71Igax
 pM6vRJvy1tjY+OogMBbmpw6CM9aert+RivL54j0ei4T/c1hjrryIVQUJMmcAo1a21wT4
 Kf/A==
X-Gm-Message-State: APuU4Z/7htnEGTMPVBtNAfSfzs5+Xl1rTo4yC4bV+n2sFzAI8hY92BxJ
 VDR20tKXNZkO/mWNk7beVHlrVRaLlCib1GkD1UHwAM05A9mbsMWW2PBw
X-Gm-Gg: AZFdTZdvsju6QuZOa05CeSMnMDVu7qEaADr5wbXMbOp3ovR8Yc6Z8NT78MDwKKx1swP
 44E4MWeVh6hY8y0ZU1ojZuLC723hyAKdjauQRq2gzi2Bo3YGv0IBxgASoLTotlTCz/yhXRFoeWr
 XECWfejof3SeIuq8PMB5yRsszNkOEJHn+G6rFDEVjPLJyiR9n+H6fI6EtyBNjzgK77Xd9dm7V5J
 JtUCnIjavgs6YahsQ+DqiMPopDjVmmn5ZiPlIRlJQ0xbB3Ehchx9z6xBqRq3HIzhOTl8aj/Dm7Y
 SVkxYi59po2rzhHfV8zdE/AzAF7Et9Ze/aHUOw1OUiztIf+Pl2bggiv6PpyapaGr6TFh9BHJPH4
 FriK7ExRFQ732nPzcdMKINk5+n/qhu3rDjpELwlKdeIU9LhmC1iAAK2EOe/Rsm4gCT1tZ46xIzI
 7oAytCvVP2TP4dFz+XgPdMghoZAAJckjg1g4Uve10kuJXm3ibvbI/FMUbbEzmsVJsWDiZobvpRO
 bo3rxrpYklWBXT23WafKszZjjBSv14QNRr3v8KBEcn/V/mTuEXCQz6pcr1Lwtw8QqOJtpmimpKH
 +Pf3cDkpMvcCB3kid9vwRW2ACpTTfLhDbTtnaM2cc+N/sLS2PVsTgpk8foPgztbtid4900O2P1x
 zr26E7nnMW4O8Y2Uc/qxGiBkgJCJQ1DwQ
X-Received: by 2002:a05:6a00:178d:b0:8dd:a9c:d3ad with SMTP id
 d2e1a72fcca58-8dd0a9cd833mr430818b3a.22.1796273732256; 
 Wed, 02 Dec 2026 20:55:32 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e4aca2sm23022489b3a.32.2026.12.02.20.55.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:55:31 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:55:28 +0000
Subject: [PATCH 07/13] hw/timer/sse-timer: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-arm-v1-7-b93988d6d1d2@gmail.com>
References: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
In-Reply-To: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Joel Stanley <joel@jms.id.au>, Alistair Francis <alistair@alistair23.me>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::434;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x434.google.com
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

Convert sse-timer from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/sse-timer.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/sse-timer.c b/hw/timer/sse-timer.c
index ea60711892..a14492fdf8 100644
--- a/hw/timer/sse-timer.c
+++ b/hw/timer/sse-timer.c
@@ -369,9 +369,9 @@ static const MemoryRegionOps sse_timer_ops = {
     .valid.max_access_size = 4,
 };
 
-static void sse_timer_reset(DeviceState *dev)
+static void sse_timer_hold_reset(Object *obj, ResetType type)
 {
-    SSETimer *s = SSE_TIMER(dev);
+    SSETimer *s = SSE_TIMER(obj);
 
     trace_sse_timer_reset();
 
@@ -447,10 +447,11 @@ static const Property sse_timer_properties[] = {
 static void sse_timer_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = sse_timer_realize;
     dc->vmsd = &sse_timer_vmstate;
-    device_class_set_legacy_reset(dc, sse_timer_reset);
+    rc->phases.hold = sse_timer_hold_reset;
     device_class_set_props(dc, sse_timer_properties);
 }
 

-- 
2.53.0


