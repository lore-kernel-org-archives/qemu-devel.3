Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A40F5606A32D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6rTF2eR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLu5-00063A-GI; Fri, 04 Dec 2026 00:32:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLtk-0005x0-CB
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:31:57 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLth-0002p8-4q
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:31:56 -0500
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f0634667aaso9916105ad.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362308; x=1796967108; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e5UYo/kPHEDzq3HuJplxtCXLNtigB170tlJYIUx9By0=;
 b=z6rTF2eRG7SblFb5WXfqjxrMxWtZ/NFC7oQEYnMTQMEZnwe70UImDovuYZHQxehpKh
 E/t4S99jCG0Wu+mfaDZQ8ArXQAmX/UX2oDYuaDDd27Han5yiH69v9Usa5lPHOvxRyYZC
 b8wzA+GokTuSzlLAh49dFq8d3pdwce2BQt/xtabJQYId/ehh8WwCd3SYStX0XGPgfRjH
 s/CZ/UDm1T1rAdZnGnezqeqFqQYJ5uwOLlCH7Eni5gF+pW7Miyzkbbkrcidjqw8m7pxn
 5ABvi8a1q79UJ0j0OUpmTII1Scw23gLHjdatEL0DWB1iubKBBmxHmYfNezOqOFPFGeF/
 E7SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362308; x=1796967108;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=e5UYo/kPHEDzq3HuJplxtCXLNtigB170tlJYIUx9By0=;
 b=E7XVl1x7DcVp6CP5l3U/RONSCkVBCaV8hIoMOcybpaOC13B9vOrNk6Rmg/JjbrygrX
 SYrwVDB7OAjFp28aOuR8jlz8p3zWbXdm5LGtYG2/nGnamzDOoz4HWF5sGNCmOtxbnAvb
 0d4s6U1uMH8X45m4gapNCDaHMoWfTCNj5AK1equejSTdvtDjDl9Lw/gYg6y8D6kJ7lU5
 FGcGEgZnpggwRj5DPgK5vW12AOkblK3i0A0qhpmrnOTPz/HkRi0PwbdcpXLvqlma8n1o
 pim34AuBGgeOoXaeXpCofDPAqmqudTf+8L5p7SkNCxU6WXj5+hJP5rUxcQRCoxdtp/i1
 RgyA==
X-Gm-Message-State: APuU4Z+xspAIFKrVyye8Msc4uDvgqgFQwyX1gUxTBZ1F2Uf33m5vM9K3
 wswofa3pRYENc9yxZafExMc1GdyoMvsmti8koY7A/mEU6NjYYYUIc5vS
X-Gm-Gg: AZFdTZczrkK8D1YZbvKq9WSMyhNNII09CspBw6UGuWLZ8z3CIYD0wEL3kI9Gg0/ZrTM
 C3IIbd5COFzgkh9y4NuK4xlDwM0MEpIbG/85jH76jHVM1C42RU4QNaoSgaPQGy3C5+6uiruTfMj
 L7mucNu6NQ+h0vVUV4cCQ9rn4NmNsqSB5I23t5FP6y9s1G9eVzfrAdvDbVBL0MKzXeXeuWbG7TV
 56g28CckhHmU6B629QhHTwtPsO0m/7Rhdjus04Jn8XQNTcnk9nS/6BH32dBE5IaYmCtXZVRwXTu
 LmDKQLcCqpg3Jf3JtqEQWvs+2I/V2zQeSoFkaRGizLxLOVqvUfHoWIo/sjXKYD3YHMBFUVU3Nnp
 t6Im2fmfti1WpkoNEXDLMsdOgaN7dSEc3SybfcQRUO5K5RdzdZ9SiW8sjcIyTVwoPZdExjAZ/j0
 u4xf0sVeNJEC/qztdrxpU7maEEHeZ7jOwMahi3gkzAd1g5+ljmriMfjAAaeBSjiZ4wMRwCbImps
 eI3Cc0+Y2ODqG1TwWxdDOAsxogJoQ/MOFRvZglLqts5v8aVYgoty4neGkJRkV63x4kREqfA7ofE
 ao+jjw2GicT6o6u9uP1e+16usG5TWjjfVK8+Hvwh3YJU2b3sZxjt1jVvBkn/WZR/umYNs5RVCAX
 aqZI2MNViBAeUUfRepYuA7jiK8p+MYg0NKBBDcvPw3demPPnnr2Bt
X-Received: by 2002:a17:90b:1c12:b0:3b4:a6ab:b846 with SMTP id
 98e67ed59e1d1-3b5e06309a1mr525041a91.17.1796362308087; 
 Thu, 03 Dec 2026 21:31:48 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc35aecsm1947942a91.9.2026.12.03.21.31.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:31:47 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:31:46 +0000
Subject: [PATCH 7/7] hw/misc/exynos4210_rng: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-stm32-exynos-v1-7-adf22a6aea13@gmail.com>
References: <20261204-misc-resettable-stm32-exynos-v1-0-adf22a6aea13@gmail.com>
In-Reply-To: <20261204-misc-resettable-stm32-exynos-v1-0-adf22a6aea13@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62d.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/exynos4210_rng.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/exynos4210_rng.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/exynos4210_rng.c b/hw/misc/exynos4210_rng.c
index 3f743b4750..0f10d29325 100644
--- a/hw/misc/exynos4210_rng.c
+++ b/hw/misc/exynos4210_rng.c
@@ -221,9 +221,9 @@ static const MemoryRegionOps exynos4210_rng_ops = {
     .valid.max_access_size = 4,
 };
 
-static void exynos4210_rng_reset(DeviceState *dev)
+static void exynos4210_rng_hold_reset(Object *obj, ResetType type)
 {
-    Exynos4210RngState *s = EXYNOS4210_RNG(dev);
+    Exynos4210RngState *s = EXYNOS4210_RNG(obj);
 
     s->reg_control = 0;
     s->reg_status = EXYNOS4210_RNG_STATUS_BUFFER_READY;
@@ -258,8 +258,9 @@ static const VMStateDescription exynos4210_rng_vmstate = {
 static void exynos4210_rng_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, exynos4210_rng_reset);
+    rc->phases.hold = exynos4210_rng_hold_reset;
     dc->vmsd = &exynos4210_rng_vmstate;
 }
 

-- 
2.53.0


