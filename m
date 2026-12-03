Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C91E606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qVsk7TMM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4kj-0007c0-9S; Thu, 03 Dec 2026 06:13:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jD-0003px-FL
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:55 -0500
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jB-0000Ee-Cp
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:54 -0500
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so8443312f8f.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296312; x=1796901112; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=shDWN+1bTqhI90+axKlKIfX3gWT61SNaauI9xa2T1+Y=;
 b=qVsk7TMM4l4LrGsrkuaRP8dUev3ULisb0/Ryt6WZKEEuJRiun+DPf78R28Hx47nepP
 1pI6944J+5XRScUmVROhyR+l7pXhS8XIAl4C16x2Ei3ZiwjRAvYpfgTSUAmGgGWvZHGv
 cQ+L31Q6xLluXpIehBFOFoZvt5GUvztmj6+IPUYYRbvUamFKYEmkKq1p1r3EQuy2EB2e
 BluHYT+xbYlwN4ek904QK5+9dd/iiI94PsYie9K0ZCY5PC9q1+z2kX8a8oFjJ80NDo54
 dUVcGh/j6ItVNoKJwhOliff656c69vmmltwOZHNovz3fLFPWPcjIuETih96ZS/l39g1N
 C0XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296312; x=1796901112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=shDWN+1bTqhI90+axKlKIfX3gWT61SNaauI9xa2T1+Y=;
 b=TcEfRqGv3YhKo9NgF2mCG4ufpHOudmdLgn4+uknQj6wa4+SHUpCUywzgYHKZdxw5Uf
 Y4x/ZZjsK1p6ZwVGeWHYaGW+FeYAUnT4zzY4a8z9qCPh9jP8IMIeQ/ySBXFOvqrDvJw1
 ujS2v/q7YD4epRRd0yKO329Cq5X5iayuUmqjjMloqH3SbUS4bWsGyqR1Csb5FPVC3ZPL
 j0SCA9yVRM69M0EwdoJI7r7S6SU2g893dNtE1LtYD6DHPfNL1pGdGiqo/P+0A6k/W+p3
 ag92ZB2wTDPnSjGsBj6BCW8hlIYiudsw+qKZuysCZz0khr94l4qgM75BQIqGXmJFCAWZ
 oZ2Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHvZKLsXRHbCSzkzQRs8s2jux1Zf1ZZj0EtrqTpdsrDsRPUFjV1yhB/qchELA4Xa4bkfyDhctwQx3F5@nongnu.org
X-Gm-Message-State: APuU4Z8qmuA1hkrTemZDVcb/DR8fHt8ljgLTwFb9U0Tvj33d6lsC21g+
 FEvpfzo0eDi2ZxWgHndn1rX7s8foZRxuTTKJsFyw5JZ7FAaeZ2bLL1/amml+/jla8ft2QHkB0RC
 EKvMg
X-Gm-Gg: AZFdTZcQURXCI0lPrwQjYNeLC5OAu296AqJpw07xprTlRgW02b5Ss0Mukbzt3F7bnRg
 2Bafg9b4wcDaFIvWnfuzpGhgVy/v2Zjoglk5y9qf2e34f62TxEzEjlglQOo7Bsd1LR+Ox92/gwg
 nT6GpB8yvASSqIvP2v8u/ttGBAzoctHCoO9aFw6Fucvfm0DNVAc2lhVRF5kx9pVXZrhG08oGZ7u
 Ykt07xJMgMV3NTv1T9lrv23N8gPfUB+GRhreQtcfM/OmbHrCHYViz1Qg+Cso0NHL67tUsVqcIL7
 5ZJJ+xfemYG3AsBl5vItgT+s9+RHk5x8twaJ1y335UPmY4qgUcQOBCWZcE+wneRNYBw29G+qsbN
 giQwnrV0WM8a2jP0C3I4HZVH65ohGGJHXDL/r9EmqKZiU/3tU3ikIGpCEoToVTqP0swsku52mAN
 H+8Rsah5kLHBJpguNy5b9o2FSPdeRSAY6bUysuSwKxPrxpNFmhXuCKFjxwF8wvjKZxryMPL3cJA
 rAFsTd0OJsmqXszb8/9IYwNJY/mg/JKztFwyuntB/A2L4+bmSmGDP/Hh9WGpgJkPdVFXWNxjjPT
 uT4z3zOAvAD6TqN99wOUx6BCaYT++sx93ahi1PfG7cxGGPIsMZgsy22zP87UXvzzTpHBhURtqIj
 5sLqwKk/+n0z8htNf3swu+kNSQSkWnDhTMXFV/Y8nVaRmbPyqmdiroPk=
X-Received: by 2002:a05:6000:989:b0:4a8:2fb7:e610 with SMTP id
 ffacd0b85a97d-4abaab6344bmr84224925f8f.2.1796296311883; 
 Thu, 03 Dec 2026 03:11:51 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:51 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 31/77] target/arm: GICv5 cpuif: Handle virtual interrupts
 for GICR CDIA, CDNMIA
