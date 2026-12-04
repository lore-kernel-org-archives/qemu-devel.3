Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5860E606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PiMWww41
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLd2-00023G-7c; Fri, 04 Dec 2026 00:14:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLd0-00021V-KP
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:14:38 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLcy-0007Is-JY
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:14:38 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b41e5a1719so284989a91.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:14:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361275; x=1796966075; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4ltjHd92qeiEUerHzmYFi3ZoxcNZu/n9+Er2UIMQMq4=;
 b=PiMWww41++QwTXMe6K0/4d6GlFbn45zZGYAdnu1niH/nHj283stR6bWGagrRtAJL8q
 nWhXSCEyM0ALDnXo95l8ZcJhrVKSZNKlCBp3RP4IbG8MJoXiY5wV4fRbxra8ZKJXvMdd
 qteprR7ajmQmx7e2t8v8Zxx0Zs50VFQ0bb2oSMwo04VFtr4a3s3DHtYf9mu19aq0UePs
 Oqi09AEaHYCKrboTjn1oVbRp+BSNx99MG6roOhb/F5eIDlezwW+FwTdJIYctL2vZ/SRc
 cJj2dGOogyfLCCxAaXmhvrNSnrq/rlcWkjYXSw1ySm4U3EAkUb1OMCzIQvCqRukFNsFP
 Jklw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361275; x=1796966075;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4ltjHd92qeiEUerHzmYFi3ZoxcNZu/n9+Er2UIMQMq4=;
 b=obBIS0hE7of1NcDxn53sNwrmkpxxUQVRGG3eJ43/mPfuXm8Lc9VtBLLN9nejIu3gBx
 PjeuJUcdn35kov/VzuWKxgpdHU3QO6Nk+bXqPYTT8ecZuIaTRqysxpZoJAyWUIUf7Hxb
 yS2YV7LFuAvbKEll/WjTzLOGpjJI2Oy3sEOXFS4A5Uif+FGn4+xU+Jsi2VtCWvW9569g
 pZZVeDUYsV17y5NyyjsyyniIDXJxcO2rRWhh4oPD/EvVPMXTFXmmBQ1avH/lMkKNOV20
 jl3j22nvHAEiam1deYooNm+c6sRUs4U1Pz+w0WB8uaLj/EWNqrHLla1NVGBoP1thZwjP
 ZFOQ==
X-Gm-Message-State: APuU4Z/1w/BKbL8Qr55o1kz6G/Cm0ro8aU7vO5azgfwijmp4liZo82WA
 ODtGXzwnrQjvoeJ3nIXfCU8COGDj8FvQ3YEeVVP2+zq2CJfdylk15q9K1vfIzq74nfY=
X-Gm-Gg: AZFdTZet8ymV9574Iwag24I0GprvbNk0Y9xKP2Ik9xL974l8Lbv7pM+uUrYFXrIMsHK
 bTSyWd0MTee/lLaWyPOK+Htg9G7M7EZvO1D7UGcqCdGhHDU2F6orU80D/FGLshuz5rsc9Qck4ij
 qGa5QbBOjlPo9qj+L/ylGKIbUl2Eiz0bn3BuYD2uz1ZGSI3uq36U6lJ1i2PrZKWLmiOewQyNUGA
 2FvSr/Pyrg3Ik2wcYeF1iWPgRaon24mATBuv3NQvZjkkSEss1TE/4pClhGPoR1/CqFv30LdfZ7o
 BiBymnpVmqj8Wj6q5//oXvm6uqJGuRaGNRKMhRyEQ12gm154ZJ1K5a9CP2B5X6++k4cgIDd0M/B
 63598A3PgMt5CzyD02pbe1KDdClefWXSE9YRBBwF2+JAK2LaZFqafS97T/h8n23FxhFB59o8lCD
 V+8qKErVyc9MhdqeulLd7iAGCrYPxW//twc8deX2LGEmbkLV86yel1RZmDsFkM/nIYMAc1Vx3Kz
 0FWZXXIxSRD5zJplHLuyrDHs0fto11MDLq0YZk45kcx3sdhKzudCDPEhRvTxU54Quq6B7q75Q3W
 wZiihaJYUtaM4zc/Yf21H0hvNTTuuayCcnVdhF550HwXLb76nx6zD8aIEM9M7W9bc5aKFHUF6zG
 MJGzDkB33Evp+EJaiiVUxNXYjr4PF1eU=
X-Received: by 2002:a17:90b:5910:b0:3b4:a63:d55c with SMTP id
 98e67ed59e1d1-3b5e0652f8bmr725585a91.30.1796361275060; 
 Thu, 03 Dec 2026 21:14:35 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc54cc1sm1900937a91.12.2026.12.03.21.14.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:14:34 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:14:27 +0000
Subject: [PATCH 03/11] hw/misc/imx6_ccm: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-imx-v1-3-d823041d98b1@gmail.com>
References: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
In-Reply-To: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1034.google.com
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

Convert hw/misc/imx6_ccm.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/imx6_ccm.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/imx6_ccm.c b/hw/misc/imx6_ccm.c
index 4a40fe08ea..2babb586a4 100644
--- a/hw/misc/imx6_ccm.c
+++ b/hw/misc/imx6_ccm.c
@@ -402,9 +402,9 @@ static uint32_t imx6_ccm_get_clock_frequency(IMXCCMState *dev, IMXClk clock)
     return freq;
 }
 
-static void imx6_ccm_reset(DeviceState *dev)
+static void imx6_ccm_hold_reset(Object *obj, ResetType type)
 {
-    IMX6CCMState *s = IMX6_CCM(dev);
+    IMX6CCMState *s = IMX6_CCM(obj);
 
     trace_imx6_ccm_reset();
 
@@ -768,9 +768,10 @@ static void imx6_ccm_init(Object *obj)
 static void imx6_ccm_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     IMXCCMClass *ccm = IMX_CCM_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, imx6_ccm_reset);
+    rc->phases.hold = imx6_ccm_hold_reset;
     dc->vmsd = &vmstate_imx6_ccm;
     dc->desc = "i.MX6 Clock Control Module";
 

-- 
2.53.0


