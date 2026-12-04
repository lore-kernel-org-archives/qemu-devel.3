Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D0C606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndUD+GdZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLdg-0002Ip-NS; Fri, 04 Dec 2026 00:15:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLd6-00026g-4d
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:14:44 -0500
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLd4-0007M5-Bz
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:14:43 -0500
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-3b413997581so396882a91.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:14:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361281; x=1796966081; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0vNL04HbfA1EysZwwtOTu65chR/4d7de/XcIDt8UGeY=;
 b=ndUD+GdZue8qI1yUXkRqw+GmRpaMmfltRRdPhgdpacXj+OUvnpicBQXJPL/JO3SwVR
 HOG8YCPUR1rYMEyk78vrswrspBNXUrMz0eiV0BwVNXBPKg6vSs/QCZ2ob7cUSylqNOzM
 McOSNUY0zPnhtAm4IC1jecA/2+dVLRLLqtWq1wFwbNja8StBDSncCUQZT37h0QaARz6q
 cHDbj7wb8tJ8juwYHXpDBn3JryzoPmbAgOQQ9Vx8Rs9FZ2oueR6pmZRtSzP7qpSv0UTb
 jIpSkvGwQbyB+uuqs8wc8bv8UaxR04Q4Es4sZ6CHmqbK7/IO4cj0hbwvOUbfWjGaUQZx
 ESnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361281; x=1796966081;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0vNL04HbfA1EysZwwtOTu65chR/4d7de/XcIDt8UGeY=;
 b=XR1etwti9hOeb+FcChmHOJig3ObEzovxIxNWzxmOPGrARAwMk4BdAFvmFlnGsbI4HV
 ozYqlo/clVXU/+Knp+fDPARdf20NfDocZxnJlwySaA1F1aJMbw2GFNEbw58zuxpeFLvu
 2/WxDu91J3E0f8/u01Lj1SfgUO+XY2/Eb/BQbMKkcRy7MR15R8APjL1jSQxHnIp+WHxc
 RI2EmztRrHntuws6IdFqtCi9u5C9SChjosxuLhV4RuZYrN8eP7dmIR3OX2WfX27vrFVC
 9M/ZuBUYnmhssKDR4BfkaUgCcHmPOIMsJblW5D7i8AYBwiJ6BdPOGn+tW8kLZZCHo+BA
 pOaA==
X-Gm-Message-State: APuU4Z8bEHqmkJ4wXOTudn+N/DL8P2nj8n+6o2lWIsYWHiPo2h5mS7Jy
 zveJ3DKx5bAMlMpe0OxqJHCu7EDyQEoXolMg6V+CtKpbaZj0PXcPvJkD
X-Gm-Gg: AZFdTZchVuZek2gpbSCfc92bgttvi7F9y/k8KNHjo8DtkuTRlzlFes85fPZXMxuwLEF
 KYEqCqCVBB9ildBNF6RL668bvPlMVJsgWZ0K0ne60+R1Pvsx5FvArbfI3ggMghXssjeeTRzTyc3
 xWQEYLrRX+ioPWCKx/BgUDU7mNmeicuHMw+GWvVGO8y2BSJcgU4pHU3D4AODmBHKFhv2Synjckc
 rAwDUqDFmrV6GPfhaYouNHrOUPE83AN23aEeJT5p50b0VBK35J29UjcPr7QwYlR36zTfKj5PxAe
 ERMzkSAvLmcQ85FfCp/1l8pQ+Bj9LISzUx3mUm0a6rKdASD0qwKqF5c3cZ370fLpJAhlpmarekS
 tEfQxIORt5J8FsWnKb+oNX4chCgNZvrJuBWdQAGkE3QJR32B2GjHyRFrghmwgBYKSO8rFA/YIGl
 qwbEFt10cqhLQDUfbC3wZ/9K4ObOv3v+t8+33BBnWETdYiNhOI6nqmoGDPf7Zdk/oRTm8vJS2d5
 C0hAfNPwnfdHFiIZQx4JsBLLBhECCa2Gi32b8SNinDjSP3AQN6Jsj0S32sY8e61ZuP1eDpDUvQJ
 Us0kMRX6lwVKU+rIt/V1j8YXbGGuxJ6ep1FzlZJPX5naYPrix5k2ZbHtYh4VtTy5a0V5rv7trot
 8+I0i3JtfaL/72lntpCMvu6MkL0ptd0E=
X-Received: by 2002:a17:90a:d44d:b0:3b0:9183:23ef with SMTP id
 98e67ed59e1d1-3b5e054f7a9mr778613a91.3.1796361280635; 
 Thu, 03 Dec 2026 21:14:40 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc54cc1sm1900937a91.12.2026.12.03.21.14.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:14:40 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:14:34 +0000
Subject: [PATCH 10/11] hw/misc/imx8mp_ccm: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-imx-v1-10-d823041d98b1@gmail.com>
References: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
In-Reply-To: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102c.google.com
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

Convert hw/misc/imx8mp_ccm.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/imx8mp_ccm.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/imx8mp_ccm.c b/hw/misc/imx8mp_ccm.c
index 97d363e79d..da4ce52a70 100644
--- a/hw/misc/imx8mp_ccm.c
+++ b/hw/misc/imx8mp_ccm.c
@@ -18,9 +18,9 @@
 
 #define CKIH_FREQ 16000000 /* 16MHz crystal input */
 
-static void imx8mp_ccm_reset(DeviceState *dev)
+static void imx8mp_ccm_hold_reset(Object *obj, ResetType type)
 {
-    IMX8MPCCMState *s = IMX8MP_CCM(dev);
+    IMX8MPCCMState *s = IMX8MP_CCM(obj);
 
     memset(s->ccm, 0, sizeof(s->ccm));
 }
@@ -156,9 +156,10 @@ static uint32_t imx8mp_ccm_get_clock_frequency(IMXCCMState *dev, IMXClk clock)
 static void imx8mp_ccm_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     IMXCCMClass *ccm = IMX_CCM_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, imx8mp_ccm_reset);
+    rc->phases.hold = imx8mp_ccm_hold_reset;
     dc->vmsd  = &imx8mp_ccm_vmstate;
     dc->desc  = "i.MX 8M Plus Clock Control Module";
 

-- 
2.53.0


