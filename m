Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95266606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EyxyPCho
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYUNI-00071R-A4; Tue, 01 Dec 2026 15:22:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUMq-0006uY-9M
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 15:22:26 -0500
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUMi-0007w7-FK
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 15:22:19 -0500
Received: by mail-pj1-x1032.google.com with SMTP id
 98e67ed59e1d1-3b5489c6b26so2005312a91.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 12:22:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796156535; x=1796761335; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=32YwnskHdj2wm9eKBHBrLuFtlXbJK7ePo54kZR4ywH4=;
 b=EyxyPChogdLtNOJU93xCD2XgrzyNMAk3A8mohTquKO5ttI3xtGzVRrHCVQboAlWIai
 sVcp9Ewr5KuELgvRXPf6cS9hUGs6Mzesk+S6YN1XPykBq1tgEZlOuA9+TWTyzvG2rvCG
 k9wcxfGoEVl2DmJc29vQbx9eWKua4Ki0FvQMm7fbW3fMjkqbNw7cPW37O0iLr0syCMbD
 /WQy8W6XYf+wSp3Aqv31yFsHk5HvQHFo+D+UknHbgTKYT2lNa/Z0Uxq/XmW09sjvbeYx
 TNpiJC1bDz5mUV1xjPofl9Bg/OYdrCRKWxaZo4U6C7JhuG0Cl2iKej5GBqXQX8i7sljy
 iGvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796156535; x=1796761335;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=32YwnskHdj2wm9eKBHBrLuFtlXbJK7ePo54kZR4ywH4=;
 b=lWUNnI8B61/fEiw/utRj+ZjI+WYDfMk86Pw978NLxA1cky1ij83uk6VaDurokhYVTy
 KxoDyKK8z9Eh617a7j4m9Hh3SfiKDFybskzWby3dF2oS/wGvNXnAY2yJjk4UiNZYk6sg
 ugF2m+M+Wbwq4PifxQwBW9WaopqbiHEAwbaiBFLeMQTqXPPSxY7cs/aNYUo6kc57jmFo
 Suy8uAkMkujW5kbaJIlST4EdV7We3hoFVP4MtT7bVNIRRFAa+yUm8o+8wPY7f4iFbqfp
 iUAA6EazvixK5rHRfL5Yl8kmW9REGoGwpWNcCDBo5pjcrrXIRc9LS43vETmqcVSnmVHz
 +0fw==
X-Gm-Message-State: APuU4Z+ZHxUP1rmjO0PKvKQmi0k48s57Nrkio/Q2zjwIIEfvq8kKSE48
 m4dq0XHk2iPbsFdi82vypV9LeTvbAKeXL0v03FLVbZtlcDczc0ErnYrk
X-Gm-Gg: AZFdTZfCTfTKUuFfNXqzhpzZVsy4bdrhngBnebWIioo8Yu5de6rtGZfr0T+CR+8dnjR
 UkYzKwRUCw+O+m1NOQ8mXeCTRdMSuyzAboeJsWoVcXK6VMAHIcHOrAb0fDMnGzK/R/H10bIlXfW
 QbwceJbYjzcrjZy5FFxpXGiTL7GeWkj/zypGDnVIWM58YVAAwAV+B5kNRDxrZ/D8YzeFsMgxliJ
 WoMg0Jm4mgyHa9maMq+RavwTopjDvfsNEGrtBsdINDKauRCKo9Noyobg8SGW/sBXKKenKV9rnor
 cLW5QkJszbuGrkWoRslcUn9+79BbKUCS97RmcOI/b2gsYrIf/ZVeQUMWdcFXe8ARjLyIYYHqLzN
 8rDYzW/R/fh+2p1JVkzeC2k7MLjmOYIZUGWVYI8z4tQLLPHgK5dXp5e7eJUSCeIz/uOgLu7/wvK
 Mcvny86DuIhELtSYiP3LVA0rxyq/Z15GjtO0bvimFa/+aLS6w/PqLgYN8H6xbidwKVP3KrA6Vvk
 XzoVMP0/QloIAPYw28K32v+7i/2Bxt44j8I2bXm1Er656RuiOlQbHhD7xdAzBYUWVGSL5mRK9Nz
 IGxXxgOUeCy7OfTRffoSbeJzAobyfJofdDMo5p9ltxUxD/+cYByqED4E4w5q4TqhYIKcQdVuAyd
 abY3DJpL6rJ5xOSjl22KgRGbRP9cINFgDCfT8bvcRI+qgOPVGh0vb
X-Received: by 2002:a17:90b:2f8f:b0:3a8:545a:9e87 with SMTP id
 98e67ed59e1d1-3b41c8d47a1mr38218232a91.15.1796156534600; 
 Tue, 01 Dec 2026 12:22:14 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41abb1b66sm61016138a91.1.2026.12.01.12.22.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 12:22:14 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 20:22:10 +0000
Subject: [PATCH 1/8] hw/pci-host/dino: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-pci-host-resettable-v1-1-df08972f92c3@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1032;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1032.google.com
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
dino_pcihost_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/pci-host/dino.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/pci-host/dino.c b/hw/pci-host/dino.c
index 4e64e0f..b5b05eb 100644
--- a/hw/pci-host/dino.c
+++ b/hw/pci-host/dino.c
@@ -402,9 +402,9 @@ static int dino_pci_map_irq(PCIDevice *d, int irq_num)
     return slot & 0x03;
 }
 
-static void dino_pcihost_reset(DeviceState *dev)
+static void dino_pcihost_reset_hold(Object *obj, ResetType type)
 {
-    DinoState *s = DINO_PCI_HOST_BRIDGE(dev);
+    DinoState *s = DINO_PCI_HOST_BRIDGE(obj);
 
     s->iar0 = s->iar1 = 0xFFFB0000 + 3; /* CPU_HPA + 3 */
     s->toc_addr = 0xFFFA0030; /* IO_COMMAND of CPU */
@@ -493,8 +493,9 @@ static const Property dino_pcihost_properties[] = {
 static void dino_pcihost_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, dino_pcihost_reset);
+    rc->phases.hold = dino_pcihost_reset_hold;
     dc->realize = dino_pcihost_realize;
     dc->unrealize = dino_pcihost_unrealize;
     device_class_set_props(dc, dino_pcihost_properties);

-- 
2.53.0


