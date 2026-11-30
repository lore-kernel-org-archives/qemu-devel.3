Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C24606A325
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 04:32:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZqudgLH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXt2q-00025a-WE; Sun, 29 Nov 2026 23:31:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXt2A-0001wa-EM
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 23:30:36 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXt26-0005J9-CS
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 23:30:33 -0500
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b58cdb9088so56705a91.0
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 20:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796013028; x=1796617828; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uyP9PjDIm29mz13l0DNEHWgyad4JM1CLNrM+eGahmeA=;
 b=EZqudgLHn2531YQSB0vFXoC1Xp+4ZUGDajTO4mpcQErx8JXpHTMIoHfqi5v4xq+dZS
 5pf5YZXukbCRhNRjS35Ldi6luBm5GuAy/W/8Kpl1xiYf7Oit5k2UoyaA1cXa0xQqYtv6
 s04jpg7egAalQgprVbnhkDi4JEwUBgOTrrusbMj7wVEas1d/dn2aE8cSu4q6gJmoPM2z
 R6Xpw6k7tYnCMH9n2kW98yh1ooASZAVbfvNdELZxEFjAhtRV0byocMgnygP9nbSAc16y
 IAkDseb+XOfXpeyzRRmQfQo9LB7vAluKmCEnnLIRNac3wnlFiHJrIk9rby/MlU7jqjUi
 uyhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796013028; x=1796617828;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uyP9PjDIm29mz13l0DNEHWgyad4JM1CLNrM+eGahmeA=;
 b=L4zImutGXIlLitcfgMUuJp950NyH2uxSBN3/KfX4P0tPioHrNuWC4xw7pTiQPi1siK
 QfM/ZOBSlZRssTUAW40GhLD+xxhTIme6Lr7vgwIO85HUdi29e3svZWtPsy/yjGGaVQpz
 L8TfYlWUruZxbdhvnkiyrqWqlgNIe2JNVLHiog851Szq7SIQ/TendlNUa965PZRNteNn
 +0+8NbL9UeHSt8Pp9zzvJm7nBxlvVeS0/4imxNaXfh57gRwgHalLBZJVc+Zf7JuJyHz3
 L5f+YM+Z8j4zStH1ZyRkF5KlwyLuQG20fwsvmAvc2NI223z/JgSqLD1Kr3L+943n5HTC
 UHew==
X-Gm-Message-State: APuU4Z9n9mpPzvsfhejv/+VXO4xosGIS445XqhF0JoLzcqaMzo1hP0Ji
 uAvtPmIGLk0vtP9osLOa5qlNbaYhB+GzfegKDJfYCXMqQull/fldwbq24M2rUxBs
X-Gm-Gg: AZFdTZdIwA1ANnHfVCQ18W04KI/VusqSbehi+TERipZ0nl+KIv2zGp65RTAMTZ72IH3
 RmMM159XMI4Od/H83FRb+t5TvzQBpWbAg0dVaoEb+284SFulBu5Ak+hymxEgZ0l2gfyKRQJKRwx
 PG5SErF30QXHKNmdsMZcOGQtAWMlRnOwjRk4fpaGpIj2tF4+2HEkY9BQToOdOHV36SDNTIaWAe1
 XV69lTNUw8G3aUsaFzXj4nGKsRl3vjlISgCHjepwN6WZJiyVHh9lo8Tda4oRDgiccdzyvHXDItg
 faFTxVpe32xPo/hruCadtuq/LGrhxotJIw1OmnTaQxyS5U6c95K/v63RUhun+y9jFUjWC57Ax9B
 iQv1fwKug/5ntnHg8L+iqEX10od8GCV7LtM4m3/dRQVFIeh1O8WkRboB8gQn0k149HAYVDlFKYS
 Lq3X3BZfOkzFKU6NvgYkbknU1iOkoSJEscHtcB2bfkAYCWHe2UqFjgGDFGdGtU75q1UV93UA87k
 f2li38VpOVC+w9DGlFH96yaNOkM0K5wMGqCiMayW+GqSPhLIgwpBqjELqSVIsHlJZHa5cKCwDRB
 /lpq8NqtB953Sm6v9dccXB+PvBcO89xW/MJBkXjU2upV1j+/ythBRg2pXx7BjQuwGnkCmibsIxH
 eRuARfpkEK1QEtmjQNzkOmw7B5T5OnrU=
X-Received: by 2002:a17:90b:2585:b0:3ac:a11a:7c7f with SMTP id
 98e67ed59e1d1-3b41c9cd182mr29241518a91.23.1796013027894; 
 Sun, 29 Nov 2026 20:30:27 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b40f4312dfsm52269511a91.3.2026.11.29.20.30.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 20:30:27 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 04:30:25 +0000
Subject: [PATCH 4/6] hw/block/pflash_cfi01: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-block-resettable-v1-4-4abdcf28df01@gmail.com>
References: <20261130-block-resettable-v1-0-4abdcf28df01@gmail.com>
In-Reply-To: <20261130-block-resettable-v1-0-4abdcf28df01@gmail.com>
To: qemu-devel@nongnu.org
Cc: John Snow <jsnow@redhat.com>, Kevin Wolf <kwolf@redhat.com>, 
 Hanna Reitz <hreitz@redhat.com>, qemu-block@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Laurent Vivier <laurent@vivier.eu>, 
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
as TYPE_SYS_BUS_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/block/pflash_cfi01.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/block/pflash_cfi01.c b/hw/block/pflash_cfi01.c
index 7975d35..e837744 100644
--- a/hw/block/pflash_cfi01.c
+++ b/hw/block/pflash_cfi01.c
@@ -40,6 +40,7 @@
 #include "hw/block/block.h"
 #include "hw/block/flash.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "hw/core/qdev-properties-system.h"
 #include "system/block-backend.h"
 #include "qapi/error.h"
@@ -873,9 +874,9 @@ static void pflash_cfi01_realize(DeviceState *dev, Error **errp)
     pfl->blk_offset = -1;
 }
 
-static void pflash_cfi01_system_reset(DeviceState *dev)
+static void pflash_cfi01_system_reset_hold(Object *obj, ResetType type)
 {
-    PFlashCFI01 *pfl = PFLASH_CFI01(dev);
+    PFlashCFI01 *pfl = PFLASH_CFI01(obj);
 
     trace_pflash_reset(pfl->name);
     pflash_set_to_read_array_mode(pfl);
@@ -928,8 +929,9 @@ static const Property pflash_cfi01_properties[] = {
 static void pflash_cfi01_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, pflash_cfi01_system_reset);
+    rc->phases.hold = pflash_cfi01_system_reset_hold;
     dc->realize = pflash_cfi01_realize;
     device_class_set_props(dc, pflash_cfi01_properties);
     dc->vmsd = &vmstate_pflash;

-- 
2.53.0


