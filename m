Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21ABA606A32C
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZFNKAi3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYr61-0001rc-VX; Wed, 02 Dec 2026 15:38:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4v-0000fL-Em
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:26 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4p-0003f5-HJ
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:23 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8b600fae14dso5309210b3a.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243834; x=1796848634; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=40JW8FbEb1CDB7kntSu8OefvnANwqYy4arMWD9iRQ/o=;
 b=zZFNKAi3k4ty8WZQhRMO0UPiuFNZCKFnbTX8shkaZ0xQMn59A9D5ykeWRl81MueLO3
 TwJuMWL0irC4lmARK/Y0I12LLEJ88uw4N12LPQSWXb7q4rtHqYliMNOFN6HukkroehYG
 z6V9qrWzgLyNFvHLrFbTcgppUKYVGFWQMxNx2+lxb48KmRFG2aksANDqvoOUHnc56dwx
 dniDbfQbjlglH43VHDycmhKObB9sIWStTs2pyoDkzR81LvBXVa63mpLdrhjE2hzdrUig
 JdGRJnDYTRo/0vFgDPxnGmT1QRuHbhs1xW3ttf82xfIYCfxzcLHHlY0ETuit4LPj80PL
 8Qcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243834; x=1796848634;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=40JW8FbEb1CDB7kntSu8OefvnANwqYy4arMWD9iRQ/o=;
 b=S6kLuB+CFQgUw4P66Oeq+1E1vZ3KwP/NYSSw7at/71yglmFycKBvLcOVJ18k9bFNRw
 mRp2DM6yGX9J30KJDfQxO27OvPF/oPMG4VPIbZxeVIoDU2ca1cx6qkhDJoHhCE10Xtsi
 VMvFUq9628P+q5gBc9vNnNeQWXYiSmKEqN2cm9p2oV3Dr1fcDMOQ72Nwa9qJmDkaSc8X
 MHH2yiz34drssVIFqWTiMYQnJ6IIFIraZ9ps7yycbYF5vMdSIQA4TtE6P6WJ+XY2qmxh
 b85y+XKynlI6PddeHg81kd+1UvGCWyNlCH6NX7mr/zm7gs2PXaMeuyUv8Wy2KzH6Nvq8
 C+ZA==
X-Gm-Message-State: APuU4Z98e29PgjyFtqVYc9gQH1HxaG9K43zUvfSirKtaVlqhWismvzxx
 i8medXast+v+zvrXc9ctLahx9m7N9v7u2x8DLpBK0QKpr9wxy+y1ALuI
X-Gm-Gg: AZFdTZerWwoFEnI2JNUaTpcpXNOlZCPQsRRSYNyu2ocPgCbm9Y7ZifXtdynKacqbadO
 h9KkaaPLnVKJgs953GAYTTupNopG0jxqPgRaFRqI6ih3f7xTIMRwMlgRqmfd3fKJ7F78pDiSMAd
 0bd5bQo62wUnwyHb2BpwQhFrI76WPxRNcIhPTJJ/BnpgksriUhkIacPkY1HQa924zZ6pfU3vNt7
 WpoTEcibVyzIBf2QBsO0pD0KuZ8oqWVLg4Shpxb8B3rU4sKiWqBlqrZs1UHp4P6ncDhqj13n6A2
 qdSD7CAmCBZyZToQzjPcLO3ZjQjlH9aRonXzOs4Y0lF/EkdsIFRxe4sQ5EbNwK4nZzUDlLpq4wH
 jnKA+WcBXYqVYGDlToycbAA6SHIbG4cGTM2mF0vlICHfo3R1n93uBvWCQnhNQ7zGbWrRvas4uOC
 KyNUmKefpyuq9zocLZoeEuqU1TgVQvJTpWj/pSzp0yrTup7AWxKsgW78VzfQkeP3wmUnscD7LlH
 F2ha+DCyHcPZXKCL/dyg/bVgLLmSjCBdMCQzwBlXqUnyomcxJUnH3uJc1PA0IqIjo1hQzhh+Iyb
 KlmiqbH5qVVxlFilcaaL4L+n1MQ8i7GM2RyCEP4Z9jHFbocbUXp8CvHE9BIIarEVUWVKaw+q+rQ
 nfopR0h0bF95NZBAWVO9xx+OtHRPPIGY=
X-Received: by 2002:a05:6a00:14d6:b0:89e:71df:d6d5 with SMTP id
 d2e1a72fcca58-8c87bcbdc8emr39276398b3a.10.1796243834244; 
 Wed, 02 Dec 2026 12:37:14 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:13 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:08 +0000
Subject: [PATCH 03/15] hw/display/exynos4210_fimd: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-3-5a38ea0f926c@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42f.google.com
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
exynos4210_fimd_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/exynos4210_fimd.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/exynos4210_fimd.c b/hw/display/exynos4210_fimd.c
index 6c062a28c0..3e0abbbfd1 100644
--- a/hw/display/exynos4210_fimd.c
+++ b/hw/display/exynos4210_fimd.c
@@ -1322,9 +1322,9 @@ static bool exynos4210_fimd_update(void *opaque)
     return true;
 }
 
-static void exynos4210_fimd_reset(DeviceState *d)
+static void exynos4210_fimd_reset_hold(Object *obj, ResetType type)
 {
-    Exynos4210fimdState *s = EXYNOS4210_FIMD(d);
+    Exynos4210fimdState *s = EXYNOS4210_FIMD(obj);
     unsigned w;
 
     DPRINT_TRACE("Display controller reset\n");
@@ -1940,9 +1940,10 @@ static void exynos4210_fimd_realize(DeviceState *dev, Error **errp)
 static void exynos4210_fimd_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &exynos4210_fimd_vmstate;
-    device_class_set_legacy_reset(dc, exynos4210_fimd_reset);
+    rc->phases.hold = exynos4210_fimd_reset_hold;
     dc->realize = exynos4210_fimd_realize;
     device_class_set_props(dc, exynos4210_fimd_properties);
 }

-- 
2.53.0


