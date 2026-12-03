Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 054B4606A68D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ylr0vUZH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4mC-0003oL-Kz; Thu, 03 Dec 2026 06:15:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jq-0004HS-Hw
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:37 -0500
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jb-0000UP-Vg
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:32 -0500
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso12430299f8f.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296317; x=1796901117; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ntri+kN0mCnrt5rTRadBjXNK7//MsA4VV6LkPW0QynU=;
 b=Ylr0vUZHynAZWOv794NvKA6UCCQlgcOyS51HwKNfAalwz7eTDfeD/vKkJYToWKkTOC
 LrNBaHFPLXgphi+6n7zCf8ZjgVyjUKODpDFTjg7Ah4+0WRnbdOn4xEDacrzHpn0kKmpI
 CVKoRZDDPJKGXpcS7syP721V+B3XhWhR2KxK5duasckdFGtFoAiWQ7ivhW7QIBlNgATE
 lBnETiRRoWWn+q6/zW8xx8PigNGMAkOF1yPKnQQCQ2lTVhXqGxi4kBpS769Ieurb5CIH
 tojZQHF8rKdIc/evTBG7Om4FF0dI4NP/XX+h+d/qeIOiUYDMf7uR9TJqChVhdK5GoKcw
 +fOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296317; x=1796901117;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ntri+kN0mCnrt5rTRadBjXNK7//MsA4VV6LkPW0QynU=;
 b=r0VYrkSYeLdro25pVgH6qVNvN63NzjS3qOOEiOWwHKaKBiH0Py3+VEvMQpFrLRmdbQ
 w9NK6jHoPt1jp9AGNECHuAeIfkaOA9bzRzKrRfloto+EO8XmSJqxH5KTbjaNWD/NLy+C
 X4mnRVDNeUr+Ba0g4JQZkL1Gf6HalwVc6RSJVbIuL47micbT2GyIfwBjSV/yMBTqBH7y
 yYW5Tun2SteDZ5hCO97OGv8owfaX9KR1Z6qUfjd5Ml1bdoqbN7eM8BAtPg25vg2nAl6+
 KmrbsZ93mtA0WpsND/vj4VXKSTQrQeNkjp3lLQovYA9fZRCtEakoLJtWs6lGpWL2ze15
 wIiA==
X-Forwarded-Encrypted: i=1;
 AL+hErF5KD1+Ejo2o5yJUiVOJ1qxdDkV758ZPst+ZEbzF5MPAJppRLTS1b06n5EKXxnSpb2lnSHerWCZk+1d@nongnu.org
X-Gm-Message-State: APuU4Z/4hWDgv6VjKfVFbSdnhkqOlPc126/NGRw7Dg75VEr+J4s3CSXW
 11jiXszuh4mMH5ZIiawe3sClxDiNsoxI1g1aFES83rTKhvMP9X8QnE7VVDxYThkQV2E7g1E4+Ef
 7We39
X-Gm-Gg: AZFdTZcQXkIcflg5I4JKsCJcN1dhTnq8v0paAMGSbvVrxJzeQzu3lr92r8WPJOFgwwY
 niD2H9ax3rpC4Gp0mbhni9TOvXw2w26xWbuOhMKzywUPrzN8u6GTFU9q5ZXqcA8zbbrDowKDKJm
 2Jm/sOlLPBRo5OqH772y1KOpkasnuJCosSvQtql1SMaH543QgCGO0TfKNwyln3zG+lvfwRFY0D6
 xYJlFdwhd5em+1umuDXGv6eQNCFID7cqARs7/A4lAHmado/HTn4IRyG7PkKLjxkQ/Ty6r5FUN6X
 3DdCZ5+3xpGo29xVWKWpx7uhCJ/RJOsWA7yxG+Sxx9sVJ7eTohvCtGWLZFqErx0UjJA4yveIetj
 ZXjQME2tV5foXoP0LCE0vSVXg3IRx6ANYBeU63vtb2cL3TaO++WibgbqSXayYAfkZm8qm3BvdaJ
 mkJvSCcNNyHcGNJvomeaZF+SuzQwqeqylN7jENxfvioZ1vEqeMBnu8NHDks+LH1+nnKHptHmmiB
 SSCwwFJI+irWZRPtzEqI0/T2qimc+OGfi7kPEWrj/cemPvcVf82LHT0EwKlyci2/43eqtxGSqsY
 4RkgDsvuUQd/+eS997C9yUbAEuXF9sFlDfQO8BMzbluNWobf1GyIbc6DL06YV69Fa16JjErmr4Q
 uia/S5bZb+pWtN53fdjxPl5jmHUG7hVNiQzyoLvaWVRMC2xqO03CeAx8=
X-Received: by 2002:adf:e889:0:b0:491:da8f:7276 with SMTP id
 ffacd0b85a97d-4abb2dda221mr64630930f8f.26.1796296317605; 
 Thu, 03 Dec 2026 03:11:57 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:55 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 36/77] target/arm: GICv5 cpuif: Handle PPI injection in
 vPPI pending writes
