Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C662606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=B/YPIoyO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4j2-0003fl-Uv; Thu, 03 Dec 2026 06:11:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ip-0003YO-NY
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:32 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4in-0007no-5R
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:31 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4a2153c8525so112549545e9.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296285; x=1796901085; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=03vetp2Akzd5l1mOf0/IVLTx/mBPgE2YQA/SPdMt0HI=;
 b=B/YPIoyO71Kcdv+6yw0404SpaUeTgQnoIo5h3ovhMYGVSTUnW83O7DQwpUR2CV9ibU
 qrZQZndzySyG+/xWQBPvMfaKFZHvaQnQC6qPtKljCpcT6FlhlxtwQbcJXLWwGTELFRzq
 wFwgfYazWfVnMTmWRmHVUgMXMa2zG/C472Qag8XXI6RuMHIiwU9D6cp7d0+bwkyBNbgA
 mF0+p0tFues2tU5ohTWk/0HVGce7rWHHF2F/YMDNl1Q93hDRbCCohQzBmY8Kr1WISGR4
 rQ/2vNuJxQCXvbrHaldKjh9Pm10NquKTdRrUqRJGePTd3XIU0MCZNFqaJ/ktgUUj4nUW
 HLnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296285; x=1796901085;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=03vetp2Akzd5l1mOf0/IVLTx/mBPgE2YQA/SPdMt0HI=;
 b=Vo/6AT0uTwLBbG4jxRguqKfw2qhOsg1Ho2jjlEafSlpaEmdDm+ulBp0+c2GY11LJfr
 1kBt/jXl99lGAA4XY96MjR1m312PyUWiZwIQSXGDlZ3pHejaU2LmZke+HUlEyIwh2iwZ
 F/ZNZO+DlUQuMTq4Cy396C+4BTj61qgU5MkaHMnxkBZeMY747PTIkMLZ3a0NkOG5/CmM
 gMLkIErdEVqlLRdVHr6CO6virkhY5Np9hGK1E0ZQS1KiJKlxGNNK/mDgZq+V7q4ng8JT
 sUij0g/0dtwWNifcSRCMGhsjBXAcgartwpstT/kEm2DGpc5WoExopbqwdeG762vwT5I/
 unpA==
X-Forwarded-Encrypted: i=1;
 AL+hErEMAuDdVMVqC/GpaZWsq7D2SPnz48zfgPUeuCW9417h0MUypqVNb/rc1Bte/MW6JhIZicUO4iAAg/R0@nongnu.org
X-Gm-Message-State: APuU4Z+vxyu2dNXKZkJ4r/Jig+4uj6v7JO0fe2XZlMhywzE8Z5TRGOs9
 mq819EY42ZVWmo6uU+4t//2ByBFFmYuiZxUpSsquIUJDscaFqKIurFJmyOmxqGsIckA=
X-Gm-Gg: AZFdTZcP16XKdU0jhh6ddAear3frh9P5g4ypzkAEiFQwzMW3IHTkhuW6aZHJWdxHbg0
 Qg8zrZRH13JkyHUg65PFBNLOn7kGhyGIPuBg4TCMhhaJLiCJ3YSeIscj2B0Uq/dNWW7zUHfWRZH
 JLB49QbYtdEjPdXCUrn/DNNe+QXxpBd7bLGw0bvw3BiGk88tcPijeKdZmVcW+DNW9F3xnSeT1Hp
 6hLbJ8bPnbQG6td97dZ9qZLP+TkBB6oONDeeiHDzmHCeUti7fng4tiFcJO5r9p8Qf1HJgIT7ta3
 slvAoWsxM/kDngpN76GfIVNHEHcJ+9Jc1ucZWuUOPSk4ysNY8Q7J/E+Rfq9gQw1uT2yNjVNAbED
 DgPaUdWzFcyx5D06K3OtlLepDZQTvuGdbYB16xeEGsT+kP9ZD88AT5ksf4fz7fwkUlYQaTLcjFe
 m3HTv8AbE2CaOvBV7TvuRI0ocPUFKdlNUxPisZeeo7WnIa5tFY5qw4go6C2XskIiY0BJ6g8DetB
 jsITA1BYA+jYtcfy4DxfnVuncBYAK3lDW7+kqqJZpUCEAjuMmNJ73mszYvp7osG1y84Nx0JpL1A
 6Xpeqbc8zWgCK2zyEKHfKkjl0OnYqeTDMMUrp3zuKcoqElfxv0x47nLoD2w/XLiDUtGGNakbJMc
 g3vEIFXo2yVs0AVHiSHtYM6xg8p7L1gaO+yQ=
