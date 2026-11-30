Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55465606A32D
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HUREbPwt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXtic-00073D-5z; Mon, 30 Nov 2026 00:14:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXtiB-0006yq-3F
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 00:13:59 -0500
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXti7-00021E-9f
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 00:13:57 -0500
Received: by mail-pg1-x536.google.com with SMTP id
 41be03b00d2f7-cdb2893531bso5284629a12.1
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 21:13:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796015634; x=1796620434; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PI8GcnaXknzHzhLZyQbCMdVryaw+CnZkb2OVhVcQjEc=;
 b=HUREbPwtWIJ6O/7cqeoZBwDYGBE4AauLjx4uIHx0a7hyIBOyxL2cucOgZu93IxB2cG
 tNfewCq9NUT3CHOqKkPRMXMam5h61776IgEnTjCp160PuKXNV2t4HNmvHW6GSWfQ7prN
 cayKEemLiSGIgOF/QAF2pO7JeBXbG+aiOSy5NrryrhdUNgNkWggk4AFHxtcwaMqtT+wX
 dyvt6eKUrm5zhea0froyAOhlcJOYmqg/F/lEsQ89bB4rmeQCgI635WwTERPpnd+uop2R
 /YRXuJ6I/SZEpF3vxxm+/6JcNibkKuYhX6xRF+niUhR/phpcpkxByyz9B2vPm04RLD7K
 fz2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796015634; x=1796620434;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PI8GcnaXknzHzhLZyQbCMdVryaw+CnZkb2OVhVcQjEc=;
 b=SWVb+tFwr1IEjUBIObZT21iLZ77CmRTxLFNfPTE4RywUtPHwNfb1EiS7GJN5hOlWmZ
 shrMr1DqasCuyLML5o823IpSkPwzEAI2HmQpIQ2mBVuKVDOO6Mp1AyEBpAxn5CHQxLRL
 5HzpZloFFVeg0haPN0Q+gzCzHsudYCtMxm5L+sQPKfGwjVHzJr3ma3il4/RtQU4OKCMh
 MMDENB7o8zf77lwtCTAPlsOOPCWwHGMchgenjfFB9kggYtttGG49/Qm+/RecgxGdLRDC
 DwEPTVlgfGT+rmu2Lq8oFeUc8yjpJXVg86e1dDguopE/1EGe44GomxNEpNpuZbAkEO1s
 WLeg==
X-Gm-Message-State: APuU4Z9dk6UVsmrUCNInSMq+UYRCqT89Iwb6RXame/Zs4ZyN3+qMoIxt
 hKynNZDPMxeEAfpG+0B1twjipGbUWZfr4S5M3yruij6o1sH6PuJMoakA
X-Gm-Gg: AZFdTZe0qt2b0FaQuRcRqKcbOuc4jMNlHIti3J4D4sWa29HAts/sTuDiaICqtf8tHTN
 TdTEUkGtS5SQBrNtvpMjOyXhqbOVhozoOdevaNcMvgvqR+KzUNToHS6yXNU9MF/YLAD31n1mAGr
 4qNNXC5EMc1llfE5nv5vSPunr/aQ334+VAzuUAlESD89+9F5WsRBZibNISTDiUxEYTv4kcBdz1X
 40Htxg/VHslXDUazjyEo9D1AqyRqrMCjbmYYh4QNbRf8p3jRioEze3S4PswAGeO2WUsMil1IOFG
 5f2h3l/ujbZ8xspkFTUUjmKFtQZqjvG9ImUEY9UyL4W/+fZ0L+3jfeTWfSzp2nVspm/HAEtlsAi
 6rCM8f/dyY9h7rwsCLs2Sr9a34vnsfZsagNvuBG8z3Ql6ma07osJz0SAwwdLco7xWofohkhs3S/
 WCUZmg0eKKonNjAWLLCWH90hy6Xh/vjsiIDRmhA/ATZ4FJ4HrwN4Ybxtq5qwh/LIqsgcyGmzZai
 0OjE7Xlafp64p83uLrum2V307PECSwd+tHbG3rLR+qZTG0F2j4Db0//F9spYXe55f6OqO5agmKP
 YjGE/yVmeLinjbhscLTYQ4xm5o9ziO17QgvY3bhl2+tGFfXb5E23c2uRFA9YwcSLGdcXcLi+WWL
 vqnG1W5BiDIqtPm7Aipm5O9lSCoHapkA=
X-Received: by 2002:a17:90b:2701:b0:3aa:fdad:7d6e with SMTP id
 98e67ed59e1d1-3b41c8d9224mr31185181a91.10.1796015633639; 
 Sun, 29 Nov 2026 21:13:53 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41adcafe0sm53353774a91.16.2026.11.29.21.13.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 21:13:53 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 05:13:51 +0000
Subject: [PATCH 4/9] hw/scsi/lsi53c895a: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-scsi-resettable-v1-4-5ad16e5754e5@gmail.com>
References: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
In-Reply-To: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Fam Zheng <fam@euphon.net>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, qemu-block@nongnu.org, 
 Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::536;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x536.google.com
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
 hw/scsi/lsi53c895a.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/scsi/lsi53c895a.c b/hw/scsi/lsi53c895a.c
index 2a7c6e9..c0b4fe1 100644
--- a/hw/scsi/lsi53c895a.c
+++ b/hw/scsi/lsi53c895a.c
@@ -16,6 +16,7 @@
 #include "qemu/osdep.h"
 
 #include "hw/core/irq.h"
+#include "hw/core/resettable.h"
 #include "hw/pci/pci_device.h"
 #include "hw/scsi/scsi.h"
 #include "lsi_scsi.h"
@@ -2136,9 +2137,9 @@ static const MemoryRegionOps lsi_io_ops = {
     },
 };
 
-static void lsi_scsi_reset(DeviceState *dev)
+static void lsi_scsi_reset_hold(Object *obj, ResetType type)
 {
-    LSIState *s = LSI53C895A(dev);
+    LSIState *s = LSI53C895A(obj);
 
     lsi_soft_reset(s);
 }
@@ -2325,6 +2326,7 @@ static void lsi_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize = lsi_scsi_realize;
     k->exit = lsi_scsi_exit;
@@ -2332,7 +2334,7 @@ static void lsi_class_init(ObjectClass *klass, const void *data)
     k->device_id = PCI_DEVICE_ID_LSI_53C895A;
     k->class_id = PCI_CLASS_STORAGE_SCSI;
     k->subsystem_id = 0x1000;
-    device_class_set_legacy_reset(dc, lsi_scsi_reset);
+    rc->phases.hold = lsi_scsi_reset_hold;
     dc->vmsd = &vmstate_lsi_scsi;
     set_bit(DEVICE_CATEGORY_STORAGE, dc->categories);
 }

-- 
2.53.0


