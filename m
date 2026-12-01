Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E420606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:23:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GeuxV/CY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYUNc-00075y-Vp; Tue, 01 Dec 2026 15:23:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUN0-0006vd-Jx
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 15:22:37 -0500
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUMl-0008B5-BT
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 15:22:22 -0500
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b0ae87069dso5044131a91.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 12:22:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796156538; x=1796761338; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1n7ejoNakD0Y74aYrDYTmOFnPCFu3PachD4RANglGjc=;
 b=GeuxV/CYkLfGbnJ2Ljaz3KLxQ/ACnZUTR5++WOVN+n1++D4D0YC2AGmFP5JDsY8Gul
 ywM/Q08su4ZvFe/AXdOsfqj1UoSwXb0aTM4w6pnVwAaSwfJp7xqC21l1w7QW2U9r4PDB
 onD51MozpAVw2tz+QvKX7sHDkMF/KR/Rk16NZs0hqpm9saKOhKtc7Pkeyc6i2dKKDkj2
 pT5oQ3DDHJ7EuIrfMGGHMfyy1k1JiCqOzfb4NMCezX9Czz2vn6w6Xd8JOMnBgFX/cQ6S
 hwVSc8Oh208bc0qMp6kn/tY7zIeV8DNyHR+j7XI10mBEpPZwwfCTH9Y95Yn5UHBZ7rHq
 V+4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796156538; x=1796761338;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1n7ejoNakD0Y74aYrDYTmOFnPCFu3PachD4RANglGjc=;
 b=fb0EL3FSFVwyqmezgX/3F8K+UbBGRy/6Cs0hH68BiQyUAqzxbHjALx928xIMCkBmtM
 R6GyeJc8p1OLOOwhQYdhyL7Y+KFgXk0hAqQk85tzqMjMqyZpvxsSJ5dUvjKNwtyhCedl
 F0pS97hR8SuxmY2SIGnEwGB2HaVQOc1jiAAESAkkfZyA4yrX3K72v9fVJMZoduROomoM
 MNmyAiaCXjN2dBfG9bmzMmQlbSQg7LkxSwrezFqMYaoUc/HxxxjjjiF6IueRpwv69B+v
 m+yCkGl8xO/9ecf//aAsyT7WXyMKnyomMMj/Ym2JjQG5OsnW9qLzZ5ehPP/tdJ2Fpqum
 YT0Q==
X-Gm-Message-State: APuU4Z8VVpC8mZkAFxjOPn3lItC2pS9LCRQhAWvQE6PHhoaPEvvsnW2H
 g88C2+lKDVwEpZry7JzmKraPd6LP7s1qAN4S/Q5eXCt+qWYqX7L5P4mi
X-Gm-Gg: AZFdTZfYR91r8y2t6a6/SaobWvhwQglyCTEavvEK2TMOGn+bhru0d4DuUbX8lQPLjhO
 3+8ReEP4q5+QFCbil2lRfZWVCf2g2N6KYKb+SrwoUtCz6XHazo48PNcS23BLpb+yWkXSMDDbqUq
 noLJF/e3nIv2P7r/wRUc0ED6qnGG5tez+7M6AfZSFXjPy6KCLko6+p1XsudIGn9jrW5R7S2TRX/
 qxY6IvOXvpdKNL93URAIRzFb+MWUUXVIKTREPF+SXjGAkl9Mn8/ECzOJTera3tXp+0vSszvM+wI
 UOnz8zyz7eXDsTsNF1wIQC7qmOzT2cZe9Lt1kcFGZjrCpI90rEHPCoT0nIvcEbCqIXi9eO0mhQC
 46y7tH71myKv12dpb92VIqecQLIBzY8KqwaJxI+7pimUnmF1CobRp6Nry8kMrkBFRoX3ElBsO2Q
 5xDJPz3TTlIBODVcjfgnrOdn1xpVJNnBNPXCXBNBR5gPsAyKELQXl0ufbZeeQRAa01ucPoQksDc
 NH/qckkRtdi5avlHBIqQjl+R4+PhN/GfDzN3VgEkq4z2plQQdoSKK9h0r5xKt8OruQGpgujqwRK
 TdxUQnoBErmXMylZihi3Mx8GPGehK2ch+Bz76ZyE2hqx3Dcjfu8CUV/xEmJy7TtZFwUh2CZ28aT
 ZJ4dbR7jXdr0ImX64W3GP2WNZmJJETgCH
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b71e:b2f3 with SMTP id
 98e67ed59e1d1-3b41c95967emr39362184a91.45.1796156537650; 
 Tue, 01 Dec 2026 12:22:17 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41abb1b66sm61016138a91.1.2026.12.01.12.22.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 12:22:17 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 20:22:13 +0000
Subject: [PATCH 4/8] hw/pci-host/astro: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-pci-host-resettable-v1-4-df08972f92c3@gmail.com>
References: <20261201-pci-host-resettable-v1-0-df08972f92c3@gmail.com>
In-Reply-To: <20261201-pci-host-resettable-v1-0-df08972f92c3@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, BALATON Zoltan <balaton@eik.bme.hu>, 
 qemu-ppc@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1029;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1029.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
elroy_reset_hold() and astro_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/pci-host/astro.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/hw/pci-host/astro.c b/hw/pci-host/astro.c
index c688418..a7b6b17 100644
--- a/hw/pci-host/astro.c
+++ b/hw/pci-host/astro.c
@@ -434,9 +434,9 @@ static int elroy_pci_map_irq(PCIDevice *d, int irq_num)
     return slot & (ELROY_IRQS - 1);
 }
 
-static void elroy_reset(DeviceState *dev)
+static void elroy_reset_hold(Object *obj, ResetType type)
 {
-    ElroyState *s = ELROY_PCI_HOST_BRIDGE(dev);
+    ElroyState *s = ELROY_PCI_HOST_BRIDGE(obj);
     int irq;
 
     /*
@@ -517,8 +517,9 @@ static const VMStateDescription vmstate_elroy = {
 static void elroy_pcihost_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, elroy_reset);
+    rc->phases.hold = elroy_reset_hold;
     dc->realize = elroy_pcihost_realize;
     dc->vmsd = &vmstate_elroy;
     dc->user_creatable = false;
@@ -968,9 +969,9 @@ static const VMStateDescription vmstate_astro = {
     }
 };
 
-static void astro_reset(DeviceState *dev)
+static void astro_reset_hold(Object *obj, ResetType type)
 {
-    AstroState *s = ASTRO_CHIP(dev);
+    AstroState *s = ASTRO_CHIP(obj);
     int i;
 
     s->ioc_ctrl = 0x29cf;
@@ -1001,7 +1002,7 @@ static void astro_reset(DeviceState *dev)
     s->tlb_pdir_base = 0;
 
     for (i = 0; i < ELROY_NUM; i++) {
-        elroy_reset(DEVICE(s->elroy[i]));
+        device_cold_reset(DEVICE(s->elroy[i]));
     }
 }
 
@@ -1093,8 +1094,9 @@ static const Property astro_props[] = {
 static void astro_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, astro_reset);
+    rc->phases.hold = astro_reset_hold;
     dc->vmsd = &vmstate_astro;
     dc->realize = astro_realize;
     /*

-- 
2.53.0


