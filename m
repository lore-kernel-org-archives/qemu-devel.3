Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1FA606A33A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hoQ53OsC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXtiH-0006zk-LI; Mon, 30 Nov 2026 00:14:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXti6-0006xV-Ml
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 00:13:54 -0500
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXti4-00020W-Ad
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 00:13:54 -0500
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f0414c1062so59055195ad.2
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 21:13:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796015631; x=1796620431; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=b0cGDNozn+ArXWHbe/n84t7Z9+gNmYlo6qjOPLhT6qw=;
 b=hoQ53OsCYmpLcMkOe/gD2BBuAiboH/pCEzq5WmqT2n7LphWZq7eKxY6K4Zti62RE7V
 o/joNGCZZovb9uDonHhCq+gjYBjP6Kr813CZ22pbhiybS3phW3jJ+7soVduWgN8X5vxS
 ECwSlR54P9U2SHCdAeHPDaTBQ19BqPfYL2x4tT8BcL8UZuGLhWvU7kaDDxS12PvMgjCF
 mIxvgkvMTsTWypKz44rYt9/DpAuMQ3Bb10joyzoaCTjZMIDOuW6We5TkVVKVwol0tP9A
 La77QAcgJjQr45hcDJ0cIz0pP0DKjvvqudtp9pztqcrVbuiDMnIKvNcZ3fkvFJmogbxa
 eq8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796015631; x=1796620431;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=b0cGDNozn+ArXWHbe/n84t7Z9+gNmYlo6qjOPLhT6qw=;
 b=cwU/ONfzgQkyIH1yxPSoFZi0bv1m7MARJi4HN+qNLdNhpEBe2ukJ6aKnGAgE+Ep4xy
 YXc0o/b2WbxKIP10JYiSNthMXsPDcRNsPwKhJDANb/YqjTnZJ/jXICuI2Ncmj8mdjC0B
 KEcM60rCyG4/ZLlWm+2EXcPTHn0PToRajy5NewIbqcNj8prgFFXZDOlJPjKIHthVM6gR
 7ZLb9UrPBhBN2ear0p85gOAmP+JYI9dTh8eijSyikcFd3uo7mEt03tzIp7GCrk07IzXN
 UiG2hi5CwHWL2lY093rGEltAM9qjD9DCGy0TlEJ4Ap4Gn/4KHQIictTsNtmlCXTXYTKx
 HvtA==
X-Gm-Message-State: APuU4Z8w7hWdHw0fJOoCK1YnF01C64baNhcbNBe0H8y4BYiOgYY9HsDY
 8S+7tNF1upw7+7J8bV/Ih3SKeOnrZIbc3vXai2eb2s6k8bH5Y2OMNF/e
X-Gm-Gg: AZFdTZessHxdb7/YVoWo7/lPLE9r1qaql/DugefGxyNaB1rENmAogE5gluL+4HTFPkw
 TO9yzq+zk922OD8hFOYRZLJoMG/GHUuSbOx2ERrn39mjtxOU6aTP/fSWaXKJ/ghBVIQE+4O0RV/
 0AdYptVofTcOQ6Z4dpv8veyiUzkFzlW9Kl5Xa5nieIbUlRoGF1otfKkA3Foy0CnuxZx+BS+Yw5b
 C8caYrlSxNv4Sqt21fOLKZKXid3n+Yt9DFaJmE6sZdqJuHFCkKsL+vnSE1dvqRz1fbddrqLHid8
 3vmgGv7tCam39znrAt+Bfw9JdVKPSyWCxxGGPJtOOpCndRPgpP3o2ANU3B01VGPTQApSCp9BMFY
 QdHWiVhT3dZeJJ3OiI2Raa7BYUf2YGvXzJC2s98A/fseSLCyqiFMEA4otMxgwtkTU9WVbRO3nAT
 pTPSdk3EGVzxGscseoEVdb7vC1Pq3vYsfmJDrkltvjpDGUfZhJoAj9exS+9WwXWlvz2hO4iWydk
 gGI1iOEn5WTfHqOkjN/XsvaBXOV9ABDzTzfOlLDmhAk0E1rdneBUh09kAoYm1Y6fzhXhTzz2I62
 4D/s6bBiL2l1mFxQVZ4aVa1JnYriitktn3H2MBKMvsqlZhiumYiH5VPhY6BAmYPf+KZxyl3nWQQ
 qb4kEtiI0le7Zps8L55bMRoaFS1UM0+w=
X-Received: by 2002:a17:90b:2cce:b0:3ac:a521:953 with SMTP id
 98e67ed59e1d1-3b41c982ee6mr31586917a91.46.1796015630794; 
 Sun, 29 Nov 2026 21:13:50 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41adcafe0sm53353774a91.16.2026.11.29.21.13.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 21:13:50 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 05:13:48 +0000
Subject: [PATCH 1/9] hw/scsi/esp-pci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-scsi-resettable-v1-1-5ad16e5754e5@gmail.com>
References: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
In-Reply-To: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Fam Zheng <fam@euphon.net>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, qemu-block@nongnu.org, 
 Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62a.google.com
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
 hw/scsi/esp-pci.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/scsi/esp-pci.c b/hw/scsi/esp-pci.c
index b31ccdb..dc729b1 100644
--- a/hw/scsi/esp-pci.c
+++ b/hw/scsi/esp-pci.c
@@ -26,6 +26,7 @@
 #include "qemu/osdep.h"
 #include "hw/pci/pci_device.h"
 #include "hw/core/irq.h"
+#include "hw/core/resettable.h"
 #include "hw/nvram/eeprom93xx.h"
 #include "hw/scsi/esp.h"
 #include "migration/vmstate.h"
@@ -343,9 +344,9 @@ static const MemoryRegionOps esp_pci_io_ops = {
     },
 };
 
-static void esp_pci_hard_reset(DeviceState *dev)
+static void esp_pci_hard_reset_hold(Object *obj, ResetType type)
 {
-    PCIESPState *pci = PCI_ESP(dev);
+    PCIESPState *pci = PCI_ESP(obj);
     ESPState *s = &pci->esp;
 
     esp_hard_reset(s);
@@ -431,6 +432,7 @@ static void esp_pci_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize = esp_pci_scsi_realize;
     k->exit = esp_pci_scsi_exit;
@@ -440,7 +442,7 @@ static void esp_pci_class_init(ObjectClass *klass, const void *data)
     k->class_id = PCI_CLASS_STORAGE_SCSI;
     set_bit(DEVICE_CATEGORY_STORAGE, dc->categories);
     dc->desc = "AMD Am53c974 PCscsi-PCI SCSI adapter";
-    device_class_set_legacy_reset(dc, esp_pci_hard_reset);
+    rc->phases.hold = esp_pci_hard_reset_hold;
     dc->vmsd = &vmstate_esp_pci_scsi;
 }
 

-- 
2.53.0


