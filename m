Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 482E7606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0bF2So4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXtif-00076Y-S1; Mon, 30 Nov 2026 00:14:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXti8-0006xm-Gg
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 00:13:56 -0500
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXti6-000210-Ci
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 00:13:56 -0500
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3ac9f49b984so5519254a91.1
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 21:13:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796015633; x=1796620433; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=o8pKkr9Y5IDXzLfGUswWOIMZSRza8G+0Xlc4uElU6Ww=;
 b=p0bF2So4tOzhelzLTq/IDcH0AIhj5G7xsr3QRjxv5fwueGu3WDKy23IUBSaM3dkr49
 xugvM43XbxQ24EAzzmsOFs8dW6u2xG7F/WN7U9kbYRAZaMb6JOnt9C/9+FZszgBNw3gt
 crMDntkZ6HgWLOOA7xSoM6zD7euQ1LeQ446UMyD344uRFQEAUmt0dGNleSj3YmGnQTmw
 w7nOU/lO5TqA3CHEkSgraP4XiDm+JRZfhMjcMSlRxTvjE+MohxcIBOsnLK0hDBDAruOy
 DiaVR3eYKJ8kbTAK8gEGe0VN3IqnspWQ1IFRpsYo6CPv1/bEj9qqk+jRHNKoPtrNnuii
 4Weg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796015633; x=1796620433;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=o8pKkr9Y5IDXzLfGUswWOIMZSRza8G+0Xlc4uElU6Ww=;
 b=TZFEScsY4Kr+H12lmPcIRj/9SOfNrDWrl+P8eKh0lf/t4otfOATjRuCJwTmhF/iECb
 n4ywLLgOR0s93Th2gD6dUfZXJSG+LlXDq9AgXFZ0NEwUDTS524eKklNKkO+2MG9uS+yp
 HSLUz7llHVR/5T3W3VsPkki6+g8kT4u5FXaLbh1lv9eCYoR9eEQc8hIAZT27dfuGj5KY
 0MDMMPr2ZO3f+IjEtgPxZe9mAHLiDhYY/lobF4oqzKDxiJ9pfOVG1M9PLozurUWVhxz+
 JHwzjkhF9Ai5+GAq/2y3hz2AeoZjC/y8H4wkOwwPqp+7FfetzfbFRZrk3UlTIm4AabSI
 EIjw==
X-Gm-Message-State: APuU4Z8EhdpvSCA5JK+7OHs7IR7HiFHMandT4CZ/pXhOvTI79CT/D0IE
 rh7Mq+uF0hLtlLs5vERMxXgRxDDW55QS3IYbFNk9OYcnno5WkOUhIKiW
X-Gm-Gg: AZFdTZf88hFFdRTYiA4zbUARn/ArUHR7gvVRRolVLYhG/7cExBP8DKraHyEHaaRen6r
 6b+QsPu8ugmo2FzVFwQwxL9Epyf34mOevc8WBIbzcgK6+adUoCcD09xev3NiuCgPUosUpOOkK9f
 KHUZj2DnGwsmnq+/t6EDDZBS7xgFnlfAnTBRGHfAC1V6NoEUokJ8m2+PN8nwldNQ9aW36Ps+cld
 75RCFPL0FfbrRAarQMpw2lh3khYUvImlEeDsWB2Fka1s+0zEnpbFyXlt2wVZOVwIpiTi/Vw4nsN
 xBhyvHjn/vJAiNKqA7fI1XT9/XLvPsvZ1BVUTYVlZ3HL6hKQ1rH/em0XoFu7JPkoh9PcsHkgLNQ
 NK6ao1JiGBUdvy/PmrUrZbAG5ywm6X/SMJjlvJpAKJU6RywT1oN8goCxz5aBrcLYS0112r3nvbe
 7e1YWdVQK6OgmVzhfIV6DfBUR8AbzQbyvqFV6ujkhHA9aCM3rjmH2qnatguexVhnlYOwYCOX+0x
 ZtqKSw37LElQnODxJjoqgqr9t5VGq1QX5HwYRFgnqDOofCwMg+YF9yyj5czQ8YvqCEpzMSg3F0T
 x3jkD6uYYHatZce6RkTxlbOdDcL/v17XcS4V5cqC1cfb3/fHMtfuhOIifi8DuAC7IXm8j7yRaUg
 1vwqoBR5VzaC3nD7Ke4ieRxCpj7kEJS+E
X-Received: by 2002:a17:90b:3cc7:b0:3b3:c6b1:2277 with SMTP id
 98e67ed59e1d1-3b41c93cdc8mr22400716a91.32.1796015632793; 
 Sun, 29 Nov 2026 21:13:52 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41adcafe0sm53353774a91.16.2026.11.29.21.13.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 21:13:52 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 05:13:50 +0000
Subject: [PATCH 3/9] hw/scsi/lasi_ncr710: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-scsi-resettable-v1-3-5ad16e5754e5@gmail.com>
References: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
In-Reply-To: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Fam Zheng <fam@euphon.net>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, qemu-block@nongnu.org, 
 Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1030.google.com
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
as TYPE_SYS_BUS_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/scsi/lasi_ncr710.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/scsi/lasi_ncr710.c b/hw/scsi/lasi_ncr710.c
index 62608d0..ff597f6 100644
--- a/hw/scsi/lasi_ncr710.c
+++ b/hw/scsi/lasi_ncr710.c
@@ -14,6 +14,7 @@
 #include "qemu/osdep.h"
 #include "hw/scsi/lasi_ncr710.h"
 #include "hw/scsi/ncr53c710.h"
+#include "hw/core/resettable.h"
 #include "hw/core/sysbus.h"
 #include "qemu/timer.h"
 #include "qemu/log.h"
@@ -234,9 +235,9 @@ DeviceState *lasi_ncr710_init(MemoryRegion *addr_space, hwaddr hpa,
     return dev;
 }
 
-static void lasi_ncr710_reset(DeviceState *dev)
+static void lasi_ncr710_reset_hold(Object *obj, ResetType type)
 {
-    LasiNCR710State *s = LASI_NCR710(dev);
+    LasiNCR710State *s = LASI_NCR710(obj);
     trace_lasi_ncr710_device_reset();
     ncr710_soft_reset(&s->ncr710);
     /* A device reset clears EA and FC1; only ISTAT.RST keeps them. */
@@ -247,13 +248,14 @@ static void lasi_ncr710_reset(DeviceState *dev)
 static void lasi_ncr710_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = lasi_ncr710_realize;
     dc->unrealize = lasi_ncr710_unrealize;
     set_bit(DEVICE_CATEGORY_STORAGE, dc->categories);
     dc->fw_name = "scsi";
     dc->desc = "HP-PARISC LASI NCR710 SCSI adapter";
-    device_class_set_legacy_reset(dc, lasi_ncr710_reset);
+    rc->phases.hold = lasi_ncr710_reset_hold;
     dc->vmsd = &vmstate_lasi_ncr710;
     dc->user_creatable = false;
 }

-- 
2.53.0


