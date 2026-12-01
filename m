Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB1C606A322
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DbT59i5S
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPOl-0000lN-62; Tue, 01 Dec 2026 10:04:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPOO-0000fn-VO
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:03:41 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPOM-0008Lo-UO
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:03:40 -0500
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b501791bb5so3045896a91.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 07:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796137417; x=1796742217; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eZPit3PoewqNwj6wAc2xiYcUCk0PMXxYrkGik7BHvBs=;
 b=DbT59i5SsXwZbe1Z/xtJ8ZpYI4e6cwA4oE2Cx5xtiSH/T4ux9Nfqj2Dwf87SbPAkGu
 s/g6mrF7JIfU0xVjH+3pjD5OoLOs5vYxWz3xDscholcE/IzoiLB0nIhYPk7HO5qaXTxA
 Qbkb1WJ0Irbma2XM+OI+kd4xBVe4GRKZF57m1AzreENSLt2ezrZx8t6aE/IJVAEEUani
 aYDiIlV1FGzPsK0H8I8rCQqdkJwtssWPub1rzy8Y5IUWUL1E1wOCtG/ggEkUmCn62WdZ
 rtXH1vReCKsbjudPtmaNXT2Wdo/r4w0qiUYiJR0zbwX2kIcEY5IKtfo+f7J3yoLLGdSI
 MSAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796137417; x=1796742217;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eZPit3PoewqNwj6wAc2xiYcUCk0PMXxYrkGik7BHvBs=;
 b=nJL6iCp3ITZE2TIsIs7aA2BDrZjbKmWLE6ZSQLpNCmNMEbMXwmu9tWfUE2V6H0o9Wy
 BWg1BgGKk1YuUAN6EIrwFAnJHDXhoncm/JleRUSLx3djwNH/fud83lkkpSAZCtCIUWho
 ownGgPXggvmbBDUF/PeffVkeodfROkZTz6sfcHxIlRtBigY4Vz2dhC139TZiFIBMpslN
 SxLc6vuNkhCdlWxDy34KVK0KT2cxqj9/xdQS1OxtA/ACoKuvuNZT2SSbFoYabeZmiXqw
 lGhEtFG8kD7NaMb5Ly8dhOb5uVjz2XE5CaaBbs/2SpgAn8PSk43L+Ki0kH0J+HDkhxJJ
 yv7g==
X-Gm-Message-State: APuU4Z8GABOux1XDrfMGX/W8jhb+4yBlh6tnTd3lQ/P97+1Dd/GW/q5m
 qhd+zy6wqDUnq4bKvrth+S7CrmowAKReyd5WQZ3dgkijmN3beabhTdKU
X-Gm-Gg: AZFdTZcqzK1XHCGdfmVNqnGhwztkQvSqzurzV13aeOeX79/qG1bp5ZC+fJFIw6v6at6
 N0uyGXmdyqRX3PztIbGcJHeY01n+7nsIS/twrPr4Zo4lwXuPqjheJR6ligZmu7vwxJ0yWRah8nv
 vG6wAVaiHrb5ZcOsaWaNmcIetDNh1042FC769kL2pxGrxTLXRfw68oAoFkdigIM1HnmsGGnNtk5
 4NHmGHQcK7xnkPsgCZX5ar1vJmm/7JxTMBA31m5TAxPZ/sDaYQEnO+L7euscAMjvS8PFx3+NBY5
 BDouHlJRe6yAr+8MY2L7XSv5ExWPjmrP45tV+ZUhUvM65h+IjqgUjecIICXe/2OtQwTAcFlty5p
 XObk8O5aBEHA8E/MyrVkwMjXBcuHnyg4cLgS8dh4cntZunPd1dBGt2OE2d3Xf1cNnzM9NY7MNAM
 fVovTq8d0pcdhxyN2dOLmKJ8uEFNTRi62JuW5Uoje8bIAGHdsrr13e0JWMi29dGOSNZLX4LiQl1
 oRl12VkWm4PQ+4MQ7Gip3USPzK+DdHx83C8n3N0vlz4GZ/jcXrzA1sPnUFx9VgCbbEAXfxHOcnk
 wHDv8yKa6yl0bh25pH1oXn6Cd4PsyTtCjwpjRPRuN1p/ztNsoQI2wis7ov1cpKrprcyNWydMy30
 kr6Oy6e2YPUhMnfdGFCL09oO2FhbWjkg=
X-Received: by 2002:a17:90b:2651:b0:3b4:1cd1:c1c5 with SMTP id
 98e67ed59e1d1-3b41cd1cd70mr23751739a91.29.1796137416669; 
 Tue, 01 Dec 2026 07:03:36 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b6fc28asm29133768a91.1.2026.12.01.07.03.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:03:36 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 15:03:34 +0000
Subject: [PATCH 4/4] hw/nvram/nrf51_nvm: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-nvram-resettable-v1-4-eba0a38e92cf@gmail.com>
References: <20261201-nvram-resettable-v1-0-eba0a38e92cf@gmail.com>
In-Reply-To: <20261201-nvram-resettable-v1-0-eba0a38e92cf@gmail.com>
To: qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-ppc@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Peter Maydell <peter.maydell@linaro.org>, 
 qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102e.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the Resettable interface by implementing the hold phase in nrf51_nvm_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/nvram/nrf51_nvm.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/nvram/nrf51_nvm.c b/hw/nvram/nrf51_nvm.c
index b841ead..6851c36 100644
--- a/hw/nvram/nrf51_nvm.c
+++ b/hw/nvram/nrf51_nvm.c
@@ -346,9 +346,9 @@ static void nrf51_nvm_realize(DeviceState *dev, Error **errp)
     sysbus_init_mmio(SYS_BUS_DEVICE(dev), &s->flash);
 }
 
-static void nrf51_nvm_reset(DeviceState *dev)
+static void nrf51_nvm_reset_hold(Object *obj, ResetType type)
 {
-    NRF51NVMState *s = NRF51_NVM(dev);
+    NRF51NVMState *s = NRF51_NVM(obj);
 
     s->config = 0x00;
     memset(s->uicr_content, 0xFF, sizeof(s->uicr_content));
@@ -373,11 +373,12 @@ static const VMStateDescription vmstate_nvm = {
 static void nrf51_nvm_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, nrf51_nvm_properties);
     dc->vmsd = &vmstate_nvm;
     dc->realize = nrf51_nvm_realize;
-    device_class_set_legacy_reset(dc, nrf51_nvm_reset);
+    rc->phases.hold = nrf51_nvm_reset_hold;
 }
 
 static const TypeInfo nrf51_nvm_info = {

-- 
2.53.0