Date: Thu,  3 Dec 2026 11:10:32 +0000
Message-ID: <20261203111118.1380524-32-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42b.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Handle the virtual interrupt domain in our GICR CDIA and
GICR CDNMIA implementation. LPIs and SPIs are handled by
passing through the 'virtual' parameter; PPIs look at the
virtual PPI state.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 40 ++++++++++++++++++++++++++----------
 target/arm/tcg/trace-events  |  4 ++--
 2 files changed, 31 insertions(+), 13 deletions(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index cf67f0ed94d..93a627108da 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -1143,7 +1143,7 @@ static uint64_t gicr_cdia_read(CPUARMState *env, const ARMCPRegInfo *ri)
     GICv5Common *gic = gicv5_get_gic(env);
     bool virtual;
     GICv5Domain domain = gicv5_domain_for_insn(env, ri, &virtual);
-    GICv5PendingIrq hppi = gic_hppi(env, domain);
+    GICv5PendingIrq hppi = virtual ? gic_virt_hppi(env) : gic_hppi(env, domain);
     GICv5IntType type = FIELD_EX64(hppi.intid, INTID, TYPE);
     uint32_t id = FIELD_EX64(hppi.intid, INTID, ID);
 
@@ -1151,20 +1151,20 @@ static uint64_t gicr_cdia_read(CPUARMState *env, const ARMCPRegInfo *ri)
 
     if (hppi.prio == PRIO_IDLE) {
         /* No interrupt available to acknowledge */
-        trace_gicv5_gicr_cdia_fail(domain,
+        trace_gicv5_gicr_cdia_fail(domain, virtual,
                                    "no available interrupt to acknowledge");
         return 0;
     }
 
     if (gic_hppi_is_nmi(env, hppi, domain) != cdnmia) {
         /* GICR CDIA only acknowledges non-NMI; GICR CDNMIA only NMI */
-        trace_gicv5_gicr_cdia_fail(domain,
+        trace_gicv5_gicr_cdia_fail(domain, virtual,
                                    cdnmia ? "CDNMIA but HPPI is not NMI" :
                                    "CDIA but HPPI is NMI");
         return 0;
     }
 
-    trace_gicv5_gicr_cdia(domain, hppi.intid);
+    trace_gicv5_gicr_cdia(domain, virtual, hppi.intid);
 
     /*
      * The interrupt becomes Active. If the handling mode of the
@@ -1177,23 +1177,41 @@ static uint64_t gicr_cdia_read(CPUARMState *env, const ARMCPRegInfo *ri)
      * gicv5_activate() cause a re-evaluation of HPPIs they use the
      * right (new) running priority.
      */
-    env->gicv5_cpuif.icc_apr[domain] |= (1ULL << hppi.prio);
+    if (virtual) {
+        env->gicv5_cpuif.ich_apr_el2 |= (1ULL << hppi.prio);
+    } else {
+        env->gicv5_cpuif.icc_apr[domain] |= (1ULL << hppi.prio);
+    }
+
     switch (type) {
     case GICV5_PPI:
     {
         uint32_t ppireg;
         uint64_t ppibit;
+        bool hm_edge;
 
         assert(id < GICV5_NUM_PPIS);
         ppireg = id / 64;
         ppibit = 1ULL << (id % 64);
 
-        env->gicv5_cpuif.ppi_active[ppireg] |= ppibit;
-        if (!(env->gicv5_cpuif.ppi_hm[ppireg] & ppibit)) {
-            /* handling mode is Edge: clear pending */
-            env->gicv5_cpuif.ppi_pend[ppireg] &= ~ppibit;
+        /* handling mode is constant and doesn't differ for virt vs phys */
+        hm_edge = !(env->gicv5_cpuif.ppi_hm[ppireg] & ppibit);
+
+        if (virtual) {
+            env->gicv5_cpuif.ich_ppi_active[ppireg] |= ppibit;
+            if (hm_edge) {
+                /* handling mode is Edge: clear pending */
+                env->gicv5_cpuif.ich_ppi_pend[ppireg] &= ~ppibit;
+            }
+            gic_recalc_virt_ppi_hppi(env);
+        } else {
+            env->gicv5_cpuif.ppi_active[ppireg] |= ppibit;
+            if (hm_edge) {
+                /* handling mode is Edge: clear pending */
+                env->gicv5_cpuif.ppi_pend[ppireg] &= ~ppibit;
+            }
+            gic_recalc_ppi_hppi(env);
         }
-        gic_recalc_ppi_hppi(env);
         break;
     }
     case GICV5_LPI:
@@ -1203,7 +1221,7 @@ static uint64_t gicr_cdia_read(CPUARMState *env, const ARMCPRegInfo *ri)
          * name of the stream command, does both "set Active" and
          * "maybe set not Pending" as a single atomic action.
          */
-        gicv5_activate(gic, id, domain, type, false);
+        gicv5_activate(gic, id, domain, type, virtual);
         break;
     default:
         g_assert_not_reached();
diff --git a/target/arm/tcg/trace-events b/target/arm/tcg/trace-events
index 31c6eafd8ed..856a11b7d1b 100644
--- a/target/arm/tcg/trace-events
+++ b/target/arm/tcg/trace-events
@@ -4,8 +4,8 @@
 # gicv5-cpuif.c
 gicv5_recalc_ppi_hppi(int domain, uint32_t id, uint8_t prio) "domain %d new PPI HPPI id 0x%x prio %u"
 gicv5_recalc_virt_ppi_hppi(uint32_t id, uint8_t prio) "virtual domain new PPI HPPI id 0x%x prio %u"
-gicv5_gicr_cdia_fail(int domain, const char *reason) "domain %d CDIA attempt failed: %s"
-gicv5_gicr_cdia(int domain, uint32_t id) "domain %d CDIA acknowledge of interrupt 0x%x"
+gicv5_gicr_cdia_fail(int domain, bool virtual, const char *reason) "domain %d virtual %d CDIA attempt failed: %s"
+gicv5_gicr_cdia(int domain, bool virtual, uint32_t id) "domain %d virtual %d CDIA acknowledge of interrupt 0x%x"
 gicv5_cdeoi(int domain) "domain %d CDEOI performing priority drop"
 gicv5_vcdeoi(void) "virtual interrupt domain CDEOI performing priority drop"
 gicv5_cddi(int domain, bool virtual, uint32_t id) "domain %d virtual %d CDDI deactivating interrupt ID 0x%x"
-- 
2.43.0


