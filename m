Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A694606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeB1b6FN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLiB-0006ps-MQ; Fri, 04 Dec 2026 00:19:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLi9-0006oK-JU
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:19:57 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLht-0006ld-O9
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:19:44 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f05bc71e01so3999155ad.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:19:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361580; x=1796966380; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O2vnQVK7DVcE09djvttsu/3PiriFqCTskmRr1ztBeJo=;
 b=AeB1b6FNRLBIJ86Uqu09+garleNt1IymCtnOsabQP/UnpCNqBZ+BiY4NLj6OwMtTyk
 XzRGybzwmmNWwTTXzl9WkbcGEYTxaQjcnDIqjCQHBnlXi3t6gEtACDQX6LTB4a+N/BFc
 LcJO0NsXFoEp5wwDjXVSGzKJ0/Vlnvy5vuPuUTKPsZ6x3Ke6HeM2vwXqo+kx4UPa2cRv
 kIj4M1Iw5EDbQuHEKNYv4bQUhh8N4eI7Qh7e9px3XLzJCTviTR2bvGdPLJbWBwFdS48M
 05oVsHpD//A9ovlZfQ3kabUzK2lo3PQ9Zau0i2Hax/UJhiteAktifwHrtOkkQ4PwEKIp
 C8+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361580; x=1796966380;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=O2vnQVK7DVcE09djvttsu/3PiriFqCTskmRr1ztBeJo=;
 b=vzEffnzGniKRmTMNM8oZc1/0RW92PZlarqBg3gyI02jX/1NNbkV/XzA6MeOj+tGFo0
 4NAK3T+ILrWzZyArRBJDN3C9saZ2k7XWYhdEpdxUYNftkXw9z7V6J8tPJBt4zSc5IC8A
 sxr/armUCE+xe7R3GiPwuFOwT5M/8Il/pbIVURbtE9upbJJjYOnwsyelXGjlrucREHAy
 7GIjKmyUuVns8alQ6BQ4EvBjkWJ+tZr/gOiHA1UhfuMBHnslYTTkJpuk0C1eROcZKtHR
 TBKplnmtYfdIgl3W7Gmiq+EY4mwbjS1EqWLGI/L6WHfGMnwbLwmM0zxL4p+TRazVt26r
 9HpQ==
X-Gm-Message-State: APuU4Z9mFRxiz8ltFhhsi6JUJ8YS1S0zPkTqqP20aWt7SUgENd7kE1PZ
 YEfmtvuQDpfAR8we+u30Wj89vGIXLhcfZs62O2wj6veTrEtloBRyTqxu
X-Gm-Gg: AZFdTZepNoAZqVOfn3gHoJz3aet6FWnuKdsuYWsXEb2DErgG4z3UHxYKBooPo3Cd2OS
 LOwHLQiD1LCDg3/py13udJTHdXXJ3UtZRd3nT1T8Y0COw35UipqfiR86A9eKCNqd7gktLtHLU5u
 U+E6mSEEfAvA0VfrZpnPVtAPUHkFXVAsSFKTnGxjtxsfh4CmwhNgRh6NsjRHnXY20OHLJIySam5
 HDn4rva+ygQNOMYSFDV7Yo/45Bpnu8g4aJNZZHSxqW7dki6dy7hzJe5UooWfd9xmeXaxpi1dt1B
 RHJvbsYYh8sbKXA2iZwoyFVsoXUlCYI92dFrqDD98KSMAOfPhu9t1+5UG9cqH3nAE38kDNZx8D5
 p0TSVZ7b6RD7ewzrRVlf8lNVEPH2hwUsexuHFBFZERzfiQuAz7pmdUl3jiBa0xMFGxBylvUPOZi
 izTNQqup1YWOMZ0GsE6l8acjBSYfZBOzzhvbLnwGffU9VqXqF9sWvW76AMvIJWvTApMtp4MoF9G
 gTYhuSPQQ632Snz2gAyhBOqY+6AwFNB9Eu96/f5059CRi2tmqJNaSnIYJu8SaeZeYghBIJz59p7
 VOjJufD8/QeRH8IwAHb/Oj6opLY+hPpRMViFa1ZrgUDWUcj8vfs55NoJVAzTgOgvO3sItNZW4Ev
 QaYsGsP50DI2DDVaPDm1IkHz7PHoC+DzU
X-Received: by 2002:a17:902:e802:b0:2e2:c8a1:ab63 with SMTP id
 d9443c01a7336-2f1ba1434ebmr8926295ad.17.1796361579733; 
 Thu, 03 Dec 2026 21:19:39 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b784e04esm4816015ad.9.2026.12.03.21.19.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:19:39 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:19:36 +0000
Subject: [PATCH 3/8] hw/misc/allwinner-h3-dramc: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-allwinner-v1-3-1810f5380311@gmail.com>
References: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
In-Reply-To: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 Niek Linnenbank <nieklinnenbank@gmail.com>, 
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/allwinner-h3-dramc.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/allwinner-h3-dramc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/allwinner-h3-dramc.c b/hw/misc/allwinner-h3-dramc.c
index 2a4b33aa18..015128e0ab 100644
--- a/hw/misc/allwinner-h3-dramc.c
+++ b/hw/misc/allwinner-h3-dramc.c
@@ -249,9 +249,9 @@ static const MemoryRegionOps allwinner_h3_dramphy_ops = {
     .impl.min_access_size = 4,
 };
 
-static void allwinner_h3_dramc_reset(DeviceState *dev)
+static void allwinner_h3_dramc_hold_reset(Object *obj, ResetType type)
 {
-    AwH3DramCtlState *s = AW_H3_DRAMC(dev);
+    AwH3DramCtlState *s = AW_H3_DRAMC(obj);
 
     /* Set default values for registers */
     memset(&s->dramcom, 0, sizeof(s->dramcom));
@@ -334,8 +334,9 @@ static const VMStateDescription allwinner_h3_dramc_vmstate = {
 static void allwinner_h3_dramc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, allwinner_h3_dramc_reset);
+    rc->phases.hold = allwinner_h3_dramc_hold_reset;
     dc->vmsd = &allwinner_h3_dramc_vmstate;
     dc->realize = allwinner_h3_dramc_realize;
     device_class_set_props(dc, allwinner_h3_dramc_properties);

-- 
2.53.0


