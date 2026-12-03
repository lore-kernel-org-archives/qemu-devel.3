Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09CE5606A32F
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=a3tWhleJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4kf-0007Oq-6J; Thu, 03 Dec 2026 06:13:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jS-0003yG-GO
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:12 -0500
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jF-0000Qe-6x
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:07 -0500
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so8526010f8f.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296315; x=1796901115; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1O/pCGb2VXyt1fOOXu/lZBJYZTz6eFNLVOj0n8WBnUQ=;
 b=a3tWhleJOVMEr71ggsr22TL7Wi+UrLuW7GnNWjY4DLokf68+DhB7OtTmi+nnpP+ryw
 JrtWE45yZzIOdZeBhtlXYYEM3YwDCK9SoVgiu0DY5KgDlksIStQdU6mwusrqXVz5o9H6
 rtVfqpOd9sHIVi8rR2jMlxFltt+V/tmyEcCysUTEIPaA9eKpAFTrcmU22L9xbW/WizqC
 8yvrKPtD22QGdz7qTyNNe44G+twnw/tkMBCnltlij+G1CvYteZYQ50w24CN8hEDiMglB
 WU9C3IKVHpQxvad4oLC07PIbs9+mvCQ8MyXiT7SdkiMaQ55vFoVv6/0XnbuRDt+8nP7l
 6R4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296315; x=1796901115;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1O/pCGb2VXyt1fOOXu/lZBJYZTz6eFNLVOj0n8WBnUQ=;
 b=1p31IwLOqMIXqMCgWIDlF0ja6DFtfzium8ppJwz/D9ImQ8DV7SFP9f5K1patjv6hAq
 7lgEi9QcUC4bgLaYg5i0L0PsATB2gzcj0MKpFKvlZm5d7oYhZsTlBBQXlKBDQ4sdvqoO
 QJXRKPhQ9mxib2adCkUEb/cyeQPoFr/JYJlSgZj9D+JTEgUiWXsQ69ZSXpKQIu0NvpQN
 8AAJzl+sQtIwHrYhnQOWOji8F8bQzsK1/57R9KJMvGGleCnR42gFBJY8gyGRKkGoJV/3
 SgH+mUYcZSQm0gR5QAjlUK6IRBi8y9BLvj4nmFyt8FteDqGxbdiQbPqjQhchVxeRgS8J
 8ApA==
X-Forwarded-Encrypted: i=1;
 AL+hErH9zfnJ51EaDstfdpQJ2apG0Uc3SQs8rHSGpqjlwoyA/o1WR7QADpSuqaPmS0fPEucx3bPMk11pDEN+@nongnu.org
X-Gm-Message-State: APuU4Z/ZS38mRzGcJAGcTWNR+WE0yE+WApBn/ZcRxn/FqYg0IN35HsPO
 uvGK43wAQwIJWib9TM1NXtjHEpG0QRU01c/Jh9YCA9ee2CW2rG64aRT8n4Mgl8PhZBGCI0EDP+l
 C91n2
X-Gm-Gg: AZFdTZeonGuMtkdzk/z6cLqxDc4CK4WmKQM/ehq0uekHUoAiM1gUI5ggRpx7Ztrhcbm
 /81KKHBQMwyBOPfO/hqQ4mqwDkTBK+jekQWlxK0fXcndAaOGLpLCVTZzA5qgMZ9dtWzNtAoajjm
 An1vc8yuxdQhdGnKwIQbJRvbyDcMYDO/PmUk3iOpIDjPA07A/3X9z4Ci0hVuGRGCs9w1Cg0Sfkp
 bKYG9D0xkjotszYO+Rh44CObXOrm7EqAO0X2F9La3IOvm9w+7941cX38JCkF2mk0Q5qzhuNXCOW
 mhc7VaiX9jgRFj15b2rq5kqRgmVpldNGjOg+jntFdAOSFGq+UGIrfxeW7fQ8nimDkOrGoWtbM2W
 1ytT++cM//mFRfdgIiMeSa7PZG+0CNK80t7tXSzvShRCROFCqap7pKtCVTHo7LorRZOzUFkliaM
 EegROA2WxY5mHKtkU6DQEB17Fy0wulNbDCWxQp0Ioxpu3JT1apnoS17ZNRd/NGecglxWkUHPfUi
 po7FHePE3+Wk7fj1OBcSAdBwA0ywJ1L99/I6MJXm1XNQqkk7WXamZMlZmumKfiMFiqUnDQJ8uOs
 SBUefu/iFASaLL1sSNyKPbvrgmQCeMwq5wVVCo9f/V5v4S5+nUd5hBGoxJjS2i9DUtVVAan3nCi
 Z4nZgncFK2AFiLqZCj+LAVH9bJH4blSrVjYY=
