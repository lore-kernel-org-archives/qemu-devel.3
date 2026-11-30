Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAA5606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+2t46/a
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY7aa-0002b8-9N; Mon, 30 Nov 2026 15:03:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aX-0002Z1-Rf
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:03:01 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aW-0004uY-8Z
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:03:01 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f04e3bf46dso81797235ad.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 12:02:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796068979; x=1796673779; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SK1O8PMKWnutF5hY5qn6vuN6SlEJAh2k+F5YRahiKgk=;
 b=s+2t46/anNg08noC9iEguph1AL0Fi5p2tIFQCEljIije37TuVYjUDoONkA6nWp6d6p
 dygv3OQ7wpuPT4ugUOXcysmi06vBzZokajwoMcIcUgPLr86dXISrCgHJLXoZTtpvP8yV
 UC2FyVufShmVHkCWwD8zVBqa2ggKcnRj9cDdKo6uVYEYObXPiEZpHQAzrqnIIsanUWT6
 qcSu35M08uEllNrUOItxjqR1ZJ5ULKBgZIPT97QN5h0dTE4b44BP2mP6961uQZsFOmxx
 YXLbTJ6uMTb/JLp6yulrkhM8LUDRSljP1ZHokLp9uzF38iO7BW1djWbV0yTXcL+8sRGd
 EBEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796068979; x=1796673779;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SK1O8PMKWnutF5hY5qn6vuN6SlEJAh2k+F5YRahiKgk=;
 b=li3n3lBKNc15+njwFwWP6wj++0owiv5HH2QVmrDvw37L/6NbDvntQp+MIXXbt19Lr8
 T8vy1joZnAT8LKKHzEBbecHWI5fYSGp6VQHNxoGfsPK0OD5/plAlKmXbAKhiwpxaO0gH
 SQtCzb/njwMi15N8BeNCfKp5YdU0/KWUtIMaMu+rPPXWn8B/pO2M69TpcWhqHO0QA/P5
 RTEuGbam+WoxrvDT6LuB5pDh4fYs5H0MgLS0iJnFrZ2TdCPpRUHLGhopdMii34WqJOrP
 BQPwC2MmmppW/AAN8EHjfA58/ioNp/lct0juw0+3FE0WX6ZYGc1qgnwZ+Jx1Ci37aZ/d
 BFZw==
X-Gm-Message-State: APuU4Z/lgfMf7mYpZKSRykid8CdNRF70azGa6Y6mqDo8VWd3MRLuXcAQ
 EF92s2a1SPySIzWS/CwSHGWA0haXUk8JW38JUes/+nClixdFeI2vGUkY
X-Gm-Gg: AZFdTZeaOzItyun/IuagYFuJTfSkIwAV/Ket09UvgIh/gJVedddlOcowsE6X65WDXd2
 qy7/AUfogjCKtr6rd1RX8Ro+U89Sj3LpWTCdM7PJr3JZOZrxMmsftCNjeuvR+sEwfIBX1coI0kO
 S/tOCniPT4/iOZdA/V/7kIbpvImD6VsFYqFSRtY6RcFPiXRvSv6fGPp9Z9s23zci6H9/SlySZsz
 8dht11/tUFUAW0UeJDzzkkFHRdQrk92fZ7TWQif04cUhp92XVTCeQscjPH9eXFCfjauT6JebrYg
 lCXALPaaDuVFsFqj9QwwFiD6cc23zeBI+qmpNtIkhqDUi0vvJ9CKeo6JrJAnQqzG/Q4L1jSqhqd
 pyrvz+ztuCsf8k6NRoupcpXB5jTXAH0FIpgHmlgaUgk6d17EiPHf/SFOFWhJBXtRmxC2BqcByAL
 VYXT07Qp1ojEV7CMDhM1iIQmQ2O868zR0Eba6dFueifBA7O+b6y+bP7HIMWazLVDL/dNM3LVBEf
 WMitAwvP5muR+wgtAYP9I7p8e36xbcJxWhvhqpJH91D9YxMQFGCH7Bk2ypBO4I8ON6tFCOP2bbR
 XfJzGvcyD7E6N7UczxaSUh91fayQOHPe/BHD/BpcDD2nIpzLaSSxly2XtYR1XRq6W9zCDxN0QWj
 bcujvwEMAFu2LMaDNhka4Nt7p/gDJWd4=
X-Received: by 2002:a17:903:b4f:b0:2ef:f0cc:17ce with SMTP id
 d9443c01a7336-2f03f1ceec3mr396785405ad.11.1796068978546; 
 Mon, 30 Nov 2026 12:02:58 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f14fc8csm167112605ad.74.2026.11.30.12.02.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:02:57 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 20:02:47 +0000
Subject: [PATCH 05/11] hw/usb/hcd-ohci-sysbus: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-b4-usb-resettable-v1-5-2ee503f50c8a@gmail.com>
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62c.google.com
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

Replace the transitional device_class_set_legacy_reset() wrapper with
the ResettableClass interface by implementing the hold phase in
ohci_sysbus_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/usb/hcd-ohci-sysbus.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/usb/hcd-ohci-sysbus.c b/hw/usb/hcd-ohci-sysbus.c
index 4f51eeb..de3e688 100644
--- a/hw/usb/hcd-ohci-sysbus.c
+++ b/hw/usb/hcd-ohci-sysbus.c
@@ -48,9 +48,9 @@ static void ohci_sysbus_realize(DeviceState *dev, Error **errp)
     sysbus_init_mmio(sbd, &s->ohci.mem);
 }
 
-static void ohci_sysbus_reset(DeviceState *dev)
+static void ohci_sysbus_reset_hold(Object *obj, ResetType type)
 {
-    OHCISysBusState *s = SYSBUS_OHCI(dev);
+    OHCISysBusState *s = SYSBUS_OHCI(obj);
     OHCIState *ohci = &s->ohci;
 
     ohci_hard_reset(ohci);
@@ -66,12 +66,13 @@ static const Property ohci_sysbus_properties[] = {
 static void ohci_sysbus_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = ohci_sysbus_realize;
     set_bit(DEVICE_CATEGORY_USB, dc->categories);
     dc->desc = "OHCI USB Controller";
     device_class_set_props(dc, ohci_sysbus_properties);
-    device_class_set_legacy_reset(dc, ohci_sysbus_reset);
+    rc->phases.hold = ohci_sysbus_reset_hold;
 }
 
 static const TypeInfo ohci_sysbus_types[] = {

-- 
2.53.0


