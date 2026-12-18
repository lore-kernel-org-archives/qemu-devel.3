Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C60606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IMfuzJ43
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaVh-0001qP-Gy; Fri, 18 Dec 2026 11:08:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaVO-00014x-Af
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:26 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaVH-0002b0-7C
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:23 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so15204605e9.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610097; x=1798214897; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=M5H1keZeFq0rPZR38LCFsrasKIHxN7FOYpa4GFNilqg=;
 b=IMfuzJ43QcWxlwHvpbHW9Mt9MilvzdcUQDi2cWBlg6r669K5E+/2FnZoBCB/TZ4iFr
 0we4n9zZUjtBVO1Mt3SrFKjNPknGxyeCioCuEsRrJW1MRGKZWxS5+TxTl9Wqgsm8llXn
 OGgPjsX0FwjX7vdYgxrSyOrH65WobDlib0PaMpUC9MN22GLkg0VaA/6COG6oIysOhSdh
 v0hqzFfZx0nICR7rni8RUTVutUUpjfz0qqgpynTaaXgirMo3YL2niJIX19e/rRGtbQoB
 NxHTqW7q0eCy0CVOePxlpNhVjIUdiTyDgiemckgzD228dI9nSpl3hbbzy+jDdicam/gM
 IsfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610097; x=1798214897;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=M5H1keZeFq0rPZR38LCFsrasKIHxN7FOYpa4GFNilqg=;
 b=PbuV9MpHr67eon2BF0chmbG0I89Z6ZFf1FVhWsrsC8jzAni1gsBS1GmOT6mwxcv3D3
 X1NhMHG9lI5lfcywICawQy7N4oqPDeCruWVbJXDQOrynFUD2E5/4861V1TNmY+/9bYoR
 uqnubDTxxzsukyJ3R74s0Ykd4mGeW5D8mWC3pIUmlQBtMC8goJeNXF/ZBoc2OEYAIq8V
 M3zAHNp/xfui+5ztFT+0oIAGewMiRvOs8XeGH9lFztpT8UjpLydCqrquWio5Q9DvYqHn
 TSBaW2mxAq8G7+N3jvhfCPUU6EsqzQDRwzs8fpzuwIlfvswDZRnyQGnEZayaX9ZZDWtT
 H2wg==
X-Gm-Message-State: AB4q+uHUXcYb/rPlJxMNNm1kV80rLgz8rhWJ5fYRsYVNjGutU9RpxOEZ
 H7O7vbGz6SBrqXJcCoEq64e0XtZus5wb6Oh9p35pM2wWmAOZthDvh5q62LuBCK82mi4l7FcmpH/
 GFmyPPis=
X-Gm-Gg: AZFdTZc1lO5PvRFa2FMWebgtEQ98f9uV4gtQIMk7KpuXcY0xhOv5V7wnYtiDkvXMkUU
 ZTBUTJyqGm0WGoJf/M36gZkJqA9/M29yo0PZAX16msYzSuvdX0oIvnW/xJTQijvUqTQ+w3qLNLI
 JCMSZWLMIU8Fmvw8P7suM5WcF7Y8xDpNKf4JEVRGqe7QP1Ob6Wu8drwxuVFf+hYh8u1Z4XvoXqM
 YPDeMcCS53Fr9UNAOCwxgD/h/2Qopbb49QS/jeqqTYjYYEukHRE6+Saq4Q1bnwG0im8Q8c3h7g4
 skWCu0FRJ9s1cPHbgtTxyKLyUIJ027i3kvhyIPU0kOghJrQcWYqb2kMr71wzFWlqaaMsWEPtTZq
 +ZcSPDjXRqB4/mK9DH25GENvBfe/Tt3AcHq4GVPELIMeBv+lN0Y4VBPj61FYrlb7plw/Ld3bDPz
 NLKgCFN4Xq4VEO3jqpu3tec1hMcfWBHJjHNvk3svdJwUwrMrrZ4CzMkJAKi26ReC6raUbypK84o
 eHQFUhoJlCIWemp/bvfhPtK5eh4Ic46vqYqpk0WsisOm6HdfILYv3MysFKuJb+jIgDz0B0MIc+D
 dG1MZrVW9AfoY8MlhkOWko8trt8IkWA8FbIfyMbQb6SbAErITJEo0rbI+T5V5ZMvur7N3nTlt2g
 aQsy4tMjUsM4XTYtBlnOxHhl5fZTMh9lcyzP0YEQK6L6fHqoyiNUj5GE=
X-Received: by 2002:a05:600c:4ece:b0:4bd:9b82:b9d4 with SMTP id
 5b1f17b1804b1-4bd9e0b0349mr112571585e9.8.1797610096768; 
 Fri, 18 Dec 2026 08:08:16 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.08.15
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:08:16 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 41/42] hw/intc/arm_gicv3: Don't let NS Group 1 NMI override
 higher-priority Secure interrupts
Date: Fri, 18 Dec 2026 16:07:35 +0000
Message-ID: <20261218160736.656188-42-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x32f.google.com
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

When Two Security States are enabled (GICD_CTLR.DS == 0), a Non-secure
Group 1 NMI has an effective priority of 0x80, which is lower priority
than Secure Group 0 and Secure Group 1 interrupts with priority in
0x00..0x7f.

Previously, icc_highest_active_prio() and icc_highest_active_group()
returned early as soon as ICC_AP1R_EL1_NMI was set in GICV3_G1NS. If a
Secure interrupt in 0x00..0x7f preempted an active Non-secure Group 1
NMI, icc_highest_active_prio() wrongly reported 0x80 (breaking
ICC_RPR_EL1 and preemption checks) and icc_highest_active_group()
wrongly returned GICV3_G1NS (causing Secure EOI writes to be ignored
or to drop the wrong active interrupt).

