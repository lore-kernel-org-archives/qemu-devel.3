Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8CFF606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fOwbPgwU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4kK-0005eL-9o; Thu, 03 Dec 2026 06:13:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4j6-0003kd-Qg
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:49 -0500
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4j3-00088h-Ag
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:48 -0500
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-48e20ed3b9dso12729436f8f.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296302; x=1796901102; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eVepK9JwpDgAuhgsoi+9J1AG5aWEaUaLkjQrhWj6Q5g=;
 b=fOwbPgwUmvxbvJAXTdsAFPdrfRmR8k1s+sOjOhw4B4HY5J1I3pyjdbYA4+82jT0Wzl
 LoykRN9szwHRsLxbEPf8Y2o+rlt6WvVexWuljf0prBHVT3NLHkR+FhTP04v1j8CZgDCO
 gSzBjxL7YgvDyyNFJcIcefvuJBTWwjQWL+aLilsJwRDX73lfm3bBbYyfItZJzRsaK28G
 MFAzOtFCyUheRXiSj6jxmX2n3frvTFPuXHyYYcx+gULnUZdeDOrmvqQmdr1skdqI7oAd
 O8SOjB8mPytjV9ByCi5ofsSQLNQVxBrpI47/2eReV4zVByn0CgcZH8MBW8HeJMAYEwHr
 HbqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296302; x=1796901102;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=eVepK9JwpDgAuhgsoi+9J1AG5aWEaUaLkjQrhWj6Q5g=;
 b=WD7e+dVwbISY1egXz7EqbY3tnN3RCOcg73+23S1wfGRwV6797lUAvC8D6N9JdrV2d8
 kCyJo0VVhNU3TMY1csxvihVALxZw7dPfca3Zvaa5pMPFLLUCp/9/6jV3ffKBiWnXImtt
 xMPabcR6SpokrZ/ROqG7xha3n9Olc9DIoWvtXJGg2GQ53vHKhwdEQhAEnTUpt7rY2yi/
 Jgt2JZYPNZJxSBW5NmjP6zQ516AabvyoGNCiWmr6z+Mop231CVUZDTNlG5fzOWt71AD8
 YRrlKsgEM7ozB03+AzO7XmmwGQvMCXNXkZFBd/SiBPMa5WAggQeqlf3UZAScYX9MMS1s
 xZLA==
X-Forwarded-Encrypted: i=1;
 AL+hErHaEExZA+2YnBePGAVThbRGBdgDuveNYK/dVDnAb2HFAJIqLLo6SYVM058yAlmnf7vZ85FPSWlmmrvS@nongnu.org
X-Gm-Message-State: APuU4Z+3qEpVv6yOabGcMR1dYs+w9RUPGB/whxBS+zOGKi+mGzjoWyE7
 +/ijJy1kKINbyaKHqxFQ0b56h4YsMnIWMOF/GmUtBWWimDf2yUFCgnCJqCShw3q0sxE=
X-Gm-Gg: AZFdTZfrpShLPoQgFoSqmEAhJ8ik0/RAYC9mrhD2zakvdDI+2qfTlBBIWPqxIxAv1Eg
 0u+AcU/NUIBueZCY0+5hCmaeBG2hCxNphktfpr0vasr2fLt+4PMxbiFuduBeW1QcIwAJndMrVUB
 pelLFA77JydHZ8CB2JF6ks6dycHqFbRwpcqfQG//ZDAhxR+9ULQYkipnG4GyYZqibzvMXslWM5H
 ScMTEzqeXqfpk1ndofnj07mAKuZ6WMPXa6BJ36tJL/EIWdS6sdJse4Sl7oJcw/6qhLNN7W3zKRK
 hTj3u4DSJy/cpFExg77b3kgJ+8x0muc8rFpFexv7k/KRSEPePEJJDcgUB33sS09LiqIvMU8Xba1
 K4bmplwBmBxVMVfdWEDJqlHGbr+F7J0mtogniq6q2yyB/0klAYOURwPEmEx5U8RkFpFi6NWadd1
 cgZHmJYW7H6daNe1haay2Lwp2+V4In7DgfXDxT2g1JQ4YCyN8CHHIZcV7gud+9ZVk/Auc2YKVaT
 4txUPqFsaeFKsfQ+vnOnm7xS0RUcpQ+6pY9pQEJv2BSwkmyav01zLRjb0rCfjCZg2g6jDe+yzkj
 /NTUnbduOoCE9LhWD83OyX4mBcue+RH7E6f2/GPvY9XRCUJ0rixVDQN6AqSWJbZ9Y5hq8seQkaK
 E3n5aI4RZrmfI345o76jdYS2tcoUBFzFjpw==