Date: Thu,  3 Dec 2026 11:10:37 +0000
Message-ID: <20261203111118.1380524-37-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42c.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In this commit we update the logic for writes to the virtual PPI
pending state by the guest using the PPI_CPEND or PPI_SPEND registers
to honour the DVI registers, so that the pending state of the
underlying physical PPI is updated.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 70 ++++++++++++++++++++++++++++++++----
 1 file changed, 64 insertions(+), 6 deletions(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 73476dc40bf..2e9528bb2c3 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -820,16 +820,62 @@ static uint64_t gic_ppi_pend_read(CPUARMState *env, const ARMCPRegInfo *ri)
     }
 }
 
+static uint64_t gic_ppi_vpend_to_ppend(CPUARMState *env,
+                                       uint64_t value, int reg)
+{
+    /*
+     * Given a mask of bits which are virtual PPI pending bits being
+     * changed, output the mask of bits which are to be changed in the
+     * physical PPI pending state, by adjusting them for the the timer
+     * PPI redirection.  We require that the input value has already
+     * had the bits masked out for vPPIs that are not direct-injected.
+     */
+    if (reg == 0 && (arm_hcr_el2_eff(env) & (HCR_NV | HCR_NV1)) == HCR_NV) {
+        if (arm_is_secure_below_el3(env)) {
+            /* vPPI 20 is pPPI 30; vPPI 19 is pPPI 27 */
+            if (value & (1 << 20)) {
+                value |= 1 << 30;
+            }
+            if (value & (1 << 19)) {
+                value |= 1 << 27;
+            }
+            value &= ~((1 << 19) | (1 << 20));
+        } else {
+            /* vPPI 26 is pPPI 30; vPPI 28 is pPPI 27 */
+            if (value & (1 << 26)) {
+                value |= 1 << 30;
+            }
+            if (value & (1 << 28)) {
+                value |= 1 << 27;
+            }
+            value &= ~((1 << 26) | (1 << 28));
+        }
+    }
+    return value;
+}
+
 static void gic_ppi_cpend_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                 uint64_t value)
 {
+    int reg = ri->opc2 & 1;
     /* If ICC_PPI_HMR_EL1[n].HM is 1, PEND bits are RO */
-    uint64_t hm = env->gicv5_cpuif.ppi_hm[ri->opc2 & 1];
+    uint64_t hm = env->gicv5_cpuif.ppi_hm[reg];
     value &= ~hm;
 
     if (gicv5_icv_access(env)) {
-        value &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
-        env->gicv5_cpuif.ich_ppi_pend[ri->opc2 & 1] &= ~value;
+        uint64_t dvi_mask = gic_virt_dvi_mask(env, reg);
+
+        value &= ~env->gicv5_cpuif.ich_ppi_hvi[reg];
+
+        /* Update state for non-injected virtual PPIs */
+        env->gicv5_cpuif.ich_ppi_pend[reg] &= ~(value & ~dvi_mask);
+        /* Update state for injected PPIs */
+        value &= dvi_mask;
+        value = gic_ppi_vpend_to_ppend(env, value, reg);
+        if (value) {
+            env->gicv5_cpuif.ppi_pend[reg] &= ~value;
+            gic_recalc_ppi_hppi(env);
+        }
         gic_recalc_virt_ppi_hppi(env);
     } else {
         uint64_t old = raw_read(env, ri);
@@ -841,13 +887,25 @@ static void gic_ppi_cpend_write(CPUARMState *env, const ARMCPRegInfo *ri,
 static void gic_ppi_spend_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                 uint64_t value)
 {
+    int reg = ri->opc2 & 1;
     /* If ICC_PPI_HMR_EL1[n].HM is 1, PEND bits are RO */
-    uint64_t hm = env->gicv5_cpuif.ppi_hm[ri->opc2 & 1];
+    uint64_t hm = env->gicv5_cpuif.ppi_hm[reg];
     value &= ~hm;
 
     if (gicv5_icv_access(env)) {
-        value &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
-        env->gicv5_cpuif.ich_ppi_pend[ri->opc2 & 1] |= value;
+        uint64_t dvi_mask = gic_virt_dvi_mask(env, reg);
+
+        value &= ~env->gicv5_cpuif.ich_ppi_hvi[reg];
+
+        /* Update state for non-injected virtual PPIs */
+        env->gicv5_cpuif.ich_ppi_pend[reg] |= (value & ~dvi_mask);
+        /* Update state for injected PPIs */
+        value &= dvi_mask;
+        value = gic_ppi_vpend_to_ppend(env, value, reg);
+        if (value) {
+            env->gicv5_cpuif.ppi_pend[reg] |= value;
+            gic_recalc_ppi_hppi(env);
+        }
         gic_recalc_virt_ppi_hppi(env);
     } else {
         uint64_t old = raw_read(env, ri);
-- 
2.43.0


