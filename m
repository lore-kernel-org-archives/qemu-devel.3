Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0A3606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 04:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Neitlfni
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXt2I-0001yK-B6; Sun, 29 Nov 2026 23:30:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXt28-0001vm-Eh
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 23:30:33 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXt24-0005Il-Gz
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 23:30:31 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b40f4d4b5dso4281686a91.1
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 20:30:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796013026; x=1796617826; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vC4jr6JAXiTl9424qZOsSx4Wfk1f8+eZoMab+o6Wg7Y=;
 b=NeitlfniYI8PCfBkKOcRXXNGykj9esm1+jgPVqyUJKfG63EdYnqXY6jBwKMuNENSph
 khXd7l7Wz1Joke/NHjksBBDur7OG4td2bLYoV0TVPLMQAhViHnSnel1JRXDPz6ew7KoZ
 lgM+FV1VE/b+Nhje3WYRxf8NMzwxqBtRovkL+aX69Fc2E3JJJlkYhRUSGvnudCw0oZaT
 BEOJBLc+b619tEtLLJjrlYCMRuo8rIipIeTUfEUr16EBv2Ib1jAxmuly9KIW92OP2Ywn
 6HaP5fot79AFKWXFOaSXigUMKzGyhr3kuHELkTL13+AbZq8V024BQOZHmDhpd50DDxSc
 wOlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796013026; x=1796617826;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vC4jr6JAXiTl9424qZOsSx4Wfk1f8+eZoMab+o6Wg7Y=;
 b=fHe3y07/9HP14Jy4q9hs8wR03KmfroIqhGxBKRS3lHI/I9DKS3JZ+KDIugyVwmUZO1
 WwJKztC6i2GOjediM+Xf8Mkw/Lq+/ivZzMuDE55efhrPfQyj8gFTxEUw/CUR7jB+7zAQ
 ETogdQ7Nuw7rz7QQaD2KmTcmrbtqPcEk9BHx8ZXnyGy9cBeWitwLe+HLzLvvHtpk6Cmg
 r7gG+itpwHkiXMhQO9tEVOlaQPOUAJREKDE6Oaj/T1UWT3UanrJ6fIIrxZgakH8PFKHH
 2ZA7Ua/m7n191HimdVG19nMHkvg4Ip4sAZQ62etd06LVUtdfX5c8GMC5AMdixS7iJr0i
 Alww==
X-Gm-Message-State: APuU4Z/S1oohPYYr9hCnuBM8Hob1cJCAwtRbsAxszke9ml3MDt7tp6b+
 tJh6xEhdxbHYfcoE051O5Icj9PygSJzo72GUHtMF/NPVVICV7YY7//12c8xi4/Kq
X-Gm-Gg: AZFdTZeXQxQ5FPfUuldUk2Wg8LrntxQswBGFQL5VdP/QE8HGdOgoq43TJpAIAOM/UNa
 rivhwM9FeHdxwaREP6P8K2AkrKCyTOcAceh/IcmK+KSq8dgPQwfxrnMJKhNJq7D7xuq0hWPNU4k
 gi8VoGdZZ/HpqUHTLddPK0p2JgCMNGFEEC6gatI8KGvMRD6l2bznCHat/FQS2bSj+/sHZX6dDOO
 iYNTDi9r14u3jtJ3/tOla5SbmBCNCjZiXpb/z7H7MGdUkkrawXCGnMFUjIV2d1Qo+UyRZz29ZC7
 7UH1thL4GH2VO60cmuIocbZTekx0jtJcqXKzGhQdmI0l6dp9sWEl35QO+r7QQcmmY6+LBJYEVoa
 rws/Jq9Gj+HrtFtIiL0smCtPETW7+ow4ByJJNCRoqQobezprgBoPDMyLZJaaiwjae1xya2UtxlH
 FVY/e2NhwOZ+NQ54UdphoZdCsHlBQsFMoQVXCfHFFDz9WTlXO73hBimx7XKr3JaG0KQ66fwPtM8
 DIU03GqdY9xt0jrYEErg8hDqAgyWGbgunKcTA6qBsQ7rOmyQsyW3AeJJsGCoLhvh5h0dvpkWXL5
 GhOSm98f7zQ2H8LE/81bf8U3aS6/AygC0W9NSt+x0SbPwOiKrx3wYPFE68nxBiqTi83fZBym8GT
 JkoQLbTldAoe3rpArdcmpVytsP3AYpOQ=
X-Received: by 2002:a17:90b:2f8f:b0:3b3:b0f4:1bf7 with SMTP id
 98e67ed59e1d1-3b41c8d460emr32455146a91.23.1796013026204; 
 Sun, 29 Nov 2026 20:30:26 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b40f4312dfsm52269511a91.3.2026.11.29.20.30.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 20:30:25 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 04:30:23 +0000
Subject: [PATCH 2/6] hw/block/fdc-sysbus: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-block-resettable-v1-2-4abdcf28df01@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1034.google.com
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
as TYPE_SYS_BUS_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/block/fdc-sysbus.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/block/fdc-sysbus.c b/hw/block/fdc-sysbus.c
index ab57dfd..a1acaaa 100644
--- a/hw/block/fdc-sysbus.c
+++ b/hw/block/fdc-sysbus.c
@@ -27,6 +27,7 @@
 #include "qapi/error.h"
 #include "qom/object.h"
 #include "system/memory.h"
+#include "hw/core/resettable.h"
 #include "hw/core/sysbus.h"
 #include "hw/block/fdc.h"
 #include "migration/vmstate.h"
@@ -83,9 +84,9 @@ static const MemoryRegionOps fdctrl_mem_strict_ops = {
     },
 };
 
-static void fdctrl_external_reset_sysbus(DeviceState *d)
+static void fdctrl_external_reset_sysbus_hold(Object *obj, ResetType type)
 {
-    FDCtrlSysBus *sys = SYSBUS_FDC(d);
+    FDCtrlSysBus *sys = SYSBUS_FDC(obj);
     FDCtrl *s = &sys->state;
 
     fdctrl_reset(s, 0);
@@ -179,9 +180,10 @@ static const VMStateDescription vmstate_sysbus_fdc = {
 static void sysbus_fdc_common_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = sysbus_fdc_realize;
-    device_class_set_legacy_reset(dc, fdctrl_external_reset_sysbus);
+    rc->phases.hold = fdctrl_external_reset_sysbus_hold;
     dc->vmsd = &vmstate_sysbus_fdc;
     set_bit(DEVICE_CATEGORY_STORAGE, dc->categories);
 }

-- 
2.53.0


