Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DBEB606A683
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BnR8LCqC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaVt-0002Bv-Q4; Fri, 18 Dec 2026 11:08:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaVK-00012u-Sc
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:24 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaVG-0002MR-Ot
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:22 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so15637885e9.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:08:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610094; x=1798214894; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=dgSk825P7nRwQslrwsEZ1UatBlBoDZM1LMedkd+QtBc=;
 b=BnR8LCqCLDknNc7UfKBCFaTM8t+a1bW1Vs//sn6DUb4HLaxxfFCH/XoaFMK5IcJgmL
 /kq779BTL6Fi8w+qJ12sscLH+ok461V1XcjkS36isU/n571qp6ui36SLlEgudhcjIH+w
 Y8otFul1LSlRC2UN8h1HSmSgY5gypP2E4spFcmhh5/7VyWjB40qQEufIPY3Bz6/pQ79y
 AkO5QpaBQ4Y6CgNgtI3cMl4RuBm1OqJz+SnXK+qXyEjfz4Wf+fZkrD1YN/TjPPxzCzHi
 eKgApWdZ6D1X5RTSqFd7ER+cx3mMN6ybU1l7pfEaY2Ft2D2VkuoBMQtXK/fhCu5fS6EV
 LEgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610094; x=1798214894;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=dgSk825P7nRwQslrwsEZ1UatBlBoDZM1LMedkd+QtBc=;
 b=ZO5Bgfj/wRMVwmeAxqBVhDeFLB3/oWyQD7F8EwqRE+aLGingC1q0oYCW6U0xJjd8i2
 5v/TrdNR0hdBB/2jERT4NVI3rSvPhuGGyup4Si+18pc2TYGGiMoL5LDSIvIF8pARoOfn
 PUsZdzag35QfGZcpXoYPxAREAGN167ouU3OjqmVe156AVidy6Eh8lvAazvtkaqi/R4x2
 NQsWtVQ9lORUvROj6NusgBV1lIV8dTKnvX+yoasB2j2TQiHiFPhrnf3FFO9wLL21oAfS
 /784k7pX6e9CFPfLedkeDCsQbyrZCr5IW3gh028zQePt3Fv/hLH6YYhYdrd06njuJx5m
 okng==
X-Gm-Message-State: AB4q+uEwHRHvabazF7X2FMnFTaqRJFc0asFTD4vizMvQHqLQELh3/AlU
 N32opZl+EdBO7J6EQBfPHVwrqbiiMzEukefn33Z04knnFFFhD2VfU4NeN8t23+KsNEefd665ofm
 LV4Qk8ew=
X-Gm-Gg: AZFdTZc/gYPGkp4i4fapn5UicRnZVE3WsgUQiJM9sb+2Go36Nz0Pk8X1nKYZiXzydkx
 DbrG/re8DiQbSE0zTzjh5uDiiCbLmdhbJZyOr7I8K90ae7L+fkbcyjVYbnFJuKt0LYfyir7e9sh
 kAZMHE/35qk0ske0fZXGuGMsKTBZpkkVhaSZi0vSm4oFVnLctnLshOwJ7bXXGgxEOvefuz/R78u
 criH6TS5KiPkGSOdze5bs/04iSxVXknW3S/5Fon33w6sWjlMdG1hruREHWSE9NGsabSUhN3NgWt
 i4oO1UEJDG1Zqls0b6ofitIo9sL19In1S2HSRMp86pUL8XT3qNqf/DWtOCyU3D8m5w3LwYnTAVP
 63llrHf1mRmroiPwXXQc0RCFSMGMy0i3Roc+ImnCHrXILvREXHK+1Gbp9ZO5AsFTGUYxr4Rzfpy
 HEskWKLOQ8fpcYWcP8NW2dkAFy+78f85/1AJpOh5oChchLkU/PGFI7Ra8eU2ImAarStAUnCRfux
 vkeB01R9xUlQUMcN2G5zlLuyvtnyK/UqrldwzIs+5f6t2PoAtQNCl3/mUSQpNfmg8Pom73E/SHs
 y07xD1q641NESMYGSOsXLeUIRFP8f2WWz4soqFBwjSvEg2x8Qbd5M5qS1QremDCBHwPcj4RlJUl
 ZDAZ4cRZS+0R7t3693M+KpIlVWgGmNa9x7/WSKqXNAqYclVPbVYI3Mbo=
X-Received: by 2002:a05:600c:840c:b0:4bc:2434:ccba with SMTP id
 5b1f17b1804b1-4bd9e0b3f6dmr109745915e9.5.1797610094359; 
 Fri, 18 Dec 2026 08:08:14 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.08.13
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:08:13 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 38/42] hw/intc/arm_gic: Only clear current CPU's PPI pending
 bit in GICD_ICPENDR
Date: Fri, 18 Dec 2026 16:07:32 +0000
Message-ID: <20261218160736.656188-39-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x332.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xudong Zhang <boxzxd@gmail.com>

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
Message-id: 20261217163233.393438-1-boxzxd@gmail.com
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gic.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/hw/intc/arm_gic.c b/hw/intc/arm_gic.c
index e15a48c2787..ae388fecb12 100644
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


