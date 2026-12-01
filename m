Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F20C606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SkEr+yCj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPsn-0001qg-W3; Tue, 01 Dec 2026 10:35:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPsk-0001Wy-CP
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:35:03 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPsi-0005mb-Ig
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:35:02 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f0481b35c9so70183895ad.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 07:35:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796139299; x=1796744099; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=y5oZSEf5+rJl7wwPJoy8ajxTNfQ5zPLZsgD71NJ24mQ=;
 b=SkEr+yCj5QLlXd81soG9rhdkJ4aWleLimz8XjTBKaNEZ+Q4OcNbBxjAxcuotERlnXQ
 5Ipfs8OBlozfpVRNVavtCNoep1dofVVkBZ45+gubJ7SzLTs8AiqWiHm1xzbgFoLEdkSE
 R09ocUFdxxjY6dAAR91b7BWrhkLi0KiAXoFldc+IR1GrhShHEfLktX+ihWwV1xW+24SJ
 iKcOx8fBMt2wvGDyVl5ZdT5YlZRSI8P8qrFvQeRbh8vFr/33+SzcMt+FSVNtepa4IAQ5
 dfny15PUdlhwlSy220/2y+rkZ2n/O1FJcpm0T4594RoiYnyJzQDVnmtKUYxM+dmS7FwX
 I9Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796139299; x=1796744099;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=y5oZSEf5+rJl7wwPJoy8ajxTNfQ5zPLZsgD71NJ24mQ=;
 b=1P96bwLO2HVlG50/99SmTifKiRbKQg0w6tToGmkaCMhlsJ3H1g0AjVQUppxBxI5xp/
 MLEUW+9ztZyqihr3vks8+lm9NPrgrFJ+taHJWpXuzldrZSjWAYPA393yV466rHuYz59Q
 H9/bfPjd4zJkJIN0fnjLJa9nTTV6xG4XBnwrBgfjV3rHQEU59itS1lFe7W+IJ0pcEABL
 vBL9ZuxdGCDCL9i59T2ChopOoLSl8wW3BMMnfP5u7VtKU/pteln721l6JP2nWzHfoNDe
 Qx+z2Suj4IG49S25jTYEq+4B4K8x76TfJBHvBF8WGQQExMZi+5AbmLjqcKVWftosU/Sa
 gRtA==
X-Gm-Message-State: APuU4Z+blg5n1w2MSfEFTmAHqH5dDE8s+1ga4+gV1078CnReKXsy7tvb
 g85njEAroJ9W/ybeHqBWpPWHP09MHOJIpCZEeJyroryphxxhbFBZlG0z
X-Gm-Gg: AZFdTZeQg2ZDtIMtTcuent2+MnvL0kDofi9x4g5jdvQX1lrElOXgwFMXBcv7yXcgFtD
 yBm4vMbVoXkRqLQ+FJsi8+UwbkWa3dj0FC89eG/LdtJtuiUyrM6s9tMM8PD/5V5kiK0cbsMHewR
 uiAjMv1ng9nz8HjudFO53bPiH2bnT9pmP9u4cDOtv74wKXUvE/62VPqTgoPJwrTErO7EZfitNr7
 ZKFjwetCe0YT5uc/bBeB46mfCFCV8WwTDP1elr47ZjkQaw/7YIatz0f+cXIgBveHCiNWgCbpCtR
 uRRPiO24TFWiJ3tgOfXmC34IQnpKeSoB3xviePya5EIvPmwG4nmRFi7y0yFl8cRv7rD28UOzc5C
 0cKDUE1Bwk3aazvbMr13r7WZcoa6leZaBcz7HWiqpO7Tmar1c2cHy2HzOy4wXha66Thgtf+kBip
 fggI6YU15WIQ016sVOpOw0kfTNQGuwyg9uLqhtFLaxtcx4M6j+gsZUGZ+/PUJz7cIsitcHI0b4l
 w2imgRPZAeVPMJU5bcg0Jc54Sp02ujmvhSQRBCCEzeCz/1rtzhZPls9AnspVWWq7Wc+5PiCCnMh
 eFLIVvzmo6fNlv1PB5fiujKT8SzquFzwhrPvVXROMx8tV6C4y7vRrXMV/B3qqpTs6qRUbNmL2Kk
 AyQaye4QgK28c53DMNk5kDuojuWwPoMJ1
X-Received: by 2002:a17:903:1cd:b0:2ef:e36f:c51b with SMTP id
 d9443c01a7336-2f09ca846c9mr299297285ad.48.1796139299025; 
 Tue, 01 Dec 2026 07:34:59 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08164dacbsm154804915ad.68.2026.12.01.07.34.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:34:58 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 15:34:53 +0000
Subject: [PATCH 2/2] hw/arm/strongarm: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-arm-resettable-v1-2-9e01ca9e7a72@gmail.com>
References: <20261201-arm-resettable-v1-0-9e01ca9e7a72@gmail.com>
In-Reply-To: <20261201-arm-resettable-v1-0-9e01ca9e7a72@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase for the StrongARM
UART and SSP devices.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/arm/strongarm.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/hw/arm/strongarm.c b/hw/arm/strongarm.c
index 5a32421..60985fb 100644
--- a/hw/arm/strongarm.c
+++ b/hw/arm/strongarm.c
@@ -1274,9 +1274,9 @@ static void strongarm_uart_realize(DeviceState *dev, Error **errp)
                              NULL, s, NULL, true);
 }
 
-static void strongarm_uart_reset(DeviceState *dev)
+static void strongarm_uart_reset_hold(Object *obj, ResetType type)
 {
-    StrongARMUARTState *s = STRONGARM_UART(dev);
+    StrongARMUARTState *s = STRONGARM_UART(obj);
 
     s->utcr0 = UTCR0_DSS; /* 8 data, no parity */
     s->brd = 23;    /* 9600 */
@@ -1340,9 +1340,10 @@ static const Property strongarm_uart_properties[] = {
 static void strongarm_uart_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->desc = "StrongARM UART controller";
-    device_class_set_legacy_reset(dc, strongarm_uart_reset);
+    rc->phases.hold = strongarm_uart_reset_hold;
     dc->vmsd = &vmstate_strongarm_uart_regs;
     device_class_set_props(dc, strongarm_uart_properties);
     dc->realize = strongarm_uart_realize;
@@ -1566,9 +1567,9 @@ static void strongarm_ssp_init(Object *obj)
     s->bus = ssi_create_bus(dev, "ssi");
 }
 
-static void strongarm_ssp_reset(DeviceState *dev)
+static void strongarm_ssp_reset_hold(Object *obj, ResetType type)
 {
-    StrongARMSSPState *s = STRONGARM_SSP(dev);
+    StrongARMSSPState *s = STRONGARM_SSP(obj);
 
     s->sssr = 0x03; /* 3 bit data, SPI, disabled */
     s->rx_start = 0;
@@ -1593,9 +1594,10 @@ static const VMStateDescription vmstate_strongarm_ssp_regs = {
 static void strongarm_ssp_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->desc = "StrongARM SSP controller";
-    device_class_set_legacy_reset(dc, strongarm_ssp_reset);
+    rc->phases.hold = strongarm_ssp_reset_hold;
     dc->vmsd = &vmstate_strongarm_ssp_regs;
 }
 

-- 
2.53.0


