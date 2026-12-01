Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8CD606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FrrN/EOw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYSJJ-0006z7-UE; Tue, 01 Dec 2026 13:10:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSJ0-0006kR-0g
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:10:23 -0500
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIx-0000MH-0m
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:10:17 -0500
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-8c20d68c83fso6807075b3a.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 10:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796148613; x=1796753413; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1mVf6qpeJ3ddDF2H+AdsnUU1XD15o+nUxc67iUpzZJo=;
 b=FrrN/EOwRsMFvWWVMC/sW6xafzETrD6bl/DLQcbb/wUsq5YvvaCvxlIoZcr7mjRfDj
 6K5gtUp+iNF+wW6S4zMSFZIaHgrmM37x2lS8w10zhARJg0LU8yIjU46XXKWnf42F/4rl
 4+3C6RGNVM9HaXWPYmkJhg8upfZID++5fwylCydfmMZUOnaCwZTuAC4niWzed5GNgNuv
 0nnNSimxvE2qTy6lDKBwAt3fjbfd2q+e7x1s5Pl3G1nj8wUNVrKinN2xEjOjLNVbi/Nj
 2zmgRE+WHQRgmxntbGLXdR2xzgmMZvKBgEpDUcV44G2RXXE3fAzEqz2SIopXZMK7xEH1
 FrDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796148613; x=1796753413;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1mVf6qpeJ3ddDF2H+AdsnUU1XD15o+nUxc67iUpzZJo=;
 b=w1DJWmcOvLq6ZCM+Kz7eqBQQUgQMpbRpbDHWT8E9XH71PD2zb4mEvCNfJ7Js9pNjo5
 Xp4NJ/uDcKHt6HriaeWjOFgH1EVR9eAjQicNETtQlsrfdu99kYEmEMOdG0wqR3MlLZSI
 MyMQcoTXVHQRlj1+liAm8L/L2rhnVg3PUXRlNm9zTd6PAOjz69XtuCSSbJme/ixSJB8P
 ZHwkw9HsRifGg0il6gC6lyrSbIdER1GKj1577MQr66nM+qjXlzyGUUP+0FOBTV+1iAot
 O6r3nx8cBDLiAajIIKXxwL1hKuX8BDu1Ffxcr1odSGCMvGpDG4LsYU1lh7xJ8R5oO8W2
 nMTw==
X-Gm-Message-State: APuU4Z/VD5wrdTwx7EAGreB7x+v2bNFQYVv7oA2DLevEWpO8TgBmeCdl
 GVjf/spaaJpgoxvuU+YThGImi0pLQG8TRvQmAdAp4pjXjNH3PTJe9GBs
X-Gm-Gg: AZFdTZfMpGr8ZtIsfZRWtxtl7bYM9AS+mQGKq97gKMg/Kkctqpl5brwSAq23dOo+Arv
 CKRdBkITZt9Z5R/Afyv313/1dKQ7UnBkw3NX4S1+GYkw+XYHoI9iqRuDZRkldZiStCaVIrA2RTn
 1omusqjaapkbpACbUrYoa0qtsq63MaiJH5ZGmT91o052YH0vw0X3G2a0SfSKVfsWEmycoLLoHAj
 B6/E30DZQfOsINjex0MG/6htAIVpJ9lTtpLI72cF/a/k2vdzXqXEkTVjGf1GbuNxItxkrd2q5r6
 0e+lZYBljmcrihMDiVdxab79LbihsG2rK5W9kiVSP9fi2Y0Ve3wT6udAxcWr0yHQaAy72R9+0YT
 /HivbxQREmIkLjk4o+culxsUVvw3kMsu3QKMiNgGXId72W1bSv3vK12iwJYaC5e+zzMWhXq38ut
 /jzUEc3eVoq9Ah7RBLE4IdGOwUe7g6AuUgbvBIJjqtGsDy0zop3nXIvyKG4PC00ttogFBodwOTV
 yEQ94gOQrJCUTbDa2HBpvnnaiunCuBXMKC4pK3qdEsVLPxrPSRPaFsnk+xzdbZvZ8vYQANiShl6
 fTeq52VH84ZUn8748A3ePM7nWSrjqlrEBxt+RTr+A6mOGoaj1WstDCtuIX/LwapnthrFbOmC1f4
 MI2YpldsyPNzPmLHHS9qqAoTa9rIbaQ4=
X-Received: by 2002:a05:6a20:8c83:b0:408:3e4b:799b with SMTP id
 adf61e73a8af0-4083e4b7fc0mr13722824637.20.1796148613472; 
 Tue, 01 Dec 2026 10:10:13 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde797af60dsm18681806a12.29.2026.12.01.10.10.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:10:13 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:10:09 +0000
Subject: [PATCH 07/10] hw/dma/i8257: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-dma-resettable-v1-7-947a4c5ec46b@gmail.com>
References: <20261201-dma-resettable-v1-0-947a4c5ec46b@gmail.com>
In-Reply-To: <20261201-dma-resettable-v1-0-947a4c5ec46b@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 Aleksandar Rikalo <arikalo@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::434;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x434.google.com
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
i8257_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/dma/i8257.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/dma/i8257.c b/hw/dma/i8257.c
index 8ff4cbf..89a3648 100644
--- a/hw/dma/i8257.c
+++ b/hw/dma/i8257.c
@@ -487,9 +487,9 @@ static void i8257_dma_schedule(IsaDma *obj)
     }
 }
 
-static void i8257_reset(DeviceState *dev)
+static void i8257_reset_hold(Object *obj, ResetType type)
 {
-    I8257State *d = I8257(dev);
+    I8257State *d = I8257(obj);
     i8257_write_cont(d, (0x05 << d->dshift), 0, 1);
 }
 
@@ -618,9 +618,10 @@ static void i8257_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     IsaDmaClass *idc = ISADMA_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = i8257_realize;
-    device_class_set_legacy_reset(dc, i8257_reset);
+    rc->phases.hold = i8257_reset_hold;
     dc->vmsd = &vmstate_i8257;
     device_class_set_props(dc, i8257_properties);
 

-- 
2.53.0


