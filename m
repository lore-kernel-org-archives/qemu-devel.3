Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86D0606A337
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KxNmQg49
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeJjf-0002Pq-IM; Thu, 17 Dec 2026 17:14:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xeEPz-00081T-ED
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:33:41 -0500
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xeEPd-0001v4-5M
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:33:16 -0500
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-38a43c0b706so1464175eec.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 08:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797525171; x=1798129971; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=uXeWxbVfd9Glanlb1jODmK7TxlTaI5oSVbJL3ch8DHE=;
 b=KxNmQg49fq0oFym/hX7xQXDpdBT5bknhEqsOFBobdKHComkihE6lHQwBwzKxOyOJdq
 wlU5bN4ZORl6+3J/6FhrTJ5Mg3MEc44rqK/koycH88oWHddAnednSuoFALM6JgxTf4+W
 PdOGMJ/7e4aJezK9xfNcUB0k5rh0Uv3HqF2x/f3wnjbIno0GumJPCTEAU/kmLiS1h0ig
 a/DZwc0ur7f0qSLOWvSpmCxsWxcF5jDNeRCe9VX+N9Gz6i7+pwJnoWOw3BlhT0HyziDK
 liB57mBwKilGSb1VoOtY0VQ//NWupAQLnp0bUqg9AjrQCvhTueILLCPsWdDhLlQ0s2TT
 HZ6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797525171; x=1798129971;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uXeWxbVfd9Glanlb1jODmK7TxlTaI5oSVbJL3ch8DHE=;
 b=nGdK9gI1vNefQBUxKXWbfTfIxSHyfzdJ/HbGVRsmgPvk6pkdyUbUbAz2nghRkVh2NC
 13W+ThYRwA8unJh7ldT+O7bg9uS5IxkZA0VgZhCFCk9UTi9qhfF7r5fvuETxzI1XrcIX
 o4Y/qUvKG4lLEPGkQkZy9kr7+K8Ln0bqM6gWWRvwzU2L/LOT5KMDkrL5GGRBxdwF5BXQ
 MwVsUZlkUMBXLMwwVCI0L/rsTEleQEGn6fkoc+D/sZLoCXO4icWj3KK4LXqMtoP+X1Cg
 MkJX2cJatHZRzWTQ7JN4T+JQyr7aJ17T+9uoUbt3Dgos8MBNL4rt153mYsyO5Ld8RmrZ
 TuoA==
X-Gm-Message-State: AB4q+uH0zPBKAppl6UqyZsBar831yOpQXi2aK0tpW9OWEM5LhfXSReb5
 mFP/xEZHlL2uu3SX5xXc9QhgvVka+aXkMI+pPI8nsMgfcBUmadWQC/6KUUZqiFZ8
X-Gm-Gg: AZFdTZdo0jUGasmCi5ar/Naiye7GTOql/ZN8ypSHOLjcoLP4eTL+98RWA3bWUbT7+YX
 Kqt5uRo4Asj0kPAkeUpN8bjWO9zlCnDaCDlt0nExkWHiBinKg706jrtvs7a9o3mgXmLkjUXVrb+
 z6SBOc9urm2iNhnU9ihEU0h7zfIjkNjy+AYwn2jbjzvaymwxFj27O5h066Q8BZ+UfOrWuO0jFFK
 znG1aHbiJRZ1J8BAB0IGn7bjYHXcSH46Y6AUZvPsiHUutxz6utgPYOdCYVb+xGd7uqDScKeIWv5
 I+y26Xa8lcgV2H0aHreV9ztW1vV/HE5FdVg8GqdFPXNgucIa/uvAyMAFz2alvkmYeZFTjZWZy7o
 SGc/+26J1FB7EkYCpsdk8WS4xLFXCS7EdOJLb0VcflpTJsIfKsCRBtbUaGOeT2OkWT3w8z80dng
 +FoSXLDmIVd+M0P65Mc6uZQzcIPrkdQRfJnbBw8EwKhoZFkftZTzQkCmSvJZvcW4VTRVwoWiM69
 ao1pqIMLmpZzpRAVshCRpthH94T4pYpff6TTeT8TxHVSzFidkU9Ogws4BQ3mKuL/bFjSp+eUn5A
 gTGpP4RugOh0qG1BBdqI47m4gROocpNhPlAHMg4twrXt+GM9axoDiaxZoU2UABIb7wkvTBSXowt
 pHW0hrTPu6kYZMGeM2j9pg7bnEXEc
X-Received: by 2002:a05:7301:9c83:b0:386:a728:6c11 with SMTP id
 5a478bee46e88-38a725d1853mr2824420eec.17.1797525170599; 
 Thu, 17 Dec 2026 08:32:50 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9fa2sm23405555eec.9.2026.12.17.08.32.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 08:32:50 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org,
	Peter Maydell <peter.maydell@linaro.org>
Subject: [PATCH v2] hw/intc/arm_gicv3: Don't let NS Group 1 NMI override
 higher-priority Secure interrupts
Date: Fri, 18 Dec 2026 00:32:46 +0800
Message-ID: <20261217163247.393488-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132f;
 envelope-from=boxzxd@gmail.com; helo=mail-dy1-x132f.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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

Fixes: 28cca59c469b ("hw/intc/arm_gicv3: Add NMI handling CPU interface registers")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5102
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
Changes in v2:
- Keep the existing ARRAY_SIZE(cs->icc_apr[0]) loop bound in
  icc_highest_active_group() instead of changing it to icc_num_aprs(cs)
  (v1 changed it only to match icc_highest_active_prio(), which was an
  unrelated cleanup since unused APR entries remain zero).

 hw/intc/arm_gicv3_cpuif.c | 52 ++++++++++++++++++++++++++++-----------
 1 file changed, 38 insertions(+), 14 deletions(-)

diff --git a/hw/intc/arm_gicv3_cpuif.c b/hw/intc/arm_gicv3_cpuif.c
index 02e1e7c254..5145386620 100644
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
+    }
+
+    if (ns_nmi_active) {
+        return GICV3_G1NS;
     }
+
     /* No set active bits? UNPREDICTABLE; return -1 so the caller
      * ignores the spurious EOI attempt.
      */
-- 
2.43.0