X-Received: by 2002:a05:600c:4e0d:b0:4ab:e27d:e241 with SMTP id
 5b1f17b1804b1-4bb88922c6amr780874575e9.15.1796296315524; 
 Thu, 03 Dec 2026 03:11:55 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:54 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 35/77] target/arm: GICv5 cpuif: Handle PPI injection in
 vPPI pending reads
Date: Thu,  3 Dec 2026 11:10:36 +0000
Message-ID: <20261203111118.1380524-36-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x434.google.com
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

The GICv5 cpuif allows the hypervisor to configure PPIs to be
directly injected into a VM.  Setting the appropriate bit in
ICH_PPI_DVIR<n>_EL2 causes that physical PPI to appear as a virtual
PPI in the virtual interrupt domain.

Directly injected PPIs mostly behave like true virtual PPIs; the
exception is that their pending state tracks the pending state of the
underlying physical PPI, and guest operations that read or update the
pending state work on the physical PPI's pending state.  (Hypervisor
operations via ICH_PPI_PENDR<n>_EL2 are not changed, and don't work
with the physical PPI pending state.)

The complication here is that when nested virtualization is active
the EL1 timer PPIs must be redirected so that they appear with
different virtual PPI IDs from their physical PPI IDs.  All other
injection is a simple 1:1 mapping with a physical PPI always
injecting to the virtual PPI with the same ID.

