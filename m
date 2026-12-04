Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A266606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQKeUoKe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLeE-0002gM-Ci; Fri, 04 Dec 2026 00:16:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLd6-000277-QR
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:14:44 -0500
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLd4-0007MR-Qx
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:14:44 -0500
Received: by mail-pj1-x1031.google.com with SMTP id
 98e67ed59e1d1-3b5e015ce05so200542a91.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361281; x=1796966081; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/NDucNNY7pJipWsO76pU2nemqd9xLnH26udn5SCRuJc=;
 b=sQKeUoKesyhK471OacJzHniq+L+DxQFjHXposmt+kbIG/kRJYsXq8KCmsSoODAtmqk
 hG44I1Qr8NDec+ED+Y1/dJ+tY0X8igWNoLT1n3fxYfSyN41fC0VsrFDhjD08KfHd1IUO
 S8rDqgNbMZ4zPc0FnB2FVK0hkiI2mWpd1whyGZvVd0+Uqdb89aDUAAgBC9b9D7rhAOSj
 htxgDotsmwnE0oc8UWgVTuvB6x4HOV9/KcL1I+CH9H6gyJLN+fgbGZg+MNHQ/BOXyXyi
 iCBaVRMsWFiCEimQWAXmfJ7mSbMizmJA9rvBoluU+lbWZYqNgSRRgoMAVRMFgN7vIHrP
 1ywQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361281; x=1796966081;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/NDucNNY7pJipWsO76pU2nemqd9xLnH26udn5SCRuJc=;
 b=0HleiaEjuH2iB2wKBaPQ+Qes7ic5eoFTHKUli/IZHFMm9Qtf6Y3Ui9RMs8XSIzZCFr
 DARuhnICh8eiwPxyViiSWoEqTpt/pNLfqbO3owe6U4V1MFoWq11LM47rGXGyMfJ3uMwO
 wjEAMbTuwAdBAhaj/F1c9XJrb4Tu+dvejOUA9NY9Iyxs1vE6a4qg1Cu/eJENqNbT7jQj
 g5mD2lA21V1QuLeS7aJdmfP2vPLYfi2fzOqcxp2YNX3benWZW6/e6v31EK6tyWPt4C59
 k7dIm0ICDPom+nSWkSBdTw3F4qbgpylzVili+28hDV1eZjKC56c63PGcNkGFMYSKk1kl
 8JIA==
X-Gm-Message-State: APuU4Z+FS8gxDpehkWk3wNds0tzkI6/mlfaPUPmISwaDZea7dpIKZrNN
 wO5OJOKUTtSeJv2qf7AjaQ6Zl1ibqJTMLuaLF3hnS7xR/WJoKIVDlJBQG6tg95oP0S4=
X-Gm-Gg: AZFdTZebgKwy74nmEcIhaOcG6b9yX+bb1yJvhjUpftbbW5jsX2GebMVdUQEDMfvIQV4
 2D8I8pA5I3hPgFVQgar/u4DC8TDRw40W6nocugeqHSdKWw/B5OXkE/YcqA6/o4OKlcTiVp6O/wM
 +5Cxs0JaAdHg5rBs8RCJXufd00x4gL1/P9W8Evl36ZOuIE46TYOpYzgJNKj0t9/fSyQw27gIqOk
 e1n0omFp18pC/15OS4KJVSQTb36W+VgEWBCLalX/TlKqqsoxVrBppM7mFT30mugbnWpz3ShV5pT
 7JBGxhSg96wGyTReLoYAeXmfvWP8LYXDmc8XuLDsie6tympxMTXTfHJcWTgISrfajmmCYjPdDrK
 5RMWaBEAENh5X/d0c9gLN9opHkFqOEcJFGT41dvLzZ/xuvlyD5MF2dafS5NgN5ZFLuF6KGd8kug
 NPvAzueSDu04DJQweLysR9AVfCSWu0kXMtMdqzenD/K22zvv1UYbyvb4Tl7zzglXI5FC4LhFna+
 6WPyoTwuM637x7C/PhgV42djooRVYwjTWA0PKRy4nf5ulCZdDdu20EY1qRZm3T71YBjFidAuhfo
 /e1L9ErqQdSje33AXMZcxQNBBaTh/1EDHK7C/fSBI9nE9++WVtpLqVJp9YFogO1po1kY2L6OgJM
 Ivvy1qPpXGbCHQRAXC0gAi4vLNCwDZxXi3em9LJKDa0tVHVTmZaio
X-Received: by 2002:a17:90b:4ace:b0:3a4:7730:33dd with SMTP id
 98e67ed59e1d1-3b5e06a9140mr685283a91.58.1796361281416; 
 Thu, 03 Dec 2026 21:14:41 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc54cc1sm1900937a91.12.2026.12.03.21.14.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:14:41 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:14:35 +0000
Subject: [PATCH 11/11] hw/misc/imx_rngc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-imx-v1-11-d823041d98b1@gmail.com>
References: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
In-Reply-To: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1031;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1031.google.com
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

Convert hw/misc/imx_rngc.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/imx_rngc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/imx_rngc.c b/hw/misc/imx_rngc.c
index 9f49bbcc2e..07b30f0226 100644
--- a/hw/misc/imx_rngc.c
+++ b/hw/misc/imx_rngc.c
@@ -234,9 +234,9 @@ static void imx_rngc_realize(DeviceState *dev, Error **errp)
                                      &dev->mem_reentrancy_guard);
 }
 
-static void imx_rngc_reset(DeviceState *dev)
+static void imx_rngc_hold_reset(Object *obj, ResetType type)
 {
-    IMXRNGCState *s = IMX_RNGC(dev);
+    IMXRNGCState *s = IMX_RNGC(obj);
 
     imx_rngc_do_reset(s);
 }
@@ -257,9 +257,10 @@ static const VMStateDescription vmstate_imx_rngc = {
 static void imx_rngc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = imx_rngc_realize;
-    device_class_set_legacy_reset(dc, imx_rngc_reset);
+    rc->phases.hold = imx_rngc_hold_reset;
     dc->desc = RNGC_NAME,
     dc->vmsd = &vmstate_imx_rngc;
 }

-- 
2.53.0


