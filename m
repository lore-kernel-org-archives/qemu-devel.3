Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F45606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ch6YflcS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYz1z-0005H0-JZ; Thu, 03 Dec 2026 00:06:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz1x-0005Fp-Iv
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:06:53 -0500
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz1w-000866-41
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:06:53 -0500
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8b67f25e6e1so6930352b3a.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:06:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796274411; x=1796879211; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h2jOtihNwqOdZavEuctS0sh+4pmtyIWrDlR/NGj1pAk=;
 b=Ch6YflcSRmZ8QeSOix3AJyRnl48yae9P3bmkI3YWOcXoiWe/ve88zTG2zGzI7DMtr2
 1Xt/zsL+oPr57+arKWZBU7YWElhs7UEMq3nu77KBfwnhnG7u1No0XQ5VK/PFED6TR0me
 wGxRaGWe3ZNNSWRy+u5+789Wc1cRxW/teueKljk0Gz681fS9IgNkCeSvJY/hJX8LOUS+
 XrCV9Mh19ULQGeXlY5QJfIAzeGwJDOrOofv6+mEXiJBk49ZeUiLsyN4MyExIuhiV6jdO
 J7F6x+G9EqgpCMgIfpgghvqVBVXbypCc4LXRxLDg3wd40ffN53eUYvuB/980c7y/997Y
 1W9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796274411; x=1796879211;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=h2jOtihNwqOdZavEuctS0sh+4pmtyIWrDlR/NGj1pAk=;
 b=iWyRMRnd3aI77ozXzGvPp9CaAKfiY3BSao1s9OMPksIB/dRceHjDbJITNBYS1RduTD
 VxQAoaD353AOHppK9KEqkTCl9Dh4UyAZ0RwAzPlHp8uAt218e8VY4E9pIiFaIiEuyIUh
 SoqjtPilfm5MZWsYwR5RhlDKSJKrAq4M1Chn++zbEwRnq8MfuxtK0mKg5VGGBlfM6rOy
 A7bJndlcInGYS3g9OPGHG9eCeLY8/iw/9fu69GdT5N4iKmE+kVhvfTAUb1GgevNJoWTV
 Jz4BrRSUpUZepGtVnwyISBfv6qGX4B/RXJPUX8DIn/wlJRPGKqUZQfbuFEEl4JgYey35
 KNyg==
X-Gm-Message-State: APuU4Z9BVjOayja9PFhxC/8OuLRNHQ6lQ1wQfZsA29Oi0NkU+YWS3gnd
 6CUg/qESwRIvwsfS0XdpOpi0R9apK/9twNGbeSNlS0g+aJelYmHs3dji
X-Gm-Gg: AZFdTZctrVPPM18vIqhr7+XrQwLF3xRG0hcsItqZq1odMfafGMhswr63N7qPirj6rtg
 CkahShrx6I59YETJtKouTF1weKdTGMhl2sbOIoeTv3hUt0erMBqWEsKD6Ty7t4EdmixzmMlc6hr
 9gX+7sJZo35KfRIyxLM5xtaMjlSaXDc12w8e/bW/aOi0xIX7KS7GwTIwGJRhK7POa5dW+0OeCJr
 Uu3nBwMKPiqlTZ+Wh9zSyB5Ik4I5nxII021XLC3u+/FzgvBD7abazeXK9PNVAArFtRbFvUT1leq
 YKYqkOJyUR6nO0PFXhmUoqVrvc0cxMGmlnMfpuzMnLKz+qIea47uQejWShu//AmDx1EctoaOIzn
 3orAUBPoo1PWRDhfE4IB+OliEemdhIJaXyIn6TNEbXYyuqeOeEm/3WPNQ2c4cHX8YqB7sJZTHMP
 9Lors7MxGDawmnygyGaIhUcKJSPlv6Du3LyQTi61EtdUz8JU41DXowwk+/0B6xvJPrGTiT0xdJ8
 ZuxIJRx42s3v/vEiCtTi1NTzrXIBliMfGIRu/tp/f3KQONaxS7nMGPOGFPKbxf0n43JjxdT8jnX
 BWxHBiRln4I59+lmUNBlflhAks1DZebHyv7djJef+txDYhpr7GTiZV0+7i8fwRcixWWbwbVBdR2
 gNQEHCB4N9zxfJyC7nhh2BlG7quyAG4w=
X-Received: by 2002:a05:6a00:f07:b0:881:4b47:f31a with SMTP id
 d2e1a72fcca58-8c87baca5c4mr38234590b3a.11.1796274410596; 
 Wed, 02 Dec 2026 21:06:50 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e457d1sm22550837b3a.30.2026.12.02.21.06.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:06:50 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:06:44 +0000
Subject: [PATCH 4/4] hw/intc/ppc-uic: Migrate from legacy_reset to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-ppc-v1-4-7d74a81b7e9c@gmail.com>
References: <20261203-reset-intc-ppc-v1-0-7d74a81b7e9c@gmail.com>
In-Reply-To: <20261203-reset-intc-ppc-v1-0-7d74a81b7e9c@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-ppc@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::435;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x435.google.com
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

Convert ppc-uic from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/ppc-uic.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/ppc-uic.c b/hw/intc/ppc-uic.c
index 5090101f07..4823c82c9d 100644
--- a/hw/intc/ppc-uic.c
+++ b/hw/intc/ppc-uic.c
@@ -227,9 +227,9 @@ static void dcr_write_uic(void *opaque, int dcrn, uint32_t val)
     }
 }
 
-static void ppc_uic_reset(DeviceState *dev)
+static void ppc_uic_hold_reset(Object *obj, ResetType type)
 {
-    PPCUIC *uic = PPC_UIC(dev);
+    PPCUIC *uic = PPC_UIC(obj);
 
     uic->uiccr = 0x00000000;
     uic->uicer = 0x00000000;
@@ -284,8 +284,9 @@ static const VMStateDescription ppc_uic_vmstate = {
 static void ppc_uic_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, ppc_uic_reset);
+    rc->phases.hold = ppc_uic_hold_reset;
     dc->realize = ppc_uic_realize;
     dc->vmsd = &ppc_uic_vmstate;
     device_class_set_props(dc, ppc_uic_properties);

-- 
2.53.0