In both functions, when GICD_CTLR.DS == 0 and a Non-secure Group 1 NMI
is active, continue scanning the APR registers so any active Secure
interrupt with priority < 0x80 takes precedence over the 0x80 NMI,
while keeping the NMI higher priority than non-NMI interrupts at
priority >= 0x80 (including ties at 0x80).

Cc: qemu-stable@nongnu.org
Fixes: 28cca59c469b ("hw/intc/arm_gicv3: Add NMI handling CPU interface registers")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5102
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
Message-id: 20261217163247.393488-1-boxzxd@gmail.com
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv3_cpuif.c | 52 ++++++++++++++++++++++++++++-----------
 1 file changed, 38 insertions(+), 14 deletions(-)

diff --git a/hw/intc/arm_gicv3_cpuif.c b/hw/intc/arm_gicv3_cpuif.c
index 02e1e7c254e..51453866208 100644
--- a/hw/intc/arm_gicv3_cpuif.c
+++ b/hw/intc/arm_gicv3_cpuif.c
@@ -914,21 +914,28 @@ static int icc_highest_active_prio(GICv3CPUState *cs)
      * in the Active Priority Registers.
      */
     int i;
+    int prio = 0xff;
 
     if (cs->nmi_support) {
         /*
-         * If an NMI is active this takes precedence over anything else
-         * for priority purposes; the NMI bit is only in the AP1R0 bit.
-         * We return here the effective priority of the NMI, which is
-         * either 0x0 or 0x80. Callers will need to check NMI again for
-         * purposes of either setting the RPR register bits or for
-         * prioritization of NMI vs non-NMI.
+         * If an NMI is active its effective priority is 0x0 for Secure
+         * Group 1 (or Non-secure Group 1 when GICD_CTLR.DS == 1) and
+         * 0x80 for Non-secure Group 1 when GICD_CTLR.DS == 0; the NMI
+         * bit is only in the AP1R0 register. In the DS == 0 Non-secure
+         * Group 1 case, a Secure interrupt with priority < 0x80 can
+         * preempt the NMI, so we must still check the APRs. Callers
+         * will need to check NMI again for purposes of either setting
+         * the RPR register bits or for prioritization of NMI vs
+         * non-NMI.
          */
         if (cs->icc_apr[GICV3_G1][0] & ICC_AP1R_EL1_NMI) {
             return 0;
         }
         if (cs->icc_apr[GICV3_G1NS][0] & ICC_AP1R_EL1_NMI) {
-            return (cs->gic->gicd_ctlr & GICD_CTLR_DS) ? 0 : 0x80;
+            if (cs->gic->gicd_ctlr & GICD_CTLR_DS) {
+                return 0;
+            }
+            prio = 0x80;
         }
     }
 
@@ -939,10 +946,10 @@ static int icc_highest_active_prio(GICv3CPUState *cs)
         if (!apr) {
             continue;
         }
-        return (i * 32 + ctz32(apr)) << (icc_min_bpr(cs) + 1);
+        return MIN(prio, (i * 32 + ctz32(apr)) << (icc_min_bpr(cs) + 1));
     }
-    /* No current active interrupts: return idle priority */
-    return 0xff;
+    /* No current active non-NMI interrupts: return NMI or idle priority */
+    return prio;
 }
 
 static uint32_t icc_gprio_mask(GICv3CPUState *cs, int group)
@@ -1403,13 +1410,17 @@ static int icc_highest_active_group(GICv3CPUState *cs)
      * we're in UNPREDICTABLE territory.)
      */
     int i;
+    bool ns_nmi_active = false;
 
     if (cs->nmi_support) {
         if (cs->icc_apr[GICV3_G1][0] & ICC_AP1R_EL1_NMI) {
             return GICV3_G1;
         }
         if (cs->icc_apr[GICV3_G1NS][0] & ICC_AP1R_EL1_NMI) {
-            return GICV3_G1NS;
+            if (cs->gic->gicd_ctlr & GICD_CTLR_DS) {
+                return GICV3_G1NS;
+            }
+            ns_nmi_active = true;
         }
     }
 
@@ -1417,6 +1428,16 @@ static int icc_highest_active_group(GICv3CPUState *cs)
         int g0ctz = ctz32(cs->icc_apr[GICV3_G0][i]);
         int g1ctz = ctz32(cs->icc_apr[GICV3_G1][i]);
         int g1nsctz = ctz32(cs->icc_apr[GICV3_G1NS][i]);
+        int minctz = MIN(g0ctz, MIN(g1ctz, g1nsctz));
+
+        if (minctz == 32) {
+            continue;
+        }
+
+        if (ns_nmi_active &&
+            ((i * 32 + minctz) << (icc_min_bpr(cs) + 1)) >= 0x80) {
+            return GICV3_G1NS;
+        }
 
         if (g1nsctz < g0ctz && g1nsctz < g1ctz) {
             return GICV3_G1NS;
@@ -1424,10 +1445,13 @@ static int icc_highest_active_group(GICv3CPUState *cs)
         if (g1ctz < g0ctz) {
             return GICV3_G1;
         }
-        if (g0ctz < 32) {
-            return GICV3_G0;
-        }
+        return GICV3_G0;
     }
+
+    if (ns_nmi_active) {
+        return GICV3_G1NS;
+    }
+
     /* No set active bits? UNPREDICTABLE; return -1 so the caller
      * ignores the spurious EOI attempt.
      */
-- 
2.43.0