X-Received: by 2002:a05:600c:4e0b:b0:4bb:68f1:5bc0 with SMTP id
 5b1f17b1804b1-4bb88920967mr856690195e9.33.1796296284535; 
 Thu, 03 Dec 2026 03:11:24 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:23 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 05/77] target/arm: GICv5 cpuif: Implement ICH_PPI_{ENABLE,
 PEND, ACTIVE} regs
Date: Thu,  3 Dec 2026 11:10:06 +0000
Message-ID: <20261203111118.1380524-6-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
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
X-Spam-Status: No, score=-16.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement the ICH_PPI_ENABLERn_EL2, ICH_PPI_PENDRn_EL2 and
ICH_PPI_ACTIVERn_EL2 registers.  These are the hypervisor interface
to the underlying state of its guest's PPI interrupts.  Unlike the
ICC PPI registers, these don't have set and clear register pairs.

We mark these as ARM_CP_IO and give them a writefn, even though right
now the only thing the writefn does is a raw_write to the underlying
CPU struct field, because eventually hypervisor writes to these
registers will need to trigger recalculation of the highest priority
pending PPI and possible signalling of VIRQ.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/cpu.h             |  3 ++
 target/arm/tcg/gicv5-cpuif.c | 64 ++++++++++++++++++++++++++++++++++++
 2 files changed, 67 insertions(+)

diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index 5985e0a86e1..fc919deeaa3 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -598,6 +598,9 @@ typedef struct CPUArchState {
         GICv5PendingIrq ppi_hppi[NUM_GICV5_DOMAINS];
 
         uint64_t ich_apr_el2;
+        uint64_t ich_ppi_active[GICV5_NUM_PPIS / 64];
+        uint64_t ich_ppi_pend[GICV5_NUM_PPIS / 64];
+        uint64_t ich_ppi_enable[GICV5_NUM_PPIS / 64];
     } gicv5_cpuif;
 
     struct {
diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index a9308d8b2eb..2f9da181d58 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -463,6 +463,24 @@ static void gic_ppi_priority_write(CPUARMState *env, const ARMCPRegInfo *ri,
     gic_recalc_ppi_hppi(env);
 }
 
+static void gic_ich_ppi_enable_write(CPUARMState *env, const ARMCPRegInfo *ri,
+                                     uint64_t value)
+{
+    raw_write(env, ri, value);
+}
+
+static void gic_ich_ppi_pend_write(CPUARMState *env, const ARMCPRegInfo *ri,
+                                   uint64_t value)
+{
+    raw_write(env, ri, value);
+}
+
+static void gic_ich_ppi_active_write(CPUARMState *env, const ARMCPRegInfo *ri,
+                                     uint64_t value)
+{
+    raw_write(env, ri, value);
+}
+
 /*
  * ICC_APR_EL1 is banked and reads/writes as the version for the
  * current logical interrupt domain.
@@ -937,6 +955,52 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .accessfn = access_gicv5_ich_reg,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_apr_el2),
     },
+    {   .name = "ICH_PPI_ENABLER0_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 10, .opc2 = 2,
+        .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .nv2_redirect_offset = 0xb50,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_ppi_enable[0]),
+        .writefn = gic_ich_ppi_enable_write,
+    },
+    {   .name = "ICH_PPI_ENABLER1_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 10, .opc2 = 3,
+        .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .nv2_redirect_offset = 0xb58,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_ppi_enable[1]),
+        .writefn = gic_ich_ppi_enable_write,
+    },
+    {   .name = "ICH_PPI_PENDR0_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 10, .opc2 = 4,
+        .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_ppi_pend[0]),
+        .writefn = gic_ich_ppi_pend_write,
+    },
+    {   .name = "ICH_PPI_PENDR1_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 10, .opc2 = 5,
+        .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_ppi_pend[1]),
+        .writefn = gic_ich_ppi_pend_write,
+    },
+    {   .name = "ICH_PPI_ACTIVER0_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 10, .opc2 = 6,
+        .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .nv2_redirect_offset = 0xb30,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_ppi_active[0]),
+        .writefn = gic_ich_ppi_active_write,
+    },
+    {   .name = "ICH_PPI_ACTIVER1_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 10, .opc2 = 7,
+        .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .nv2_redirect_offset = 0xb38,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_ppi_active[1]),
+        .writefn = gic_ich_ppi_active_write,
+    },
 };
 
 void define_gicv5_cpuif_regs(ARMCPU *cpu)
-- 
2.43.0


