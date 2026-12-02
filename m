Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE88606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y6ElMer6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYrDF-0000Pk-BX; Wed, 02 Dec 2026 15:46:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYrDC-0000Ne-R3
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:45:58 -0500
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYrDB-0006gP-0P
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:45:58 -0500
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3b564fe29cfso2502436a91.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:45:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796244355; x=1796849155; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=S20sco6yoNF0+NG5PTJvRW0Tg9UlfmfR7bs5CJR6nCc=;
 b=y6ElMer6E2w5i2TTMYiY0xQvAoX8bV/srYMqWjA+uUkv+occ8dgeCpScJVJhr8yOF/
 hSwx43cq0FdgAbT0E2t9QfkE5gXXFXzfOGysHRG4GURJyYashvURIZgNcMk8QVxQkVS7
 Co4m4MvxZTfMc9SJ6vTY7E2lMefeNhRF9448a+7tm5xyo96YrbWuEHK9vob5NdaXwPWC
 mj+Ql4nlSlmp16q+GjGEC7gU7U20OFYmoaRUeB20ubmtq9l93BpeiRmOqGmkpgvZMz12
 bfJXZ94K3LpwWpNm+te8TD0wkfdrzDl/h9b1+BKJPfP0epJ7qWI/s2hdY1nKKtjlwApG
 jrvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796244355; x=1796849155;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=S20sco6yoNF0+NG5PTJvRW0Tg9UlfmfR7bs5CJR6nCc=;
 b=TXYTMBOovQheDazUNvPwg6jIhpyAiASETCH38/WP9KHZ4pGwClWSzKrH0ptfxwFaji
 /6Rq18jLhmSMEGSh9oj6XVkgAfiPnDexMWPT0mOUtNUjxXAZxnRRIdmkPS8Kn1/8KlU0
 cvJ1ySYvEjpnwIwi2oH7/TCpF4Axr45Imr3JCqEKySBAvVeoFhfCy6T9amEuVsryY/VZ
 lahT9+W4KEjHuDX/BdIKloF+0XbPekToMy15iGHsQfHg04l83+VkP5TUw/XkufWh1tdd
 oZU6Zup3o0AHoWfxxlFhDJuwak+Dp9mj/4OhmlgrAysbhToq5H3+YqUKFoWjgY4laxBb
 Or8A==
X-Gm-Message-State: APuU4Z8XXxAQE7qurq1MLxzEX63lbZ88kgDVHRFqzDn3ImT0FUyc1Ur/
 kaSq2Y142TLdEl7JptOL6EwCXzq21P+X6A6TryDB098yIBaC7NwtQp75
X-Gm-Gg: AZFdTZdXZdrbj0rSw6ZjOB/5r8JOgygW5wo1CTNKuv0+AhJgTYB1Nm3DGJ/yMAfXc/L
 XoO5bBf5lTnWUWpZlW2W+VvhjB8G/c9BLqP15Cg17SY01QVojrYKuBeiLVpwFpRKzwytfYtXH5v
 X8NHCPq+BzUWlveCBSgOA5Bopuycnx4rqlOeP2ig+3i+5VIayy4mNkajrB0YbXX/HgbFYn+h8Fr
 fqAhsN/w6Xx6dkIkfNjA1x3aO697aryTA/JYPrKg8WIpPHr90r09zHEQcfpaHKMYWHLJjvqqPKD
 k5FHx7L7VxPTGECStzwRsjkkkW2+Ra2qbdmkUN3MfHcdHr2OoDPlgaU6NNsbMxOG9VXWqDerOnC
 ZWPStxP/vCXHhQm6k4uhSxpk91opKrS/wFYAs+vZLj8the1ke2P9gyD/+9aMGKzDCVxum9rqNTy
 t8HYf4ux3J9sLkrUiHXhE+IY9K708K+jRXlwcNb1NyqlVyw4wLX9sh6W8lU0QtTSOKqtuWXDd3f
 0dpv0BwYtog9xk62jR1T//UsDsQ8jEV1PzEKAoWsocVeMROXZl2kZMeZe/ZNrygIZZ8QE9afy4Q
 ny2wpghRCYuXyAYeH2outR3TwDBTApg18cyHyNmeneRzBvdigDDuhuEeP7DVR1v5mBXDaxZIk/J
 f6Vf1IioC+ZF2SwaWFzr8zSfj9F6j+FM=
X-Received: by 2002:a17:90b:3e81:b0:3b4:7ef:e265 with SMTP id
 98e67ed59e1d1-3b41c979c74mr37164791a91.57.1796244355425; 
 Wed, 02 Dec 2026 12:45:55 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d65000sm729970a91.11.2026.12.02.12.45.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:45:54 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:45:50 +0000
Subject: [PATCH 3/5] hw/display/dpcd: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-2-v1-3-6c67fb4edefc@gmail.com>
References: <20261202-display-resettable-2-v1-0-6c67fb4edefc@gmail.com>
In-Reply-To: <20261202-display-resettable-2-v1-0-6c67fb4edefc@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Laurent Vivier <laurent@vivier.eu>, BALATON Zoltan <balaton@eik.bme.hu>, 
 qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1033;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1033.google.com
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
Resettable interface by implementing the hold phase in
dpcd_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/dpcd.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/dpcd.c b/hw/display/dpcd.c
index a157dc64e7..13ac5b823f 100644
--- a/hw/display/dpcd.c
+++ b/hw/display/dpcd.c
@@ -93,9 +93,9 @@ static const MemoryRegionOps aux_ops = {
     },
 };
 
-static void dpcd_reset(DeviceState *dev)
+static void dpcd_reset_hold(Object *obj, ResetType type)
 {
-    DPCDState *s = DPCD(dev);
+    DPCDState *s = DPCD(obj);
 
     memset(&(s->dpcd_info), 0, sizeof(s->dpcd_info));
 
@@ -144,8 +144,9 @@ static const VMStateDescription vmstate_dpcd = {
 static void dpcd_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
-    device_class_set_legacy_reset(dc, dpcd_reset);
+    rc->phases.hold = dpcd_reset_hold;
     dc->vmsd = &vmstate_dpcd;
 }
 

-- 
2.53.0