X-Received: by 2002:a05:6000:4a1b:b0:48d:f996:1814 with SMTP id
 ffacd0b85a97d-4abba0cd3c7mr77857974f8f.57.1796296302094; 
 Thu, 03 Dec 2026 03:11:42 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:41 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 22/77] target/arm: GICv5 cpuif: Calculate current virtual
 PPI HPPI
Date: Thu,  3 Dec 2026 11:10:23 +0000
Message-ID: <20261203111118.1380524-23-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x436.google.com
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

Implement gic_recalc_virt_ppi_hppi(), which calculates the current
HPPI PPI for the virtual interrupt domain, using similar logic to
gic_recalc_ppi_hppi().  We call this from everywhere where we update
the state of the virtual PPIs.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/cpu.h             |  2 ++
 target/arm/tcg/gicv5-cpuif.c | 51 ++++++++++++++++++++++++++++++++++++
 target/arm/tcg/trace-events  |  1 +
 3 files changed, 54 insertions(+)

diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index 90768300d55..5abfd2c95f7 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -598,6 +598,8 @@ typedef struct CPUArchState {
 
         /* Cached highest-priority pending PPI for each domain */
         GICv5PendingIrq ppi_hppi[NUM_GICV5_DOMAINS];
+        /* And for the virtual interrupt domain */
+        GICv5PendingIrq virt_ppi_hppi;
 
         uint64_t ich_apr_el2;
         uint64_t ich_vctlr_el2;
diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 63364d9189f..910d72ff65e 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -298,6 +298,45 @@ static void gic_recalc_ppi_hppi(CPUARMState *env)
     gicv5_update_irq_fiq(env);
 }
 
