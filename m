Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED576606A334
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zhRCjYIh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeJiI-0001Wd-9i; Thu, 17 Dec 2026 17:12:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xeEPY-0007ye-SM
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:33:21 -0500
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xeEPL-0004U7-Ud
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:32:49 -0500
Received: by mail-dl1-x122a.google.com with SMTP id
 a92af1059eb24-1b6202bd026so544974c88.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 08:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797525158; x=1798129958; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=SH5Qv9amWKhk1lfw5CNar6Kd4bfmzR6u41/MOObpRCQ=;
 b=zhRCjYIh7JpbwdPwEtfoqUPCjgHYqyHq1uBwBQFjHC3Rx2gzF3uII2mdeRHfdsx3X8
 /soYrz0nQy8tccWYbUmi0bNyzLis3qMdZLX4xu6NNZUvHTVQsJwMdaW+6x1bbDjErvd+
 SNLePMJ4e+6g+2RbVdprN67jC7QhXQjXjRl4zKIppvkHa2hKk7dz0QBVarpGSWTvO/il
 7Tx+GqeJmFKaVzqJZL7nGyueCDBLWc+4PvTzcYrrOfuZ00GYvNq/scxRn36gbFCZbKsu
 4uF/LYiXFH32qT9jzg1gZyf/FFLXypbAwOBVu7Z07WUsU4iRfB0FoLOcsSNUH0e54PuV
 7KEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797525158; x=1798129958;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SH5Qv9amWKhk1lfw5CNar6Kd4bfmzR6u41/MOObpRCQ=;
 b=L6npMkJUJH0/QjSZeo6xFu0FXt81TsHGCgcYdod2fhCxLtvIQ7f/fWeYbpypfuevku
 ZGRQarQJMVqc3E8EGoalofyG2bpVgirmpkE/vbL+YsYDY7veVaojDxroun9/skriHbkC
 7dz+GN78q3jHnqWNnCxRHfcnfjgiv/dXEFasUw0XkcocYzM1KG+Is7alu074GUHob/9W
 ANGvus8fexhiMalecLtDFMQZE43rFpSgphBtWvSfIGmXnoDhc0wabB/X9bcu9j8Db/KZ
 AEyi+leQW6x2r7c/OonzTLcqxNbLVN0JtKiU5S6ejiVZgfw/iDbhqZuKRnCyVrnA5OBJ
 NAKA==
X-Gm-Message-State: AB4q+uEFXvZP4UKrq/tZi3n/lnyei8yEISIEO44lFZgnujMWAdpxV8IP
 duchc0zVGBgX2qjBUGliBJyV0H7sxKKm1DKbPQuSi9+9LRiKiXhqaqFI6weGaQCL
X-Gm-Gg: AZFdTZe/gb92Q5OfgyUHWShzTLS/oTKqQ2moQNY8ad1dhrWJpaD0Cpk4tk4I9KlpBZN
 bqUIRK8RMg2SM8L05TdIXep9mY4Fm0El4cfOz3mk7ZXAaI6xYzrVNj0wKKmptRa6MWxC5FXAKDU
 UKBnsOUv7qWraw9xGz4JrywvFjNM4VPLn1NAQevtg6qesQWeg8E7uGdgANApnldP1e9OAKalvYN
 stqkj1lu7WfCcWx1Hr9hQvxS1bQh6d5BmnRRfpIbsSgL1Cvo/v5+a9ede7viUCMElPsD++j9yTJ
 8eI+u/Ky8EQmdj2a3frqrjEElVfIAgXPQ5yrdu1kEqBkzf8yOKZFKfK2w2Gjz3LCYcKIIY4bPXW
 fugr/m+WMlVBXj/xSgyZ8EHx7xGZEJEulPDDh1IiqAvkuvFOsIdMQoibi/t9con6FBMOOSDHqxq
 1/QQffKfsK+YTkGxwPzxoy8YtG4/sgN3yUoTB0JlnWzC67FxRBYoy+AYuElU63Y0z8e7WaEGJuG
 RobNgEsEoGme/C6FzTajW9OsbNdA+pMa835aG667kYcHACb+A/Hjg//Pgc34vf6GTajsQQFHhVL
 3kX2QYuScNYthqK/FpzQw6X6QBTHm/fxUFLgdaXGZ4/AmjGxyWocVI6K3oY3T2dHN3Vmwx3IW0o
 1/6AAHDU=
X-Received: by 2002:a05:701a:ccde:20b0:13c:f65c:d5b5 with SMTP id
 a92af1059eb24-1bacf5d8cfdmr3595387c88.3.1797525157522; 
 Thu, 17 Dec 2026 08:32:37 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841c23f6sm19135586c88.11.2026.12.17.08.32.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 08:32:37 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org,
	Peter Maydell <peter.maydell@linaro.org>
Subject: [PATCH v2] hw/intc/arm_gic: Only clear current CPU's PPI pending bit
 in GICD_ICPENDR
Date: Fri, 18 Dec 2026 00:32:33 +0800
Message-ID: <20261217163233.393438-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122a;
 envelope-from=boxzxd@gmail.com; helo=mail-dl1-x122a.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In GICv1/GICv2, GICD_ICPENDR0 is banked per CPU for Private Peripheral
Interrupts (PPIs, INTIDs 16..31), while writes to SGI bits (INTIDs 0..15)
are ignored and Shared Peripheral Interrupts (SPIs, INTIDs 32+) are shared
across all CPUs.

Previously, gic_dist_writeb() passed ALL_CPU_MASK to GIC_DIST_CLEAR_PENDING()
for all interrupts, so clearing a pending PPI on one CPU cleared it for
every CPU. Use (1 << cpu) for internal interrupts and ALL_CPU_MASK for SPIs,
matching the structure of the GICD_ISPENDR handling directly above it, and
remove the now-obsolete comment.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5089
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
Changes in v2:
- Move the 'mask' variable declaration to the top of the 'if (value & (1 << i))'
  block to comply with QEMU coding style (no mid-block declarations).
- Restructure the loop to match GICD_ISPENDR (set-pending) directly above it
  so the parallelism is obvious, and drop the obsolete '???' comment.

 hw/intc/arm_gic.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/hw/intc/arm_gic.c b/hw/intc/arm_gic.c
index 0236f45c3d..be87b4b84a 100644
--- a/hw/intc/arm_gic.c
+++ b/hw/intc/arm_gic.c
@@ -1334,16 +1334,15 @@ static void gic_dist_writeb(void *opaque, hwaddr offset,
         }
 
         for (i = 0; i < 8; i++) {
-            if (s->security_extn && !attrs.secure &&
-                !GIC_DIST_TEST_GROUP(irq + i, 1 << cpu)) {
-                continue; /* Ignore Non-secure access of Group0 IRQ */
-            }
-
-            /* ??? This currently clears the pending bit for all CPUs, even
-               for per-CPU interrupts.  It's unclear whether this is the
-               correct behavior.  */
             if (value & (1 << i)) {
-                GIC_DIST_CLEAR_PENDING(irq + i, ALL_CPU_MASK);
+                int mask = (irq < GIC_INTERNAL) ? (1 << cpu) : ALL_CPU_MASK;
+
+                if (s->security_extn && !attrs.secure &&
+                    !GIC_DIST_TEST_GROUP(irq + i, 1 << cpu)) {
+                    continue; /* Ignore Non-secure access of Group0 IRQ */
+                }
+
+                GIC_DIST_CLEAR_PENDING(irq + i, mask);
             }
         }
     } else if (offset < 0x380) {
-- 
2.43.0


