Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14CDB606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nP8Y8RtM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLiH-0006v9-8v; Fri, 04 Dec 2026 00:20:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLiA-0006os-AF
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:19:58 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLi5-0006qd-5i
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:19:58 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f07a960666so5862315ad.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:19:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361581; x=1796966381; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=b5inKRUEFLti2GVVtgxXfy+hAK5O0HmH9KO3Q58k2hI=;
 b=nP8Y8RtMwPkRP90aYlUIywqGktNNLi1FCPaLbPZFU+QvudR+nmQsrUx2CftiUKYoez
 MQaPoPd0jyhdRcdtGgOg5YvOXwApyhHHlrzHMsuVTSj4Jk0PCqbA0drqD4w0ofzaCoIF
 xN82DvHKD80TgCd24r1fukV2fOOVePqY2lGWLDOIad6aqExnD/O5ilpOictvyf/4/o62
 jdBBZyEXp+lvIyKywdb2R8fw/GtKmu416gIgvDVMkAxJ3vuB3bIg0wqXl+U7/5nDSWo6
 aAxrPrbv8o+nlZPwuQOCne4A+prIwtzLlVr+FUgFekGlc78g7Bwp4+fuMI1DR/jZCoBf
 HQLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361581; x=1796966381;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=b5inKRUEFLti2GVVtgxXfy+hAK5O0HmH9KO3Q58k2hI=;
 b=dwFGbAX3uduanFSlincuN0N+N73lRRbTCVRsZTL95cSBFkLw4CgoYgP3ToZvNnVwf4
 WSirNSEsIkr1xw7npUgvpsRS8Z6FdizCSl8ieGOgfKuZVk0IHUc/oKAQknHpwfW0KsKE
 pzNshG9j1oOgkw5/9w5IZ5KF7gsWTy4Xt2X1vJqtKoLN+QbRq4TCoHKwS4/Jauh0/O03
 E5DrnGfBn+pCWvjBdgkxoA6ArWiiGK/kC8yaasa4NSO4auDnfLe6EISTZg94v5T5aO2T
 0laI5nQ1W6+R6BwzfqIJfId17v0l8SAUMIzsp38Y7VIIR8vLoMoWJf0OlfRksP3tGhQD
 4HEg==
X-Gm-Message-State: APuU4Z+ghxNizZCPRiBW8edpz+OQgK5mOMgfgqniPnpQmgLTtu+YnXLT
 Gk7GZJZzCO+Hdt6uvcQll9V0x4Dt9Ix7mIMxxyQ3KtczPqMdhmx15l0W
X-Gm-Gg: AZFdTZfkEatGSm9839Ucgn+jjjvyiqEcjCEIutoMCSko/CBidRCjLWBHhc1hDDSyebS
 KAXktk3Nb11jzDxoRopJDl7MqtXRfhL8cHkBMOL4VWZeJEuUFox8/l1miH+DczHUKnFsDcyjxTM
 DqT3ghLxTo5HThaE7z2/98GN6bxB6xrXc/wGNgx/E4VNFQShyfKU0THjuHizD/7ifMrJOb8U6qB
 P0yfaySPVBQp1Q6BXBFfgTZScPclOOEB/C6mlochR5OhrV7bHprqT1Izl5lq4PQxn8I1bBZqWjC
 aGTg7MAHZqCCLIThlkdpkFJKAF1Cd/CvHnMl3aia7VtoEWSbllMTxqnaB/ARR1ojHkb7G1zLt91
 fP+8cgeppXAcAd1S78t+Qubp1227dK/i67vKfTw7FCle2Z0BXjLuntw9eD4Dt7fZ7FV8PV6OU2B
 xVuKMtXGdsmVtyapfC8YU9a2Oh9NCEQcrRqnOmjCfVfVRjBjI5ax4qDlRGzXtrQUdACkGRdx37G
 oog0V5EmgX8WV+dsiQOvOoK1NFlnk4HyNE4ebEIe9zm8FgjrDmJ3AhCR8FgsFVrbwjpW/iQmpcw
 TWyvP3fjS+ZLq/efpOlQlJRLLjpkwpC7ZA2NwKxX8qhVt9w+LA9c8d2LHiy4e416au4rPseKi4+
 Vv608Sm4SDXw/USPdhqTUnD+b60jT3nI=
X-Received: by 2002:a17:903:11c9:b0:2ed:1b02:f6f2 with SMTP id
 d9443c01a7336-2f1b9eab88fmr9569335ad.6.1796361581446; 
 Thu, 03 Dec 2026 21:19:41 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b784e04esm4816015ad.9.2026.12.03.21.19.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:19:41 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:19:38 +0000
Subject: [PATCH 5/8] hw/misc/allwinner-r40-ccu: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-allwinner-v1-5-1810f5380311@gmail.com>
References: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
In-Reply-To: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 Niek Linnenbank <nieklinnenbank@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x629.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/allwinner-r40-ccu.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/allwinner-r40-ccu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/allwinner-r40-ccu.c b/hw/misc/allwinner-r40-ccu.c
index 00840e9850..3eb89f8223 100644
--- a/hw/misc/allwinner-r40-ccu.c
+++ b/hw/misc/allwinner-r40-ccu.c
@@ -137,9 +137,9 @@ static const MemoryRegionOps allwinner_r40_ccu_ops = {
     .impl.min_access_size = 4,
 };
 
-static void allwinner_r40_ccu_reset(DeviceState *dev)
+static void allwinner_r40_ccu_hold_reset(Object *obj, ResetType type)
 {
-    AwR40ClockCtlState *s = AW_R40_CCU(dev);
+    AwR40ClockCtlState *s = AW_R40_CCU(obj);
 
     memset(s->regs, 0, sizeof(s->regs));
 
@@ -188,8 +188,9 @@ static const VMStateDescription allwinner_r40_ccu_vmstate = {
 static void allwinner_r40_ccu_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, allwinner_r40_ccu_reset);
+    rc->phases.hold = allwinner_r40_ccu_hold_reset;
     dc->vmsd = &allwinner_r40_ccu_vmstate;
 }
 

-- 
2.53.0


