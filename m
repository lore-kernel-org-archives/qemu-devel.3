Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC3C606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4ZkCubM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLiE-0006t3-2L; Fri, 04 Dec 2026 00:20:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLiC-0006q8-1R
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:20:00 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLi8-0006qn-CV
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:19:59 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f04b676219so4354905ad.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361582; x=1796966382; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xp4wsCFHG1e0O9kINfLsfCjTTrkrkSziUerqlWUxK98=;
 b=G4ZkCubMnMBiH7QROKQYx1bLSvVEt5mwpg+wx47o9VboJD++iLZCrKVckuE4cBKng1
 yzlPnm8CdtJuPKd84k2G1Mc5Bk5NmXS5SOA6z6KYqutE7K3tjUHbm4G+RxNummcXzXe6
 zqs2+0D7F4fGUVuCG2tu95ZJ3lmk59HFyeyf/MKkX/uqWDmUsKUQEVBm5t39gj6WN+jg
 ZSBf29/M30o1aeT/NLsHi7ak6USRqFRUr6Y69zIvRLcootkZIpOkefKubfjkd3+Tzw1Z
 Tay99b+rt1hTVpwdu1VUHyeM7lTr/gVLpP85j04C5NhUIxHfRAXeCVFJbuArlNS1NpSP
 ZapQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361582; x=1796966382;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xp4wsCFHG1e0O9kINfLsfCjTTrkrkSziUerqlWUxK98=;
 b=o34Vh7JFgSA5SWaqSbS6Rr7Z2NOwlpWXY4QRqNH61gBOZbVGe4jHoBQB18lnQmcUPF
 leSmwD27O/g6OmRiOU/NxNxUsVOyVydYfi5OGgMDIpGxjF2D3ieEG3Rs5hdKVypBfbmk
 CV6dyAQCqRSkPuxwND9G19gb3pvJIBgZCsUPARe4Hjvr9tSK7nyrmfUTD215F6EMe3c2
 zMUnkTAKbgwE3Qu22L9x7iUTizypLwu24J7IrvyBsp4qfGrWS8hkdNzJfnHnjn0umWek
 jmtAVTFhJcNMCWwcfBF6o3cb4ZukXAngQZ3cLEl7+LFpHHSd3LraHCMTImLAAKcRmlbk
 mj0Q==
X-Gm-Message-State: APuU4Z8Syb67h7iDaF8LUdGUlLfyxZTu0RR7IWLphP0dGWf+UCMmpeYe
 j3+1czGw1VTjpdThlEfzlzplKhQiW03M8Dgjwkw1RENzvm8phapEgJyIgBWgdpuNL3o=
X-Gm-Gg: AZFdTZcoCOiybELeJ/ZPUzV8mRmvUQzfzAIi+HWlA7O1GYpBUqmSI2enZEj7TVeP3jg
 9O9l5WDv63c1p8Fh54HrUzggO+IyBZGKkh+qszDd3m3xoYhr8csYpmC/u9scIQ0vUzspfI4RRBx
 1wBIXPVVC9V5eDX3Zd1aQ6OWR9ftkv8n7tkaUtXSX1wCnqxKLzgR841cNDMNMjGGwalN0iScwVv
 q6UwaJsHgcHfSd4Xo+UX7UlxlqvzNy/gg3X3LfcCEV5N6qSLYj8QUzxJLlEf7c5YG8N5RKsNVAI
 1YrATY9MBwluKIKL+CdqaopxzLtnHxalBN3I06hcEz846cXnm4DkhiDv9uXwhe3VgqbTh+ujHIJ
 7Ch8DFC2nT3Y2KZSjQJRHQri1xEoOMiqJtrD8+DZM0tgKKdlvwTBCwMctxJI0cFJtdUmXDoCHJr
 uYAnAzVNCWvr8qf/DkuI0f4z/OOP1b8cirRRdTfyAaFN3BQ+pWnN69KSgVzS2Co9j+aFqVTVngQ
 xVR7weuDjHTGLEuGKtiOAByo3y+juHA6YrfV3KnEmpmpUxRo+KA6HwXv1c71od906cxM3z4DZtk
 0+g3SNU6rOOf8HEAKg3foqqvuDe23KVCOFaRLczs47h2cavsts6uQve/+mUNEXdCK7v05Ys7i/s
 iRq85KPaaCcyYk48AFW7foZw38VB5v6Fo
X-Received: by 2002:a17:902:ecd1:b0:2ef:f3fc:e610 with SMTP id
 d9443c01a7336-2f1ba21acf1mr8436945ad.57.1796361582290; 
 Thu, 03 Dec 2026 21:19:42 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b784e04esm4816015ad.9.2026.12.03.21.19.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:19:41 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:19:39 +0000
Subject: [PATCH 6/8] hw/misc/allwinner-r40-dramc: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-allwinner-v1-6-1810f5380311@gmail.com>
References: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
In-Reply-To: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 Niek Linnenbank <nieklinnenbank@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62f.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/allwinner-r40-dramc.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/allwinner-r40-dramc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/allwinner-r40-dramc.c b/hw/misc/allwinner-r40-dramc.c
index 8e6aa7c310..028d2370d4 100644
--- a/hw/misc/allwinner-r40-dramc.c
+++ b/hw/misc/allwinner-r40-dramc.c
@@ -401,9 +401,9 @@ static const MemoryRegionOps allwinner_r40_dualrank_detect_ops = {
     .impl.min_access_size = 4,
 };
 
-static void allwinner_r40_dramc_reset(DeviceState *dev)
+static void allwinner_r40_dramc_hold_reset(Object *obj, ResetType type)
 {
-    AwR40DramCtlState *s = AW_R40_DRAMC(dev);
+    AwR40DramCtlState *s = AW_R40_DRAMC(obj);
 
     /* Set default values for registers */
     memset(&s->dramcom, 0, sizeof(s->dramcom));
@@ -487,8 +487,9 @@ static const VMStateDescription allwinner_r40_dramc_vmstate = {
 static void allwinner_r40_dramc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, allwinner_r40_dramc_reset);
+    rc->phases.hold = allwinner_r40_dramc_hold_reset;
     dc->vmsd = &allwinner_r40_dramc_vmstate;
     dc->realize = allwinner_r40_dramc_realize;
     device_class_set_props(dc, allwinner_r40_dramc_properties);

-- 
2.53.0


