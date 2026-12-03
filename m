Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5290606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+WI0wbQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYz5Q-0007N8-GH; Thu, 03 Dec 2026 00:10:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz4q-000771-I4
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:09:52 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz4o-0006Ft-PH
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:09:52 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f03f3631b2so69332595ad.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796274588; x=1796879388; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HcN1nqNh/AynJYpUWTHVns5IljFZoF5UgvpGt4MIm/o=;
 b=n+WI0wbQJ6ww8N7IdxWi16C6FKcXbRBLLhAPJRB3sNaDvEXDmFiSswHx3MeLO6x+Zb
 0dP98qCiwP9HZkDnSp5shSEqS6JzfjiaUBeIwWDDaDWqYIqt53cO527DahO2F0TAX7dX
 T6UEpWAMkGTR/StexrrKwNiAvbRd8xdvWbd1LsNvjckS7SeNxL4BqT2KA+5kdohosr7A
 6CibIlY6WSL7RUEioFcUBHRp9bUz+bop2yb7iCOggJDj23hooNwBSmia32f3bRlOjAeX
 oehOa0wjIPU9az/OP+JlvtegjmCBtYreqrMS/njiDEDy8woeUyGpqYymj4hPRZm3sLgu
 D9UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796274588; x=1796879388;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HcN1nqNh/AynJYpUWTHVns5IljFZoF5UgvpGt4MIm/o=;
 b=Iwo/KXrst8lvnJHmXNYWiPBW/gunSNbyJ/9H7OlRgV9fVPwuPyU5SKVvbiHjWywR1B
 GBadKX1OoFAoT3BSa0z+YFV/g89eECw3kP1V2gGY5TxfdTW3vfUVzy1RRlLrJ3I3d9A9
 fo/PVGpfzbmZPzcakg7nnxNDdLELWedwDozSCRFKGcOdJEO06RbL9NAy5wXfedFkdY0O
 l/kwhYlbmshfGt9bP5AV0tOKgBfZJtrwyFTc/MpBL0hluO+iKL6miGsF0hneGDJ8trUn
 Kgc+pi4BCruvrX8cOPOpZsYDxt+aoEq7Xm9LscDRcVxMJHwyXdAxxQR2sZ5nXauCHGeQ
 zF4Q==
X-Gm-Message-State: APuU4Z+PPlxtm5E/Z89JPS6fzOnBYWwTehVotiuvOvHAVcihvD3TWUBl
 2CkHA+K8P9DJmQ6CU/tgw3Vdw+keQ9sVe2/0ssBCfrYyXrFMoHpYeQUp
X-Gm-Gg: AZFdTZdCSqb8lBWZaXQL0ag9fGImBVnhSmgrHKywO1FwoRPZ97GyYP7HQkQVgM/5NlH
 ss4IH3VWcEok4U0mikWyB1WQ43drRfFFTNgyLrMrECdrQ1hqrXKRLu430WbEwh905tAUSLf6CH3
 12rN9eyxy6E/AwFa10yjHiPA4nri3usKS+nlCMavay8m/geZCGgmOfTKidyp7bCtFhozIB/s4Zi
 8UhpYmZQmhFFCS1SvpbLMxeXAZsZP2L/dfzngb4WzQQIzJAwwn3tud2jXQIVQnDv+y0USvV5qI4
 ZB+iT9JbqhESS+MqnQNUgKKpfMlAb2x0u9etQzhDwwUTOwG+IC48kUVJkR++b++yv0QsY5BIPzm
 xwrh6HdKLiVnTpADFujrJi8/CR1YtsBkcQ/tiA94fhHVT92NPPv4ajtMYGG6nDaYpuoI8bQV2Ky
 P3cIEEMplpIgOS5VOnXaq46kHTW039llStI7fos1gIXRpyfPyxRdvYfyR/NL3VEEwZXiXHkuwgw
 wdysXSA75JFB/YzTaberATXpSzZ2TL7NKpjLwcK6NGDFHlpl40Eh6vjdraPM/3gmaqoZFhDu0X6
 9b7nm4Ux9uIhFnof/H5enwYiG5t4ybPB+ejUZArhc+96uRQxU+HSqWEDp2NDRFXJIZ+UcFhWjE/
 6CV0/3hhMYv9mxy+ta7hD50LDoToJ+eU4bf2GZnp7zBQJMvUStnZo
X-Received: by 2002:a17:90b:2b50:b0:3b4:c66d:262e with SMTP id
 98e67ed59e1d1-3b4c66d27a6mr28564105a91.64.1796274587808; 
 Wed, 02 Dec 2026 21:09:47 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm18063867a91.2.2026.12.02.21.09.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:09:47 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:09:45 +0000
Subject: [PATCH 4/4] hw/intc/xlnx-zynqmp-ipi: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-arm-xilinx-v1-4-678098a4b557@gmail.com>
References: <20261203-reset-intc-arm-xilinx-v1-0-678098a4b557@gmail.com>
In-Reply-To: <20261203-reset-intc-arm-xilinx-v1-0-678098a4b557@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert xlnx-zynqmp-ipi from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/xlnx-zynqmp-ipi.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/xlnx-zynqmp-ipi.c b/hw/intc/xlnx-zynqmp-ipi.c
index 3538a0e5db..5fca0be985 100644
--- a/hw/intc/xlnx-zynqmp-ipi.c
+++ b/hw/intc/xlnx-zynqmp-ipi.c
@@ -260,9 +260,9 @@ static const RegisterAccessInfo xlnx_zynqmp_ipi_regs_info[] = {
     }
 };
 
-static void xlnx_zynqmp_ipi_reset(DeviceState *dev)
+static void xlnx_zynqmp_ipi_hold_reset(Object *obj, ResetType type)
 {
-    XlnxZynqMPIPI *s = XLNX_ZYNQMP_IPI(dev);
+    XlnxZynqMPIPI *s = XLNX_ZYNQMP_IPI(obj);
     int i;
 
     for (i = 0; i < ARRAY_SIZE(s->regs_info); ++i) {
@@ -358,8 +358,9 @@ static const VMStateDescription vmstate_zynqmp_pmu_ipi = {
 static void xlnx_zynqmp_ipi_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, xlnx_zynqmp_ipi_reset);
+    rc->phases.hold = xlnx_zynqmp_ipi_hold_reset;
     dc->realize = xlnx_zynqmp_ipi_realize;
     dc->vmsd = &vmstate_zynqmp_pmu_ipi;
 }

-- 
2.53.0


