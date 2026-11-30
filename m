Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A927D606A325
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 06:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eSqxQobY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXuZT-0006S2-EC; Mon, 30 Nov 2026 01:09:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXuZ9-0006NK-B9
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 01:08:45 -0500
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXuZ5-0001bq-Hp
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 01:08:42 -0500
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f0464dd6b6so60491005ad.1
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 22:08:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796018918; x=1796623718; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vTB4Fe6kfBXGF4qLuYLDDLog28+mLn0eTxqL/5HWOis=;
 b=eSqxQobYh6BK8WZl8KmqFtBos/lYlQ4E9c0U3pWwn4nIEkP3AgdmZh6Qi0xZ4zjmR2
 iWuCuV5zQyU9SQIdKwNzCRyIDU4PbTg6DIQ8CGLO0jea3pEs0/0MjaVwInuxEAxDF/W9
 zUJIorpXhbWmU/fPKxFlIhOb8HQFkn7cNnsg29/btp7ibEs1A9MY8H/W4LVhRKHctLTs
 rW5WQDPzhNYVjr5yZdcuBWNiBK3LIlB4c7oirbuDVLjUw0tvKf1BSn/RcUi6BnVGhRot
 DOWDhDnh9kANdViW1voYFboANuk54TMmkXWGdP3kahicX5IAsMso9q6xtsbj3wkq6u7m
 PWHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796018918; x=1796623718;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vTB4Fe6kfBXGF4qLuYLDDLog28+mLn0eTxqL/5HWOis=;
 b=RcEJZzjEbFpWe1YwXfzR0jlw8p4+EEfPRKcsWnkbyIx6i0sJox4GC5u0kOiHkV+FVp
 n0tqk1s4SrmH/3HUtgCNqVg8TNPSEP+EkDq/BaFUft+oO2dG5Enxor4ML41Zs+xansOr
 AAdaCycNp+u1wdwUf7HPsKVJKYyodV664khsXhEJc9WGkIiMZCT+ln92UsuQJc3FUILt
 botHgZxR1REojRV8SJcb/gyKz5xejWMIbu34igsm4cQU3FUIqbQtr2HN5XBwOAxj0yZ5
 GeAaJQn2J/LGWpLbhP3Zi83e9jlKPiUefiZHtxwdv2TEd/5qtgEFWgFAwaD+RBafFxux
 nnhA==
X-Gm-Message-State: APuU4Z+TYA4qWCEhY7+57LuSglPNiVG/uy8SQ3/yhfaWaugdwN4ixuvR
 ozpDBWmP9kAOLalbK35VzElCmF4oMwTvwMdRWZYtwRcLJ/djlMuXkOb7
X-Gm-Gg: AZFdTZcgJAJiR39msNoPvPHoL83nc4R4L59+/yBAO7YPHTknNCNYscerb5rl/14WZTK
 XYEV1zuL8aUKTAEZu2ip0ZPEsD8dX8I/qlXRMl35w/mqsoXcdyv3k64tqUhHg/jMMcTAWEph/HQ
 NPoYJOIba2On7VHO5bx4gPEUxzqu+N/BsD5r83+Rb6oULTndyZvnQDDMia2QTT9C4g8NlIH6YX1
 sThx4trbXNSmR076tVWzwHJxYgaDuU+6oXoZjXRvHZhiUvQVVxZSkd+OYq0/gmoQdxVFP2ZQ++b
 DPKSfO37SQSfxRXOB/VKiQfwd6wXHq7p6l3D4qk4X9BOo4mEzlxls72G6TI/LXy2ppkA9NqHcIN
 MY/yqyvYM6uWK8jKLWjf9aWd7XrtXeWK5Xha+D+aR7CinFcACnzxILYyp+u9bm13xwyXkwOBS+x
 iC31Tmybmr5vr1kgqi1bskzR9LWzS3ppof3Gln3cuNG7hdNNxUO2Q/L31XWcR9qo8sNyCbUKHKt
 iZejg+afjlf6TmC+o3dJ5Go9orNG6rTe3Cf1+UU7oLQTeWeoRGDG01elzh1xQy0zs054zyKvi8S
 hId8YR8XsccG6P9Suw8OyEG/Byw3z+6fWFSFx3KEb2AnU0xMxUJARYF3TDvoyMogxZ9H2S042m5
 Q4hWNcFZbLkawBFicyyhHUlneOlix+FA=
