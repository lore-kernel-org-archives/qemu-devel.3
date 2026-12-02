Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40039606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NgF59VqU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYguv-0006fJ-Of; Wed, 02 Dec 2026 04:46:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguL-0006Th-Ue
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:45:53 -0500
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguG-0004dI-6h
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:45:46 -0500
Received: by mail-pg1-x529.google.com with SMTP id
 41be03b00d2f7-cdac6d19ddaso5395864a12.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 01:45:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796204740; x=1796809540; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1VVHlPhB42pPBvt+N7hKZL5Ny6HerbSUfBKvzJv3P9Y=;
 b=NgF59VqU/HVMSUfdvaKnCcN7T/odC16+Wfwe5UqruAxF8wMDI3kc/fiwHTKKm1S32s
 ZqkQ1NpPblOZfqjD7hQiVk+cvaGd4EoeP3AsY8D+yd3Tn2IqinomI4hrBilzo2oPAvbw
 /zIQhqhAb5nAVAcorMnDgzv2mtyXiSff6dJZgrNFYEdGKMO2t5PZ61eZMlZFQpfd/Iaf
 1hkIGOEq7jFUMxGqVoBl5S9ENWur4JT5Ut0HFUn/6PLSuZ0bm8x0GSQxVlarfaGwRtMy
 akRROvn35wVs5vzuUYGrQRf+yxovTBFUkjIl1Jsc9bVnf2qEz+OnIWIDw79FzYeaM/XS
 8gJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796204740; x=1796809540;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1VVHlPhB42pPBvt+N7hKZL5Ny6HerbSUfBKvzJv3P9Y=;
 b=X7tu6xqu/xNf3Ect5l10Ppbb9AraGzh0acJpoBM5oV919sLx3ftqktiLeRYwjcVrxv
 z51r+EVoedZK9ebwXxxdc9oDmT9HWEh9DbgL7F56JOpSS67s3AvyVoqFpMdhpEFUHnQt
 mxR19xvC2o/BqMpJNUx6hszDO7c6LPh+IudIAdewTdfND/Hnmh0umgJ6Htb4L8FtmLVQ
 PzJWA2VE0vnNVH8NupUNm2e9BTWgdaParv597e5JiK61kcVfaO9sucOI9JUaORTkkw7t
 hMA0A6PL2zRwLpDPIzfsd1MMqREXnuNWSi75u6VxJ8pQxoQrktkN5u7jYTtoso85fQ4/
 DCsg==
X-Gm-Message-State: APuU4Z/gsICjlaEVydSyXQ9OXiwEOCSaHFkWNeFvtwrAnQTDcL1cIPxd
 1oh/RfWn9xWCA2XOARl6ddhc031W/xsaN1ueJTOGZzAxJMAK9Ockuwyt
X-Gm-Gg: AZFdTZf8HAT5Ry5bASh7A84+zCOT+aQqwQp4F9HNJ065g/Hi65WqdLno32f4Q99IYYG
 /7rWy2DR+HaOseYDfQikYmiEIzDW+8ygZ3YP4zZCxxzgKhI3epK7moaqyJp6sa1eLY5oElY+c5F
 Z0uqZ4TmIftXspQLZvtfDgL7jXKVvQtf/vsPGk2ySjgR+lpppJ+G5uXsJIBCAPfa4eXXe5g4hs6
 UkzGIlkxhOKbLKJJdhOyj3ZbCivvckdUN7cetf5vskvnmfZxcA64P26Vc20UTUnejPoyBYBWsLn
 gEwtSqCS0MCLtb9yBs1gDgr7b29rIgoA0JI0yKZxJPWB0NOsO3qY93cJN+1fmEVowLZLE/EXVOo
 XtcUkJCNbcygEupBiyPuKuiBKIuZry7tkvcEBK+vXNVSfdJLfi6ZbZn21dT5ZqOGj6A01kUW7Vw
 EJqMixSCeruW9Pe4GAamPAtWXak42qKGTZ1Y28WCf9zpgdwEnyEH8IUGLTnjMNiA+5igyIHumeZ
 y6kuDg2axC4Wzf/482Vqnjno5QEOyuqHHB5jSOji5KSW2H2nPYOeeGwa63jpN8qPyH3WyaPKpGI
 uGMI4a+EEm1dmi2+DGPSvmYanGVuEVJrZbA18F2LgxXBmnFIUmu0OQ1lHpmVJQ132DzoyK2NGBL
 2gMPwy5Crkn2XUeXqKF3BoT0Jj+dn6jU=
X-Received: by 2002:a17:90b:134e:b0:3ac:9a5e:9ce7 with SMTP id
 98e67ed59e1d1-3b41c96764dmr41701074a91.49.1796204740039; 
 Wed, 02 Dec 2026 01:45:40 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm24414884a91.0.2026.12.02.01.45.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:45:39 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:45:20 +0000
Subject: [PATCH 02/10] hw/char/cmsdk-apb-uart: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-1-v1-2-4c01e5a91154@gmail.com>
References: <20261202-char-resettable-1-v1-0-4c01e5a91154@gmail.com>
In-Reply-To: <20261202-char-resettable-1-v1-0-4c01e5a91154@gmail.com>
To: qemu-devel@nongnu.org
Cc: Michael Rolnik <mrolnik@gmail.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Antony Pavlov <antonynpavlov@gmail.com>, Laurent Vivier <laurent@vivier.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Chigot?= <chigot@adacore.com>, 
 Frederic Konrad <konrad.frederic@yahoo.fr>, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::529;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x529.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
cmsdk_apb_uart_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/cmsdk-apb-uart.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/cmsdk-apb-uart.c b/hw/char/cmsdk-apb-uart.c
index 0631821..50cd472 100644
--- a/hw/char/cmsdk-apb-uart.c
+++ b/hw/char/cmsdk-apb-uart.c
@@ -309,9 +309,9 @@ static const MemoryRegionOps uart_ops = {
     .endianness = DEVICE_LITTLE_ENDIAN,
 };
 
-static void cmsdk_apb_uart_reset(DeviceState *dev)
+static void cmsdk_apb_uart_reset_hold(Object *obj, ResetType type)
 {
-    CMSDKAPBUART *s = CMSDK_APB_UART(dev);
+    CMSDKAPBUART *s = CMSDK_APB_UART(obj);
 
     trace_cmsdk_apb_uart_reset();
     uart_cancel_transmit(s);
@@ -390,10 +390,11 @@ static const Property cmsdk_apb_uart_properties[] = {
 static void cmsdk_apb_uart_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = cmsdk_apb_uart_realize;
     dc->vmsd = &cmsdk_apb_uart_vmstate;
-    device_class_set_legacy_reset(dc, cmsdk_apb_uart_reset);
+    rc->phases.hold = cmsdk_apb_uart_reset_hold;
     device_class_set_props(dc, cmsdk_apb_uart_properties);
 }
 

-- 
2.53.0


