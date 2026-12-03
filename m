Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77EF1606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xgoWJSvD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYys0-0006kA-6n; Wed, 02 Dec 2026 23:56:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrE-0006KI-On
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:55:49 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrB-0006ut-W6
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:55:48 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8a06cc097c7so8237837b3a.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:55:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273735; x=1796878535; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HXTgoSULLx/lFRlYE6MSs8QKpUhxvQmba5scI355Pig=;
 b=xgoWJSvD+ZXHZWmTvy6cbCMj5k6ooyr8sxdcN8EAGYFe6gu5mbr9yKJ+S/0ceT4+rT
 bvvMa5/XbKw3ujIlVeRJyUt7fgml712idEegU8bybdJKos1VIQ45pMFC8JbrE0EB6nyV
 IQMl1nO1KqE36SXM9fXEBPRXvnK3KEEwMzuctIvq7OCUGlbpTwLSB85rnR1PGdC285ZJ
 4k+HF8VexhWz611bGEcpIAcfFjLIKPXF/OO++lL8CQ8CbSnOnodejgk7cSK7RrAYVDDL
 vDwMi+z6A9AoSqwTDT2MbVN3sFqxuv4G0QI4axkcXvaLioF+skArJCdNQBV6Y+e90jDu
 ZJbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273735; x=1796878535;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HXTgoSULLx/lFRlYE6MSs8QKpUhxvQmba5scI355Pig=;
 b=Bz9WOta33UWUDvUZCtrDlyAB4yxlxI82dAaX++Is/dKUZBeCEEwDwBpjMMsVYSKbWJ
 5buRzJVORlKCT8xvAzebafsXw30fy6dYbJwNjNt2fmk/T/+fqORb/v6qCVblvq1Q1ujy
 nIHrwXZPtffTo9vQRixF0QdyY3WlvF8DpM8ktPLne8SftYFGTcB3/YeT66eR+EtlXWMh
 510RKmCz4g4h09p0Nirj62uyafzjU4/C1WS7glL+paespVfATEKqTX+uB4j7TOeG39XG
 8s1xPbkyFURgwMpCW1C6/VXC7Oo2HUFabH6IK9Rn66K8KuteDKaFz1pCVoqkdWZbKLm6
 kklw==
X-Gm-Message-State: APuU4Z9klI2HY0Vl1aEPleFpu7qpUy1bWI/6aSEBCCeam0/b9rUuD+9J
 CQyPt2UZLUIEZvYQ1qhikmrvPYct17u6ttcTBQ29XWY4nnpv4F95DSHP
X-Gm-Gg: AZFdTZdI8LB1AtvoR3nnZ95XZrdURcnKQqKZ/KT0KyHCOCZezytd2gpbPEH/c/ZXkZ1
 FBiDuqNK36lTl+VujCgHoDDxGi08ADp9xIg9ieqXlXGOK+GvX+Q26EENbn5zpuQ/MpwLggsCZ9O
 wXnlHD08rwNBUIumpfBDy2DlTJnl4wkIFoQPZ7HwNvRaJqCvUHFeWBX7elHOrPQ676p88yrENo1
 txyULDLdQcDlx/UdMvyoYP2+eITbMe4IbrZCS4k1M0d7lBU2/QcvFxee7iKq+ayoU4lVRoReIyn
 veWiRkHUt20Ud/U4jEj0GxVV0b534gtbWeQE4OFpAnQcBHhn+1X5aQFlL6ug753bfxeFSEV8477
 TbXcKxI2tSj5PaJZtelpRbaCj0+eR+P44m+5pLSmghXovPgwft6/exM/SyHXCc5XnJqBu3s1dRJ
 GGwUp2ZgYy1Qa8WkZyfk+Wak2kElBYCMGZNiXkAXoKtdg0qiRqVF+Hei8cYHt9jZdYErDxZgeQU
 xaeNG52Z8n2dAOVe7ZEvuBtwg0vq9ZbvusczFvFNewu+DyJKDzUVkCCU3W/28ONJPTKrZrDZMDV
 XmuR/NEalPaDWHeQkdcUZfsyDel+/xK/jHPxbepvL7WX4xUZug9mmyEK5blCMjumDwfvU8SRERs
 pCQyK3WtwAEbOQBc649JFAradMjQyBrw=
X-Received: by 2002:a05:6a00:1382:b0:882:7bed:3b3b with SMTP id
 d2e1a72fcca58-8c87c481e1cmr41701851b3a.36.1796273735535; 
 Wed, 02 Dec 2026 20:55:35 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e4aca2sm23022489b3a.32.2026.12.02.20.55.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:55:35 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:55:32 +0000
Subject: [PATCH 11/13] hw/timer/exynos4210_pwm: Migrate from legacy_reset
 to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-arm-v1-11-b93988d6d1d2@gmail.com>
References: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
In-Reply-To: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Joel Stanley <joel@jms.id.au>, Alistair Francis <alistair@alistair23.me>, 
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

Convert exynos4210_pwm from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/exynos4210_pwm.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/exynos4210_pwm.c b/hw/timer/exynos4210_pwm.c
index 64eb4f5c8d..67cd8887aa 100644
--- a/hw/timer/exynos4210_pwm.c
+++ b/hw/timer/exynos4210_pwm.c
@@ -362,9 +362,9 @@ static void exynos4210_pwm_write(void *opaque, hwaddr offset,
 /*
  * Set default values to timer fields and registers
  */
-static void exynos4210_pwm_reset(DeviceState *d)
+static void exynos4210_pwm_hold_reset(Object *obj, ResetType type)
 {
-    Exynos4210PWMState *s = EXYNOS4210_PWM(d);
+    Exynos4210PWMState *s = EXYNOS4210_PWM(obj);
     int i;
     s->reg_tcfg[0] = 0x0101;
     s->reg_tcfg[1] = 0x0;
@@ -423,8 +423,9 @@ static void exynos4210_pwm_finalize(Object *obj)
 static void exynos4210_pwm_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, exynos4210_pwm_reset);
+    rc->phases.hold = exynos4210_pwm_hold_reset;
     dc->vmsd = &vmstate_exynos4210_pwm_state;
 }
 

-- 
2.53.0


