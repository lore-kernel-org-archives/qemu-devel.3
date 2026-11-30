Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5FC0606A32D
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 03:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+frybPd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXsNC-00029w-39; Sun, 29 Nov 2026 22:48:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXsN5-00029I-FD
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:48:07 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXsN3-0008Fx-VX
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:48:07 -0500
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3ac78f4c10bso4371195a91.1
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 19:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796010484; x=1796615284; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JbmG0LFJ3SLrqMRMq5524LTndGfaoMU7bKyT3dBC2fQ=;
 b=r+frybPdT3gF+N8KyQLewV5P8a9n3eaRkOCfIB5MmuC7Rr6USUyaoHPbQ9Xv0PR56F
 Jw2SL7yFtYSAcwwTSKvL9x3opn5E88z5a77kzX7/Z7C248ghm8SeQx2V882ZbMe5hLaY
 4ad/UFovOneKhG8nvCoHIHqGqNMUg9+ZsZR+CVA+jll2IFf0OgficeFig8F/zQ+DLJdg
 OqHu+KGuB9WPV2yCUvJprG5hoNmz6O7BBGRFsS4mNyN0xtI4nCC9RXJLtzasJej88MNX
 jDOfzAoopYVizKkCSOksSpZv64MfxnYMBTBXZG9u5i/Vt2nY/WfVePeAc7jfyKW4Sxr1
 fULw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796010484; x=1796615284;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JbmG0LFJ3SLrqMRMq5524LTndGfaoMU7bKyT3dBC2fQ=;
 b=ew4o2Y1Fx0YA7tj+EHK9YNpK56iHRRA6VoYzYfY0U23kg0BvXLesSvHcxYe62b7KOA
 n7Bgz+gftHkAFX7krcMiHMnVZpCqcwfEnltABaoLAdHDnnIjEM3DI92jk9I7JFkPBVUj
 e2tbRtfhTr0J143aLac6XUfjgNTOuuAd5L6OXyNrV+l4zRFPB+1vcV9o9Qd8tBLKMGSC
 NvzidT397VyregRfJXafdwGse54U5Nk6duGSyuY5KwHv4HLXotyo8GsR5MtP3/PV6Rp9
 Tag0BFjkdBvj0FoMIPrYTaobsrz9QH2WY+hgDAHsVpHqeSqZcRbCy8ZG8Ew1Alz3MT9X
 jDlg==
X-Gm-Message-State: APuU4Z9hpWJjI6PRdYuC0t/tYkKCttGf1mEZ9BwOJWmDZFh9W7md6Ltc
 1WYmZ+O4sWUBKbJu3CbptG+ZU608T8T9hfdAG1LRZ0fb2VEVMvcSBP+NbsYcUGLf
X-Gm-Gg: AZFdTZfRkjjbPXmN3Ggk0qBXtRcCXqTWy0wzgGNfaeA7F2jLtkChgo/1bV44MWsjIxn
 cGmRj0DYaeavFoGfxhwBaNnXY09sWbMlWli8prWczsCK2uDvN0t4Fz8FbQ0wZZ5reHHCDbkLtBg
 XrbEWNwIlFXWbkgvAfr9l9L60BnAOTYkyk2NdDPpfa2eJ/aLrjO1rnIg77UaCWh8HtAxDNobGxK
 xF49V+nfulyIQV234NBSK3s9F9hqTpUsEnqgI07k1xcCNu9gZFcW67W81reKw9ock6ebqU+VdcO
 u+VWZ3SgXaHD7vqyTXvojQMIOVdUl+NPMzUxnfSjHtOEs0cOZNEQxjQTbitAxfG0h+9cDpelx5K
 9TDcWHdDug5oqgJrM29+kszIJ77JLfKWhpJlfLqOEyZR3jyx6qZrB3wGRC1WXd408OKHpdQG9my
 K026+dMPszjsn7OYXwEuNvFFZY281nmPQponKcWLyqeY4tUhXsUGzDbwDuOztxoKmkGUkqqQ4wK
 vKo37RElYhb2WKvbwAF+w3aFdCSHbrtVN21kJXlxffvZOGB1df1Mw6mqZPYjrF6TcDdEVeWQsT8
 fWZU10sJWdRFvzVkYI8WYEMBrR5PRdOG2vzRcuugyNgKx/j+lUOLwxQlPlECBVYdGzzj5irL1PD
 RrZ9hTqQTjK6AaeZ8BDripFZhwCDvtvY=
X-Received: by 2002:a17:90b:4a47:b0:3b3:fc1f:a5c4 with SMTP id
 98e67ed59e1d1-3b41c8dc821mr32117029a91.20.1796010484083; 
 Sun, 29 Nov 2026 19:48:04 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b495035339sm37315894a91.0.2026.11.29.19.48.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 19:48:03 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 03:47:59 +0000
Subject: [PATCH 3/8] hw/audio/intel-hda: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-audio-resettable-v1-3-8c05d5953617@gmail.com>
References: <20261130-audio-resettable-v1-0-8c05d5953617@gmail.com>
In-Reply-To: <20261130-audio-resettable-v1-0-8c05d5953617@gmail.com>
To: qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102e.google.com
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
 hw/audio/intel-hda.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/audio/intel-hda.c b/hw/audio/intel-hda.c
index 514df06..18b1cdf 100644
--- a/hw/audio/intel-hda.c
+++ b/hw/audio/intel-hda.c
@@ -20,6 +20,7 @@
 #include "qemu/osdep.h"
 #include "hw/pci/pci.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "hw/pci/msi.h"
 #include "monitor/qdev.h"
 #include "qemu/timer.h"
@@ -1073,10 +1074,10 @@ static const MemoryRegionOps intel_hda_mmio_ops = {
 
 /* --------------------------------------------------------------------- */
 
-static void intel_hda_reset(DeviceState *dev)
+static void intel_hda_reset_hold(Object *obj, ResetType type)
 {
     BusChild *kid;
-    IntelHDAState *d = INTEL_HDA(dev);
+    IntelHDAState *d = INTEL_HDA(obj);
     HDACodecDevice *cdev;
 
     intel_hda_regs_reset(d);
@@ -1228,12 +1229,13 @@ static void intel_hda_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize = intel_hda_realize;
     k->exit = intel_hda_exit;
     k->vendor_id = PCI_VENDOR_ID_INTEL;
     k->class_id = PCI_CLASS_MULTIMEDIA_HD_AUDIO;
-    device_class_set_legacy_reset(dc, intel_hda_reset);
+    rc->phases.hold = intel_hda_reset_hold;
     dc->vmsd = &vmstate_intel_hda;
     device_class_set_props(dc, intel_hda_properties);
 }

-- 
2.53.0


