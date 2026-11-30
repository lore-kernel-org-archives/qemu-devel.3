Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1289D606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 06:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ucWE0HRo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXuZJ-0006P6-5R; Mon, 30 Nov 2026 01:08:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXuZ5-0006Mh-Tx
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 01:08:40 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXuZ4-0001bS-5Y
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 01:08:39 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f03920c477so84932985ad.2
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 22:08:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796018916; x=1796623716; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LnHg0SGdLnT2KtvMUiVFuqA/mPni94xm2++NVqkkMiE=;
 b=ucWE0HRomuzneT5A0UkC6Oa+uqGkdz9NrskX+3OvZLBFILeIx5g6axweDh0yFStQm6
 q23C5THgCVDhdQjGG3ltglNNSMtyD1cBsE7ZAg40qx2zWJwQOD7ASLaqyPJyV0LMEbjq
 PcomjPjj3+m8qrESBGAy55cVvL4VdFXPiMKyNtn4BTX/SlRjICyiNmDqwx7TYEX3Wdfy
 dn8ZQxfPBsueBTwIb7At3Sw3N2X+L8xbrigC43970TIGhHnbjbHXsE1yIDtO5joH64yK
 FVE9YDu4Xoh2CtzfdpFLQLWmtUy3ynrjtnKLc7jVKQ2BNTP1zAwdfvLBibpBnHey+65y
 RtsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796018916; x=1796623716;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LnHg0SGdLnT2KtvMUiVFuqA/mPni94xm2++NVqkkMiE=;
 b=E4jOgrY5yl3q2XQVXYVqVsN9nyz3cWGPy8NuirnX+ZfVmUt6Cbh0clsQ9ntq8pQ2hl
 cMVarHwTHDrafSwu2VqiT3R4LoYAU3PjbzCuNyFIm4ybgJL0FQ5mkv1NXfw6uZ8cmfs3
 mR3wZej23CbxJ0eZleos0m8hNAZk6OKVAhyQhOKt0f3Siot1udmmeaGS3lbmoUPn7pio
 ROst8xxMrC9dzy9yexG5y5CKsHvcGH9V/Ll00ST1KDdqpkexQDM5jNfkOcan2GnfmNt+
 KtCPwdc9kBtDKgdDzNSTVvwRniyHfzFmoRsD92ag0j6kQV5WxBy5w9kbfuEXvKRTimMH
 e9EQ==
X-Gm-Message-State: APuU4Z/gQ2ilUpbtsnJ1HgyAg/wteJFKFbIACwWJZJH6cT02SfjbxKNs
 hKOXVMYdR8pXW+KmLgOgXR+g8lwmYNzvBmsWCZzzj1wrtCq2bmJBQMuL
X-Gm-Gg: AZFdTZc2OYsgxjH6A702hInjDcW6SG2uOdoFR/uN2iI5j46kVgjZkx0W52vzki41z1D
 TcejG2eqIy8orXlAkwD48BSfeLZicqh6gQrW/1sc+IjT9TYC7TZhXv7GRctk2hqk6e6uYOvfrlK
 xcIhcky/uRCwaJ5m+ttEN9ID+uaTb6y0b1NEsC+ahzPr+RcQWib0QDyJiuWkChMCsETPhS1ngxD
 oOqjcr4L+Nfcm1N4PnaZRLgweMoKCKbIM/VQlqWkXPROpiWOmVnGnwkgTijkm8sDvWPfXi8Nu/B
 68/32Qlm/7dMmxlSo/Z9O8CQ8EeNhUvb4kREe4MLbntQY+TbdOO1yCnW5lR9jni3xV9yPIpW38o
 NSXEIO6ei0bWfV9Z7StL5lYc/MU8EmW4kMhc+0+Wb38hu+GdrX2N+KoCTngvgZA29ZWJ9sgG2pa
 kEJiBHCkF6GTVnFDtxgD2v2DnjEO03CxmYlvNJO2+oUG2ibtZn4gH6dq9/KbTKcTwXuEGRdi8Ar
 xQPZoz0FhlPUcdNZModI5jtJdRspExUPsRf+udu5MZpJfcgWgupzN6RingCr2jvmYqECpKeYZfU
 4Uiif6+7Doccdw2whNSfZTtkms4rKTI1Sx/NELh9Us5GEfMV6sWbI61UpvjRK5NiMR5Xl5FbmH4
 yCnSE2LjRlteFVV0eosonM9q2BXxzO4WeEbvHGGrj+Fha/Bqxco1E