In this commit we update the places which read the pending state
of virtual PPIs to honour the DVI bits and report the pending
state of the underlying direct-injected PPI.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 99 +++++++++++++++++++++++++++++++++++-
 1 file changed, 97 insertions(+), 2 deletions(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 6fd3efc2880..73476dc40bf 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -192,6 +192,101 @@ static GICv5Domain gicv5_domain_for_insn(CPUARMState *env,
     return gicv5_current_phys_domain(env);
 }
 
+static uint64_t gic_virt_dvi_mask(CPUARMState *env, int reg)
+{
+    /*
+     * Return the mask of bits of virtual PPIs which are being direct
+     * injected. 'reg' is which of the two ICH_PPI_DVIR<n>_EL2 regs we
+     * are dealing with.
+     *
+     * The complexity here comes from the requirement when doing
+     * nested virtualization to redirect injected EL1 timer PPIs so
+     * that they appear with the PPI numbers that the inner hypervisor
+     * expects (see R_GYGNW).
+     *
+     * Note that the ICH_PPI_DVIRn bits correspond to physical PPIs;
+     * the ICH_PPI_HVIRn bits correspond to virtual PPIs.
+     */
+    uint64_t dvi_mask = env->gicv5_cpuif.ich_ppi_dvi[reg];
+
+    if (reg == 0 &&
+        (arm_hcr_el2_eff(env) & (HCR_NV | HCR_NV1)) == HCR_NV) {
+        if (arm_is_secure_below_el3(env)) {
+            /*
+             * If we are injecting phys PPI 30, it appears as virtual
+             * PPI 20; phys PPI 27 appears as virtual PPI 19.  Note
+             * that if we are not injecting the phys PPI 30/27 then
+             * the guest is allowed to configure phys PPI 20 to
+             * direct-inject to virt PPI 20 if it likes.
+             */
+            if (extract64(dvi_mask, 30, 1)) {
+                dvi_mask |= 1 << 20;
+            }
+            if (extract64(dvi_mask, 27, 1)) {
+                dvi_mask |= 1 << 19;
+            }
+        } else {
+            /* phys PPI 30 -> vPPI 26; phys PPI 27 -> vPPI 28 */
+            if (extract64(dvi_mask, 30, 1)) {
+                dvi_mask |= 1 << 26;
+            }
+            if (extract64(dvi_mask, 27, 1)) {
+                dvi_mask |= 1 << 28;
+            }
+        }
+        /* We aren't direct injecting to virtual PPIs 30 or 27 */
+        dvi_mask &= ~((1 << 30) | (1 << 27));
+    }
+
+    /*
+     * Now we've converted dvi_mask to virtual PPIs, fold in
+     * ICH_PPI_HVIR<n>_EL2: if the vPPI is hidden it can't be
+     * direct-injected to.
+     */
+    dvi_mask &= ~env->gicv5_cpuif.ich_ppi_hvi[reg];
+    return dvi_mask;
+}
+
+static uint64_t gic_virt_ppi_pending(CPUARMState *env, int reg)
+{
+    /*
+     * Return the pending state of the virtual PPIs; this is the
+     * combination of the ICH_PPI_PENDR<n>_EL2 state and the pending
+     * state of the physical PPIs which are being direct-injected.
+     */
+    uint64_t dvi_pend = env->gicv5_cpuif.ppi_pend[reg];
+    uint64_t ppi_dvi = env->gicv5_cpuif.ich_ppi_dvi[reg];
+    uint64_t dvi_mask = gic_virt_dvi_mask(env, reg);
+
+    if (reg == 0 &&
+        (arm_hcr_el2_eff(env) & (HCR_NV | HCR_NV1)) == HCR_NV) {
+        if (arm_is_secure_below_el3(env)) {
+            /* 30 -> 20 and 27 -> 19 */
+            if (extract64(ppi_dvi, 30, 1)) {
+                dvi_pend = deposit64(dvi_pend, 20, 1,
+                                     extract64(dvi_pend, 30, 1));
+            }
+            if (extract64(ppi_dvi, 27, 1)) {
+                dvi_pend = deposit64(dvi_pend, 19, 1,
+                                     extract64(dvi_pend, 27, 1));
+            }
+        } else {
+            /* 30 -> 26 and 27 -> 28 */
+            if (extract64(ppi_dvi, 30, 1)) {
+                dvi_pend = deposit64(dvi_pend, 26, 1,
+                                     extract64(dvi_pend, 30, 1));
+            }
+            if (extract64(ppi_dvi, 27, 1)) {
+                dvi_pend = deposit64(dvi_pend, 28, 1,
+                                     extract64(dvi_pend, 27, 1));
+            }
+        }
+        dvi_pend &= ~((1 << 30) | (1 << 27));
+    }
+    dvi_pend &= dvi_mask;
+    return (env->gicv5_cpuif.ich_ppi_pend[reg] & ~dvi_mask) | dvi_pend;
+}
+
 static uint64_t gic_running_prio(CPUARMState *env, GICv5Domain domain)
 {
     /*
@@ -461,7 +556,7 @@ static void gic_recalc_virt_ppi_hppi(CPUARMState *env)
 
     for (int i = 0; i < ARRAY_SIZE(env->gicv5_cpuif.ich_ppi_active); i++) {
         uint64_t en_pend_nact = env->gicv5_cpuif.ich_ppi_enable[i] &
-            env->gicv5_cpuif.ich_ppi_pend[i] &
+            gic_virt_ppi_pending(env, i) &
             ~env->gicv5_cpuif.ich_ppi_active[i];
 
         while (en_pend_nact) {
@@ -716,7 +811,7 @@ static void gic_ppi_sactive_write(CPUARMState *env, const ARMCPRegInfo *ri,
 static uint64_t gic_ppi_pend_read(CPUARMState *env, const ARMCPRegInfo *ri)
 {
     if (gicv5_icv_access(env)) {
-        uint64_t value = env->gicv5_cpuif.ich_ppi_pend[ri->opc2 & 1];
+        uint64_t value = gic_virt_ppi_pending(env, ri->opc2 & 1);
 
         value &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
         return value;
-- 
2.43.0


