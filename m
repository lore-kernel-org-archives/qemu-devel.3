Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53922606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0FuM3jMF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYzJl-000650-4s; Thu, 03 Dec 2026 00:25:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzJM-0005vV-Ag
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:24:53 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzJK-0000Ox-Rw
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:24:52 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8a070781f63so6657101b3a.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796275489; x=1796880289; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sRAQL4TxpAYQ4cb1w3uI8BvG4xGmQ2AcLtL0TGP8sgc=;
 b=0FuM3jMFxQFBmGCx8L04XSKhNRmRMbMqRIP5v7LApbu+hxauyQ3BIPhjFjIBF+lqqw
 hjEALPd9P1u8HTN1dkdzOZjmd7T7SpFQ+EdBpdEp+r01g/dtJMQJC8IeXDBDNMHhMStF
 1iJqaoqJ9rzFubVT32/Y6aadz64jLIl/E13wNj7kO9QYFGXplDc+Mue84Bpzyo7RobTC
 GvkLdpAs0gNzxRlyPmBnsUuxjKTHW3oSY3TlPEygM90PuWK0TvCPVhqSjEKubjGiezXW
 zQtuWoXFrIRpeYvM2gemUn7k/yqufBImfjpFdGzVy4pyZ0/gf+mmUlXbiKjC3R2hT1bN
 KgrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796275489; x=1796880289;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sRAQL4TxpAYQ4cb1w3uI8BvG4xGmQ2AcLtL0TGP8sgc=;
 b=jfYAYL0ZbS2/KTF9AhjbeG9P6myvZZDrNAV2LOxdN658Ws4cK+ucmAGJzYi995VBWc
 mM5is0hpkLnx9jDAWf+XmfwjJrMx+9mLqrzdJHws8E+1yqZG5iCG6Y8vskO0i+ltBB/V
 ruC+PF+4emdeltnH3nyBduLUNBntLMsQ3CSOhh44Nf9pUdq3GGLhHZF9rlt5WBbESpBt
 9FIu6o7PHBIteRzADPguPIN8VTfyza5HgkpmQ+yznNaR1ugEDhxvSa1zhOQ3xIq5hQaO
 ZYCeKTDUy4a3o18n3PcGVHEeCDX03qOGXp5J+UXIjvWXi7R0sH1hFUoySPLmj6XYUHQY
 MZIA==
X-Gm-Message-State: APuU4Z8k2q39JGJRVHaug4ujvSHiJXif9KiVK+gObkhSsCm/iHHv0Gkg
 UXSMX90pDh69+6+C7p1yMEVwolUFxl3Au+n435IRbSc1VM+sgPCBSNx2I8pvAHyg
X-Gm-Gg: AZFdTZf6SXyzor9i5BQpVG8EM6OcuAfCsjtFfa3LHitBL7a8r1Z0Flkyii+3Lc/ENJU
 dZGN+SDadAtMdzORjrgmNdY2Q9cLlUHoDOQ9vOX1GFBYjdHmBpmc7OKK9QfrR/W3H1ANeTqLLWd
 RySewQ+QspBjWYl4NyOS4cMirQywSSTqYh/MkN5ITw5CNZJ0Zs981Uo7q11s532DFuFzt+nX0QV
 uAL/IZ3HHiYvo1SFJYXJ6z6VXuYU/3RNxFrxxEe+sHMfWgBt0kS7f0Xa4X0Ell05sshlRCwgW87
 kgJbRH3s6MTWtSx9emzY8d7U5OLiDAA13TJD09W+tBNloOYZBPtYESVWGpihe3Y7YdhpaOjSvpg
 gt33p7sBCdcGxGT6K0MK35ekIeqHpmTOgaGXws2UxqMWHRCQdnqQ6bqWRXK+xAxvVklXCm77tE7
 N35HJ9qQelmWdNM0f9+kSNXjvsyHlGkvHtfHR9hF0ChTYksrZaCV8AcN9ck6JpAfrgC951ZTC0m
 VpLUiRFzc8U6wT5Kb1ZhR0HcN+XzVl30YyzsuUTOsj8vGVPgJ5vkHObkU4fdr7hCMkG9C77POWk
 k00g8qvIdLPkDpWOxHk0z0+3WATgzAB2td+DUNwRmAoZhyPoGBJ5KR1o4gxhULPeNkR0cIslV2D
 TPJXArzEtVkQhFXvTVz9qmxJyVDu/m+c0
X-Received: by 2002:a17:90a:e7d0:b0:3ac:929e:691 with SMTP id
 98e67ed59e1d1-3b41c8d5a52mr40801769a91.17.1796275489420; 
 Wed, 02 Dec 2026 21:24:49 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6d0818c1sm23170992a12.30.2026.12.02.21.24.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:24:48 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:24:43 +0000
Subject: [PATCH 4/7] hw/intc/exynos4210_combiner: Migrate from legacy_reset
 to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-arm-soc-v1-4-3c31f8b48554@gmail.com>
References: <20261203-reset-intc-arm-soc-v1-0-3c31f8b48554@gmail.com>
In-Reply-To: <20261203-reset-intc-arm-soc-v1-0-3c31f8b48554@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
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

Convert exynos4210_combiner from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/exynos4210_combiner.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/exynos4210_combiner.c b/hw/intc/exynos4210_combiner.c
index 8d1ed4a4bd..51249cb452 100644
--- a/hw/intc/exynos4210_combiner.c
+++ b/hw/intc/exynos4210_combiner.c
@@ -277,9 +277,9 @@ static void exynos4210_combiner_handler(void *opaque, int irq, int level)
     exynos4210_combiner_update(s, group_n);
 }
 
-static void exynos4210_combiner_reset(DeviceState *d)
+static void exynos4210_combiner_hold_reset(Object *obj, ResetType type)
 {
-    struct Exynos4210CombinerState *s = (struct Exynos4210CombinerState *)d;
+    Exynos4210CombinerState *s = EXYNOS4210_COMBINER(obj);
 
     memset(&s->group, 0, sizeof(s->group));
     memset(&s->reg_set, 0, sizeof(s->reg_set));
@@ -327,8 +327,9 @@ static const Property exynos4210_combiner_properties[] = {
 static void exynos4210_combiner_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, exynos4210_combiner_reset);
+    rc->phases.hold = exynos4210_combiner_hold_reset;
     device_class_set_props(dc, exynos4210_combiner_properties);
     dc->vmsd = &vmstate_exynos4210_combiner;
 }

-- 
2.53.0


