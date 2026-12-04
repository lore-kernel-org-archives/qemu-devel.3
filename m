Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CAF6606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:39:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OLm3RTUK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZM0l-0004tI-NN; Fri, 04 Dec 2026 00:39:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM0g-0004rE-VY
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:39:07 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM0e-0001gE-N5
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:39:06 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f052ae3c86so4083475ad.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:39:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362743; x=1796967543; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Whk0YB8zIdzpHAEwZNEmpdPhSnCLS+gHt3PKzCn27rI=;
 b=OLm3RTUKsNFH2n8xPsDi8DUzMpiASk461nUyMVmy4GAriRhxvVTNO13xOk7mkqhEYl
 /3Ql72x4JJvVKVKT7hKIMOuuPYxByF3+YA4xMQDBPGHORlsDue5rLKZCJrG+0/9YMBJn
 D4ls5Ugtp15n3nps5pE/4G27QWrlwBlDlV9BObBgk6Lj9BByTt1APV8jTio0QCElI97U
 7VTp0lRST4b/CLCmcJj9KnFKF2Hdzct1JisBNWyyPSVA3jPycJBjFpVboyukQD6Pudon
 cXBy09KM0pXPYdebl23q7PPj6HgfHhnpweCBspCtdFH+XtjxOranZPvCzQpQKH60Bsmy
 UFIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362743; x=1796967543;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Whk0YB8zIdzpHAEwZNEmpdPhSnCLS+gHt3PKzCn27rI=;
 b=i0zWjPSgbhtuZWKrCTbIq4UZPTJDby6YYmbdy6M4ROKBrjBS9VWzL9WHjgPVHhrJLG
 aO9Q0BtkfD2rs69uah8aEAG7/bk+yazU5wsaVYgZfU6swgIbEuO8N2mxWZKuWod+8YfM
 QoG6qRJgHVoAMKZxOZIKOvpOmh7hNHcybpVw48loZaCRKt2vUxBUOJ8QKasS/jmHx9TP
 kALvrNcHDNHKPrVIrxirAhOa5m1pYbeEjCVQo4ic0yZ788Srp8O3MIz2Tv3gN9kuB78C
 q1wt/7mXV1SvlhP2ahStzymXHSKTUT8pmn0i97NGRsHvD/FELVKjIhaw9WkdiWXsqjoA
 Dt1A==
X-Gm-Message-State: APuU4Z/a6wZIU08avpStJUym5UPfkQ1exLPsQ4HcotEsxNbHYC0ZFeXR
 86nC3JE+tuxn5xAWdMTyYe6EfAAeQsIdnHFm2w1NSo9GQTZBYX+00FJ4pgRJY1iFbvo=
X-Gm-Gg: AZFdTZeGjox4IUcWNHeR8tO4a24K4SnulpKKAgmb6HzGg7hTnOIyBGDCAKMFWBwsJLN
 n43PvgDPvXxF32vWMPBbgQ33jHCCaFa4mWUseYa0I5dbdVeJYJrkY5cC8+guWroG87myVFufZqs
 qs8cOG6QZ3cwU+KvNsvMclSqLeLI8WpJ2VXUb0cxGqNbMyv2ZLRcbwdRoSgya2URTD7h0H9eyLp
 XCbvpwc52A/r0QvEj7k6qNuIfdU4rMqQFAH8S1RG+PlCpdO6L7YwnsNrRCyF5wvMsF6HrpCp0cy
 hFxaC2OqhoagAqMP1G64aO0yao2JNXKKuo01pMHFH2kkz9S/c7aOAzYf0/dbaA/s6RoDif0bar9
 l0nfBCgu/d6VSKGjHE09IzAJHx21PHv6fVb57PlHBFbtY4ZcDChC+oYg5ZlTWOIM8L6X7xWVl5x
 9uvLWh9OE3Cnsfp0PhiexKhlqG2IXWvhmX7gpz4GCyAGRlZxIbg0WLuo7hnzfhm3fG+bUGVzX1Y
 ftpCafT8i3GFCgxdVh7nrrn2+f9f4GjhJQ7Cc42nFpALUb2D6P0MbhV9zvnbBH0YHE3ANkly5lF
 BIAJx+SDOGdqXGVp6g9cUSXxHmZ9lBuDAgBk1Dlldwjg2EofDo+PITi6aN0tQYYpk4X83BJmeNa
 w80w3CWTsMJFBuwbjO4F3NWNXsnRxgWA=
X-Received: by 2002:a17:903:3788:b0:2f1:6bb:55e0 with SMTP id
 d9443c01a7336-2f1ba2255femr8334755ad.47.1796362743041; 
 Thu, 03 Dec 2026 21:39:03 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b791d29dsm4914605ad.37.2026.12.03.21.39.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:39:02 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:39:00 +0000
Subject: [PATCH 3/6] hw/misc/lasi: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-sparc-legacy-v1-3-3a86120ae537@gmail.com>
References: <20261204-misc-resettable-sparc-legacy-v1-0-3a86120ae537@gmail.com>
In-Reply-To: <20261204-misc-resettable-sparc-legacy-v1-0-3a86120ae537@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, Michael Rolnik <mrolnik@gmail.com>, 
 Laurent Vivier <laurent@vivier.eu>, 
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

Convert hw/misc/lasi.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/lasi.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/lasi.c b/hw/misc/lasi.c
index 76029804e1..cbeda8740b 100644
--- a/hw/misc/lasi.c
+++ b/hw/misc/lasi.c
@@ -262,9 +262,9 @@ static void lasi_set_irq(void *opaque, int irq, int level)
     }
 }
 
-static void lasi_reset(DeviceState *dev)
+static void lasi_hold_reset(Object *obj, ResetType type)
 {
-    LasiState *s = LASI_CHIP(dev);
+    LasiState *s = LASI_CHIP(obj);
 
     s->iar = 0xFFFB0000 + 3; /* CPU_HPA + 3 */
 
@@ -288,8 +288,9 @@ static void lasi_init(Object *obj)
 static void lasi_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, lasi_reset);
+    rc->phases.hold = lasi_hold_reset;
     dc->vmsd = &vmstate_lasi;
 }
 

-- 
2.53.0