+static void gic_recalc_virt_ppi_hppi(CPUARMState *env)
+{
+    /*
+     * Recalculate the HPPI PPI for the virtual interrupt domain: this is
+     * the best PPI which is enabled, pending and not active.
+     */
+    env->gicv5_cpuif.virt_ppi_hppi = GICV5_PENDING_IRQ_NONE;
+
+    for (int i = 0; i < ARRAY_SIZE(env->gicv5_cpuif.ich_ppi_active); i++) {
+        uint64_t en_pend_nact = env->gicv5_cpuif.ich_ppi_enable[i] &
+            env->gicv5_cpuif.ich_ppi_pend[i] &
+            ~env->gicv5_cpuif.ich_ppi_active[i];
+
+        while (en_pend_nact) {
+            uint8_t prio;
+            int ppi;
+            int bit = ctz64(en_pend_nact);
+
+            en_pend_nact &= ~(1ULL << bit);
+
+            ppi = i * 64 + bit;
+            prio = extract64(env->gicv5_cpuif.ich_ppi_priority[ppi / 8],
+                             (ppi & 7) * 8, 5);
+
+            if (prio < env->gicv5_cpuif.virt_ppi_hppi.prio) {
+                uint32_t intid = 0;
+
+                intid = FIELD_DP32(intid, INTID, ID, ppi);
+                intid = FIELD_DP32(intid, INTID, TYPE, GICV5_PPI);
+                env->gicv5_cpuif.virt_ppi_hppi.intid = intid;
+                env->gicv5_cpuif.virt_ppi_hppi.prio = prio;
+            }
+        }
+    }
+
+    trace_gicv5_recalc_virt_ppi_hppi(env->gicv5_cpuif.virt_ppi_hppi.intid,
+                                     env->gicv5_cpuif.virt_ppi_hppi.prio);
+}
+
 void gicv5_forward_interrupt(ARMCPU *cpu, GICv5Domain domain)
 {
     /*
@@ -460,6 +499,7 @@ static void gic_ppi_cactive_write(CPUARMState *env, const ARMCPRegInfo *ri,
     if (gicv5_icv_access(env)) {
         value &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
         env->gicv5_cpuif.ich_ppi_active[ri->opc2 & 1] &= ~value;
+        gic_recalc_virt_ppi_hppi(env);
     } else {
         uint64_t old = raw_read(env, ri);
         raw_write(env, ri, old & ~value);
@@ -473,6 +513,7 @@ static void gic_ppi_sactive_write(CPUARMState *env, const ARMCPRegInfo *ri,
     if (gicv5_icv_access(env)) {
         value &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
         env->gicv5_cpuif.ich_ppi_active[ri->opc2 & 1] |= value;
+        gic_recalc_virt_ppi_hppi(env);
     } else {
         uint64_t old = raw_read(env, ri);
         raw_write(env, ri, old | value);
@@ -502,6 +543,7 @@ static void gic_ppi_cpend_write(CPUARMState *env, const ARMCPRegInfo *ri,
     if (gicv5_icv_access(env)) {
         value &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
         env->gicv5_cpuif.ich_ppi_pend[ri->opc2 & 1] &= ~value;
+        gic_recalc_virt_ppi_hppi(env);
     } else {
         uint64_t old = raw_read(env, ri);
         raw_write(env, ri, old & ~value);
@@ -519,6 +561,7 @@ static void gic_ppi_spend_write(CPUARMState *env, const ARMCPRegInfo *ri,
     if (gicv5_icv_access(env)) {
         value &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
         env->gicv5_cpuif.ich_ppi_pend[ri->opc2 & 1] |= value;
+        gic_recalc_virt_ppi_hppi(env);
     } else {
         uint64_t old = raw_read(env, ri);
         raw_write(env, ri, old | value);
@@ -544,6 +587,7 @@ static void gic_ppi_enable_write(CPUARMState *env, const ARMCPRegInfo *ri,
     if (gicv5_icv_access(env)) {
         value &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
         env->gicv5_cpuif.ich_ppi_enable[ri->opc2 & 1] = value;
+        gic_recalc_virt_ppi_hppi(env);
     } else {
         raw_write(env, ri, value);
         gic_recalc_ppi_hppi(env);
@@ -610,6 +654,7 @@ static void gic_ppi_priority_write(CPUARMState *env, const ARMCPRegInfo *ri,
         uint64_t hvi_mask = gic_ppi_prio_hvi_mask(env, idx);
 
         env->gicv5_cpuif.ich_ppi_priority[idx] = value & ~hvi_mask;
+        gic_recalc_virt_ppi_hppi(env);
     } else {
         raw_write(env, ri, value);
         gic_recalc_ppi_hppi(env);
@@ -620,36 +665,42 @@ static void gic_ich_ppi_enable_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                      uint64_t value)
 {
     raw_write(env, ri, value);
+    gic_recalc_virt_ppi_hppi(env);
 }
 
 static void gic_ich_ppi_pend_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                    uint64_t value)
 {
     raw_write(env, ri, value);
+    gic_recalc_virt_ppi_hppi(env);
 }
 
 static void gic_ich_ppi_active_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                      uint64_t value)
 {
     raw_write(env, ri, value);
+    gic_recalc_virt_ppi_hppi(env);
 }
 
 static void gic_ich_ppi_priority_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                        uint64_t value)
 {
     raw_write(env, ri, value);
+    gic_recalc_virt_ppi_hppi(env);
 }
 
 static void gic_ich_ppi_dvi_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                   uint64_t value)
 {
     raw_write(env, ri, value);
+    gic_recalc_virt_ppi_hppi(env);
 }
 
 static void gic_ich_ppi_hvi_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                   uint64_t value)
 {
     raw_write(env, ri, value);
+    gic_recalc_virt_ppi_hppi(env);
 }
 
 static void gic_ich_vctlr_write(CPUARMState *env, const ARMCPRegInfo *ri,
diff --git a/target/arm/tcg/trace-events b/target/arm/tcg/trace-events
index bf1803c8722..da25ec994cc 100644
--- a/target/arm/tcg/trace-events
+++ b/target/arm/tcg/trace-events
@@ -3,6 +3,7 @@
 
 # gicv5-cpuif.c
 gicv5_recalc_ppi_hppi(int domain, uint32_t id, uint8_t prio) "domain %d new PPI HPPI id 0x%x prio %u"
+gicv5_recalc_virt_ppi_hppi(uint32_t id, uint8_t prio) "virtual domain new PPI HPPI id 0x%x prio %u"
 gicv5_gicr_cdia_fail(int domain, const char *reason) "domain %d CDIA attempt failed: %s"
 gicv5_gicr_cdia(int domain, uint32_t id) "domain %d CDIA acknowledge of interrupt 0x%x"
 gicv5_cdeoi(int domain) "domain %d CDEOI performing priority drop"
-- 
2.43.0


