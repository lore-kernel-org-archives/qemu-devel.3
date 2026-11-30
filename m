Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6762D606A325
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=duoG7+al
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXtiM-00070w-7F; Mon, 30 Nov 2026 00:14:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXtiB-0006yr-3L
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 00:14:01 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXti8-00021b-3K
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 00:13:57 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3ac9f49b984so5519266a91.1
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 21:13:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796015635; x=1796620435; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rZ+R0VveOz0B3h4mZApT0/IzDBOAV4Sg4VwzF7wCDKc=;
 b=duoG7+alIB7UatyY83yo6Ztpi1BNMG48pu7my6VZRRLyUBJmh/uurhUcAWSn9nC2lM
 vfi00s/FHAfYmnHdMAbjMJyTAsxbWvg+N8tcDa1GtI8VHTGm0K27KYMaPf4s2/tAQI84
 QDJJyznT0mcNhz9HEx1IcWfVpHG9BAVAVIMPjKJQaQUuXClkw8U/xTbFvTZlzHXk66BR
 zl3mxZeYjSKm/oDnscaIVuqIXdTolumxSNw51T17SSSWuIFtaDh8Lk7MHk4KTGjE6niD
 TBEfVdsMZ0Id6qib1THY4DZhAqLzwUBEPCQs/Lz0WeM+i8ED6orDgJN6V7R0amy5SDIX
 8HrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796015635; x=1796620435;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rZ+R0VveOz0B3h4mZApT0/IzDBOAV4Sg4VwzF7wCDKc=;
 b=FaGdyK/B10D+s7CTWHjdn1yR+hqeTB3aHmRazf6rrNubfp5vtz7e3xBF5DwfLiZf8m
 8RG8VhsTq9qHpj27BteJBrTPHxrh06S3linFkm43FCWO44jpQOy2+wXOVJNMu9uRcX+w
 fHWCYmRLsWnNG5RlZIuuP+fR44a95w0o8luW3mlPel+rncwvxhPRsI7T47Zaf6zmovcG
 fdTudlI36rMIgr5zu7PxHVFuW8hCS5svp1uNILAc/5/kewc6P7qRd6qaM2/a58XRyWee
 1ROoeJe6wTghEcWKOHkXzDymLQoS1zOLvThXJ/Jn/UTxoW2AQXQxX0vTUhoF2sFzAoTr
 Cgug==
X-Gm-Message-State: APuU4Z8lC6i2jEMK0jIggvpGDuXmaJLzfMa6NPzlmNZplLruL1u/gljq
 ozs/9SgqI0hMiPkL8KgE+mcfJTfdtbxLDKFo2QDUt/RJbioGC/jmqjxa
X-Gm-Gg: AZFdTZcT73mAnhwKLeQJk/KPX1+CMTmXGIfG4o7Y0uoV2m6NC+q3auCSkw19W001U+0
 ZZRoxZjFCTEAAVKTZBFWR6h8/lxnPQI0PN2abcQXfKGmnsggLrsY5za3CPUNnq8Sq+MuRQYyGK2
 bAG4OHzt4kXY5+oabx2HTxl6+3BlDc6tNdVikVczzI444qDuyH2oeawzTyolQEMZpnJ/dGnsTc0
 eoKG/O6WjzVfQM8GJeZpy7pURpLYAeTiGbbUl5rR2xDXiRHugNJQZrOwlpAF6wgDtF0AATiXyOC
 +9FYf/sC9vmm70nvJfd2rxh7Ib/11l1mrqytmAg3TTBfpnOVf/Hb5sJSRQrtso2tWmXWj3cvTNC
 RfOHSB538EQNBt/UZSeRPweGZrJ7DfzavbrUv1L4cLUfK2J2pf5zrmqKXdQbAu5JuzZVkz/turw
 EvMsDTIzVaq5lRtWoCNVvR7Xy/yP1Jqf4oiaPdSFdFE5ucSnsKxBGXMoER2CGDChgDafjF9NMk4
 Vo2xFNC5FGnPMfjHOnCQYIjuffYDYlmMB84RaF4dJvO21SIeLihnJTsWoy9iybxRv3jjCLbbS6r
 xbpfFUkIgmbkyaTRYMTmbHnplJTyEX0aJXo9fD/xObrxC2kT2ova8ULBgmXGzkB+i5rDWdVnLb4
 fUF/xm7pWN7KvHoADnGzNkwAyxNwn2Tf+bNARAY4ckxAu0NocwoFL
X-Received: by 2002:a17:90a:d2cf:b0:3a0:e568:ed63 with SMTP id
 98e67ed59e1d1-3b41c8e0507mr21219819a91.8.1796015634585; 
 Sun, 29 Nov 2026 21:13:54 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41adcafe0sm53353774a91.16.2026.11.29.21.13.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 21:13:54 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 05:13:52 +0000
Subject: [PATCH 5/9] hw/scsi/megasas: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-scsi-resettable-v1-5-5ad16e5754e5@gmail.com>
References: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
In-Reply-To: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Fam Zheng <fam@euphon.net>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, qemu-block@nongnu.org, 
 Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
three-phase ResettableClass interface by setting phases.hold directly,
as TYPE_PCI_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/scsi/megasas.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/scsi/megasas.c b/hw/scsi/megasas.c
index 9e71272..7108224 100644
--- a/hw/scsi/megasas.c
+++ b/hw/scsi/megasas.c
@@ -21,6 +21,7 @@
 #include "qemu/osdep.h"
 #include "hw/pci/pci.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "system/dma.h"
 #include "system/block-backend.h"
 #include "system/rtc.h"
@@ -2274,9 +2275,9 @@ static void megasas_soft_reset(MegasasState *s)
     s->boot_event = s->event_count;
 }
 
-static void megasas_scsi_reset(DeviceState *dev)
+static void megasas_scsi_reset_hold(Object *obj, ResetType type)
 {
-    MegasasState *s = MEGASAS(dev);
+    MegasasState *s = MEGASAS(obj);
 
     megasas_soft_reset(s);
 }
@@ -2535,6 +2536,7 @@ static void megasas_class_init(ObjectClass *oc, const void *data)
     DeviceClass *dc = DEVICE_CLASS(oc);
     PCIDeviceClass *pc = PCI_DEVICE_CLASS(oc);
     MegasasBaseClass *e = MEGASAS_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
     const MegasasInfo *info = data;
 
     pc->realize = megasas_scsi_realize;
@@ -2550,7 +2552,7 @@ static void megasas_class_init(ObjectClass *oc, const void *data)
     e->product_name = info->product_name;
     e->product_version = info->product_version;
     device_class_set_props_n(dc, info->props, info->props_count);
-    device_class_set_legacy_reset(dc, megasas_scsi_reset);
+    rc->phases.hold = megasas_scsi_reset_hold;
     dc->vmsd = info->vmsd;
     set_bit(DEVICE_CATEGORY_STORAGE, dc->categories);
     dc->desc = info->desc;

-- 
2.53.0


