Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E717B606A31F
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 00:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0D1+gE03
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaN3F-0005p4-GS; Sun, 06 Dec 2026 19:58:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gustavogyn@gmail.com>)
 id 1xaN2y-0005mP-LD
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 19:57:40 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <gustavogyn@gmail.com>)
 id 1xaN2u-0004lo-FY
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 19:57:38 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-386d1859e1cso2714381eec.0
 for <qemu-devel@nongnu.org>; Sun, 06 Dec 2026 16:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796605055; x=1797209855; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QZ0V31u5WmkXd/o5ckQjfLwBobhgmBnxQeTyvOaXxiA=;
 b=0D1+gE03lICWbrulsZBBYodfFn2mcVmkgY9McC9teZ8qqhtNifQX8y6GGSAmBxgWsX
 9KBufApCPUgfZzWMDfnQZNYh/QQzpt/xRzMpmU5FCX+hWq8SQXwnWG6ViMzsZerVDMnf
 HWdvMPRkv3Emoj6iphgCw1AHd4rzmHVro3Bh0aqlnit+BNJ3AiK156vXXU/D4gM+5P2a
 6lA6eJ75odknONTpRVcjT4gZy7tS8AKWL/hpeu1XslXr0ZN950Q8DOrEzYsLxg5gvQ+y
 pQRQ+MmBBW4nLTGpCOg83r0hJAtNfizPHmliWR2rUXA993Bc6zpdNInBup6Cr1bQ/PE7
 N15g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796605055; x=1797209855;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QZ0V31u5WmkXd/o5ckQjfLwBobhgmBnxQeTyvOaXxiA=;
 b=l27fZZEzA0AuHAhDfDJs4VqunxcclUT1/tDqfC4ZOW3vvZRwtOC4t9Src6UGP1RiiY
 0p9S6YhxxAy7JDb9pe7Y4jvFTkIkit1iqKPpUSHG9znpF7UhWQjDHsrpqJPfE8S74Vbr
 y+D/MBLg1Yi7yKpJtV61jHtIQABfWcv9B5CIQe4GVhiHtuq89/RyVrxjNojQZHL6MPXq
 CJrjA0hLyuFRfdx0SgpDY81zaj9agh/Xm5OMZu0y+ff72Km7/FqCO3SSWeQ4NP0dZaN5
 PAi99usXYNpFZr+9s8pYLx9U4OjsOiwJAJAiI7mALDZLZqxD5G1fLlyr4s+9DBI1TKhK
 uS8A==
X-Gm-Message-State: AB4q+uHITNrew66lpOwLLUyfRuWBrH7ZmIW2pJVVtySx+IE7zUBHJjz+
 EAOiAtYbPQPIsYVrdhgLjQcccVsPW2mt8IC+B3DmadUNUfvkv8OSM7BAkCzWlw==
X-Gm-Gg: AZFdTZdDGGQINeA6IbulMyFP3Tao/c0vYB8W3d2lK++R5wGfQoGLGGIMKd08jqAHnSS
 T9v4PSX1Rd7feBC5mVbT5izKEHOyCsgVxOnGKumfuGXZpjzgTiTJ6aCZ3exxJAAgSwzEpCS2V5o
 frZHggss5gR3/R4Xa/xEVnxNtmgNrD8B0ioCiccFbFo8h+eK3XgZpewtC5ZB/xkEnjIinLJ2Iir
 yhQTFSjPuFxskU/BS9y30RQrbCZI6tRGQ6bjQGeY+VmBjfJNQrKGgD8DvW7Vch7MHOaJqlDgV1p
 woBJE978RfZfq6tPEVwkClKbmk094xovV4GBvfPGoMC81lHjhNgDxw1YV5uUIMxLqdYIKv+T16x
 TgeKf36FzhxL22fTZwTLetRetkwj2oTw0vVba6w/jZ7dMcBEWmkg2598+YxHyW4olPf79g+RJfd
 rA3BRTotVZDjaK1yGdbzHp6gPUJnqvmeKI9vokh/VEeb3nQJzN0o7BBFJtaeSGxD8j62V8G84Px
 X6qoobaD88lKcOBFsC3j7+jkgsaIF8f9VQ3F3bQ23pUO4v9aZMTME94nUarnYlFMWGI7gq4QCmj
 PpuR6YOcRkI29A0WkyWjnfXFUHu5MNKkmvqNQyFejz+1R9Nw+eBgnf+sCns=
X-Received: by 2002:a05:7300:8812:b0:385:5ea7:73f with SMTP id
 5a478bee46e88-387520dc6demr9695838eec.7.1796605054705; 
 Sun, 06 Dec 2026 16:57:34 -0800 (PST)
Received: from [127.0.1.1] ([200.9.19.104]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875224312fsm36410634eec.26.2026.12.06.16.57.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 16:57:34 -0800 (PST)
From: "Gustavo A." <gustavogyn@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>,
 =?utf-8?q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Subject: [RFC PATCH v4 1/3] vfio/pci: Convert to Resettable interface
Date: Sun, 06 Dec 2026 21:57:23 -0300
Message-ID: <179660504317.2273589.32242299346586391@gmail.com>
In-Reply-To: <179660504317.2273589.15106838060069064594@gmail.com>
References: <179660504317.2273589.15106838060069064594@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=gustavogyn@gmail.com; helo=mail-dy1-x1332.google.com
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


