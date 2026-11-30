Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45B4606A325
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 02:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F9k/QVGF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXrJJ-000837-5m; Sun, 29 Nov 2026 21:40:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXrIz-00080F-LI
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 21:39:52 -0500
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXrIw-0002qn-Fi
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 21:39:48 -0500
Received: by mail-pj1-x1035.google.com with SMTP id
 98e67ed59e1d1-3b487f44ee0so4375458a91.0
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 18:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796006384; x=1796611184; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4ChejgXqcrK6UZTUqAryNKSe0yoV+RX3EYn6u2choBE=;
 b=F9k/QVGFanerBj2QuSRBjRVf16sbk2hwrETNP2dqUpbziNOYC/x3fb0Lw/nuS4K6qk
 7419ZX5SvV4F84ApHpqveTy4cb/C1OM2byGFCncqpvFo1SKbyc2XDdtBRf6jmaAXEJd8
 XeHoagvlUNPpudrWMbYnPtTeRaiBSL3osJUOYv8HDBs4fNR/KYC29r+Dv/Yk1bQlpNOX
 8+sGTlfk+jsHsijYfuSK1yloFr+qIslvi+81YmVOVXRda1FhNrYIDMAKyP9UWV7GFd+f
 n9cBrjfHJZTYFyc0AUhPuhVGZ0G+Cbo8jYzgmfrOw/tzJu8Jw46ekSp46chwh9BJHqHe
 PDDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796006384; x=1796611184;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4ChejgXqcrK6UZTUqAryNKSe0yoV+RX3EYn6u2choBE=;
 b=ajoaAH9YpBjKxiSaWjy1LSi2XW1Mulr6eayRFtTTNvJUQpPu2UYX+AFh5+YGyJh3Fv
 8Pj5PtJ4/WX6Sgewn+ooiYllRMiQ3+P4X+bTyuxUq9J1OGcBlHiBHvmEbAibCsYML/RZ
 6q11pUJFfXD4u6NIui3nhYvupOGD4EjjPNMNmQX4HjzVQNE1CqfAFMWiseKEJFMkM+6I
 twAOy3F2cv4psvtWzaDTYryW9VmrGuMjzU8ketv4Hg3nLMxmiQKfUP3VW6C73t94AaRt
 6S27cKrq69an9LJ2NhsQzTWz/LxhTajfsYTNG2n8eWa6XC7PWGB7fyrMGkUHwezuyHc/
 UXpQ==
X-Gm-Message-State: APuU4Z8Wzj8a7BAbL44YTDLGbBaw7rW6FEmjuPTY3BMemCK3AM7nBiKh
 YLde74U0T0bjYJBztN3X/M68UAR5+6XrSRS3mmSvRA+3iG9SnfFl6evV
X-Gm-Gg: AZFdTZdJv9niznd63gJ5cOD/eb83V+XR674t80G8BI6/pmpmQlmWRx/RZ/1NFLGMJm+
 THZUzloGVlH/akLQWJs+d1/lJaABu3LKPTYPbKMPknY8gyzmen/NpqwUAmcY9h10RumVE895Enz
 QrdALv5FUVqtW87L7P4uGf8/vagoXeWgCIBV0mOCz7sP1pDPkPZacgfjUzG23hPVdo8B78kx9Ql
 iqbF7h3gbNtpvuvvrP2etFAdvm0qv/oj+dn2se/G1Edx0HqWF2s+dvfZpvOXjRFo5zKXIrsmA9t
 Z1ixpqT7vRY/Jo+Gg9h1xq5Zy9zuh0Jg/6GRmK/suALrFRu1FKFBus7sxYy0JexvQC/VmmlVCLB
 Dn6w9NgmgNTONUYCqIISMJpy51mHkhxDyfMZpqGiBW5XWqZBThvEYjozcX8VxhVdNTdQyI7fvW8
 qzjaskHIEBTguAA4Obk2VgQEjVDAjFG0yA345LL3UA9DI5bpe6oWu7TpXWksE0m5CzSL3EIg5It
 Lm5x2n7YuzFG8pxu0VgnI2nXivWek8dr4ADeUQPISwF9uP6Ij/rUzlFkXZ8oZQwuRLBPiGCXYoH
 gpUHBYJZDesbA6FqGTOR4TyCVXdyKC3t9lOLKSvidWoWE6Ajf7zVEchR92CIJpAxfa1kTSi0W9Y
 PcUdx6QocUXXKPmt4xfDbxI4+ooUx9mM=
X-Received: by 2002:a17:90b:248e:b0:3b5:9a2:c8ab with SMTP id
 98e67ed59e1d1-3b509a2c972mr11139537a91.67.1796006383738; 
 Sun, 29 Nov 2026 18:39:43 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm56301786a91.8.2026.11.29.18.39.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 18:39:43 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 02:39:39 +0000
Subject: [PATCH 3/3] hw/vfio/pci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-vfio-resettable-v1-3-e98306f1a06a@gmail.com>
References: <20261130-vfio-resettable-v1-0-e98306f1a06a@gmail.com>
In-Reply-To: <20261130-vfio-resettable-v1-0-e98306f1a06a@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>, 
 =?utf-8?q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, 
 Tony Krowiak <akrowiak@linux.ibm.com>, Halil Pasic <pasic@linux.ibm.com>, 
 Jason Herne <jjherne@linux.ibm.com>, Cornelia Huck <cohuck@redhat.com>, 
 Eric Farman <farman@linux.ibm.com>, Matthew Rosato <mjrosato@linux.ibm.com>, 
 qemu-s390x@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1035;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1035.google.com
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
as TYPE_VFIO_PCI_DEVICE and TYPE_PCI_DEVICE do not implement a parent
reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/vfio/pci.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
index 9607866..3c1a8be 100644
--- a/hw/vfio/pci.c
+++ b/hw/vfio/pci.c
@@ -29,6 +29,7 @@
 #include "hw/pci/pci_bridge.h"
 #include "hw/core/qdev-properties.h"
 #include "hw/core/qdev-properties-system.h"
+#include "hw/core/resettable.h"
 #include "hw/vfio/vfio-cpr.h"
 #include "migration/vmstate.h"
 #include "migration/cpr.h"
@@ -3767,9 +3768,9 @@ static void vfio_exitfn(PCIDevice *pdev)
     }
 }
 
-static void vfio_pci_reset(DeviceState *dev)
+static void vfio_pci_reset_hold(Object *obj, ResetType type)
 {
-    VFIOPCIDevice *vdev = VFIO_PCI_DEVICE(dev);
+    VFIOPCIDevice *vdev = VFIO_PCI_DEVICE(obj);
 
     /* Do not reset the device during qemu_system_reset prior to cpr load */
     if (cpr_is_incoming()) {
@@ -3952,8 +3953,9 @@ static void vfio_pci_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *pdc = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, vfio_pci_reset);
+    rc->phases.hold = vfio_pci_reset_hold;
     device_class_set_props(dc, vfio_pci_properties);
     object_class_property_add_str(klass, "fd", NULL, vfio_pci_set_fd);
     dc->vmsd = &vfio_cpr_pci_vmstate;

-- 
2.53.0


