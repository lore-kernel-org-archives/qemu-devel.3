Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC67606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjXVqWte
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXtjE-0007R5-F8; Mon, 30 Nov 2026 00:15:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXtiC-0006yy-J0
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 00:14:01 -0500
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXtiA-00021u-RM
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 00:14:00 -0500
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-3b520f1604fso1416938a91.2
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 21:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796015635; x=1796620435; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nuCETHkHXo2IYGiYyxidY8RCJwYHptp/mV/Xx14GRHY=;
 b=sjXVqWtel+NkOsiWcsLQ7XYDimL4ojrEQmWqFBYxkcI13Of7IJMnAONayKqKls2hhL
 LDHLWTAQGWbskGXhZAsytL3jUuEbs27nRxdCR3gAPWIpVh3qUCRxKfwsiMJSJsY6hXtR
 GTMf1XNmsIgLr+dgHjgb22MfWHPJiRs7RmSAOrk0CORppFxWfkYhia/TFob5FRjd/OX3
 c9IXDpMvtTD7nbv41o17okVWtI2++ETRqjWRph+WpfqOVmP1MqJ7CQksXqJexGCmW264
 6d5SXcKSi4MCne90stdybUdDtg20Ydfy9JkC7HL7GWq3LgQ2t8xYaR2gLCzIZRdVF7fa
 ZsUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796015635; x=1796620435;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nuCETHkHXo2IYGiYyxidY8RCJwYHptp/mV/Xx14GRHY=;
 b=dz86aAClT9LSPIfRvUR8NqIaYfBPPUeuEJa4wrPk8BBquvj0JB/IQSjv4KWJ0jgovG
 WYfnSzPSkLLM3+9xxtqjduRRm78oZJoTisLurVmYzKrWwICkcFUQR8yBjbXL5wus9eIe
 g8/fI561D7PH8u91nXvk1Nka3vjUEuJ/MbFdhAnNXnpCYWvJelnf+TeIplvPuyPKviJw
 lY1IjqAMC5qCWbUR3DDiB6HLJMGuvhMCvLsglCc6awT+v0LVLXPN/NoABPwJRwDuvj8t
 KQsRHd4sNtylitf43XVocWWCX1OZQNIF60+1GXptj74FXGOJfmPxs1kxJjdhH76f8rEL
 c9kA==
X-Gm-Message-State: APuU4Z8CcG6Ul37PHQ8V/nflrB7LvABc1FsNX4hX9MhPV0zF3aGf++D4
 sdzeCES0V/GWVMNni9qZdIeiwRhH+FEFCMp0AUpbsFWIqP8gOroedlxI
X-Gm-Gg: AZFdTZeibLMdOw0mftXqe40Tcxib5CgP2+PaijuM0+AIREh/Oi73vzr7duRUqT/Da05
 +OJR7oGTVap0JmeV+NEppcu4TswSoHKoILSoeKKElPkTML8rz2DXu1zVl950CuMl7cxbB1YV5IK
 3KuXLi90DRTdSnR1+4sYNhzQBtrBNRfT/FFsJiSOxopBViUvXdkKe1xZuUmAQMzOHxTokfegjBZ
 +am+8kkGQkSesHDXPKOzd51tmPxDFLCCUIgR1XXhm7NUPJ4GI70eInvqDZLrju3r+9zlrzYezBA
 bBp2og0YYE1QZ9T2ntWC+Q1Tzi4bwywyFbE2fsdB88H9EQPSRIlE/gCMYbmM6AhvVdrmh5Wpx/f
 3DMJ23ViWZ5S39lldM/2TWtvgZpagNZbGHIRkoRvRVONWQA+Iny3qaYaHwGAoK4M6X8uQmBfWUe
 myXJJUKDxfowC/QWCn0KrrWO16qK1EgTjNqkMTKAbCFIuVRUVXgy5moFR6lAVps+/5O+E2B+5FI
 G+u6oJwiUEDpEUMy+9M878WHMgHxObACgSLiCZnJ8CkBsDHhyqMfjiJl/ouSHBrU0ZBs4IZFgzQ
 RLR4Diq+eh4H4sFBbYB4OjKSjuGfMfUNVQVnCBPpv9CX2GQIsPpT9fhzkeoD+cZDNwN+iCyARxm
 BgviSJNEpOa8LyLtdCWB/2z4EIffBpH4=
X-Received: by 2002:a17:90b:2f8f:b0:3b0:9bfa:72b1 with SMTP id
 98e67ed59e1d1-3b41c942d13mr33055471a91.49.1796015635442; 
 Sun, 29 Nov 2026 21:13:55 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41adcafe0sm53353774a91.16.2026.11.29.21.13.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 21:13:55 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 05:13:53 +0000
Subject: [PATCH 6/9] hw/scsi/mptsas: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-scsi-resettable-v1-6-5ad16e5754e5@gmail.com>
References: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
In-Reply-To: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Fam Zheng <fam@euphon.net>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, qemu-block@nongnu.org, 
 Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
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
as TYPE_PCI_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/scsi/mptsas.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/scsi/mptsas.c b/hw/scsi/mptsas.c
index 5df124c..6ef2f33 100644
--- a/hw/scsi/mptsas.c
+++ b/hw/scsi/mptsas.c
@@ -25,6 +25,7 @@
 #include "qemu/osdep.h"
 #include "hw/pci/pci.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "system/dma.h"
 #include "hw/pci/msi.h"
 #include "qemu/iov.h"
@@ -1340,9 +1341,9 @@ static void mptsas_scsi_uninit(PCIDevice *dev)
     msi_uninit(dev);
 }
 
-static void mptsas_reset(DeviceState *dev)
+static void mptsas_reset_hold(Object *obj, ResetType type)
 {
-    MPTSASState *s = MPT_SAS(dev);
+    MPTSASState *s = MPT_SAS(obj);
 
     mptsas_hard_reset(s);
 }
@@ -1424,6 +1425,7 @@ static void mptsas1068_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
     PCIDeviceClass *pc = PCI_DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     pc->realize = mptsas_scsi_realize;
     pc->exit = mptsas_scsi_uninit;
@@ -1434,7 +1436,7 @@ static void mptsas1068_class_init(ObjectClass *oc, const void *data)
     pc->subsystem_id = 0x8000;
     pc->class_id = PCI_CLASS_STORAGE_SCSI;
     device_class_set_props(dc, mptsas_properties);
-    device_class_set_legacy_reset(dc, mptsas_reset);
+    rc->phases.hold = mptsas_reset_hold;
     dc->vmsd = &vmstate_mptsas;
     dc->desc = "LSI SAS 1068";
     set_bit(DEVICE_CATEGORY_STORAGE, dc->categories);

-- 
2.53.0


