Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 938D4606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qLMm77zT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYuMT-0003nc-V0; Wed, 02 Dec 2026 19:07:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuM7-0003hy-Uf
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:24 -0500
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuM6-0005Ce-4J
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:23 -0500
Received: by mail-pg1-x52a.google.com with SMTP id
 41be03b00d2f7-cded3aee68bso189152a12.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796256441; x=1796861241; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AY4cL57dGPWKFQ/4Kz72Q1cWGhKLbiQQVzB+oUrVNHE=;
 b=qLMm77zTdW4S6LV+dJQ/OEZqhV4jx1aiKRAyBezu9BLXqVOMqZ3xSh9nKwLEpWcUUg
 vE5nq2rudUWrE7qgs6sCkUjE5acJQXNFj/c/JxH3yigbQ/zRkol8NNez46Eb3uE9+k50
 HLHJA/84x24V+HgO5swCYuiGajvc4eIzv0vS8TZU5anZuJk3wt+nF/sdbQ/HB//J1tc8
 YHhL6AeCX6Eva6/JgxJlQokP/907nl7GyqrU2SUjBx0K22k/GBHC7NX7Dtct4SO1ySvT
 Q7slvn55pz98Jr+OUNTo+2noEGFaUM6rPO1VAsL4akz+xEeoo5P1qZyCQwHpZ54FGDCA
 hbKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796256441; x=1796861241;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AY4cL57dGPWKFQ/4Kz72Q1cWGhKLbiQQVzB+oUrVNHE=;
 b=zDsg9IfV7XuUaswQgVxadGzu7bsx3ZhgN/bSGIhTdkSLXgHTdmJyy9T6h26bnOW+lC
 Va/zBU/5+SaVSUD4InYydM+KvzIl9T18TQVx1Blda38ou/IRLmmk5OjDYJugjZMKiItt
 sEoWgqFBZBden8cehxloETPWph7XYLA9E0zgs9gQeGYl7R2l8uAh7lDUGr0Zke5MBKvA
 ZiTO3sjyAT/rdxFJppc9QIHgnguXzr9QB2OsciQWz/W2sC0STPl4NbNJ4NDrKoHANqkf
 7ERx0Sr1JDTHqatpJuQ2fbtKLcBgcu6fMx2d+qRC1T2l4arqIPhCOMYq05nNbiIwF02W
 FJfA==
X-Gm-Message-State: APuU4Z84E9s7Cp2M0/ZNpAoNy1ZCAo8MRdTld9kELWc9W32RiTP7rAdj
 qHUAFYchHNgdkcyU4Kb+7UDyDXYYwruguIdubwRhCg/GQXQe98/Xq6TmBnz/rz6I
X-Gm-Gg: AZFdTZdWcCJhSMLF2hWprR1TCoS4iqR/PnHruiXBdbWAT6uQLeDkLq/9pO45ywfJ4hb
 7pIi5O7q8KYSQFex8UvMSU1wChLWoZg56seVg9wOLsckR3487jUvpDdRoTvqGhppMr1SLEX2D8n
 akEQ13/p/djUnJ/iicq1SniNvAH0OcHcq8COTs6sTOWL4u2XxLHttxxRB89WkWtjrvfsdwqh1gj
 8y1MEajjFH7t9Xlux+ajsu6+avFXkONxp0RfAQnK7kFIwcWvbEZtGv41MVNwgzcrt4PAyH0YdTV
 JnS6kAL2NXRoNoXjyJfPzkbpp/f7sJBPveJqoa3peG0NSm2dJr0ekQmoeDTJC2pHKNdpZq9A8kP
 qv9gc6Ilqw+R85dtidKkALjZZfAbqYXJnlRYCtiLVcM8f0KUNGVULvSdUtH0H2sP5+aAeuej/NB
 DTS1qTB3jeWeRTM56Cel3Ng+9P5z2aCbK1Qmr9Nc7HWpaiXzj8u6RcJHAkBcOxeLYmssUSSXnEv
 HPH6nRGD1x4tIeiKF2NKPYJ2hsZJfmjF61VJiX3eF0Gf8zhGja3fRk6cmEl0Pw/CD8Fl8vBa9B+
 lssizBTL4WCF4T16K0K/4aAZo1M0xz/CzCAxjNthjv3wz6NJB9kRJY9l3uQ7eVE5CeNoeEN2gut
 5DlJHT/KjCYfGTzC9w82tcWPo31PKRsfRxDr2Yg==
X-Received: by 2002:a17:90b:384b:b0:3b5:8c3d:85b7 with SMTP id
 98e67ed59e1d1-3b5cbd2fe34mr237951a91.55.1796256440698; 
 Wed, 02 Dec 2026 16:07:20 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cff4c1asm22727840a12.15.2026.12.02.16.07.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:07:20 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:07:14 +0000
Subject: [PATCH 03/17] hw/net/fsl_etsec/etsec: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-1-v1-3-ede819bdf74a@gmail.com>
References: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
In-Reply-To: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52a.google.com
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
etsec_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/fsl_etsec/etsec.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/net/fsl_etsec/etsec.c b/hw/net/fsl_etsec/etsec.c
index 1d61d918b8..1f4108caf7 100644
--- a/hw/net/fsl_etsec/etsec.c
+++ b/hw/net/fsl_etsec/etsec.c
@@ -308,9 +308,9 @@ static void etsec_timer_hit(void *opaque)
     }
 }
 
-static void etsec_reset(DeviceState *d)
+static void etsec_reset_hold(Object *obj, ResetType type)
 {
-    eTSEC *etsec = ETSEC_COMMON(d);
+    eTSEC *etsec = ETSEC_COMMON(obj);
     int i = 0;
     int reg_index = 0;
 
@@ -422,10 +422,11 @@ static const Property etsec_properties[] = {
 static void etsec_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = etsec_realize;
     dc->desc = "Freescale Enhanced Three-Speed Ethernet Controller";
-    device_class_set_legacy_reset(dc, etsec_reset);
+    rc->phases.hold = etsec_reset_hold;
     device_class_set_props(dc, etsec_properties);
     set_bit(DEVICE_CATEGORY_NETWORK, dc->categories);
 }

-- 
2.53.0


