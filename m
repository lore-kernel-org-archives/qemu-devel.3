Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CE5606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 06:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04CWRJBX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXub6-0007Al-4v; Mon, 30 Nov 2026 01:10:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXuZB-0006Nd-6k
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 01:08:45 -0500
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXuZ9-0001cl-3X
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 01:08:44 -0500
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f0426a65e0so57622505ad.3
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 22:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796018921; x=1796623721; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=X+2zpCsv7OHMEwLxGH+dnlWWJsppYS14i9V7V+wFlPY=;
 b=04CWRJBXgG50tTtcC7Sf8yinqRK2x2/dLknzh5C7S8Mm4lCrmzXagmHIV75Ljx4c3a
 0Kcz539r2g2WezBw3L/3hu91CiO/wsDD7pN4yUqHy+qNjY7jQJ3iU+tWTj3YHcI/riNa
 qFjtBgpn1JvlhNmLH4OfO4werFvYFtpo+tseTRdhDWSgsyQRYLA649aC/VOWb7WHNP56
 94vkI5LJ9Nj4xUk3rMlgbD+vOQBHB6pCg3v6NCurNazmTGmUcXzvRtoeViFoiZygTrw0
 lIPI0tKPpzUsgCdJwIFuOLC8Y64khHBbD+HtxsW6WhK0gExH/bcSR3Rwk3ADAvFC0d2S
 RbDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796018921; x=1796623721;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=X+2zpCsv7OHMEwLxGH+dnlWWJsppYS14i9V7V+wFlPY=;
 b=UCj6TkinQoUtS1cnoFZ+XrY5y+dpUC/X71qifb6yYAHYO+xAEN423p+Y0ZN02Wci5n
 1UM1pdhN4Im9Cw/bdp3jEMuU8/rHonGUtpSfO9o05XZaKv4rLvze7Hm6OAR9or8tPE0c
 LaZfgaczw2pUalA/QnyOrzcPcxjoifZTUP0NsRW9kFksqQ04D4JFvB51GUXWuEfbsdzY
 A8B5JGbqT4R3st42se7+4l8w1JKTzQtgJqbci0Y5yvDvob2SZMOAW5JFPvaqt8w+Stl/
 etp697C/DfOdcjbtMLmr8lT48Uzf2YjR/jE/KgvmWkmf+YxieDPgGLm6AAyzDr08Jx/o
 bm5Q==
X-Gm-Message-State: APuU4Z8BPuMJsFqKRGs8cNefSPLyDLwZbGRo1eJ41O+xAbXu9uhIkiOU
 hx7EjOKSU/ZwLvD3lbc/bgUEEwk5tNWa8oE8BFDe/PdT1bEreHfGkIb4
X-Gm-Gg: AZFdTZfXjSMS+t5dNcj6kMQMNrM6aW/Pfb7/8hI4bYrI2geil0xs3ci817QOKjhSdJ6
 nOgTWuas+7CnuYBqsosUK90ag59VsIQBu6UyuXjCoG5egjlkr1738YTNO0AE5lP2mPmjxNu1AdA
 EhWpRhSpP53dZd+XNRVtzlEyJS2cIRyMjtkiakIk3LjdA0BSNsL15BKGSrcBPm88O8v0WAYuhUT
 pLpKlBl1eeIRdtFu5AarbORc5ZGlkYkGT7Obh6gSOHPrO6J5U1DEpRI3qWkaQG5+22TVD8yYF51
 jROIvikFlHM4dl6PY8jv0k3fuu5hyOqWVLycSuAXAjejbjcR6dOKWqyhutkGz52g7EWeefWPeA9
 HJX+J9BmqNlu+fvqhqiYPPXcimyKdz+q4h1fK8SchrDoQm3MDhRzX4n9QtNTkkAeRl9I5SM3QD2
 LGZZBhZrEZ2ezbhd7L6OBQp7vz+/t0Hg5H8kPVvImmoWMAoiaxwfXe9RSJrLkjFiaVV9XMDa/20
 Ml+7JreT5w6AkGOfn8KE02D0NMantTfnvuWdth5m1+kfRCC/gOInTMxYmtMdhCpAjMneULEVxZ3
 YlEUXylJ+1krS1iv5Xl1gY9YNNwxCLNzOl9vIpHMGgOKPZjq1Xqp/4/6o84nTZIRwam3rL6GZwU
 Nt1ov43MbLfZ/QrRZynF0xZcVXIkGyqo=
X-Received: by 2002:a17:902:ea0c:b0:2e9:5c55:c472 with SMTP id
 d9443c01a7336-2f03f21e1bbmr319269015ad.42.1796018921448; 
 Sun, 29 Nov 2026 22:08:41 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f0c42a6sm160787805ad.23.2026.11.29.22.08.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 22:08:41 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 06:08:27 +0000
Subject: [PATCH 7/8] hw/ppc/spapr_pci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-ppc-resettable-v1-7-dc9f7fe881e4@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::62e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62e.google.com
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
as TYPE_PCI_HOST_BRIDGE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ppc/spapr_pci.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/hw/ppc/spapr_pci.c b/hw/ppc/spapr_pci.c
index ea323fa..837253d 100644
--- a/hw/ppc/spapr_pci.c
+++ b/hw/ppc/spapr_pci.c
@@ -26,6 +26,7 @@
 #include "qemu/osdep.h"
 #include "qapi/error.h"
 #include "hw/core/irq.h"
+#include "hw/core/resettable.h"
 #include "hw/core/sysbus.h"
 #include "migration/vmstate.h"
 #include "hw/pci/pci.h"
@@ -2006,17 +2007,17 @@ void spapr_phb_dma_reset(SpaprPhbState *sphb)
     tcet->def_win = true;
 }
 
-static void spapr_phb_reset(DeviceState *qdev)
+static void spapr_phb_reset_hold(Object *obj, ResetType type)
 {
-    SpaprPhbState *sphb = SPAPR_PCI_HOST_BRIDGE(qdev);
+    SpaprPhbState *sphb = SPAPR_PCI_HOST_BRIDGE(obj);
 
     spapr_phb_dma_reset(sphb);
 
     /* Reset the IOMMU state */
-    object_child_foreach(OBJECT(qdev), spapr_phb_children_reset, NULL);
+    object_child_foreach(obj, spapr_phb_children_reset, NULL);
 
-    if (spapr_phb_eeh_available(SPAPR_PCI_HOST_BRIDGE(qdev))) {
-        spapr_phb_vfio_reset(qdev);
+    if (spapr_phb_eeh_available(sphb)) {
+        spapr_phb_vfio_reset(DEVICE(obj));
     }
 
     g_hash_table_remove_all(sphb->msi);
@@ -2152,12 +2153,13 @@ static void spapr_phb_class_init(ObjectClass *klass, const void *data)
     PCIHostBridgeClass *hc = PCI_HOST_BRIDGE_CLASS(klass);
     DeviceClass *dc = DEVICE_CLASS(klass);
     HotplugHandlerClass *hp = HOTPLUG_HANDLER_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     hc->root_bus_path = spapr_phb_root_bus_path;
     dc->realize = spapr_phb_realize;
     dc->unrealize = spapr_phb_unrealize;
     device_class_set_props(dc, spapr_phb_properties);
-    device_class_set_legacy_reset(dc, spapr_phb_reset);
+    rc->phases.hold = spapr_phb_reset_hold;
     dc->vmsd = &vmstate_spapr_pci;
     /* Supported by TYPE_SPAPR_MACHINE */
     dc->user_creatable = true;

-- 
2.53.0


