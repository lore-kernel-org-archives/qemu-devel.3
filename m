Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE419606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NEXYwN1w
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLiC-0006rH-L8; Fri, 04 Dec 2026 00:20:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLi9-0006nd-1H
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:19:57 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLhs-0006cM-Vh
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:19:43 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f03f3631b2so3968325ad.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:19:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361578; x=1796966378; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9eTk7W5aSpInRuQkUcIgk1qVaLWWD7Wzz/1XsP95lbQ=;
 b=NEXYwN1weGsUOisD5dqOdHRupf4uEQr+UEipZCIcjIuXElMR4MR3cNSpIBV5imCCf8
 3hNB67w7vNGvjh42AfDvznTFofL3natybwQiH8aFYSyel6tC6X98jsOIgIifffMDX5Z+
 tp+dTV67hu+5p2hnjk7PpmQ8bVOQVoWeF2QkF5sjzncYYh1QSKi9pv/gM3bgXUk0ij5q
 wxBNjBy44CuyS1xDat1CkfobLvrqsPbCr1sIKsDPNMoYwGDA2IwGfpygQ65/4FRA/kTX
 dyc53VcX7UeWqrScHKPPbfXqnHf9eocoSOynqFAl3ugYsoeA6Ic/6CInHs/hFLeB+Ffw
 T7bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361578; x=1796966378;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9eTk7W5aSpInRuQkUcIgk1qVaLWWD7Wzz/1XsP95lbQ=;
 b=bXD/2wrMV5pJ49/c9QKfhGy50zKdknvfqH11Orz6uz7AmLgwGf/LggE1LYV8v+ONNW
 FDmdFNG3eoCb+OKBzYrAmY5y/MDmnGhwDjpcuNuJENtPTYLaemaFIoFaoTYy4Z+Th2nk
 7iEv6ZrwgnHFdFTwcupy2sOhqL3lFl2zIHcGsSgGN24DN4nu881jpNIRGMW2kd26l88k
 yX8ilIp2AIOb57MMOmJq0bt7jbOqcfp5YiS3vb86Pfr7sGIK+OAHFSYFzss6R73ZYgZg
 ASExt9IbShNzu2exs2pFMWh4Abwm5aE0vPHxBlwVis5QA8diXOyDaUETXQhJRMPZKwSd
 Zddg==
X-Gm-Message-State: APuU4Z+PnMOhBwyZPH4lPky5dqeNox3B7/E5aYjOqTTi/vd4B1wvgyIa
 DahAzJBvH937AKF+/J8lxg4lQIuycYvrAdM9QSBpD1R0YAV1w3undUjG
X-Gm-Gg: AZFdTZdG1uUlkCmNfOvx+PZQ6t48LSvc4tKfzd0ypOQLeMRQzRyX3sCZSnI6U8Kxx8P
 di6KLg0ZdDhgPqrrkLwb85sYCXLOlaFDK65DWPmKLQXeGXpc8ea5Xco1CIkuOJdnOuzrkZ1yZp5
 oQdsVnEvh3mQq7hEWiCykKBm8bolT1rLlWlfwKcXA9RdVQkayqVHyhMS/zdva01W8cfsp62X1k1
 w6GYYVWSZTuBnGXWOgj9hujIE8f69rBWHdn6ya5ttyoG9PFGBHbNBbtqjR4t1dR3v387u1Hm/Xs
 HEgclh5tv3/cksc1pQk6snft349auqwtxsz5tIEI6Y8/B5omh40sIVS3nCQlUf5x/VYr/5tRTZi
 a2xbwlxm9KnYvzjfKXBdfMKE/OUbVI0a07kIjl42iS/5cLlenzWe/FUub1iLqlxcfloOYsVUuaw
 tIgvBxLo6tcsNCXLsnzQhkdzvZZ3/buhfZHGrsU5QwOYjYQf5TuZ5tBH83sX34QNJR/xWpz711c
 TusWc9IXwgAinYRKCH3GPlBJeEp/aogjH19zQxF5niYOB0f77OIFLGd4498XFuuBXxheEnFZyx2
 5lahEoUdQ/ON03QuDEfBhx1NWKX8P9BrCaOaEV9/u+kOMuKED2bqrOW/qd7qcuRnMytNRs3YEtK
 kpRzU3xmbRmFd9nz55dJwrlGK7C9IOjw=
X-Received: by 2002:a17:903:1ad0:b0:2ed:4b23:c417 with SMTP id
 d9443c01a7336-2f1ba0c8601mr7648735ad.11.1796361578125; 
 Thu, 03 Dec 2026 21:19:38 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b784e04esm4816015ad.9.2026.12.03.21.19.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:19:37 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:19:34 +0000
Subject: [PATCH 1/8] hw/misc/allwinner-cpucfg: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-allwinner-v1-1-1810f5380311@gmail.com>
References: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
In-Reply-To: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 Niek Linnenbank <nieklinnenbank@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x635.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/allwinner-cpucfg.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/allwinner-cpucfg.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/allwinner-cpucfg.c b/hw/misc/allwinner-cpucfg.c
index f8dbfdd120..10078c65f6 100644
--- a/hw/misc/allwinner-cpucfg.c
+++ b/hw/misc/allwinner-cpucfg.c
@@ -225,9 +225,9 @@ static const MemoryRegionOps allwinner_cpucfg_ops = {
     .impl.min_access_size = 4,
 };
 
-static void allwinner_cpucfg_reset(DeviceState *dev)
+static void allwinner_cpucfg_hold_reset(Object *obj, ResetType type)
 {
-    AwCpuCfgState *s = AW_CPUCFG(dev);
+    AwCpuCfgState *s = AW_CPUCFG(obj);
 
     /* Set default values for registers */
     s->gen_ctrl = REG_GEN_CTRL_RST;
@@ -261,8 +261,9 @@ static const VMStateDescription allwinner_cpucfg_vmstate = {
 static void allwinner_cpucfg_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, allwinner_cpucfg_reset);
+    rc->phases.hold = allwinner_cpucfg_hold_reset;
     dc->vmsd = &allwinner_cpucfg_vmstate;
 }
 

-- 
2.53.0


