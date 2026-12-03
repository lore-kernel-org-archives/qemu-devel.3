Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE794606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gX0ARegq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4jK-0003ws-Ku; Thu, 03 Dec 2026 06:12:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iv-0003cI-K8
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:39 -0500
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4is-00084M-D6
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:37 -0500
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so10787574f8f.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296293; x=1796901093; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8JJSfZAGFo9c/K5M3sTC3VKV3AGJQ3OJaBsww4zakD4=;
 b=gX0ARegq/trnRvoKQq2kWynP/ZGvubv8h2rL1BVs6MsgAdGlmhP4tcBR/ZcJwwq2XC
 2qOJ+t8yVgcxudPsItDGMSwT2v2mVL1/xuoyFgYh/1fXo9Mb34XlQaLiEb60J7gRzOyF
 ysjryMnU9WELgLF7ZQBUbrgjKwiqE8Ox1TuCW4taETMR0u910IT4qOP2QDNUhRFbdSBA
 WQzYpa0pPn8CzfxR0Z/3zZjK7XFveahqCVNWwydX5fYsdF6BQwg+mmCGCSDyT/UfUpds
 gE6VDR63P3zjBFgOa5u9rYrLw1Dw3EJ6u5VM0rHDSV6FLNc6XRIZBgKpc1zn286u1/7E
 JqaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296293; x=1796901093;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8JJSfZAGFo9c/K5M3sTC3VKV3AGJQ3OJaBsww4zakD4=;
 b=PSmqR7zyugW/BEgNnx2rOMtL03pwDb0tCizmOiktC03WkDZNm5ZLuD4Vs7JKosiDY2
 y8kLOssgDOCllpD8mze2cnt3vPWRWm9eBi+g9yfBW6GPgMyg4/GrPEo1hNZTaRP8343K
 62LtoWh+K+l/IuPMCOoc1gZzV7Ea2k06S251WhN4qs0QBQeMz1fDb34F9Ncgw+p2y6x9
 9GEDKVtPe3SBxastq/4D7ze/PSbpom0rHVTvpkjAz/zaB+4hPp+zCLWj7iBGHsdHUog7
 RfHfwDBl3cGmBNG88zx2nc75Imt5Ev3f767UCc2VEQOEohoBHGsqsyp1ZSPWohwDvpU5
 hANQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFsMwyg2dbHDbNRdLMGEJAAbsKp+25M33MPej1cEEFzmSs5LughRmj+qldqFI/pVNL8BmBdYninC6N3@nongnu.org
X-Gm-Message-State: APuU4Z/0ZqH4T4aNEti1vOAa22V5Yl69oGgvKgG0ABQ3tSXgCsdc3+3D
 qjQKrr1iXaymEGLe1LMwUvlLs07RzH/9NUwKJMAwTBlY8fEvfPBntjT6DY3bDTAFLAEi9dTAWJg
 Nw2U/
X-Gm-Gg: AZFdTZeqn3UtZh30eKTIX+t0vPp3iLnP9hK/ngC3sFws3Sq41LOEJM/2ewqwTMgLN42
 22uxr5ZHI08dcHWmb6m3kwnnIOysaYs87NQ3Xoo3wV7G90GI9LYqNdUffkFohKEW+K/vheV8YmG
 yoDgHohwPNJ/DvejvLRMCBizj/LVa9YHIAdLE1cVylmaISPP+Cdf+3jNGb/fBBnkfjHjKNOAjnQ
 B0j2sFXrh9elcrBnFYClnkFjMtQMf5JYcLPSeG9jBlMEDudzEIbjo+idfYmaoXlTj25xIuD1dvL
 Jl915WSLqgF40vFGnLc20TivxysCAU5fwKcd/Hxba8+WL5EyKQrILGbdGVTvh87envgFXZhZi9u
 FYoD7TOEnjlgKNqOhvQXtqH2BdqT5b1g4RAIO8VcVhPda5svbcpkrZpRsKrs4cWI20R4MjX4f4w
 FHYVyx+OivRUrrPByAbHo78VpD0vDZfhk0LGLVFEu+l0jb+NpMMCsvNnrtXMjp3tugTBRn5HV6I
 Kyowxg9D2rCmUYUjtos+3KiLnGv3Ny3A3WZZIdzklwADRiCHNyEfdpDp52ibu4Rsp6iJGy1JV0w
 o4LYaaBohe6WVY3jUC3q8pyPV78QeFbMrkBNNgHrxdhsE1wMJLiNhtFtLOP3TZc5PDnatilPKPl
 jKaeMvVOhH9hB2xEClDpdJC6ZS9JnUfAlPg==
