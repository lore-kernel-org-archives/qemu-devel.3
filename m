Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E3E606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yXn1hv92
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLmd-0002KI-4t; Fri, 04 Dec 2026 00:24:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLmZ-0002Hj-3a
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:24:31 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLmT-0004OB-NI
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:24:28 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f0621eec70so3003025ad.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:24:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361863; x=1796966663; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/DCNHzW2Nh3bHuDGEvLgKfQBawDLwS+aJdFMxR1fsXI=;
 b=yXn1hv9286UN1yIbO4BYK/yAGJV1ia1Gkjv/2NlhN11cEXQ1gkmVGxe9iLTT2NvZZJ
 t9AHQ6qUf98Z3slNl20JR0v86cjPvEfMfAi64anjEx98usqiS3OF48pfqIzSSHL5AfqL
 m7d4AOs+Q6UtqyxwuOSNgN0dd/CC6K0odGpLi0zvvolzRuuBmBiJ2uwWU2ju5hA2pYu1
 siabklIme7X34JutevsdXxYwoU1Tl/LGInKxlrBVp9ONjsmv5FMEYERcDVyh0+0gIJjC
 jfLTMPDWqADnULyG2NuyiisLIPr4HiRtPhZB4mmn1hFijpmvw3liQopaI7sUJ1gBPcJL
 GBGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361863; x=1796966663;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/DCNHzW2Nh3bHuDGEvLgKfQBawDLwS+aJdFMxR1fsXI=;
 b=q817phHubdNkQQaGoqN9x0THRKaeGwMJrmUxzwhz+5syqf+WdGAoZ/h4BhaPNXTyEo
 +iYGaCuDoa/yTaUXXErfF6ejSxAqCC0j2UaTpdz4SbWA7iNdkSG1WIvp2Te7YYAsdrqn
 XZeAIy7gZNvKCBIxCdWVsAC8VbHE0+UpUz3BK5JDIYLCbry+iqiF0bwn+5HxADWoYE/v
 q1H7SHy/5/XiDR0AkSueKkpxVNNpO1PNyo/VS/VmOXCiqDeyC0t4el8ptQrAfUk05W65
 1hn6vd8HqauzltbDjT0C5vuqIlxylC/XlfGMyOIW3HnxopIt0ZF7OAQ40KkozuOvG5VZ
 YToA==
X-Gm-Message-State: APuU4Z/fJSOIUW4ecQBPmQRMrO0mGGx+EbupAuIcBbMtxdgyriZxawno
 72bdrIQB4+isESagKXoNGtcmropEjRXqI7GWInYMBLFAQFZeS441Gi0N
X-Gm-Gg: AZFdTZffHRG/ag0KkfZOq4gZ12YMpunlGKHV+pBZpf845fb5tHRvccp6WKQJmsCRHCX
 QSeXZdmZYZeWM2zcdNqKHK/rMYYh/c/3d9P2p2PD9PmqcsC3wiWcNoi0mZ1MUHrCNWFftukPTfE
 +oGCcImmNybVCo53DTDYRWlaUqyz2SVgKygKZUupoZoJ02D6QwlocmQj95XUN99mlBrDCbW5A4b
 ndf0LYEGyA3ZtaHe1xKOJoX2F/rttgpfw4FJVA5T3E+mdrS+kaUC5L5g23xZnTVIarqBcX90KU5
 KjtI0J5zr3w1Pgr2CcuRy4W2BrJFQUty4NFiB1p1PJkNce2yE854xh4jB3us5TBtu9U9L+PXr4Q
 NBYF8I4FAzCLOK1/4aBiKB1WIBJ21eINOicVHNRstlZCREOny+4WeYV91dYYOZHi+GEh4fcs0Vf
 aKwG8kA4hNiiQuxKdYZaulbkqi7j4nr8sxeaFVe83Szan1Xee1TFx1u5Gqv3tZ3/HmuW2BHSnZy
 vdU5jooLlwx9Ow6zKFm0i6Sdc1WusyldsVQNclozIYTfjS/OO4nfM9AqeazdSFkyWlEfXL8d/5p
 krWyuDucZSiDeIO5aaL5lgDGDr38TBi2CqjRtWQcKDf1NweH+WNnht+1NHg4XDofmpe4hX/4ER1
 Yw1ct2SAQy2KcoFW2500YDRz2VNq35xk=
X-Received: by 2002:a17:902:f650:b0:2f0:42b6:eba8 with SMTP id
 d9443c01a7336-2f1ba16a284mr8105635ad.27.1796361862817; 
 Thu, 03 Dec 2026 21:24:22 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b78f9e7dsm4817805ad.26.2026.12.03.21.24.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:24:22 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:24:14 +0000
Subject: [PATCH 3/6] hw/misc/bcm2835_mphi: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-bcm2835-v1-3-daa700c7ce0e@gmail.com>
References: <20261204-misc-resettable-bcm2835-v1-0-daa700c7ce0e@gmail.com>
In-Reply-To: <20261204-misc-resettable-bcm2835-v1-0-daa700c7ce0e@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x634.google.com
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

Convert hw/misc/bcm2835_mphi.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/bcm2835_mphi.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/bcm2835_mphi.c b/hw/misc/bcm2835_mphi.c
index 55d79e7e87..8f993004d6 100644
--- a/hw/misc/bcm2835_mphi.c
+++ b/hw/misc/bcm2835_mphi.c
@@ -124,9 +124,9 @@ static const MemoryRegionOps mphi_mmio_ops = {
     .endianness = DEVICE_LITTLE_ENDIAN,
 };
 
-static void mphi_reset(DeviceState *dev)
+static void mphi_hold_reset(Object *obj, ResetType type)
 {
-    BCM2835MphiState *s = BCM2835_MPHI(dev);
+    BCM2835MphiState *s = BCM2835_MPHI(obj);
 
     s->outdda = 0;
     s->outddb = 0;
@@ -169,9 +169,10 @@ const VMStateDescription vmstate_mphi_state = {
 static void mphi_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = mphi_realize;
-    device_class_set_legacy_reset(dc, mphi_reset);
+    rc->phases.hold = mphi_hold_reset;
     dc->vmsd = &vmstate_mphi_state;
 }
 

-- 
2.53.0


