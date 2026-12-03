Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F47606A337
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Uin7tNK3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4jW-0003z4-9z; Thu, 03 Dec 2026 06:12:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4j3-0003iU-Em
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:45 -0500
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iz-00087d-Mo
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:43 -0500
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-492f0a1b685so10296306f8f.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296300; x=1796901100; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hu0cVsiRsNPHS1+G90Pfbmsqyku3yHR75baQAhYJPdY=;
 b=Uin7tNK3KxYAsHhNMRmxz/MYurppM7UnuwzO1ouI5bkttOQm191jWN/lyLcl0pFFct
 +KsMB7kyvPK1stnVnsksCvTXvjg5PzZi1Q3tklEsKKR3D1A9ilw9Yj36BoTMLk9rlsY+
 52qtbjr3076J+Rk5aSvTpLppqFC2wXGevs6T4dXPrFcfAAWAYEwCCI/+2DZGaY5xZFsG
 3c6qEe18HmwLKVYu7hhihnijx2K4WzC7G2PGdbGiQpSahj7pdGkrUIdjCBQLAccMSa3S
 w5a5ZxcxISuU4/HEsKa4faU3wwq9LAu6JxzzHrOYiCT431XxGuFdAT3Yge/46rHnLZZn
 dyLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296300; x=1796901100;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hu0cVsiRsNPHS1+G90Pfbmsqyku3yHR75baQAhYJPdY=;
 b=jUvHzQuvvIo34oWAUktgK7+e7fPde+wIfVVNMcT9/u0sNh3dKCm7olcpqDSHU38E8r
 a7QGx7YduSZJcv/h5PI0NFyQHNZ5VkX6AG7FM+WxXUtjetQaEMbhKf08W87eMusA06o/
 rcT596e6t5zs+0LAjpWJ0snThtiMj/nZ6hNaz/2vP19/aMspZFRz+0I88vAGZm6sfD59
 F1afv0TbPmD70XccsKJO+O9Pml77NSwZOMH8Fbgs9xQyTDXPxUC8SeIULoh5Ge0nYe8d
 vBK/Gukn0edtDNTpN0sediFj0087ULEHj8BWUnmdML975VrIioiSSb8UNpPta91rcit6
 +1pw==
X-Forwarded-Encrypted: i=1;
 AL+hErHpKMdYHHZj+31o/4ukuUH39xRVEmR+Szp5I2nYyCzamPuSSopSfbyf1aePljPQk1LmNqPcu12QHzs4@nongnu.org
X-Gm-Message-State: APuU4Z8sAAVzEDL3R4e5JGhzEM7V4GrpR3kfaAr0TVZH09b9RWBy4zP/
 pFfxCvV6zu8ci4SeW/WaqqgBGhulQfdqtoK4Jw5JZS1CTOkefSeaqWNSnqqpzyK+Ayw=
X-Gm-Gg: AZFdTZcdR/vOmG+Grd+iH3HIhfgc/hVgJI3iCLZLbnWpMzeUc/4nL+qWRA/eNZHOatj
 v6zydmwSoTdVKbmo0rcu/amic4IB0QQQoGFSFy3wVbxVb9Og8a+3fNAxgw1ocNeavPxO02pur6N
 XkTzuwLkVwcS8BOCzCZdn9KW+zJH4xlO+JQJlw49nJ7XqBlX2qOju9lzQS6WJMXafMLPcH+mEIb
 Lyf5Woa3XsvmHA/70H0pzzibvtDZWpp6LnDLqXbJOcwwV8uAAlC7qH0z4BbEHm3gOaqO6TvjIZ0
 vGsAacK9GZup5UtFso4hPcU1K3xgVBvgFhrvNciBZLwQTAdV2SJjmAw0lR4a9WtOFE89PkM1WNH
 IbezAw9nDrmL2lA1aR2GI2pegPzRzFeQgn9v+A7xqP48Tyb8NCwpaPwfRHKDmhkVN6f8/VWgqCG
 ETxXDrhOFp7N0qeVI8O6/W58gEb7KvLiLYPXBokQuvfq8HYk0LV9Y5UaFXIu6J0cVg5vnLke7ve
 ABQT8bhAioBQyJfX5GciVeVeTObGFfbV3WsVTbxp1UqPIGNaYQN20Lag96K640Y1H9ei81rnedC
 LN+weBT1/F/w9b5cwlhZOvo6735H5Zs8X2x/iSjeVVE2ZKPHE7CX9U+6ubCQJDxcIHy3LmcKh7t
 f8s0JEk/JUt0/jhRZBgAA/KMpsRA7NWo9rvE9wrz9pt32uCeXfw6PS0w=