X-Received: by 2002:adf:e9cb:0:b0:4aa:f018:e063 with SMTP id
 ffacd0b85a97d-4abb225e922mr61663672f8f.24.1796296292988; 
 Thu, 03 Dec 2026 03:11:32 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:32 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 13/77] target/arm: GICv5 cpuif: Implement
 ICH_PPI_HVIR<n>_EL2
Date: Thu,  3 Dec 2026 11:10:14 +0000
Message-ID: <20261203111118.1380524-14-peter.maydell@linaro.org>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ICH_PPI_HVIR<n>_EL2 registers allow a hypervisor to hide a PPI
from the virtual interrupt domain.  When the bit is set, direct reads
and writes to ICV register fields for that PPI are RAZ/WI.

As we haven't yet implemented the ICV accesses, all we need to
implement here is the cpreg and its backing storage.  We will then be
able to test the DVI bits in the functions that add ICV read and
write handling. We give the register a writefn because eventually
it will need to trigger a recalculation of the virtual PPI HPPI.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/cpu.h             |  1 +
 target/arm/tcg/gicv5-cpuif.c | 22 ++++++++++++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index 6db66c67362..90768300d55 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -602,6 +602,7 @@ typedef struct CPUArchState {
         uint64_t ich_apr_el2;
         uint64_t ich_vctlr_el2;
         uint64_t ich_vmcr_el2;
+        uint64_t ich_ppi_hvi[GICV5_NUM_PPIS / 64];
         uint64_t ich_ppi_active[GICV5_NUM_PPIS / 64];
         uint64_t ich_ppi_pend[GICV5_NUM_PPIS / 64];
         uint64_t ich_ppi_enable[GICV5_NUM_PPIS / 64];
diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 89b50cf1165..e012bd76897 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -493,6 +493,12 @@ static void gic_ich_ppi_dvi_write(CPUARMState *env, const ARMCPRegInfo *ri,
     raw_write(env, ri, value);
 }
 
+static void gic_ich_ppi_hvi_write(CPUARMState *env, const ARMCPRegInfo *ri,
+                                  uint64_t value)
+{
+    raw_write(env, ri, value);
+}
+
 static void gic_ich_vctlr_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                 uint64_t value)
 {
@@ -1002,6 +1008,22 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .writefn = gic_icc_pcr_el1_write,
         .resetfn = gic_icc_pcr_el1_reset,
     },
+    {   .name = "ICH_PPI_HVIR0_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 7, .opc2 = 0,
+        .access = PL2_RW, .type =  ARM_CP_IO | ARM_CP_NO_RAW,
+        .nv2_redirect_offset = 0xc00,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_ppi_hvi[0]),
+        .writefn = gic_ich_ppi_hvi_write,
+    },
+    {   .name = "ICH_PPI_HVIR1_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 7, .opc2 = 1,
+        .access = PL2_RW, .type =  ARM_CP_IO | ARM_CP_NO_RAW,
+        .nv2_redirect_offset = 0xc00,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_ppi_hvi[1]),
+        .writefn = gic_ich_ppi_hvi_write,
+    },
     {   .name = "ICH_APR_EL2", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 8, .opc2 = 4,
         .access = PL2_RW, .type = ARM_CP_NO_RAW,
-- 
2.43.0


