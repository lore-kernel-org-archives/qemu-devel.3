Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C77E4606A334
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 02:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DN2R5mij
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXrJ9-00081a-Pq; Sun, 29 Nov 2026 21:39:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXrIz-00080H-M4
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 21:39:52 -0500
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXrIw-0002qe-FC
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 21:39:48 -0500
Received: by mail-pg1-x52d.google.com with SMTP id
 41be03b00d2f7-cdb9f760337so5240974a12.0
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 18:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796006382; x=1796611182; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=msfqJHDwPp0QatxMDvpoVdpwY0RI2ZygpbU5ZMfXD/c=;
 b=DN2R5mij1Hrx4al4YPO7MZUvpj8f7P5weYWfWMMUB9caai9wXQXrUmAsu7VDo6eRdc
 s3OLM3eYfKmmXtPOJpGh6958dIn6XFInYJeTFNJ9Tg00u4eTceYbvrQvny9w/uZPBqf8
 osZ5sHOqQIqgFETXYdKAIYQ5XPtC+y8m5L7fDuXnwm+lIM7Uf6INtC4aBOa4zRg//1l3
 g6mH4C/bu9HStHQe1G8lZ1lQAfOIRXSYZp6o36L+68aEEO1k9/dLSPCaqRnXgEUFXmKF
 vAzucplQjmXohD4s0tNoZH/bZ2UNikki8i7dV+83IC4XopXoJ7F2nfYaOVqS+Q+AauYN
 apMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796006382; x=1796611182;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=msfqJHDwPp0QatxMDvpoVdpwY0RI2ZygpbU5ZMfXD/c=;
 b=r5Rv1P6yTQKiYXHsev++xUXYR+DdX0/0++rQdxSHCmm3m38GZ9TgMsFqbKnUX+ZNkC
 y67z4wwvErc41tWz9TcskjGtiVI1B/vrlJu7N6OYKQfwnbeNWsSdSMpivLxjiCLPm/j1
 yG9ZBdJng0nAZFv6phbvJZlw83iRQcv5xs70V+gYXKVg8QNvJB4VCA3FXqd1jVE6k5g7
 xfJEipm+lBQmuHmSjMIzsY3Ik/AaslSWfBsrYDlyYA0xv2P5w75kuCqRQKfwBmECloeB
 GtZ54vtfbfwQT9Q4rgOCmHEZUyFICzmVeaLJMWi9SOXTq9JsEW0235e4KhEwWJqF4vNQ
 Ouqg==
X-Gm-Message-State: APuU4Z9KZJyAfFh7H8wqvAuGKhMvLGCRJS3DDQEGNBi3M3CVIKO/f4K7
 MqKjVQUv6y11+dTCzs7cLLcrT5IyCr10DUGsxUdA3ADMcKRpFgMK8YjZ
X-Gm-Gg: AZFdTZfWjNtOTFa9qkkfn8aK7Q+MOB3H21MAKO9za/nZMP46b/sIphcVxnKYF/PpGGl
 5xVlhmpo4E9FXicZyY9H//jCB4WxKc1/j73LoKhFQ1BHNxFEM4QgOxnFTJ/aB3ienfdThcaSxt1
 8+92NImI7yMQbB+QFJF4AeaCow1GthQPU3/SxFHO1motNgt7e3s+nJUUGuI183hq36cFR6Ix0KP
 82paBNdWrZiSFLufTGM9OMwvXyWn7R79XOyvHZUCmk80R+vgfJ910dmkG09HAWOpDrlVlm7TD9W
 ON2HPea97VetDskDdv9z3Jyet2aenkCCeEH6S1PAEer7Bz9ghuWiyFYJSF3IxM+tV3iEUvyC8nN
 m3ZKYrxPI4l1xyye1u0KXIB+QxNcgmKLtFT3wApbWCCCBa4ijuW3UZJwrVTZdspCL3/ba/cUZlb
 rAgQljyVjuv5qzBOGhsIncssfuKr9IH+MHypwZcxYe0M3KNlF6FgD6wCYmbBIzVSkxdGY5uYbfn
 wVfipVjrThu5smONuf43xr0BWiBlv+mhPvrn06W3PoEGIOWNutOlZgcvOxHmbfjiPAxdpo5j3Ms
 SsH4IuQi3gxpm8u1eOhjf7FMpGqB4e978F7ZcmTXlPQiD+5DFKnGyIrYvFwbAVZWgLwrWUcXRS+
 ZRDyGxLDB/F5D1RI+c33BSGvIy7o+W6c=
X-Received: by 2002:a17:90b:248f:b0:3b4:fd89:5f58 with SMTP id
 98e67ed59e1d1-3b4fd896972mr6922117a91.15.1796006382578; 
 Sun, 29 Nov 2026 18:39:42 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm56301786a91.8.2026.11.29.18.39.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 18:39:42 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 02:39:38 +0000
Subject: [PATCH 2/3] hw/vfio/ccw: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-vfio-resettable-v1-2-e98306f1a06a@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::52d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52d.google.com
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
as TYPE_S390_CCW does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/vfio/ccw.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/vfio/ccw.c b/hw/vfio/ccw.c
index 6d71e19..3c44bd4 100644
--- a/hw/vfio/ccw.c
+++ b/hw/vfio/ccw.c
@@ -25,6 +25,7 @@
 #include "hw/s390x/s390-ccw.h"
 #include "hw/s390x/vfio-ccw.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "hw/s390x/ccw-device.h"
 #include "system/address-spaces.h"
 #include "qemu/error-report.h"
@@ -237,9 +238,9 @@ again:
     }
 }
 
-static void vfio_ccw_reset(DeviceState *dev)
+static void vfio_ccw_reset_hold(Object *obj, ResetType type)
 {
-    VFIOCCWDevice *vcdev = VFIO_CCW(dev);
+    VFIOCCWDevice *vcdev = VFIO_CCW(obj);
 
     ioctl(vcdev->vdev.fd, VFIO_DEVICE_RESET);
 }
@@ -688,6 +689,7 @@ static void vfio_ccw_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     S390CCWDeviceClass *cdc = S390_CCW_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, vfio_ccw_properties);
     object_class_property_add_str(klass, "fd", NULL, vfio_ccw_set_fd);
@@ -696,7 +698,7 @@ static void vfio_ccw_class_init(ObjectClass *klass, const void *data)
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);
     dc->realize = vfio_ccw_realize;
     dc->unrealize = vfio_ccw_unrealize;
-    device_class_set_legacy_reset(dc, vfio_ccw_reset);
+    rc->phases.hold = vfio_ccw_reset_hold;
 
     cdc->handle_request = vfio_ccw_handle_request;
     cdc->handle_halt = vfio_ccw_handle_halt;

-- 
2.53.0