X-Received: by 2002:a5d:584f:0:b0:4b9:8ac3:f5fa with SMTP id
 ffacd0b85a97d-4b98ac3f6d5mr52823710f8f.48.1796296300122; 
 Thu, 03 Dec 2026 03:11:40 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:39 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 20/77] target/arm: GICv5 cpuif: Implement
 ICV_PPI_CACTIVER<n>_EL1, ICV_PPI_SACTIVER<n>_EL1
Date: Thu,  3 Dec 2026 11:10:21 +0000
Message-ID: <20261203111118.1380524-21-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x429.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement the redirection of ICC_PPI_CACTIVER<n>_EL1 and
ICC_PPI_SACTIVER<n>_EL1 to the virtual ICV_ versions of these
registers.  The underlying state here is held in
ICH_PPI_ACTIVER<n>_EL2, but the inner-guest facing view has set/clear
semantics.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 38 ++++++++++++++++++++++++++++++------
 1 file changed, 32 insertions(+), 6 deletions(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 075dd069553..fe77dd9f5cf 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -442,20 +442,42 @@ static uint64_t gic_ppi_hmr_read(CPUARMState *env, const ARMCPRegInfo *ri)
     return value;
 }
 
+static uint64_t gic_ppi_active_read(CPUARMState *env, const ARMCPRegInfo *ri)
+{
+    if (gicv5_icv_access(env)) {
+        uint64_t value = env->gicv5_cpuif.ich_ppi_active[ri->opc2 & 1];
+
+        value &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
+        return value;
+    } else {
+        return raw_read(env, ri);
+    }
+}
+
 static void gic_ppi_cactive_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                   uint64_t value)
 {
-    uint64_t old = raw_read(env, ri);
-    raw_write(env, ri, old & ~value);
-    gic_recalc_ppi_hppi(env);
+    if (gicv5_icv_access(env)) {
+        value &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
+        env->gicv5_cpuif.ich_ppi_active[ri->opc2 & 1] &= ~value;
+    } else {
+        uint64_t old = raw_read(env, ri);
+        raw_write(env, ri, old & ~value);
+        gic_recalc_ppi_hppi(env);
+    }
 }
 
 static void gic_ppi_sactive_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                   uint64_t value)
 {
-    uint64_t old = raw_read(env, ri);
-    raw_write(env, ri, old | value);
-    gic_recalc_ppi_hppi(env);
+    if (gicv5_icv_access(env)) {
+        value &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
+        env->gicv5_cpuif.ich_ppi_active[ri->opc2 & 1] |= value;
+    } else {
+        uint64_t old = raw_read(env, ri);
+        raw_write(env, ri, old | value);
+        gic_recalc_ppi_hppi(env);
+    }
 }
 
 static void gic_ppi_cpend_write(CPUARMState *env, const ARMCPRegInfo *ri,
@@ -1043,6 +1065,7 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .access = PL1_RW, .type = ARM_CP_ALIAS | ARM_CP_IO | ARM_CP_NO_RAW,
         .fgt = FGT_ICC_PPI_ACTIVERN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_active[0]),
+        .readfn = gic_ppi_active_read,
         .writefn = gic_ppi_cactive_write,
     },
     {   .name = "ICC_PPI_CACTIVER1_EL1", .state = ARM_CP_STATE_AA64,
@@ -1050,6 +1073,7 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .access = PL1_RW, .type = ARM_CP_ALIAS | ARM_CP_IO | ARM_CP_NO_RAW,
         .fgt = FGT_ICC_PPI_ACTIVERN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_active[1]),
+        .readfn = gic_ppi_active_read,
         .writefn = gic_ppi_cactive_write,
     },
     {   .name = "ICC_PPI_SACTIVER0_EL1", .state = ARM_CP_STATE_AA64,
@@ -1057,6 +1081,7 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .access = PL1_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
         .fgt = FGT_ICC_PPI_ACTIVERN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_active[0]),
+        .readfn = gic_ppi_active_read,
         .writefn = gic_ppi_sactive_write,
     },
     {   .name = "ICC_PPI_SACTIVER1_EL1", .state = ARM_CP_STATE_AA64,
@@ -1064,6 +1089,7 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .access = PL1_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
         .fgt = FGT_ICC_PPI_ACTIVERN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_active[1]),
+        .readfn = gic_ppi_active_read,
         .writefn = gic_ppi_sactive_write,
     },
     {   .name = "ICC_PPI_HMR0_EL1", .state = ARM_CP_STATE_AA64,
-- 
2.43.0