X-Received: by 2002:a17:903:b4f:b0:2f0:22fe:65e5 with SMTP id
 d9443c01a7336-2f03f1d0f8amr308325875ad.60.1796018918071; 
 Sun, 29 Nov 2026 22:08:38 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f0c42a6sm160787805ad.23.2026.11.29.22.08.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 22:08:37 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 06:08:23 +0000
Subject: [PATCH 3/8] hw/ppc/ppc4xx_sdram: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-ppc-resettable-v1-3-dc9f7fe881e4@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::631;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x631.google.com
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
three-phase ResettableClass interface by setting phases.hold directly
on the PPC4xx DDR and DDR2 SDRAM controller models.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ppc/ppc4xx_sdram.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/hw/ppc/ppc4xx_sdram.c b/hw/ppc/ppc4xx_sdram.c
index b2c8f96..59015ee 100644
--- a/hw/ppc/ppc4xx_sdram.c
+++ b/hw/ppc/ppc4xx_sdram.c
@@ -37,6 +37,7 @@
 #include "system/address-spaces.h" /* get_system_memory() */
 #include "hw/core/irq.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "hw/ppc/ppc4xx.h"
 #include "trace.h"
 
@@ -364,9 +365,9 @@ static void sdram_ddr_dcr_write(void *opaque, int dcrn, uint32_t val)
     }
 }
 
-static void ppc4xx_sdram_ddr_reset(DeviceState *dev)
+static void ppc4xx_sdram_ddr_reset_hold(Object *obj, ResetType type)
 {
-    Ppc4xxSdramDdrState *s = PPC4xx_SDRAM_DDR(dev);
+    Ppc4xxSdramDdrState *s = PPC4xx_SDRAM_DDR(obj);
 
     s->addr = 0;
     s->bear = 0;
@@ -435,8 +436,10 @@ static void ppc4xx_sdram_ddr_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
 
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
+
     dc->realize = ppc4xx_sdram_ddr_realize;
-    device_class_set_legacy_reset(dc, ppc4xx_sdram_ddr_reset);
+    rc->phases.hold = ppc4xx_sdram_ddr_reset_hold;
     /* Reason: only works as function of a ppc4xx SoC */
     dc->user_creatable = false;
     device_class_set_props(dc, ppc4xx_sdram_ddr_props);
@@ -636,9 +639,9 @@ static void sdram_ddr2_dcr_write(void *opaque, int dcrn, uint32_t val)
     }
 }
 
-static void ppc4xx_sdram_ddr2_reset(DeviceState *dev)
+static void ppc4xx_sdram_ddr2_reset_hold(Object *obj, ResetType type)
 {
-    Ppc4xxSdramDdr2State *s = PPC4xx_SDRAM_DDR2(dev);
+    Ppc4xxSdramDdr2State *s = PPC4xx_SDRAM_DDR2(obj);
 
     s->addr = 0;
     s->mcopt2 = 0;
@@ -719,8 +722,10 @@ static void ppc4xx_sdram_ddr2_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
 
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
+
     dc->realize = ppc4xx_sdram_ddr2_realize;
-    device_class_set_legacy_reset(dc, ppc4xx_sdram_ddr2_reset);
+    rc->phases.hold = ppc4xx_sdram_ddr2_reset_hold;
     /* Reason: only works as function of a ppc4xx SoC */
     dc->user_creatable = false;
     device_class_set_props(dc, ppc4xx_sdram_ddr2_props);

-- 
2.53.0