X-Received: by 2002:a17:902:ea0c:b0:2ed:15af:d38c with SMTP id
 d9443c01a7336-2f03ef44c04mr382364305ad.4.1796018916408; 
 Sun, 29 Nov 2026 22:08:36 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f0c42a6sm160787805ad.23.2026.11.29.22.08.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 22:08:35 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 06:08:21 +0000
Subject: [PATCH 1/8] hw/ppc/pnv_psi: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-ppc-resettable-v1-1-dc9f7fe881e4@gmail.com>
References: <20261130-ppc-resettable-v1-0-dc9f7fe881e4@gmail.com>
In-Reply-To: <20261130-ppc-resettable-v1-0-dc9f7fe881e4@gmail.com>
To: qemu-devel@nongnu.org
Cc: Nicholas Piggin <npiggin@gmail.com>, 
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
 Amit Machhiwal <amachhiw@linux.ibm.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x634.google.com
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
three-phase ResettableClass interface. Set phases.hold directly on
TYPE_PNV_PSI, and chain the parent hold phase via
resettable_class_set_parent_phases() in TYPE_PNV9_PSI.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ppc/pnv_psi.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/hw/ppc/pnv_psi.c b/hw/ppc/pnv_psi.c
index 39ec448..fbe8eb1 100644
--- a/hw/ppc/pnv_psi.c
+++ b/hw/ppc/pnv_psi.c
@@ -32,6 +32,7 @@
 #include "hw/ppc/pnv.h"
 #include "hw/ppc/pnv_xscom.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "hw/ppc/pnv_psi.h"
 
 #include <libfdt.h>
@@ -446,9 +447,9 @@ static const MemoryRegionOps pnv_psi_xscom_ops = {
     }
 };
 
-static void pnv_psi_reset(DeviceState *dev)
+static void pnv_psi_reset_hold(Object *obj, ResetType type)
 {
-    PnvPsi *psi = PNV_PSI(dev);
+    PnvPsi *psi = PNV_PSI(obj);
 
     memset(psi->regs, 0x0, sizeof(psi->regs));
 
@@ -839,11 +840,15 @@ static void pnv_psi_power9_set_irq(void *opaque, int irq, int state)
     qemu_set_irq(psi->qirqs[irq], state);
 }
 
-static void pnv_psi_power9_reset(DeviceState *dev)
+static ResettablePhases pnv_psi_power9_parent_phases;
+
+static void pnv_psi_power9_reset_hold(Object *obj, ResetType type)
 {
-    Pnv9Psi *psi = PNV9_PSI(dev);
+    Pnv9Psi *psi = PNV9_PSI(obj);
 
-    pnv_psi_reset(dev);
+    if (pnv_psi_power9_parent_phases.hold) {
+        pnv_psi_power9_parent_phases.hold(obj, type);
+    }
 
     if (memory_region_is_mapped(&psi->source.esb_mmio)) {
         memory_region_del_subregion(get_system_memory(), &psi->source.esb_mmio);
@@ -899,9 +904,12 @@ static void pnv_psi_power9_class_init(ObjectClass *klass, const void *data)
     XiveNotifierClass *xfc = XIVE_NOTIFIER_CLASS(klass);
     static const char compat[] = "ibm,power9-psihb-x\0ibm,psihb-x";
 
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
+
     dc->desc    = "PowerNV PSI Controller POWER9";
     dc->realize = pnv_psi_power9_realize;
-    device_class_set_legacy_reset(dc, pnv_psi_power9_reset);
+    resettable_class_set_parent_phases(rc, NULL, pnv_psi_power9_reset_hold,
+                                       NULL, &pnv_psi_power9_parent_phases);
 
     ppc->xscom_pcba = PNV9_XSCOM_PSIHB_BASE;
     ppc->xscom_size = PNV9_XSCOM_PSIHB_SIZE;
@@ -983,9 +991,11 @@ static void pnv_psi_class_init(ObjectClass *klass, const void *data)
 
     xdc->dt_xscom = pnv_psi_dt_xscom;
 
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
+
     dc->desc = "PowerNV PSI Controller";
     device_class_set_props(dc, pnv_psi_properties);
-    device_class_set_legacy_reset(dc, pnv_psi_reset);
+    rc->phases.hold = pnv_psi_reset_hold;
     dc->user_creatable = false;
 }
 

-- 
2.53.0


