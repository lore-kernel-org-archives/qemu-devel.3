Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C293A606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 00:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sulMVUB0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaifm-00081X-N9; Mon, 07 Dec 2026 19:03:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gustavogyn@gmail.com>)
 id 1xaifk-00080s-Dl
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 19:03:08 -0500
Received: from mail-dl1-x1235.google.com ([2607:f8b0:4864:20::1235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <gustavogyn@gmail.com>)
 id 1xaifi-0005NZ-R4
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 19:03:08 -0500
Received: by mail-dl1-x1235.google.com with SMTP id
 a92af1059eb24-1b5adf7eacdso4573209c88.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 16:03:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796688185; x=1797292985; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yrDp8hEHaBYpcVgEFXQQGAhusYLZQmijDwdjGjtJB2g=;
 b=sulMVUB05TzVjxb3C1LioxHZcrerU0waGlk91W/hzMCh11NolMGWHrwKzi9RXxQMFR
 H8t8eojFOdHDtAlXZO2c7p2wZLjDxcVpLnc0qi8eEdywCK2apO2jKNbBcOZDZiUZLQ+z
 xisbMrRbyVVzwf+eFOVRYBSwcG3e23DuPEoiNhwTTBQ8dn8rZsN4lMnxEzaX1PyuP3lR
 LJWGiw8LeddR3/CZ1XkvA/6SRQNfdoDWUqOyNTT03+IL7fAurFTmSqk8M/JOUNMsLOY7
 ydYUL3xDm1YdULEH2aAlFzYoJXAyK21QsfzYIgH6bsTR36LguE3uaALykzSgALS6aQiV
 aCJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796688185; x=1797292985;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yrDp8hEHaBYpcVgEFXQQGAhusYLZQmijDwdjGjtJB2g=;
 b=2ISaZ8vS5wEypfv7jbWlXcRM1aLY11ds9HL/tZiybfXEV1l6nhSKBWhsZz8TX0uQNM
 +g+cnq6Ysv78lg9PVDmP3wOYF0nwL8O+mGSdYoTfW/Fkk3NU1RLBtRdwK2ZoG5RmvjOA
 RMB1pzEO4o4YevkehrKsZFtHT1ddGKj9gKTG7vXCyuU4ntGkGdLdSEVAm0a2s7x7pfBM
 ufjXv+lf8z6nci8kVeVe8ojX0VbJ3Xu3M4IIgxyZEa3HNktuSLLNfIArwRoxXa+zVZZZ
 BXMGHF/hdFbXVaLU0WsepaXWOel1PRBubJe9toRYj3GEWaFbgPvPP6KZihecb8vXPxIf
 fLRQ==
X-Gm-Message-State: APuU4Z855xdD/z4RfZuHFJfLibmo809NwZO9V+RD4QT96/5jhIKbg+Rs
 v1Mg76mxR85hKA0OugOe4Ks7ClBUoaQ2S5fsHwln0ttNdFuidOZuaJJPJmq1O7YN
X-Gm-Gg: AZFdTZcqGpeG3kRxQLOdIgzRmoeZeyfiH4p/tuD29ZXQvqcM5L2thA7HLfYT188WLu6
 B0nky7kHBDx9k2mM6VU7F4uBbK888g0gKVy1PwqXKx4wK6zxPv+/hynd1c8HSsLmBTjncKA+xZK
 JRWW8fjypjnl1XR0dA1gV888caIlmI3utS1TqbWoMJenSCFmClY3zof8kHDnHq1vjrhFUFH5X5a
 T+wHkg044/BzYZlRU2kpi9iAejHN+P9Bk0MtW8//90KuHSz9nUB2dDhyim/k/I8fhdggp0oCOmB
 9ML7rro2K9bgw54oO/PVagek3oRu4Gy/DGEHe9tkTEvZ3fMs9p81K4un8a4513uRbuATcdYKvX3
 Tf4ImWrNUInVSDmxQM7gL8zz7hgzzuO5q/kbdcbchq2w/SryBneY2CRzITsgMNnFgQsZF29nIz7
 pxOSFKGBJvAlFH+yK38eForrAHX1jtwRzld0NLe14tg5WKVHVzjNUOXwxexManoH11FyfEZ7tv9
 mBZ/sqmSC2xL9lRMBSgiEGhZo6g8iZU/e+ZCx1IrPHZ+Fb6xvuXGYNiIm5L3sSNVWwYawWAEYsv
 5jkwuNtZRejrPthXzQmtfOx+J6oaAXMjHwF63MJ9NUTRs2RVyJTuNu3mHTlFdqHkmoiHHx3FEUB
 goLoV
X-Received: by 2002:a05:701b:4191:10b0:1b5:b713:5e09 with SMTP id
 a92af1059eb24-1b5d7119a9amr12538570c88.26.1796688185077; 
 Mon, 07 Dec 2026 16:03:05 -0800 (PST)
Received: from [127.0.1.1] ([200.9.19.104]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6487115sm37244485c88.15.2026.12.07.16.03.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 16:03:04 -0800 (PST)
From: "Gustavo A." <gustavogyn@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>,
 =?utf-8?q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Subject: [PATCH v5 1/3] vfio/pci: Convert to Resettable interface
Date: Mon, 07 Dec 2026 21:02:32 -0300
Message-ID: <179668815252.363858.3204525287900775107@gmail.com>
In-Reply-To: <179668815252.363858.34927632608875240@gmail.com>
References: <179668815252.363858.34927632608875240@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1235;
 envelope-from=gustavogyn@gmail.com; helo=mail-dl1-x1235.google.com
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gustavo A." <gustavogyn@gmail.com>

Replaced the deprecated device_class_set_legacy_reset() on vfio-pci
with ResettableClass's phases.hold.

TYPE_VFIO_PCI_DEVICE and TYPE_PCI_DEVICE don't have parent reset
handlers to chain to, and switching to ResettableClass lets a
following patch add a phases.exit hook.

Signed-off-by: Gustavo A. <gustavogyn@gmail.com>
Reviewed-by: Cédric Le Goater <clg@redhat.com>
---
 hw/vfio/pci.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
index cb7cc01..a4c0b77 100644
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
@@ -3769,9 +3770,9 @@ static void vfio_exitfn(PCIDevice *pdev)
     }
 }
 
-static void vfio_pci_reset(DeviceState *dev)
+static void vfio_pci_reset_hold(Object *obj, ResetType type)
 {
-    VFIOPCIDevice *vdev = VFIO_PCI_DEVICE(dev);
+    VFIOPCIDevice *vdev = VFIO_PCI_DEVICE(obj);
 
     /* Do not reset the device during qemu_system_reset prior to cpr load */
     if (cpr_is_incoming()) {
@@ -3954,8 +3955,9 @@ static void vfio_pci_class_init(ObjectClass *klass, const void *data)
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
2.56.1


