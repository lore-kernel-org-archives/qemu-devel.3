Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E439606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WYH/kpYN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYzJZ-0005y7-5m; Thu, 03 Dec 2026 00:25:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzJK-0005vA-Qu
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:24:52 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzJI-0000EK-N3
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:24:50 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8b3577deeb0so6233004b3a.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796275487; x=1796880287; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=f5Gqn78bPSB5m4dwNBNgiXyiMLAZcwJLuzK+BEjrq4k=;
 b=WYH/kpYNjDt1dsPDasMAquFV93VagfY1JJYxVMMDb6mJ6n8cmZfgsFSkKl1KdRf5SD
 iQwBWMRIzN1INvChdlqNIrECSZRr1+XjVGbcfbDVtxhzAW+AJYkXFM7WMXCi1O1PHTM1
 e/L+RjQpwQF+iGfcwcvXZFizZXP8scoCO5i81tg8ITljcsIHxj4/39QwgJ7bzzLXdLth
 iWC/Fm6MXIebzzEjg9i9KbhzGMp0FNtamd7B8azfA4qa28KE1mfHUdEwlSpR4aO6kVyF
 Pb2kP8U6BlzWIirVMy5HcCc1H7HTQMf5G+FuReUYA394OZ4YwdIRuMiNgcEvopqX+edR
 iXIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796275487; x=1796880287;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=f5Gqn78bPSB5m4dwNBNgiXyiMLAZcwJLuzK+BEjrq4k=;
 b=iUaa/6HOQn+fzQw2OfkKNOwhz1ZC8+Nwng6a/D+efAAEngzXILQF/eDe1nydr89Q1H
 ktRr+MmFWDufkjPgKFa3D6KKbtUdNuoWTsscxZ5hgQ9eTsYjX3J1HDYe43WKMvlcn7t1
 yIs9CJGQmrJIK66Keyu+rJ98hYJxEBNFB+dF0Ofw1c+82r8kSDY5Yq96MKsH99MuEraW
 7DDsDEmAJLyI810Pqe7L20MWLlvk5jsJFo/27nsmKmhpRm52Mym5+NvSRwH2e3rJH9eN
 vfL491FjNo1keudNPT2pUHZUXJY0kIoyti/piBmcXNjk0sn+lskB08D4QiwoiV7qkKYy
 6+zA==
X-Gm-Message-State: APuU4Z/DOs2XILtVzBRikKKjG0RN1n+drFt2FOMAxXB5+GbwgE/frGXM
 WlOzyi7usUkguWSUfPCRf9x2S9JDv5ZQZ4lBq0QrFUT1fZZcoIpSfLPSvrWw0JbV
X-Gm-Gg: AZFdTZc1VqBOaefPpdmuSJ1EuYl2PHqqapD8XxJcHOd4r80/iCDNYtkXkVJsp8Ls0Z8
 VkCpRMbXme2Z5HDa+b+3S2YxxSoF7rHFwhKiN2Z9OB/UwhvG0qt+0SpV1qcu8SBJ5KNYOOhyD98
 3+dbQgbNg4YxUpfKFlORAGGfIdhdIjQRSVTqKoezf31048p2cDu/a5BcEXdHlwZ2HFfn8+EMnDQ
 RutYoedqivDV73ICuqtOEclEIsQBLIQnQ6reSVKTSjcAyeKGPNUgVdJsgTXOKdeQFI165WD8BUe
 A/FGTYn27JpKnh4CjLJz2ha6+OBKE4GFUdaJAYg1UKPBO2A/1ScTXHaSCB+RPgkUQUW7TnpSvKE
 OKdnL+W6FZCUtamQb0/dJHNwWCcgB6yKkRVWIp8zB485FD7UIKo5Yn3VWsrosOXnEynDoO3QhCG
 h7L4lj9/TvhguqcW36k8MzaTtaZ6Zvctbide4NNLd/U6aBEH6K0hDnLjgfnKbaOzuNUSR/Ny79F
 qyJtfsVztXCuTli8nzmV8rZMp1vasyfQaWkElzloQuNumJNli5vjAHhsUVx+A2gxOQS3npD5dhr
 IGK9lA51piRlgSz7/mYQQ8ufg/v0dsUKsNgrSH8Zv2nsRSNquddSvWVtw6RCjQT7ex9uGCXL2ia
 db0Gl9clDGKBVf7ShcTNaj4a5awCbh4Y=
X-Received: by 2002:a05:6372:a70f:b0:3fa:8368:63a6 with SMTP id
 adf61e73a8af0-4014dd5fca6mr39172393637.68.1796275487291; 
 Wed, 02 Dec 2026 21:24:47 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6d0818c1sm23170992a12.30.2026.12.02.21.24.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:24:46 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:24:42 +0000
Subject: [PATCH 3/7] hw/intc/bcm2836_control: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-arm-soc-v1-3-3c31f8b48554@gmail.com>
References: <20261203-reset-intc-arm-soc-v1-0-3c31f8b48554@gmail.com>
In-Reply-To: <20261203-reset-intc-arm-soc-v1-0-3c31f8b48554@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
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

Convert bcm2836_control from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/bcm2836_control.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/bcm2836_control.c b/hw/intc/bcm2836_control.c
index d6c6057cd2..bcb9766142 100644
--- a/hw/intc/bcm2836_control.c
+++ b/hw/intc/bcm2836_control.c
@@ -321,9 +321,9 @@ static const MemoryRegionOps bcm2836_control_ops = {
     .valid.max_access_size = 4,
 };
 
-static void bcm2836_control_reset(DeviceState *d)
+static void bcm2836_control_hold_reset(Object *obj, ResetType type)
 {
-    BCM2836ControlState *s = BCM2836_CONTROL(d);
+    BCM2836ControlState *s = BCM2836_CONTROL(obj);
     int i;
 
     s->route_gpu_irq = s->route_gpu_fiq = 0;
@@ -396,8 +396,9 @@ static const VMStateDescription vmstate_bcm2836_control = {
 static void bcm2836_control_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, bcm2836_control_reset);
+    rc->phases.hold = bcm2836_control_hold_reset;
     dc->vmsd = &vmstate_bcm2836_control;
 }
 

-- 
2.53.0


