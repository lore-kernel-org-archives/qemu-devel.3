Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D64B4606A32D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u5ELKWJz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLWY-0004jP-BE; Fri, 04 Dec 2026 00:07:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWL-0004dp-03
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:45 -0500
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWC-0002ED-SB
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:39 -0500
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f020d0169eso3276015ad.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796360854; x=1796965654; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vCs0noUyZABnFPHI96rk9TPAE/A9YO8D7NprO+Te9pM=;
 b=u5ELKWJz+Sh2dLs8x+biB+ZcMWu2jZQgqe4YIsl297YdPrPU2FnAXk7GA02yDGpClr
 y5JsauiEeqhdryuafW95YG3x+xcVijMLlfuNrVUK/OlvedRZmCZF0/u03MVdHw06vg+2
 259TzY+8PV59F/NRyp9q8B7kW0iXMnamv915ilaslrFjis9n4ie1LzHfEwUh0jSZQfVR
 Y4hObWU7rObDjYH3BTdpJaXFFclo2PGm/U3ExFI0LK2kuua4EVAxedWro0XdvB4Hn+iR
 ZJev3CMjYCwEoOorNij2XvUFdfefagub9yZQFzO8LmOhJ0wwzj6BsctNEG2D/FFowOhW
 VEfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796360854; x=1796965654;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vCs0noUyZABnFPHI96rk9TPAE/A9YO8D7NprO+Te9pM=;
 b=2qldFR67ca7sdyhkgc1x0TXVOLI2Ey3C/IPUfjkU7ivCAYPv8VPRaiezGaSQZZbvyU
 uajShSRM7NY+8AH5T4zo8EqDBBNv1wv12F3852kSUdOCmTw0fOJ5HffUoM5dcqjwlfmG
 9uOaWbpSPIqPVT9+dvH7R5M9CGrOEVVFo5+jRvzRPDVTF1qJEUVA6hWKKC51p/0YTbXO
 48NNIkbD/XTJbJWcjlBrwyPsJkHcKv2fTciJLD/Ct2HKMsaCZarhxhNNNqLsEW7ufe2o
 9DsM/CoGCtDvpuUDq9mUUqJCER4r43GPQQtmpTBQdkuupPGu0/aKQMv97iV27LKtEDhv
 HWQg==
X-Gm-Message-State: APuU4Z8BF8FdA8VTvVaRmkLSFG5uMYViOCVm25dfuWq9Q83HlzhUkR96
 G3GBJHuixC5NZsyj4CUgH4HFESBwbdcwfqxzBfykRPFR/m1IIP1+HB43EIXStz134sA=
X-Gm-Gg: AZFdTZeuyrLd0+ufPfqTEhG1CoSQSpeYpkDQjr2LS5ODPXoJeSLdTfydNbhycnWFOlZ
 5uJWn90/pTssthpyPD0mJJz9dWAgQSl0Squybjlu21NdHXeAKpGhBlJOZe/0PBNuPixsR6pJfJm
 P5EhyQomtAxWYyE+qLfpaNQ2m4LSZXR0EhO74twAgAo+MUUPu44eYdPj6tKRGOBwga9/pyQk16h
 78OvzEEpxbEYs19aEpC3N4ZJTSM0gvlDzR0P4Zj3WRoBVRnp4VHW6BeN8z0/PZjz6GJ02D8n7Oq
 aG9jwso0/QZ/uZvQPd14c3k+3Rvl5Szl0XvyREJ9t8pNT1WteEaBMCck2l66XV7OPCTx8MpE7ER
 4NxWTfeG/N0XbNTyMWTZqGxVFNJbORaKDOohf3LAatxC9/0H1ZVslzsHFatxkKqx4tvzUIbXKAW
 DwBlJ8t2LYcCW6hK8OPZJW7CRotYdFyzjzU4FPf1gcS4X1NevwsRmuhmDUlo7Pinld9o+G0iiN2
 oa/X1Ru9o/OJ+AhF1uEOwK8kOg3+OSrG/YsSdZf+DRO61Tg3xMPxDwMbJxWyxL9mhXEGy/qGRJM
 F0bpWYZhK2RRSiPoiMGb6xGJHs4bq+uchFTP0ZqgjY5q+Zi2F0mNXDB+nWlAg+jXQ8M8oqHG3jT
 1GbS5f0+GEsJEO1TrRMOzri2MT4huc3g=
X-Received: by 2002:a17:90b:1b0e:b0:3b4:1884:984c with SMTP id
 98e67ed59e1d1-3b5e054effemr735240a91.6.1796360854340; 
 Thu, 03 Dec 2026 21:07:34 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5dfe8b44asm618263a91.2.2026.12.03.21.07.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:07:33 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:07:29 +0000
Subject: [PATCH 04/13] hw/misc/armsse-cpu-pwrctrl: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-arm-v1-4-7ceccd0579bc@gmail.com>
References: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
In-Reply-To: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62b.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/armsse-cpu-pwrctrl.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/armsse-cpu-pwrctrl.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/armsse-cpu-pwrctrl.c b/hw/misc/armsse-cpu-pwrctrl.c
index 86a26a8ac5..2df9a27437 100644
--- a/hw/misc/armsse-cpu-pwrctrl.c
+++ b/hw/misc/armsse-cpu-pwrctrl.c
@@ -98,9 +98,9 @@ static const MemoryRegionOps pwrctrl_ops = {
     .valid.max_access_size = 4,
 };
 
-static void pwrctrl_reset(DeviceState *dev)
+static void pwrctrl_hold_reset(Object *obj, ResetType type)
 {
-    ARMSSECPUPwrCtrl *s = ARMSSE_CPU_PWRCTRL(dev);
+    ARMSSECPUPwrCtrl *s = ARMSSE_CPU_PWRCTRL(obj);
 
     s->cpupwrcfg = 0;
 }
@@ -128,8 +128,9 @@ static void pwrctrl_init(Object *obj)
 static void pwrctrl_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, pwrctrl_reset);
+    rc->phases.hold = pwrctrl_hold_reset;
     dc->vmsd = &pwrctrl_vmstate;
 }
 

-- 
2.53.0


