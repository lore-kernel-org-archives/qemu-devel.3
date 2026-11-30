Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D59606A325
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 04:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0QNTMwMP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXt2i-00022W-Pn; Sun, 29 Nov 2026 23:31:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXt2A-0001wV-DD
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 23:30:34 -0500
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXt26-0005JK-Cd
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 23:30:33 -0500
Received: by mail-pj1-x102a.google.com with SMTP id
 98e67ed59e1d1-3b51a9606e8so2343508a91.3
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 20:30:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796013029; x=1796617829; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Mzd6OhtP5a8+ZwGNgaXu+og9n1WYPIfjvfgI9xYqsM4=;
 b=0QNTMwMPm+U9zoMWv3aI8WjzFCqD4wD+vUMUd+6Fq3AfCb1LwoivLelzWUvCDKpgFq
 W/wrk3M0p7DPJDmpvVH6CYd22gFl7SAzJl5nvwV2vLVZjQ0iVFLYvy6WxiuVX/RCRZfH
 JBnBF3FVzLqtrzZUg+66eWp2Fj4lxOju4ZzR9sRUVnT+3DEj/8BpWe/wfpZ+OKstsinu
 KgA7zi0GzFzOFvcbbBaa3vMFT9wj0yzO7AA2prfQPWzPjKxpAzgT5dEEe5xm2gtEigsj
 p5XLYZsE//ZJ07uSNn28Evq5zvBjsmZfms06Q6k5MHXCdeiJgixAm/eyG84eFGc4czAh
 PGSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796013029; x=1796617829;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Mzd6OhtP5a8+ZwGNgaXu+og9n1WYPIfjvfgI9xYqsM4=;
 b=gNuYALKrfwzcLK4gy+shaZEZRUBCxGwjW7Y0SwhATfJU3tIXSXz3bexYMr9x9NCE1N
 SOGDOnvdNexXLlhhHo7ON/9eBOITPc8DcTbEQfyKHznYXC4hLQGzoN3XkQglTWprsJtt
 GNjIx1nBkRUNfhY3x2YnjPuZvm6MiBsGrK6gIFv0dCUb5zKCpo+YPtuFDWBan3vFOHbM
 yAzJylpwf62mlhSUXDQZMWI7rsj+qHehE/7YIAAjfe7qRla5B24zDGM40gaGCP6OZEr0
 DNiTx1ZHssVU48pMeu3ceGKtdOuARe7JnWOxvVUO+U8q3L+tqb8xQbRmvf68/eVkf6Yv
 X7uw==
X-Gm-Message-State: APuU4Z899zN17MPfviunjnLPoH1PwvGypm1RAbxK0x6iBCxlvDO1j0Fa
 Zov6SssmOwJX/ibjbkfTZ4buox+hVVVUFU8gXHX/j5NReF2z7vlgVEzRfw7iGQ==
X-Gm-Gg: AZFdTZcV0ZNO1+CzuOaJDwINKC3n1q6c2FbASrAMhPxOlY4pWopSQD9GJYeVQB0x/X4
 oE7/xD8zPOP+zmIaMdEhk/UnMY/nU3s8Fh3Ukij7bLdp8qlTQygwGK5jOnqb0w4EaB34QJM0BVZ
 z4EzlyV+aWeHoEm4fz7blH6hwLjtDGSjc/Wo4A8g1bih1SvnTNKlC/5a+AVqJKp6B1FztvYrMd+
 UjsgM1Ga4gWjY2jgUDZ0H/8IUkfZb2gkgwSFeP4k0oNWc87PsET7DJBp3jTD8qooyQHapXD6eI+
 52NKf3p3tuss5P2nuCZSyXVRnxQc6M+1bQb2/WXcP7pMlebFiS0uQLDRUcnDFfxmJ9xrrb+VoOK
 apr8bM0SJhAOjfAl8CtCqcRJ43LaEsSQ/ylwJxGPmRRhL3P9N+AYWMLBxRbfKoAvCG++vP4JarB
 v1r9+bgrDUJZY/+OQnKnClUNtD24/IS78HIkOZRknrmxJ+AO1rlwYUQJ9XcAumLLew1S2cpP3+U
 /+wLfqCplqRDxg7IAq0TaLIGVZy3fuEdoJ+1TgfD0tKNy1xcHbiPKWDOT964Y1ce0D9236AnZ5K
 1aeAZJtY4daE5Ytm3Nbmr/V4SuRausT52aNSDYTKAmt4LMgHUOgpEQzRgOJL1tGTJRkBK7Ngr2i
 TXe5eGOae/G6+74RXL0qMRnRoe7SRpxE=
X-Received: by 2002:a17:90a:d2c7:b0:3b4:a90:7f3a with SMTP id
 98e67ed59e1d1-3b41c95da5bmr30456840a91.55.1796013028716; 
 Sun, 29 Nov 2026 20:30:28 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b40f4312dfsm52269511a91.3.2026.11.29.20.30.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 20:30:28 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 04:30:26 +0000
Subject: [PATCH 5/6] hw/block/pflash_cfi02: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-block-resettable-v1-5-4abdcf28df01@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::102a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102a.google.com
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
 hw/block/pflash_cfi02.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/block/pflash_cfi02.c b/hw/block/pflash_cfi02.c
index 8d130e1..5be378a 100644
--- a/hw/block/pflash_cfi02.c
+++ b/hw/block/pflash_cfi02.c
@@ -36,6 +36,7 @@
 #include "hw/block/block.h"
 #include "hw/block/flash.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "hw/core/qdev-properties-system.h"
 #include "qapi/error.h"
 #include "qemu/error-report.h"
@@ -954,9 +955,9 @@ static void pflash_cfi02_realize(DeviceState *dev, Error **errp)
     pflash_cfi02_fill_cfi_table(pfl, nb_regions);
 }
 
-static void pflash_cfi02_reset(DeviceState *dev)
+static void pflash_cfi02_reset_hold(Object *obj, ResetType type)
 {
-    PFlashCFI02 *pfl = PFLASH_CFI02(dev);
+    PFlashCFI02 *pfl = PFLASH_CFI02(obj);
 
     pflash_mode_read_array(pfl);
 }
@@ -995,9 +996,10 @@ static void pflash_cfi02_unrealize(DeviceState *dev)
 static void pflash_cfi02_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = pflash_cfi02_realize;
-    device_class_set_legacy_reset(dc, pflash_cfi02_reset);
+    rc->phases.hold = pflash_cfi02_reset_hold;
     dc->unrealize = pflash_cfi02_unrealize;
     device_class_set_props(dc, pflash_cfi02_properties);
     dc->vmsd = &vmstate_pflash;

-- 
2.53.0


