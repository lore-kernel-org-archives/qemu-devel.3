Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F73606A337
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4qk5nfD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYyrL-0006OQ-C3; Wed, 02 Dec 2026 23:55:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrE-0006KH-PL
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:55:49 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrC-0006uF-05
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:55:48 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8a070781f63so6647327b3a.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273735; x=1796878535; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fBqZjAk9Av7MVBVwhy2W1pVeTuyAZiykZkLqROuWKMU=;
 b=Y4qk5nfDEoZxxSj8K/OTy0ADRY31MS9zGOTAg2lIbDTI/YeEIjBkJJTVQrIdAvGRH7
 N0+A8BLPkCwzR/NL9Mqwe46dA/NPwds5YkEwBpV1Dz+A2ahCEjUPgWiX4iROlUQwDkzi
 i3JCCJ+OrkRqoUtc05tEndTljGfY34Lg1lThkEo9gbeQbtwJFFZ5RiV1Yqd2Aid7Z7TR
 jobzM83Kj2vDDioRowqgf+4smar3a2SZMtmm5DSnbkoSTCsuNDdibbwx4VhYmdfK8iGl
 8mULKMY6B2yhDwa1Ezg0qUgzaHtiiiphnzlDw/ZutUQeMWKrrw11cIjO1gibCn/E+Axw
 2Z2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273735; x=1796878535;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fBqZjAk9Av7MVBVwhy2W1pVeTuyAZiykZkLqROuWKMU=;
 b=KMM245LF5RI03naPX2BBlcP6XuRx1lfSmUndIsjsV5pSB4acKLujP+Hoj3vv09scoD
 TKuLoANV5+5b8NmkUx7myvkalUCXzxCB1Np+A2RQO6ThLL07t70E9CLP4YFRGDgY9Mbr
 zqLjUSBVniS8al8wVgOLkQjEwk+UAl9AzSwYhX1RfHxCxabpmwZmyxTQYl9m6iS+2Gvt
 /l6zudvS5SEbIpB0DmzW/bknW2xbaUop3aqoka78c3kgfiWIEoEuga37pzqGFu0fBKZK
 SSbFZKK6YFeIXk8e/xswRqPJuil80RbvlYkpqsGZ1kIp4QPku88GBpW153TP1dSnVnwN
 p4ig==
X-Gm-Message-State: APuU4Z/VHw2KcuYXosO+uKdaKU9Lc41MPXxu2Fsi2za+rYnZkykH2xMb
 Bm9ggRh6g4wVasLR3T/U87f1e9llyUWVZvlU7HjPTBORV9aXnvcDTu4N
X-Gm-Gg: AZFdTZeyezB/iXzfQSEl7ineG5y8xnANA3VEOWeBOTRXNf3faynvXqazsBOvImb9vrX
 JvAWGg+sJ/beS0FjneMRXMuVVJ2gERCjREy+CQdopfOuATb5Ph3lNJZLFDnihAr/uPWOZiSS4U9
 ktzKCNH5I4NHufYkCMZ6oK9KysYg+iHI5igHizHeMybpopJy3IcTvJkR36TkdTbLkT8Pf8fWojV
 0l/9lFHb3KXVK4yNCIM7LYvZn8bC+dmyos5jW4Iu9iV8qelYMxD60+MDo2Mr47ezxtnLhG7eOeU
 uqXclFnQ9Meq3wtiZAg3+qLLhtdEBo5xVHoax5K2yopHzc3+V3VbBrYC6LHH33OZkvUjz0p1jkW
 Grt/PEbqDvIDCm+oJPU++9Ez3QkrXB+HBBhsg3A5IpbgseKNTiE6MxV6THjAoml2HvsHrl9bGss
 e1/5o0QjkHBvqPgmvWDJBRkYL4pMraq2MpbAz+uaaKFhaBxf52gO3wFq8ijs8bYeQzwhWtVNyx2
 bF/+NNT7YoQdfAAK7MBgb64NWvSzOLiKSGToAgJqH+gBwOKrFlM8iF2BBYfNXkPFdY32F+pw5hX
 QuiGcJb/zgSwNyLmnMJIaEZwOovpKTE1pBDOlSf4evhqUo0Xti+VLEZPFXv8oFzTCuh8C1WsVoc
 ppGogwO4fbdvQmTcnH72sSdVEl4D5ZKU=
X-Received: by 2002:a05:6a00:bc90:b0:8dc:8857:49d5 with SMTP id
 d2e1a72fcca58-8dc885751abmr1709497b3a.14.1796273734750; 
 Wed, 02 Dec 2026 20:55:34 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e4aca2sm23022489b3a.32.2026.12.02.20.55.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:55:34 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:55:31 +0000
Subject: [PATCH 10/13] hw/timer/exynos4210_mct: Migrate from legacy_reset
 to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-arm-v1-10-b93988d6d1d2@gmail.com>
References: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
In-Reply-To: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Joel Stanley <joel@jms.id.au>, Alistair Francis <alistair@alistair23.me>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x432.google.com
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

Convert exynos4210_mct from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/exynos4210_mct.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/exynos4210_mct.c b/hw/timer/exynos4210_mct.c
index 0424539c78..2e18e546f7 100644
--- a/hw/timer/exynos4210_mct.c
+++ b/hw/timer/exynos4210_mct.c
@@ -1020,9 +1020,9 @@ static void exynos4210_mct_update_freq(Exynos4210MCTState *s)
 }
 
 /* set defaul_timer values for all fields */
-static void exynos4210_mct_reset(DeviceState *d)
+static void exynos4210_mct_hold_reset(Object *obj, ResetType type)
 {
-    Exynos4210MCTState *s = EXYNOS4210_MCT(d);
+    Exynos4210MCTState *s = EXYNOS4210_MCT(obj);
     uint32_t i;
 
     s->reg_mct_cfg = 0;
@@ -1549,8 +1549,9 @@ static void exynos4210_mct_finalize(Object *obj)
 static void exynos4210_mct_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, exynos4210_mct_reset);
+    rc->phases.hold = exynos4210_mct_hold_reset;
     dc->vmsd = &vmstate_exynos4210_mct_state;
 }
 

-- 
2.53.0


