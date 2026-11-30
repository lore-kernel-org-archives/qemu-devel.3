Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C88606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upYdclL8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY1wA-0004FT-Hc; Mon, 30 Nov 2026 09:00:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1vx-0004Ac-EH
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:00:46 -0500
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1vu-0006R8-Hd
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:00:45 -0500
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8a07078200fso5466424b3a.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:00:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796047241; x=1796652041; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=j79X3BgMzy+ibb/et28kJp5HZGCZFr6NYkoNvgYKvoc=;
 b=upYdclL8zc8eeoztjlOdqOwAoAErvQ24m1EfqfJfMAXxmhH710hnOKU7V3CiejXTVF
 XwL8nqDHSGZ9299+lJW6zi+dtoM9U+/ZECweH8pPcv1xTg181tM5yvVhMdh5HFUxZHaZ
 Il1K64pGfyqBZNQ3EHtTC1BM7aCHFNOXJJBPknH8J7gjmNbyuikdfWsATv6y/MoFdnzu
 Tht5W5vimaVPOZ71lBcM0ugHLBJLDH19ChAneJlFX7d1n2SFxaR2HKzY7q0ASkTa5BZf
 cM/sSmjdiiQDeTZXVHFLc4MP7ir9KWDmyyRnVgJC7FtzW4KsS2DlnW+qtSvMpeBRdgn3
 rwcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796047241; x=1796652041;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=j79X3BgMzy+ibb/et28kJp5HZGCZFr6NYkoNvgYKvoc=;
 b=jA90PB1ezq2/v+0ZrzXt4R9pNAJouQo9t4/KeAKf1C0sAdY+gN7Oa/izYn+zHLZs94
 T38xKhINtTlLX3tBSk/38r7RN3kQJEUHZ2OXeKBPq6GB+9Q7km3e/qEqacjuHq1mmT5z
 agHGyF3emL2yCvbps5mtvG3dcAU5tfdAzt1/pxmhnF+OjSYR4ZuuyGjgkZe3bLUN/T6s
 pEDbWmPYYGLj3RVsF81kJp5ABsdEmqzNsz9X//o149jzTfNrzX+oOcF7Smg2+DvmhkcQ
 WtjeA1OIMUzbKqlUjrbuDlb47UcGS70TTI69wTJtRbeKAKCHsgVXqhxX3mHsDYMkX2oT
 FLWg==
X-Gm-Message-State: APuU4Z/KczPqBq/7YRcixm4PVjbh42wvIZc9znkHCgn40j21RENMM7qU
 15KI6ilZqgZTEI+Qo+NfGQJ3u+UlYNjBgyDyQOp20E28hK+TluEzjDyy
X-Gm-Gg: AZFdTZfmXayVwZS8uBtpF+E4YxhbUr5OsYQV5gp+IZvfSTDLWC+Zko1P6y9zZWEay/Q
 pQqIjft7+RSTFvshH1M8bwWHHqZ9oEJzS5UpVu0+cWpyD/vmT82oX1LhsVdpSmp8N2Wfk+XIlOF
 V2GWV+G+w2GmF6HHY4KC45CvhKwQTk15zBLX3R9pBTrrnqihQ1BpQruOsSOpQVj8jEXYLL3r7C9
 G2vntwZX9/Mk+2lGzkPj95OP/Neb9xxwIHr7NnePUlzdodRgUnPqZgsjzTPzncIzUS9jZ/GzJHA
 yhgn1vJR7+Ov9s+mFdFXYjk+y6Jm/Hr4xhGg/qB+IFeCg7ZoOfUbSsg9w4uwyxxBwWXW+h58ggt
 lMfusLWS7dfBgtyB6GeCz756dxj2quCOZSQR/1DfVeXs6bVDApCN+zLSAffbghr2MHVpEXCSX57
 b7TbWq5tPO6v0DJqvl1z6a15kV1gdg+8eUJW4neJPFM6AvROfwom7LhNBU6NysdphLuFj3A5On2
 2S0saqPzeSGb6f9HpKNE25jCAMnKl48F8ML3xLX9ZQclCjU55fJuhsdIs7vh3ba2Edw9XZfsQJQ
 km4bgIqpq9cSPfr+NwCIP+rkjiY2QNgA/9z0jfVOup51Qv0S3Vv//XqKOCtazS66hIo4eOk+sH4
 R2jb2TGCakCzlekTNrf4w6vw5JtU5D+nD6XhwFbppT/maYL/MTtDz
X-Received: by 2002:a05:6a00:3687:b0:8ba:f51a:1bc1 with SMTP id
 d2e1a72fcca58-8c87c38be55mr29835904b3a.24.1796047239592; 
 Mon, 30 Nov 2026 06:00:39 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c908a56acfsm17014413b3a.23.2026.11.30.06.00.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:00:39 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 14:00:36 +0000
Subject: [PATCH 2/7] hw/i2c/exynos4210_i2c: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-i2c-resettable-v1-2-20fd09c9c35f@gmail.com>
References: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
In-Reply-To: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>, 
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org, 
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
exynos4210_i2c_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i2c/exynos4210_i2c.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/i2c/exynos4210_i2c.c b/hw/i2c/exynos4210_i2c.c
index 9fac588..95f5583 100644
--- a/hw/i2c/exynos4210_i2c.c
+++ b/hw/i2c/exynos4210_i2c.c
@@ -284,9 +284,9 @@ static const VMStateDescription exynos4210_i2c_vmstate = {
     }
 };
 
-static void exynos4210_i2c_reset(DeviceState *d)
+static void exynos4210_i2c_reset_hold(Object *obj, ResetType type)
 {
-    Exynos4210I2CState *s = EXYNOS4_I2C(d);
+    Exynos4210I2CState *s = EXYNOS4_I2C(obj);
 
     s->i2ccon  = 0x00;
     s->i2cstat = 0x00;
@@ -312,9 +312,10 @@ static void exynos4210_i2c_init(Object *obj)
 static void exynos4210_i2c_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &exynos4210_i2c_vmstate;
-    device_class_set_legacy_reset(dc, exynos4210_i2c_reset);
+    rc->phases.hold = exynos4210_i2c_reset_hold;
 }
 
 static const TypeInfo exynos4210_i2c_type_info = {

-- 
2.53.0


