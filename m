Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B57606A336
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JxVoutQS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4lg-00014z-QF; Thu, 03 Dec 2026 06:14:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jY-00040g-KM
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:19 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jT-0000yL-HC
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:16 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso23078735e9.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296318; x=1796901118; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=i355ULRlG2Ec4vb+ydnu7us/x9+5ZBWSh1P1og30Ljw=;
 b=JxVoutQSexvD3G4e6cwdQht6Uq65dalrK2P+ZaNCUMWpSUHNXVYRtfImBmXdx1BPRP
 MPvdR1Wkm97v5XETBFbLW7TNMjUUsEI9hqsnjAGiOlL3RppIpnjUHACeN2EHhJk11Bik
 eo+XTFLW+i6R+kxcFNOL+Q1hr66Udt1zvVJrLyjDBlUjQOzl3S9eUUdHahDbQjfvNrwY
 MSjVG7pWTQ33BWzIb9Q5Wk2GRWYu8Gjzflhn5Wy/p/JRYfMhBZ0clyaB4eiEdrKolp/m
 mJpumXxHpcQGunjHBKB6H0DOOH8oZZ7HW0HO34lzmOScFNBY/59qD7YJ4sRtPqrbW7uN
 p1rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296318; x=1796901118;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=i355ULRlG2Ec4vb+ydnu7us/x9+5ZBWSh1P1og30Ljw=;
 b=vjSEwIz/SR75dtS8kAogDXl4aqdoFF+lNQ6adyV4REpHa5G1temqBz6vCOeK0fD+1p
 uK8RLtKzcUCmFdbQqRlp5MM0g8bRxwdn8ujKfTrTYqqZKO0C6/OT9Ks2nD6N6cPVPTWr
 oSwblGxWjLTdaCDh8e8OfU42kDaEpg5I312mdad6bLW9xfU6EKt2fY8DgJ4LNdEcmKMc
 hSkvYBuoDL6LIowjalHJF7nsgTNLOEE8TktzkGGOCs8Lk+GvOHsH3u+ty/HcUoKLBt9u
 +kB1P0wVn9IpF1R7FwLx2De6yp6Hxmp38aaWLizWbozgZKTx/gwZan8VSbeQcBg6Yp9h
 TExg==
X-Forwarded-Encrypted: i=1;
 AL+hErF+lbYI4B8g3s6t0kt5+vgrfYJzkdhqqJz/MaLJyZvi5qCLbgSMNJuUJBH9ik17rxZxZYjyIJM2YVN1@nongnu.org
X-Gm-Message-State: APuU4Z+itAEi77sZzMXg0Wh3xRdjUW9UIeyzwaX2akSAXG/asu7zo9L6
 Rwl8DA5cDoDqM6S0DH8yiFJ6D15xZqcN1AI4o6rL9eCA4YSSoD7MxTrgEI+hPfWPetdlh2vfFQy
 onjW9
X-Gm-Gg: AZFdTZcSZvcnR2yTJArTAVjQlRlu0H8ar3YqrU2x7PHDms6SliJCa4Rpd5PAMJZo7qV
 VjZO99x/lnMQEmVFnZpyltwrRL2xyaTp6cEsypEiZM9B5Fs5fgvLO8Er+UNLR5/fjDMCGIuGto6
 0bavyT3DbbDZwMw7tKDTbj9zZyHRgT40JX2fyw0aRRaBMoU2RXFGO2aEvdniFN1uHcbstHyfAOj
 hNXUf/vXuW4SAzmKCp1LbJxau543g3e/7bRqWX6z0WKfZmmU26xvM/8m3wIkteTTp8/rr+d8rSH
 LI2CzJ7tN7YYWawNOPUuHkAYY4bv9/72M8G7CyYPsTUwmvowFC55hw0QOJgq1FVInoLVw4JYbkX
 sTxFZNcNmUCiQWw8LCCSIyCJVbputNF16w3mpf+Zg/TEPAJS+myPq5C8Mg3Ox9jG3YKUOulsgaQ
 T3ewHwTqJI+h7wHciHdhHQPPZIfiQCPD3jLesQ4btAj2vadRpqp6rE4h9sz1er9zrWqDxttWNnD
 WIt8tmkkVEgJC4WNXPSrq8CNeSJdd6HeVW3WZRUQSKx8uyeel1756WXlhmMH7gcuNcu/X1Uc64Y
 60kvqo0ao6NiLr/m9DBByvkYNssj/So3W2sBehcM290Fh+BGM7LaKD72NJzLKoZuQLXqzNnWQSt
 whxfZCKpZOIuvqUGOm9+k8RdCBT+I5uOryo0=
X-Received: by 2002:a05:600c:1546:b0:4a1:fc98:1cb1 with SMTP id
 5b1f17b1804b1-4bb887c2cb0mr928433785e9.2.1796296318653; 
 Thu, 03 Dec 2026 03:11:58 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:57 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 37/77] target/arm: GICv5 cpuif: Handle injected PPIs in
 GICR CDIA
Date: Thu,  3 Dec 2026 11:10:38 +0000
Message-ID: <20261203111118.1380524-38-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x335.google.com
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

When GICR CDIA for the virtual interrupt domain acknowledges an edge
handling-mode interrupt, it causes it to no longer be pending.  If
this is a PPI which is being direct-injected, we need to update the
physical PPI pending state, not the virtual state.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 2e9528bb2c3..6b667b5729f 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -1322,6 +1322,27 @@ static bool gic_hppi_is_nmi(CPUARMState *env, GICv5PendingIrq hppi,
     return hppi.prio == 0 && arm_sctlr(env, arm_current_el(env)) & SCTLR_NMI;
 }
 
+static void gic_clear_vppi_pending(CPUARMState *env, uint32_t ppireg,
+                                   uint64_t ppibit)
+{
+    /*
+     * Mark the specified virtual PPI as no longer pending.  ppireg is
+     * the PPI register index (0 or 1) and ppibit is a mask with
+     * exactly 1 bit set in it.
+     */
+    uint64_t dvi_mask = gic_virt_dvi_mask(env, ppireg);
+
+    if (!(dvi_mask & ppibit)) {
+        /* Easy case: vPPI not direct injected */
+        env->gicv5_cpuif.ich_ppi_pend[ppireg] &= ~ppibit;
+        return;
+    }
+    /* vPPI is direct-injected: unpend the physical PPI */
+    ppibit = gic_ppi_vpend_to_ppend(env, ppibit, ppireg);
+    env->gicv5_cpuif.ppi_pend[ppireg] &= ~ppibit;
+    gic_recalc_ppi_hppi(env);
+}
+
 static uint64_t gicr_cdia_read(CPUARMState *env, const ARMCPRegInfo *ri)
 {
     /* Acknowledge HPPI in the current interrupt domain */
@@ -1386,7 +1407,7 @@ static uint64_t gicr_cdia_read(CPUARMState *env, const ARMCPRegInfo *ri)
             env->gicv5_cpuif.ich_ppi_active[ppireg] |= ppibit;
             if (hm_edge) {
                 /* handling mode is Edge: clear pending */
-                env->gicv5_cpuif.ich_ppi_pend[ppireg] &= ~ppibit;
+                gic_clear_vppi_pending(env, ppireg, ppibit);
             }
             gic_recalc_virt_ppi_hppi(env);
         } else {
-- 
2.43.0


