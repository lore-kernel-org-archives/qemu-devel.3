Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADE91606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zxW39UJB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLWK-0004dG-Bc; Fri, 04 Dec 2026 00:07:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWD-0004ca-40
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:38 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWA-0002Di-Ow
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:36 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b4021b572dso202855a91.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796360853; x=1796965653; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qDvC2O2KskD1O+CbRN0TGRflS6UuYWeRE0P47TY07Lg=;
 b=zxW39UJBdl9umhhn0cz7v/gC4kUkTvbtzW/5H+yOQStpVkRtj/qIjpS36cfwwkvsf0
 bsNpl7mVCz1xtOZqxDxQHLqMEjEdih+dfW0/rg0dDXrJqrQ2VLl0krQ2L6exuz38HI+a
 4whfm/GBAW/61hTv1JrsyyDGrG9enbFLpFZ4c9/UU9eP6h0UXIrX/hpgnnHkYBUyyIh9
 +6LS325RIAFbzM8KJpMyzpgF9QSw3otAOc5tnMNGC+jtmJutOX9G3vzH9cE29pH3hp0Z
 o+s/xwuQZUoStcc/2PfXu95vVpmH244fyWO9wbrqhqitbH3T7umurBlWl/zqRf9nCqhq
 B96A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796360853; x=1796965653;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qDvC2O2KskD1O+CbRN0TGRflS6UuYWeRE0P47TY07Lg=;
 b=wyYti+zJZerCuv4pApzngDoNoWy3e2Em6dWWkzd1C8L5fBb1HW54Xj4teU4jaQhadG
 tCmcOS0HHMHojAAcGqb/C4LhEJMFH65Bje7K1zEa0Asb87li7RFOxKCAB62+lLYDm6fX
 KGJDSvTCLp9SUlCE4VtR7whpFvrJLY3lS+DnXcF4udcoh5NZbbyQ6mgwyu4yasXkqSOs
 M50Mm47BYOjfIBBc/WB9XjflY0RjXbI+mJonXN9Vs6xv7OjaZHSADVW+1aOytyrhXWF0
 gwiGQGoKzFm7aqHFMKgi4Winh4vGQxZj+4VpYfbPAhfqw0Kc/RoabkztcJEUgwsa7nuq
 Tyqg==
X-Gm-Message-State: APuU4Z+qrsBfAeIPUT3F3fpNMTq/xTJf1OYd96F5nb3iPUA3E/nLEA56
 2+h56RxxprfpkHd8nNK6ZuhJ4nuHvjmFv9Sdf3CdcXQwbHDU4Tt0s3OolgqRIVe3alo=
X-Gm-Gg: AZFdTZc/e1GLJ6czboo1aa1ylNJHSvpJh/k3WgnqaCaPgwPE8M3+PcsGjT2Qm6JPGo6
 LIbPaPnUipwr90wK8CKjlLX39b1tkSpekxVlnbELYCa6HrNhznC6GGFYTehTEq6TAH+pAjqfrv8
 sd+8J0pt2kodVU2MyjVneCJrCF/KyPFbLLvpIqLu2mr9h2ZN75QtXy1T1rRwXp2sCkWM+X3Gtyq
 /93ldO3YQ3a7CqkaVvgReT9PZi474sh6G4A7qmGXy/lXwkZ7ts2HnNc/jsPyARJWJp1sx5tBh10
 q8Z2QPj+e0gCmSmNWShTwwhOIqu55GRAhg2pu9YShC1UKg34Gl1bIl3JkPGdY6wPBU0kCIh9fVZ
 mY8KnXYgmVJrX0IU96QW9jpHszqUNNqzYxbuVD+aERl5AfZWSPLqbw2ZIf0r4SICvC9oXeKx63i
 k0dVokgbKymsXJrxNLyoblh454rtHZgMXvAl4Vq1BlIGzGzntteJpuAMSBlw8eDRGX3UNWFlZjJ
 zdb6270ap3OeJwdK3mTKNGRQW09KxZOhx5Pxh7zPt90ysSuO3icHLJVrWSN8Kq3iwwjYXlIArkn
 J0N9CbS3dxMXkgQiGBnhZyRwzhyaGvqUSn/ED63E6QgXla2+FvZ33/BOjIm7shPKf1wcmtH8T2l
 UCHIvWLaCc0nzY7qzfKlFMvvgn6SiukU=
X-Received: by 2002:a17:90b:2d8e:b0:3ae:533e:7e40 with SMTP id
 98e67ed59e1d1-3b5e0649eaamr753550a91.23.1796360852711; 
 Thu, 03 Dec 2026 21:07:32 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5dfe8b44asm618263a91.2.2026.12.03.21.07.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:07:32 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:07:27 +0000
Subject: [PATCH 02/13] hw/misc/arm_l2x0: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-arm-v1-2-7ceccd0579bc@gmail.com>
References: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
In-Reply-To: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1034.google.com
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

Convert hw/misc/arm_l2x0.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/arm_l2x0.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/arm_l2x0.c b/hw/misc/arm_l2x0.c
index 039f1b0f2c..ea20a0ffc6 100644
--- a/hw/misc/arm_l2x0.c
+++ b/hw/misc/arm_l2x0.c
@@ -145,9 +145,9 @@ static void l2x0_priv_write(void *opaque, hwaddr offset,
     }
 }
 
-static void l2x0_priv_reset(DeviceState *dev)
+static void l2x0_priv_hold_reset(Object *obj, ResetType type)
 {
-    L2x0State *s = ARM_L2X0(dev);
+    L2x0State *s = ARM_L2X0(obj);
 
     s->ctrl = 0;
     s->aux_ctrl = 0x02020000;
@@ -180,10 +180,11 @@ static const Property l2x0_properties[] = {
 static void l2x0_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &vmstate_l2x0;
     device_class_set_props(dc, l2x0_properties);
-    device_class_set_legacy_reset(dc, l2x0_priv_reset);
+    rc->phases.hold = l2x0_priv_hold_reset;
 }
 
 static const TypeInfo l2x0_info = {

-- 
2.53.0


