Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61EFC606A332
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddddgXNc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLd6-00026e-Nr; Fri, 04 Dec 2026 00:14:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLd3-00024W-MT
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:14:41 -0500
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLd1-0007Ke-N0
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:14:41 -0500
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b413997581so396858a91.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:14:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361278; x=1796966078; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U9f/vZnfCv0chc8uhP9OEEbm/GCDVVwwhVvoyhmK30g=;
 b=ddddgXNcE1wK7R4UZG4rSvOYHRmIZ5RMWpoQ4ykRCVq4zEDa9CXPrck2IkF+vf0yFm
 Hs4e8LHyhTn6zkvG9uiHO+wVzPLYFJEGOSXYnz4wnUNRwMRrUcc38keIpRySxj9lDl6S
 /jczVCCh9Kw+Nvrlkwywvj9DDj8s4N5FwvpsCzel1od7ozr578ef0wBNXAUCfZWjw+EW
 52phcOaI76HrCLj+RWAGq/mMQk44trMFdDV+LyoWFvDMozpg4Y39zMg/hUqYrCLl7bve
 w4Nw5yeRk1B9zHlQcguWaLktGl+cgrnOrTDE3u/k1p8dmnP+Q7M4sfMkjb+jekUmoIWx
 +QfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361278; x=1796966078;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=U9f/vZnfCv0chc8uhP9OEEbm/GCDVVwwhVvoyhmK30g=;
 b=jVUISnhzj/IGZ/9Xbh01tJMPWUWIFZHmLQOuwbYXyxmSbbIrd12ppSRySvgKqYosM5
 4xA+O5hsThvGGwHgNFyWWdiQYZ7tSbxDiQyxgphLSdXvifgGeOi8K1t4T7S8mbSGmy0u
 Vg/BX9cvGbv8bhu7MDmeSMZSX5y03anFWZRuFctlVChiFD3p26QmFCQTYKXOk+tSopv1
 Hvhuzbp/aJpVbWnSCM/rbZj2I6Elm9nWigE6e7DbkdEu1K1lFLByP04ADUu0kPmoNBV1
 vWzK8L/Kq+lUV9vlnugyPd+WVyEdX4sgetHNTbAqappsCnaQiwPQ2jSFU7iv9ZxAnhQJ
 LbFw==
X-Gm-Message-State: APuU4Z+3bJa5XA4hYcksMg9+Xgyrd4sjvt18RM3Ump+CCJl+E9d5l4Qa
 H81aAS8elpOuwZi1uWSvkhmj46JOcGS4Lchbdpz1XQEgZPb0NJm8dzOb
X-Gm-Gg: AZFdTZdxkb0swgeCZ7hZHdRQkXyXQBwydqOKtlR4lWI28eFGDtKp/rzRy5YdHG8nziy
 iEOC8joyaB4OJ0ob3i258/cWQSQL3mCxV6HrI7ftJL37kZo98XKY2iUOpDXUmdvCD4k+91j0QDB
 vnWIqohGY1UNDooiEKX6pztiLWdbDsmcGP3mVHgBGjCVt40gCe1lo7rRZHZ6XFxeBKxRO/U0g4Q
 S51qBswjJiVaiXYvZzRxUl87otIskJfR3Ys51m2Oxl+D8PriE+MGGsw2kdrEx6WbMg76F5oesnl
 WMePs2o05MXaJRVtWmg7kQbE2BWrSKGL9DqEh03fei0FJnHgRUk7DgWTV4cTT9MdW9rdx+HLMR0
 UUhI8hehyxhDKiIDSsP8rVLItuN5NvIabdv69wO3T6XbncX9NOZuhFQMJBJCDhoEpzSsbwG71tr
 8XmcrqGLtBFE7solZ/RhlcF7bFjzIsxwxQkfbtr6hDIXGXeGmyOt21Ni6nzxdIh5Om45zyc71pf
 Nxp73N5bNLUbhH4WrXmaDlt59CHcD5xvykkZ69oi444VUHjJIsLDyk/Tji2BY1nFXVYmyU+WZL7
 ih6JM36ltRtTGpbPVl28YJqpAl6JLfSW9uGw+UuHeUyCknx1psHMht+UleTHzAxELrVWzN7btxC
 ESQe264iOOzywY1hJJFq9HD8wnSTCP9cz
X-Received: by 2002:a17:90b:560e:b0:3b0:a757:e372 with SMTP id
 98e67ed59e1d1-3b5e068db22mr743812a91.47.1796361278260; 
 Thu, 03 Dec 2026 21:14:38 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc54cc1sm1900937a91.12.2026.12.03.21.14.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:14:37 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:14:31 +0000
Subject: [PATCH 07/11] hw/misc/imx7_snvs: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-imx-v1-7-d823041d98b1@gmail.com>
References: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
In-Reply-To: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1029;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1029.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/imx7_snvs.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/imx7_snvs.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/imx7_snvs.c b/hw/misc/imx7_snvs.c
index 6a8733d23d..204c6bb6bc 100644
--- a/hw/misc/imx7_snvs.c
+++ b/hw/misc/imx7_snvs.c
@@ -66,9 +66,9 @@ static uint64_t imx7_snvs_read(void *opaque, hwaddr offset, unsigned size)
     return ret;
 }
 
-static void imx7_snvs_reset(DeviceState *dev)
+static void imx7_snvs_hold_reset(Object *obj, ResetType type)
 {
-    IMX7SNVSState *s = IMX7_SNVS(dev);
+    IMX7SNVSState *s = IMX7_SNVS(obj);
 
     s->lpcr = 0;
 }
@@ -146,8 +146,9 @@ static void imx7_snvs_init(Object *obj)
 static void imx7_snvs_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, imx7_snvs_reset);
+    rc->phases.hold = imx7_snvs_hold_reset;
     dc->vmsd = &vmstate_imx7_snvs;
     dc->desc  = "i.MX7 Secure Non-Volatile Storage Module";
 }

-- 
2.53.0


