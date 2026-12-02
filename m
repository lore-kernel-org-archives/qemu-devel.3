Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00318606A32C
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HMyPyzuz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYrDD-0000Nn-6X; Wed, 02 Dec 2026 15:45:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYrDB-0000Kz-2X
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:45:57 -0500
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYrD8-0006WY-U4
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:45:56 -0500
Received: by mail-pg1-x52f.google.com with SMTP id
 41be03b00d2f7-cd62c570b5dso9077407a12.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796244353; x=1796849153; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jQEytSGjRHZ4gKzcLx+26E/62j6fjPP8ipDsvUED7Rs=;
 b=HMyPyzuzxRfjKPYNWKhMzkj42J6AXvralPboG6P1N8iqk/epleS6hm5brQ2Ril5kVy
 Le3+re23IUBV8oz9ATmKWxFPRyH9E9g+rm6BksG9qU0oroKl41IvFUAHZkYyropOZNV3
 bD9dXai/CR0VGDtWtSLhvLROOfz5TZse1C4cjFinTDIUrSrdl1J8WRwOJQ7x7D1OJBGs
 uDaiZivplnI9O56SH0U4Ok2Fpq3srqSWIfTnJIH9s+wfPZyw69Fe5IfSKgKeNZAvjzxV
 6opZlpGZpoETLbQiHPlFbxx+gP4Pk2y3n31wr0HIqGvskuqWN24veXSxThuRmgfrThRg
 ZbfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796244353; x=1796849153;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jQEytSGjRHZ4gKzcLx+26E/62j6fjPP8ipDsvUED7Rs=;
 b=geHl1+PSBoqcI7mjxNEqQ18rMDfI2cAWlbDOAywRgctR81YN229HpscMn6TE/Q/6mr
 Uq+FnAlnqvYPs47VM1xYY/UROQlVesxhMrpkpKdVRoRPhlOlli7BPyE/LAhwfJjPcfrJ
 on/778vZuzJW7AOp9WEsKI/VagBpZI542Ccp0x7qXtuem/1QeKTaMmBzJ4YCXpE2F6YS
 0NkwNa+PX90ICmWzl8zLbHi58O2CwTc06hltwnWUdAlTqckiqUKeDlkDL2uuVAmgbbrz
 EJfjAt1b4pzahplVfpuQVu+FRwnyAD4lWJG3Q7GC7/Ge3yPmu3prHB2igjVQWjXgzUcW
 xzgw==
X-Gm-Message-State: APuU4Z830ddRTBNSU/BRupAwcuM4mcTgL9genL0TfdvmFXJB2UlYj3F4
 io7CJoBJs1Y1Yl5RdJ4FplDnw7+bJoYKcgHuga5mXHt1Zbgdl1mFQ+7Ta6F06jq77f4=
X-Gm-Gg: AZFdTZcWY7Dmw3HZUUiVg0ZuyQO4oHy579fQfvVmHtbvMKRdu6nc4qYmw06JShziyFs
 hFbgMZh/93nJuIdZ7P1V04D2LUpvYCP0XQyhi5WLX+mFO4W4of9+dKPkwEj/HRKQnW1ZWxMPQXM
 YKFR7vvCPAKp9Sbf4Au2rDZMXlb/9dox2yILHAzgyoogJ/AqDozmJ1sRS7Y1Zgypx6d9AY6CY2R
 SRLJNdz67Qw5b63fM9ujaHgAghsHl1jxQXUiYN1PgWT/58mbGBSw9B66rX5QgENpCTMEj1jH5Zn
 4VADikzWKAvl6x7MDXQGHjK0mRFaF4dkcP34HW8Tml5tuxGQU6iXER8VSG9VS9ERCT2Wy6d0xfG
 BlpvdE9WkY8wU8SrK2biZWwApzG+cK10pFeX7WqACXeQrO4jdEuwtWn+nqiUNl0idlNTb6VgG9f
 YOfJxcExZO5OGBKCrz56aH3WMU9LAJ7IbI4FiQMMX40+8n7JoXyrXlnA76/TqRBsbQtnHiJAcpD
 fC59h4yOvG39VHYN8Bd33Tokutkb/Lv+URLkX1ipsfTKVGycLYc69/ANpKOMIkoVeLcF4zTdpoG
 kX0XTTHP0E9f0WPb/YVq1gxMYgLNoQGDwkT5cQ3fTFM2Pusk+pNO9DYis/sn0yG2zywLkyDFxS0
 uArls1UhFF2X77N47skWxWMq6ceT6b0rU
X-Received: by 2002:a17:90b:2e8c:b0:3ab:884b:65a9 with SMTP id
 98e67ed59e1d1-3b41c9e430fmr45640444a91.25.1796244353500; 
 Wed, 02 Dec 2026 12:45:53 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d65000sm729970a91.11.2026.12.02.12.45.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:45:52 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:45:48 +0000
Subject: [PATCH 1/5] hw/display/artist: Drop empty legacy reset handler
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-2-v1-1-6c67fb4edefc@gmail.com>
References: <20261202-display-resettable-2-v1-0-6c67fb4edefc@gmail.com>
In-Reply-To: <20261202-display-resettable-2-v1-0-6c67fb4edefc@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Laurent Vivier <laurent@vivier.eu>, BALATON Zoltan <balaton@eik.bme.hu>, 
 qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52f.google.com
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

Remove the no-op artist_reset() callback and its registration via
device_class_set_legacy_reset().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/artist.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/hw/display/artist.c b/hw/display/artist.c
index 300ad40e72..bf3ab0a9d3 100644
--- a/hw/display/artist.c
+++ b/hw/display/artist.c
@@ -1492,17 +1492,12 @@ static const Property artist_properties[] = {
     DEFINE_PROP_BOOL("disable",        ARTISTState, disable, false),
 };
 
-static void artist_reset(DeviceState *qdev)
-{
-}
-
 static void artist_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
 
     dc->realize = artist_realizefn;
     dc->vmsd = &vmstate_artist;
-    device_class_set_legacy_reset(dc, artist_reset);
     device_class_set_props(dc, artist_properties);
 }
 

-- 
2.53.0


