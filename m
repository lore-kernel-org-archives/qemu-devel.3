Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 744A4606A32F
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nZej9cnM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLdK-000287-3f; Fri, 04 Dec 2026 00:14:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLd3-00024E-7J
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:14:41 -0500
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLd1-0007K9-6G
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:14:40 -0500
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f052ae3c86so3982235ad.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:14:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361277; x=1796966077; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DPQhtlAFvWbo0SDcnAtJbZqEAy0XSSEIDSC6nQYae0Q=;
 b=nZej9cnMdCawsU2Y1sColB4+TXHX6rBpx/IKdAqE4w0iuHGIYIcVeoF/JN8VD6F9Gr
 yKCIbP4K21vdFjYwj3P19STwj2RaIPOO30zgaxOK6BaglmcdpGmfVt5I+6tz4In8IH4c
 GK2VFYkZt8i+r1q7EXGsUKAvJxltWUqsxjop0mYUugbRQijSvO14f3cSiImQ2GsvEw3U
 FuC4FhtL0jKh5bLltNn+lt4+VaavUCuP+vvYFD/Dkaa5hRua4+BquWMI4mOA01bl4Hdp
 hOKXNlsPu3vItfREFnNWtSFS1fgYeBhtND1HTvFN/bFRm7Z4EzEE7f4g26Vcm4Z6UcUc
 RKGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361277; x=1796966077;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DPQhtlAFvWbo0SDcnAtJbZqEAy0XSSEIDSC6nQYae0Q=;
 b=MWMxrDMK9Wuur3mlfctPWe9+ojLTK6u6Ycdk6NlbhWJ1d6NuVarg07cEQOWYGFjw9k
 Okjd6xSQrMvnEthUiWd4cERIlTj+0PnGfXQw2HOs+Fo4YnIAgIyyTgATXGRGAPvb9YM/
 SfBCA5vX33MQhq2wTS2Bp+GE9ULLNQUgShYOoR43eJXdJcXknXCofCwmRz8lvORFAAvM
 kUTLpe7C9xIWFXV5t3vpaGINgvzO5sJgdaYLhFoHwyuZPCN3OrBDyZudgdXATynI1kaM
 mSaxMdiv/pCRFjomX7NHeTFmeTFm0h+Yxe9/NkyBRbSr1tPPmHuMQcktPPVTFlPCKNFe
 BNaw==
X-Gm-Message-State: APuU4Z+NWeIXe4qSiHtCpY/cteb6+h/U+9dODpwiuqyGPkD6PMUVb27M
 jGl3xfJqbw3OBvNETBbvY1iMhGDJhbUnAECjEUk30pgGfAdjc2Xin5Vq
X-Gm-Gg: AZFdTZeKZwUqRfDUzfx16t1hXhZCE2/7r7e2XLBsCRz6NvFBASAAE21+Dp24MMKHETy
 wBOnvxnLEikWVctrVV97IkJLOEV1tfXuZ9UzcGmd7VJTU5S1QqTS7pP+CMZbcyZFX8TOIJpUFwF
 LnN4RDFv70fvqB4oNlNnmvB5UnH1gaYz8pgsXVhTXLIU6zQoUXsP0UaTuuR90jNeSewEdEH0vWV
 FmIdYhFTZL2IGhRPi7RKGzReYgEabMbBPiQTuDBf1oXs8tDGpMO2kCW8LB7Aqmzkh1qq+DnCa5c
 gV/XeXzsqIdwhBisSou8MbH4A/lsKcUhR62U5Agxdnma+cy3mYo4FwuE6J40EcBElwypwofokd0
 huUuGOKgr0SimGB0UqOF1iEbn4q5K8DkbsYOgYZmVh7EAd2cJK7MEHxN11SWU8eYuBbULBwI29T
 IodblLeq5pswf3LiclMrj98fwRGYN+88Qmsrt1E2wzsbplrCwqQ3gQhPId5m7b3o6Zpw6QidCCY
 NKxuFk4UI3g047yWkDi6PS9Sz+bFN7klPeW9lnOsb4h2YKv0QoYx2eb4XOL+8V9zd3WzbnwtQjM
 VdMlcfVRYpykixHFLvmpqTKv/lVjeU4eVjNJDTvskZCBdPCpYOyAwidAAliRtdECTfVTX4KGlLE
 wjgQ9vZYtXzInvKgjdqYFUFf1UlaU78r9oMcP9RtlRs0fMDDcevpK
X-Received: by 2002:a17:90b:4f88:b0:3b5:348b:9322 with SMTP id
 98e67ed59e1d1-3b5e0605411mr756472a91.30.1796361277478; 
 Thu, 03 Dec 2026 21:14:37 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc54cc1sm1900937a91.12.2026.12.03.21.14.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:14:37 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:14:30 +0000
Subject: [PATCH 06/11] hw/misc/imx7_ccm: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-imx-v1-6-d823041d98b1@gmail.com>
References: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
In-Reply-To: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/imx7_ccm.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/imx7_ccm.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/hw/misc/imx7_ccm.c b/hw/misc/imx7_ccm.c
index c061a584e4..d482b34674 100644
--- a/hw/misc/imx7_ccm.c
+++ b/hw/misc/imx7_ccm.c
@@ -20,9 +20,9 @@
 
 #define CKIH_FREQ 24000000 /* 24MHz crystal input */
 
-static void imx7_analog_reset(DeviceState *dev)
+static void imx7_analog_hold_reset(Object *obj, ResetType type)
 {
-    IMX7AnalogState *s = IMX7_ANALOG(dev);
+    IMX7AnalogState *s = IMX7_ANALOG(obj);
 
     memset(s->pmu, 0, sizeof(s->pmu));
     memset(s->analog, 0, sizeof(s->analog));
@@ -70,9 +70,9 @@ static void imx7_analog_reset(DeviceState *dev)
     s->analog[ANALOG_DIGPROG] |= 0x000010;
 }
 
-static void imx7_ccm_reset(DeviceState *dev)
+static void imx7_ccm_hold_reset(Object *obj, ResetType type)
 {
-    IMX7CCMState *s = IMX7_CCM(dev);
+    IMX7CCMState *s = IMX7_CCM(obj);
 
     memset(s->ccm, 0, sizeof(s->ccm));
 }
@@ -265,9 +265,10 @@ static uint32_t imx7_ccm_get_clock_frequency(IMXCCMState *dev, IMXClk clock)
 static void imx7_ccm_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     IMXCCMClass *ccm = IMX_CCM_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, imx7_ccm_reset);
+    rc->phases.hold = imx7_ccm_hold_reset;
     dc->vmsd  = &vmstate_imx7_ccm;
     dc->desc  = "i.MX7 Clock Control Module";
 
@@ -296,8 +297,9 @@ static const VMStateDescription vmstate_imx7_analog = {
 static void imx7_analog_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, imx7_analog_reset);
+    rc->phases.hold = imx7_analog_hold_reset;
     dc->vmsd  = &vmstate_imx7_analog;
     dc->desc  = "i.MX7 Analog Module";
 }

-- 
2.53.0


