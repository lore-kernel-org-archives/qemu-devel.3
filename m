Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD0D606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+Tfl9bd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXtjF-0007cF-Vm; Mon, 30 Nov 2026 00:15:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXtiE-0006zp-V2
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 00:14:05 -0500
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXtiC-00022z-A6
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 00:14:02 -0500
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b53db3d0a5so943501a91.0
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 21:13:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796015638; x=1796620438; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KQ19mVambBzROiXUJx6Z5ZH3QT32G0C+TRas2dUpSoE=;
 b=X+Tfl9bdOpg4gSUPJUMi1zcOsmxR/IFteS1+NmzthqplrS9k+2/HZbI251VBw2guH+
 q92jws6mmvcW+NvrpuIdbthulmS5W7k2f8h/2wAc1uABpjMsUIS59R/2+TfAYfUEF07y
 MURlKziudK8UDWksfFzAiEsD6q671BcAdOPydWcHsqKZsDfD5+9Go7W9XfQncCvoaREM
 6FStKlViXtnMZ5PeHD7XHUIxqypDfHUOuj35c+/A7wg6Wscq1ZL9U1n/HEoEcI/iWCY9
 EjjCQ38EnslF0LWDzInggWJRMe2DnA+VfwYl4oZaNRwVgJCiEtItKAtqM3DRHHqdR+Dz
 cWKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796015638; x=1796620438;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KQ19mVambBzROiXUJx6Z5ZH3QT32G0C+TRas2dUpSoE=;
 b=Q35SvlvennVFdTXtaKNwsXQ3/anQkqLSsNvwRlDbt6kRRzUJc3UJOkSWF2M/7z1780
 EVKTNJmsIX/7ZaQy97jU6rz0C/VRDPvN7aHNGxb6wgoNtBwDFGBUwH7VeK8LLo6Bah6l
 31yEhJLj+QKv7RqDmPSOMFMlI1rCm7uoU6l9FUlyHu6Q/TQhp9a0W2Vs8pLHQRmLwwwG
 jjqxQjRwjsqMRRIuHrDLfprNZXi1mb17JaFGZgcvEUBbpXtIK8IXSe3x1M3CiZHQlBNi
 +6ENoZaBawlmAw5Wdsnwl776cyXaRVZ4LtHxOaR32ZPUEzi+5nqeg0ZwQYUK9ku0fUDJ
 Zd8w==
X-Gm-Message-State: APuU4Z8L0BODRh+/FpvLmykLWdIPqS02xHbzHGUvsOCAxD7P9WG2CsHy
 ziju8lZjNagMXtsLbssyIoW7akmuWwv/ejTv4/Q32mOmkRLaY1dLBwiO
X-Gm-Gg: AZFdTZcx5VllGxUAFHZIkSnr43m80PNnx1N3kbfUAQ2klkd3tfDJn8u698pw/IyhUKZ
 Jjd0oAipTvoIdUckRE+GVN7DSY43kVxK+H61c0FUzXdeoigsi1ijtub2rwR71WAmbc3pYynC5V2
 PEEOTsYOyoH2+/tAxKgPDIzK1oGCFeZH7AxCML9Um7OEdCaMfzCVHbd0Qz7cnKolSsR3fEuY+Xw
 JdRwRF9FN/TeVghoht0vGbPY3VvaNq+Fx7UXyqLSYoLAsEaMHXWixrIS/dnDlpPn6HJzmqpEIyU
 /NYd/8Jq+3xPprcXzDeIUtXE3tG1Y6LBxATnrtn6LA83/1zrUK6IGhRDrNQZPs6v2FxnorAiR4q
 00FVaqi0htLrWSDLXhivyExhgNxVrEHqioCXmPh9XfMyGTToto3KN81QoErKKyKLzvg4qKRsyWp
 m0NyfnWRgzy8s5MPhEom+Mh3RweU9iepKLSGTNUwjfwMuNNR2mb1JxbQyc09K+GVlJjvr8REzQ9
 6FEO5mQ+ua59y1mDBHWwASbVq8ui2jSkwBOywQSgUqhIcEmn43wmY2FKyGGs7dBnpLhjHjAu5AU
 CjrntDMywzaseWMpUcG4slsrZJaJTyl9OmYMzfoqtaPgg95jj7oIGS3xo+5eMzszkAFWt0ldTNG
 rD0c4CJJ2kOmfdOeXDQeTaPeARHDLG4Er5+Yh7jwS1hGsWHixkcCC
X-Received: by 2002:a17:90b:4ec4:b0:3b1:7329:a127 with SMTP id
 98e67ed59e1d1-3b41c8fe148mr27624284a91.20.1796015638527; 
 Sun, 29 Nov 2026 21:13:58 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41adcafe0sm53353774a91.16.2026.11.29.21.13.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 21:13:58 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 05:13:56 +0000
Subject: [PATCH 9/9] hw/scsi/vmw_pvscsi: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-scsi-resettable-v1-9-5ad16e5754e5@gmail.com>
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
as TYPE_PCI_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/scsi/vmw_pvscsi.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/scsi/vmw_pvscsi.c b/hw/scsi/vmw_pvscsi.c
index 77c9b84..5d76bde 100644
--- a/hw/scsi/vmw_pvscsi.c
+++ b/hw/scsi/vmw_pvscsi.c
@@ -34,6 +34,7 @@
 #include "scsi/constants.h"
 #include "hw/pci/msi.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "system/physmem.h"
 #include "vmw_pvscsi.h"
 #include "trace.h"
@@ -1244,10 +1245,9 @@ pvscsi_uninit(PCIDevice *pci_dev)
 }
 
 static void
-pvscsi_reset(DeviceState *dev)
+pvscsi_reset_hold(Object *obj, ResetType type)
 {
-    PCIDevice *d = PCI_DEVICE(dev);
-    PVSCSIState *s = PVSCSI(d);
+    PVSCSIState *s = PVSCSI(obj);
 
     trace_pvscsi_state("reset");
     pvscsi_reset_adapter(s);
@@ -1333,6 +1333,7 @@ static void pvscsi_class_init(ObjectClass *klass, const void *data)
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
     HotplugHandlerClass *hc = HOTPLUG_HANDLER_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize = pvscsi_realizefn;
     k->exit = pvscsi_uninit;
@@ -1340,7 +1341,7 @@ static void pvscsi_class_init(ObjectClass *klass, const void *data)
     k->device_id = PCI_DEVICE_ID_VMWARE_PVSCSI;
     k->class_id = PCI_CLASS_STORAGE_SCSI;
     k->subsystem_id = 0x1000;
-    device_class_set_legacy_reset(dc, pvscsi_reset);
+    rc->phases.hold = pvscsi_reset_hold;
     dc->vmsd = &vmstate_pvscsi;
     device_class_set_props(dc, pvscsi_properties);
     set_bit(DEVICE_CATEGORY_STORAGE, dc->categories);

-- 
2.53.0


