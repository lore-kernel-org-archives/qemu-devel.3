Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A739C606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 06:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OfuQbXNI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXuau-0006sX-GA; Mon, 30 Nov 2026 01:10:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXuZA-0006NY-Rj
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 01:08:45 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXuZ8-0001cc-OA
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 01:08:44 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f052ae3c86so54094225ad.1
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 22:08:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796018920; x=1796623720; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=srVaqHvhJ3H8C1V4HEl722kYdQSYPKdwCzT5KNzYE2w=;
 b=OfuQbXNI0n6N1jgSHNyTQVdaI1l5iWEDxhfhnEKV0pnbbc2eWXcY3bZRLF9HMVvTn5
 bb43zghefMSV7CVqbRO1wPRSy2ycLZSpRS1Dg3iSeR0wHLFHtVLGwOKPZYH9IxkeR5lz
 m74kyfBS0T0bDzoF9j6hqkDpa2cbniVMKe+OEb4AbqEWHGa1L/wE+s7ZcGA9cAU0H/O+
 eUZXrgJB1dhJ1oWnD0+xm1SkMtkyFVozrXleTXQxeB7hXLkiaN5u4/TcoRU+H2gD+kLJ
 PmwPJYuZKruNC3ZedzqZA9qSWVAPwEE6K7/hyDj+wLoc/EcKOjV+yWcOiDfMkrmvvID+
 RIuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796018920; x=1796623720;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=srVaqHvhJ3H8C1V4HEl722kYdQSYPKdwCzT5KNzYE2w=;
 b=BYwitrixgeN0RImELFwxoMIQna3bbilvp92C014+lDwTWN5Z+oXKdTcSnd0/NjO3W2
 zCdq8eonlAjkZBmZY00YWvfQEESA7Kzral1Dam/NGY1s5eC7ABD8ZVjipY/Mewdqv+kF
 rGg45Twtp17Dh+KTPDZRsIcP3vi4zHJ1rsaBkCQqqQvvdplzZmZSLlXkB5hmb17TvcLY
 HFaoRxOr9D9+8MZINCXxvcGskr+o7sQfYgKng9yS1S9rnZ+ZL2TSRJ9z5AuXdvGSUzfc
 nl0GAIteHQ4IcEbasl1cBqvqO6hzB0a9zUD/aXmOf4G+PnR+9UzjYP15BHQTjvxIPo9n
 xcmQ==
X-Gm-Message-State: APuU4Z8fyvyUbxDMNub4QLC7Xkw8WXziFk7OJHpfEdOitbh1wU9VQFrm
 3Kjdcc89tu7cTsQ0i8BmWw+DoLdOHHA8fo2ft/0PDn4Gsmf3jq4hR+eV
X-Gm-Gg: AZFdTZdK8NXzgIVoJlGhoHX7xP48pTNSPByC3PA6xlGWPjgond90wV+t5URn3PeH1FN
 2xPUYrUzQgRFtyGRl5eflwWcFr6isX8asQ/wk3OhCAWc/OrnvoJia35OVt94cWfZyn0LqeWh+rg
 QgUeY8hNT7lX7xzYQrHr7pj4IkOrGEk4JnT+Z5EqO/TvCgzMQvEI53AE3pOblbRk9hgGeZoyVEZ
 rppVq9vrEDMgHIUIK1zeN9eCUtRBeAuQPvvguqfyAv2pwk4RmCs5b3qdWfuvqYNKTJ78ARXvR79
 l+xoOZmZKhdqtkYI3oxRwo7FiCNK/DDaLWZ7ALdVcmk+jXHvSjwcFh+kcWnwSED3xY+fB+v3QOw
 5fPMZolFsyMHSY9zkkvvLnbz8LWEHSHATZfo1o75P6rI0DfAFmL0X02KLqa/UUu27VsqkoU8Qvg
 lbccNIHTpJGz8ZiXBUN3OKTdbboDCz7bdzt5w4fNdUqcchAgepeopLS1nU6oyrDspaq9t0PXusb
 Lge54db55QzJMMZKvOAjxPiSp51RmISOLZM8bV1Od6Fq5DRMDh/w0vp4yQ1hKoGMRTxtk9fyj5D
 nvJdo3zc6HbcGPZ99Z2RggYqZiyP6RMR4Xxds8d96hvijz0qiFuiRvsReRIRLuhLptTpZMKoiaU
 hTjPYHRLCgW5/KzenJSXlSpofMwouCno=
X-Received: by 2002:a17:902:cec4:b0:2ed:18cc:d3ac with SMTP id
 d9443c01a7336-2f03f1767c7mr347969825ad.16.1796018920617; 
 Sun, 29 Nov 2026 22:08:40 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f0c42a6sm160787805ad.23.2026.11.29.22.08.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 22:08:40 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 06:08:26 +0000
Subject: [PATCH 6/8] hw/ppc/spapr_iommu: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-ppc-resettable-v1-6-dc9f7fe881e4@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62f.google.com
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
three-phase ResettableClass interface by setting phases.hold directly,
as TYPE_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ppc/spapr_iommu.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/ppc/spapr_iommu.c b/hw/ppc/spapr_iommu.c
index 5470602..211dd53 100644
--- a/hw/ppc/spapr_iommu.c
+++ b/hw/ppc/spapr_iommu.c
@@ -21,6 +21,7 @@
 #include "qemu/error-report.h"
 #include "qemu/log.h"
 #include "qemu/module.h"
+#include "hw/core/resettable.h"
 #include "system/kvm.h"
 #include "system/qtest.h"
 #include "exec/target_page.h"
@@ -445,9 +446,9 @@ MemoryRegion *spapr_tce_get_iommu(SpaprTceTable *tcet)
     return &tcet->root;
 }
 
-static void spapr_tce_reset(DeviceState *dev)
+static void spapr_tce_reset_hold(Object *obj, ResetType type)
 {
-    SpaprTceTable *tcet = SPAPR_TCE_TABLE(dev);
+    SpaprTceTable *tcet = SPAPR_TCE_TABLE(obj);
     size_t table_size = tcet->nb_table * sizeof(uint64_t);
 
     if (tcet->nb_table) {
@@ -679,8 +680,9 @@ int spapr_tcet_dma_dt(void *fdt, int node_off, const char *propname,
 static void spapr_tce_table_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     dc->realize = spapr_tce_table_realize;
-    device_class_set_legacy_reset(dc, spapr_tce_reset);
+    rc->phases.hold = spapr_tce_reset_hold;
     dc->unrealize = spapr_tce_table_unrealize;
     /* Reason: This is just an internal device for handling the hypercalls */
     dc->user_creatable = false;

-- 
2.53.0


