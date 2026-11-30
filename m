Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62DCE606A325
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 04:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGfwfYko
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXt2G-0001xS-51; Sun, 29 Nov 2026 23:30:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXt26-0001vi-Ji
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 23:30:33 -0500
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXt23-0005Ie-Ep
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 23:30:29 -0500
Received: by mail-pj1-x1032.google.com with SMTP id
 98e67ed59e1d1-3b405d8f1cfso4793303a91.3
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 20:30:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796013025; x=1796617825; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wUnOyZgxUn/VGGoeJy7C2ipLv32ayJdx9IPztDMF5dI=;
 b=tGfwfYkoxqyyNFAcfUtl79QlAovpj6HYi8G6hiPQzRk+XlFXVkPzVEFm+ysEiS2GST
 Zrg7LEj8c+hsyTgEVqsntgIK6o/rEyOgzWEyUCbkIHkKAnTieAqMBkwcTxaKQ+5apqqY
 Qi+BVkL38b6YbpormRxQS/WwCW6ktiXhWg4nBlEmecb6OU6EL7i2K29Ua9KTWcixNfmy
 +dPRTKpRE2/svVwaNfAmaewc0JUvzV4iXKz9jcn4IEs5rMo3axJFLV3zy08MB2SbNp5w
 tYbi8jh3+90zXfq+J9ZlTMnrPTvriTPEm3BJI0LzTgHmn3VurRNAGhvwHHv7q86zVR2w
 j21A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796013025; x=1796617825;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wUnOyZgxUn/VGGoeJy7C2ipLv32ayJdx9IPztDMF5dI=;
 b=ufCXBB2N38ekRwPtxfYu4k9F1qpfm80tuOmPCQ6Pn+jMmavoFa/+XlUM9yUuU4ZWku
 vZtLuNdjmtU7vLI2+tN+ocWihQC+aA7WE/AVCy2XCeBDqa1WQKGsr5pUvrpxUTOD0p3R
 iiFbl6OcqoR9mqvbauqVOWB0gJBWSw1WwLJRcvCIIHCEgA/7pV8dy8kfuk5pXzb15T5B
 pbZ3AlbyEv94U0rmLfqXg3nCYCHozvBsBXAFOCCtomk3GAEbr+4SVbkYhOhXgICDbdyl
 BCBvMHYRoNcKtJ+tp6Zjz7Cp/tzYDOVA4y6QHtZPr1tY4mtoduILWKoxKJbHYLjSjZeg
 6QIA==
X-Gm-Message-State: APuU4Z/J7jl2+hg83dgqlh/Dag2cDH3F203dcxGPURHQ6khyT+s/9cJQ
 WmJZ3K5qVHYvuQ6RHmqsldRFDGhCykP+yWzYSZ/BCpsZ5rmXZl3ng57gyXcI2/sm
X-Gm-Gg: AZFdTZdsMJyNEsEVE9l70ICUtaNIRXRMywAZhK1HW5pTE6X27L+WoJ+edOc+0Fgeyft
 h6AiGMOueUanJeP8RA2XflMzdzJ2XFm5I6qLs1dHqkS35xfFPlWlUxZnWV1noL8H2JYzVUjUIHF
 ThmfEgO87X0oceKQ1J7ujpWiHgkCcJDhJ7MFKROPCgidjtl1yGflGMcYvE5ccZVnrXGhf4wcC23
 cu+fij1QVCsyw78CJBw+7EFE1xgQ7SrLOAWJbzc8n/LwR1p+9snGg0zglgcWVMe4Fg3RxQWjcmL
 4WpQiUkD/TjftlmYAR5J2LHuWUD9b7Vzo2SFyaa56M56Fcy3Aht58IKrocDVI5ULW5eDJ36vbcn
 1Hed7juU/tWL2dpoaf3diWhFtPjJW5FrDJBiEAc11BlTVImYx4UJaBzsAvVZUFHRI12L0kFHfO5
 GfXHpmDzs4Dj9BrHwTSPRcFnVlW941rNKOw6stm9Dv3hbpdE7O09lYL0JQwhV5SB5IP6bP+aR44
 Acncfgar8x0EJE1MCnD1bznxoAvezuSXoiFveMZNRdOUHCAkO6SRW/nTVt51+H1+WZ3mmwnFOcn
 1O+s7WiFLjF98leeofSkPboOCIYAtNesbQKG45glTIN41vs0vH9qazHCx7WvG2J0zpEo7QlldGA
 tajACicRMfFsMXUkgvAIt0PrqSroiLfY=
X-Received: by 2002:a17:90b:5543:b0:3a7:250:333e with SMTP id
 98e67ed59e1d1-3b41c8dd197mr31416772a91.11.1796013025317; 
 Sun, 29 Nov 2026 20:30:25 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b40f4312dfsm52269511a91.3.2026.11.29.20.30.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 20:30:24 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 04:30:22 +0000
Subject: [PATCH 1/6] hw/block/fdc-isa: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-block-resettable-v1-1-4abdcf28df01@gmail.com>
References: <20261130-block-resettable-v1-0-4abdcf28df01@gmail.com>
In-Reply-To: <20261130-block-resettable-v1-0-4abdcf28df01@gmail.com>
To: qemu-devel@nongnu.org
Cc: John Snow <jsnow@redhat.com>, Kevin Wolf <kwolf@redhat.com>, 
 Hanna Reitz <hreitz@redhat.com>, qemu-block@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Laurent Vivier <laurent@vivier.eu>, 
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
three-phase ResettableClass interface by setting phases.hold directly,
as TYPE_ISA_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/block/fdc-isa.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/block/fdc-isa.c b/hw/block/fdc-isa.c
index a10f34a..f57d5a6 100644
--- a/hw/block/fdc-isa.c
+++ b/hw/block/fdc-isa.c
@@ -36,6 +36,7 @@
 #include "hw/core/irq.h"
 #include "hw/isa/isa.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "hw/core/qdev-properties-system.h"
 #include "migration/vmstate.h"
 #include "hw/block/block.h"
@@ -66,9 +67,9 @@ struct FDCtrlISABus {
     int32_t bootindexB;
 };
 
-static void fdctrl_external_reset_isa(DeviceState *d)
+static void fdctrl_external_reset_isa_hold(Object *obj, ResetType type)
 {
-    FDCtrlISABus *isa = ISA_FDC(d);
+    FDCtrlISABus *isa = ISA_FDC(obj);
     FDCtrl *s = &isa->state;
 
     fdctrl_reset(s, 0);
@@ -302,11 +303,12 @@ static void isabus_fdc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     AcpiDevAmlIfClass *adevc = ACPI_DEV_AML_IF_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->desc = "virtual floppy controller";
     dc->realize = isabus_fdc_realize;
     dc->fw_name = "fdc";
-    device_class_set_legacy_reset(dc, fdctrl_external_reset_isa);
+    rc->phases.hold = fdctrl_external_reset_isa_hold;
     dc->vmsd = &vmstate_isa_fdc;
     adevc->build_dev_aml = build_fdc_aml;
     device_class_set_props(dc, isa_fdc_properties);

-- 
2.53.0


