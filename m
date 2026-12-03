Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60818606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:52:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Uj1Ybz3p
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4jM-0003xL-Pb; Thu, 03 Dec 2026 06:12:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4it-0003bl-Om
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:39 -0500
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ip-0007xw-El
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:35 -0500
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so12706145f8f.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296289; x=1796901089; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bXdBxKjMKZxmHyclnGNhoWJfHDQtXQtwqaX7EyqmEFU=;
 b=Uj1Ybz3pe/oFA5IXR+FvJQHW8h0O5dX2ag8ozyhp9XLLWHy+Kkmh4qkP7ROnkpE6Bb
 T0uuHlsO/d86St5XtkRWGPli+bGRg3VKKjcnvJGcBTHCtgrNzXDP68ox63WFEOSi10Vw
 I/WONJdaobJ5Re5WcqKj3MylPYMreiIWuG2sCAv/3yq76ziBSNPfW6RwftGrjb29WsoV
 uZX0nKtP+uA+DKMI5LOgShT+ctDeviO8fmm+DEDWody4VrrL+1TuAGyEK/vI5i1zdIk5
 bPcgRT7nLp7MsDiR6dqfT4MLprEVfE4xXeY2zxHZnsPZopR9MVS36aKot/dici5VCB++
 ktUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296289; x=1796901089;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bXdBxKjMKZxmHyclnGNhoWJfHDQtXQtwqaX7EyqmEFU=;
 b=ZnrmrJ4lYbYhqTOF+U6U/6UUWmWUkdd1e83GrTang4BeLleEdmxyfQVmO7/6HiLu4P
 zPlSbvpuVawGxxkzxpymRHHjEgRi4hL9zNMB0wiM0NLhxHmxhocuqUNolIhM25Phbfox
 PkhO99ic5EDGbJmMw2LUVuymDQRGoh9Jt/VC4jJbTWwS2aQIGNlmYrOHFwmyBGT6Ac5w
 QXdanDFScJaVAuPOJ41/eO1k+MjPhVc6CUNR6xS9BfMIaK5KRiYF436o61zlMWng1u8L
 WDt8OX9YvgiqIBs5Om2z8NL8+FA6OAhbn6xxSnUXHu8+e1NNN6zV2TX3BUh+FSoB9PVy
 Wr3g==
X-Forwarded-Encrypted: i=1;
 AL+hErGEDReKpyaQ1XO6bdrJx9g99f+slTc2/VtzpQPNTWyWjhVSbRswh5McD+mPSRKtzEiNMSGAVmFo9aPD@nongnu.org
X-Gm-Message-State: APuU4Z8KsXq/ptLHm+yFIiYiswzV9c5P7iDbu0pvmu3nmTOWfJuKpbO0
 woBZOAe72vXnddXv9LNX3u7EcDMqtljWtJrTfVtxKpwNwL940CMq4FPKIVkC18We7ak=
X-Gm-Gg: AZFdTZefGNnlzAbEePmrGhHbSZzFPF+2TP+m4r7AAe1765lMMUa+TNvJy3sBBo0TqQa
 R2KhLAHGxKhIIYY7BIG6DXiETqYvG0yNJXaNghkpp/lqw6fr9nTJMifNhtOtBHIVnTTlcTdLzSP
 p3fdwkU6ngK2qvZslsQWsMiBwFJnmF7IpfxMqREKgraAF2zCHA5V9cSB6cMo540nrOLSMdBlScC
 xihk+K0QsvADi2GSzhUAw5+U9Msvlj71WHX74gQoxEAcymdwlwWaLmYogPZhAgxh3NscZJHZYKk
 OShrH3msPQpY+tMDW6waxsMRpiN/mFAdo8/tJMXWwkzLmQSUkAO5nqIHTP1KVkC7HtF4b0lfTeJ
 A0WHMT1itvrssSdRYiQxaYK25ykGvGNL2nVTsEh/joOWTM3yQiyGSFFA/w/2nXMOb7T+9mgpJdr
 YbAe9RmntVS3HR02sqqvU+ebk/u6V5GXtubn/i2Hf4HL9m1y6vxIsF8gAfFTTDxVgMpjE+pC8Qx
 OEIXYIXAyu7HjRFXgO9agw365lknWu+IKFdlx6bk2XU+0AdcnMBs5PmfeUc1xLSGVckzCiao5F/
 A5/4Ff8DJ+Ue63KHeSVm5LYA93+kIZ2YlLdDX2zKfNPGZ9FD1CJBOgei4ovWjvP36I5NORflHLe
 dH2DDQ0URdM7NFqLUxOxqo7r6PuvqDE0EBA==
X-Received: by 2002:a05:6000:22c5:b0:4a6:5a2a:f4c4 with SMTP id
 ffacd0b85a97d-4b9aa3c6189mr59300332f8f.37.1796296289167; 
 Thu, 03 Dec 2026 03:11:29 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:28 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 09/77] target/arm: GICv5 cpuif: Implement GIC fine-grained
 trap registers
Date: Thu,  3 Dec 2026 11:10:10 +0000
Message-ID: <20261203111118.1380524-10-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x435.google.com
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

The GICv5 cpu interface includes a set of fine-grained trap registers
which allow a hypervisor to trap guest accesses to the various GIC
cpu interface registers and instructions.  We implement this using
the existing fine-grained-trap mechanism.

This commit provides the definitions of the FGT register bits and the
registers themselves; we will mark up the cpreg definitions with the
fgt trap information in the following commit.

Note that because FGWTE3 has only write-traps and the indexes into
fgt_read[] and fgt_write[] have to line up, we leave a gap in the
fgt_read[] array for the unused slot.  We could have moved FGTWE3 to
the end of the array, since the array location isn't encoded in the
migration stream, but that only saves us 8 bytes in the CPU struct
size and leaves the possibility that we forget about the need to
align the read/write indexes next time we add an FGT feature.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/cpregs.h          | 85 +++++++++++++++++++++++++++++++++++-
 target/arm/cpu.h             | 10 +++--
 target/arm/tcg/gicv5-cpuif.c | 22 ++++++++++
 3 files changed, 111 insertions(+), 6 deletions(-)

diff --git a/target/arm/cpregs.h b/target/arm/cpregs.h
index ce651a4faa6..e46c8c979e1 100644
--- a/target/arm/cpregs.h
+++ b/target/arm/cpregs.h
@@ -389,12 +389,16 @@ typedef enum CPAccessResult {
 /* Indexes into fgt_read[] */
 #define FGTREG_HFGRTR 0
 #define FGTREG_HDFGRTR 1
-/* Indexes into fgt_write[] */
+/* 2 unused: FGWTE3 doesn't have read-traps */
+#define FGTREG_ICH_HFGRTR 3 /* GICv5 */
+/* Indexes into fgt_write[]; these must align with the fgt_read[] ones */
 #define FGTREG_HFGWTR 0
 #define FGTREG_HDFGWTR 1
 #define FGTREG_FGWTE3 2
-/* Indexes into fgt_exec[] */
+#define FGTREG_ICH_HFGWTR 3 /* GICv5 */
+/* Indexes into fgt_exec[] (these don't have to line up with read/write) */
 #define FGTREG_HFGITR 0
+#define FGTREG_ICH_HFGITR 1 /* GICv5 */
 
 FIELD(HFGRTR_EL2, AFSR0_EL1, 0, 1)
 FIELD(HFGRTR_EL2, AFSR1_EL1, 1, 1)
@@ -720,6 +724,45 @@ FIELD(FGWTE3_EL3, TTBR0_EL3, 20, 1)
 FIELD(FGWTE3_EL3, VBAR_EL3, 21, 1)
 FIELD(FGWTE3_EL3, GPCBW_EL3, 22, 1)
 
+/* These are the GICv5 fine-grained trap registers */
+FIELD(ICH_HFGRTR_EL2, ICC_APR_EL1, 0, 1)
+FIELD(ICH_HFGRTR_EL2, ICC_IDRN_EL1, 1, 1)
+FIELD(ICH_HFGRTR_EL2, ICC_CR0_EL1, 2, 1)
+/* Bit 3 is RES1 */
+FIELD(ICH_HFGRTR_EL2, ICC_HPPIR_EL1, 4, 1)
+FIELD(ICH_HFGRTR_EL2, ICC_PCR_EL1, 5, 1)
+FIELD(ICH_HFGRTR_EL2, ICC_ICSR_EL1, 6, 1)
+FIELD(ICH_HFGRTR_EL2, ICC_IAFFIDR_EL1, 7, 1)
+FIELD(ICH_HFGRTR_EL2, ICC_PPI_HMRN_EL1, 16, 1)
+FIELD(ICH_HFGRTR_EL2, ICC_PPI_ENABLERN_EL1, 17, 1)
+FIELD(ICH_HFGRTR_EL2, ICC_PPI_PENDRN_EL1, 18, 1)
+FIELD(ICH_HFGRTR_EL2, ICC_PPI_PRIORITYRN_EL1, 19, 1)
+FIELD(ICH_HFGRTR_EL2, ICC_PPI_ACTIVERN_EL1, 20, 1)
+/* All RES1 bits in this register */
+#define ICH_HFGRTR_EL2_RES1_MASK (1 << 3)
+
+/* Matches ICH_HFGRTR_EL2, but bits for RO regs are RES0 */
+FIELD(ICH_HFGWTR_EL2, ICC_APR_EL1, 0, 1)
+FIELD(ICH_HFGWTR_EL2, ICC_CR0_EL1, 2, 1)
+FIELD(ICH_HFGWTR_EL2, ICC_PCR_EL1, 5, 1)
+FIELD(ICH_HFGWTR_EL2, ICC_ICSR_EL1, 6, 1)
+FIELD(ICH_HFGWTR_EL2, ICC_PPI_ENABLERN_EL1, 17, 1)
+FIELD(ICH_HFGWTR_EL2, ICC_PPI_PENDRN_EL1, 18, 1)
+FIELD(ICH_HFGWTR_EL2, ICC_PPI_PRIORITYRN_EL1, 19, 1)
+FIELD(ICH_HFGWTR_EL2, ICC_PPI_ACTIVERN_EL1, 20, 1)
+
+FIELD(ICH_HFGITR_EL2, GICCDEN, 0, 1);
+FIELD(ICH_HFGITR_EL2, GICCDDIS, 1, 1);
+FIELD(ICH_HFGITR_EL2, GICCDPRI, 2, 1);
+FIELD(ICH_HFGITR_EL2, GICCDAFF, 3, 1);
+FIELD(ICH_HFGITR_EL2, GICCDPEND, 4, 1);
+FIELD(ICH_HFGITR_EL2, GICCDRCFG, 5, 1);
+FIELD(ICH_HFGITR_EL2, GICCDHM, 6, 1);
+FIELD(ICH_HFGITR_EL2, GICCDEOI, 7, 1);
+FIELD(ICH_HFGITR_EL2, GICCDDI, 8, 1);
+FIELD(ICH_HFGITR_EL2, GICRCDIA, 9, 1);
+FIELD(ICH_HFGITR_EL2, GICRCDNMIA, 10, 1);
+
 FIELD(FGT, NXS, 13, 1) /* Honour HCR_EL2.FGTnXS to suppress FGT */
 /* Which fine-grained trap bit register to check, if any */
 FIELD(FGT, TYPE, 10, 3)
@@ -798,6 +841,9 @@ typedef enum FGTBit {
     FGT_HDFGWTR = FGT_W | (FGTREG_HDFGWTR << R_FGT_IDX_SHIFT),
     FGT_HFGITR = FGT_EXEC | (FGTREG_HFGITR << R_FGT_IDX_SHIFT),
     FGT_FGWTE3 = FGT_W | (FGTREG_FGWTE3 << R_FGT_IDX_SHIFT),
+    FGT_ICH_HFGRTR = FGT_RW | (FGTREG_ICH_HFGRTR << R_FGT_IDX_SHIFT),
+    FGT_ICH_HFGWTR = FGT_W | (FGTREG_ICH_HFGWTR << R_FGT_IDX_SHIFT),
+    FGT_ICH_HFGITR = FGT_EXEC | (FGTREG_ICH_HFGITR << R_FGT_IDX_SHIFT),
 
     /* Trap bits in HFGRTR_EL2 / HFGWTR_EL2, starting from bit 0. */
     DO_BIT(HFGRTR, AFSR0_EL1),
@@ -955,6 +1001,41 @@ typedef enum FGTBit {
     DO_EL3_BIT(FGWTE3, TTBR0_EL3),
     DO_EL3_BIT(FGWTE3, VBAR_EL3),
     DO_EL3_BIT(FGWTE3, GPCBW_EL3),
+
+    /*
+     * Trap bits in ICH_HFGRTR_EL2 / ICH_HFGWTR_EL2, starting from bit 0.
+     * These are all "trap on 0, don't trap on 1" and don't follow the
+     * "name starts with 'n' if sense is reversed" convention of the
+     * main FEAT_FGT registers.
+     */
+    DO_REV_BIT(ICH_HFGRTR, ICC_APR_EL1),
+    DO_REV_BIT(ICH_HFGRTR, ICC_IDRN_EL1),
+    DO_REV_BIT(ICH_HFGRTR, ICC_CR0_EL1),
+    DO_REV_BIT(ICH_HFGRTR, ICC_HPPIR_EL1),
+    DO_REV_BIT(ICH_HFGRTR, ICC_PCR_EL1),
+    DO_REV_BIT(ICH_HFGRTR, ICC_ICSR_EL1),
+    DO_REV_BIT(ICH_HFGRTR, ICC_IAFFIDR_EL1),
+    DO_REV_BIT(ICH_HFGRTR, ICC_PPI_HMRN_EL1),
+    DO_REV_BIT(ICH_HFGRTR, ICC_PPI_ENABLERN_EL1),
+    DO_REV_BIT(ICH_HFGRTR, ICC_PPI_PENDRN_EL1),
+    DO_REV_BIT(ICH_HFGRTR, ICC_PPI_PRIORITYRN_EL1),
+    DO_REV_BIT(ICH_HFGRTR, ICC_PPI_ACTIVERN_EL1),
+
+    /*
+     * Trap bits in ICH_HFGITR_EL2, starting from bit 0.  These also
+     * are all "trap on 0".
+     */
+    DO_REV_BIT(ICH_HFGITR, GICCDEN),
+    DO_REV_BIT(ICH_HFGITR, GICCDDIS),
+    DO_REV_BIT(ICH_HFGITR, GICCDPRI),
+    DO_REV_BIT(ICH_HFGITR, GICCDAFF),
+    DO_REV_BIT(ICH_HFGITR, GICCDPEND),
+    DO_REV_BIT(ICH_HFGITR, GICCDRCFG),
+    DO_REV_BIT(ICH_HFGITR, GICCDHM),
+    DO_REV_BIT(ICH_HFGITR, GICCDEOI),
+    DO_REV_BIT(ICH_HFGITR, GICCDDI),
+    DO_REV_BIT(ICH_HFGITR, GICRCDIA),
+    DO_REV_BIT(ICH_HFGITR, GICRCDNMIA),
 } FGTBit;
 
 #undef DO_BIT
diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index 5e52d552a8a..6db66c67362 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -552,11 +552,13 @@ typedef struct CPUArchState {
          * Fine-Grained Trap registers. We store these as arrays so the
          * access checking code doesn't have to manually select
          * HFGRTR_EL2 vs HFDFGRTR_EL2 etc when looking up the bit to test.
-         * FEAT_FGT2 will add more elements to these arrays.
+         * These include the trap registers for all features which have
+         * FGT-style trapping: FEAT_FGT, FEAT_FGWTE3. GICv5, and (when we
+         * implement it) FEAT_FGT2.
          */
-        uint64_t fgt_read[2]; /* HFGRTR, HDFGRTR */
-        uint64_t fgt_write[3]; /* HFGWTR, HDFGWTR, FGWTE3 */
-        uint64_t fgt_exec[1]; /* HFGITR */
+        uint64_t fgt_read[4]; /* HFGRTR, HDFGRTR, unused, ICH_HFGRTR */
+        uint64_t fgt_write[4]; /* HFGWTR, HDFGWTR, FGWTE3, ICH_HFGWTR */
+        uint64_t fgt_exec[2]; /* HFGITR, ICH_HFGITR */
 
         /* RME registers */
         uint64_t gpccr_el3;
diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 1a89f56b94c..7ce3a2cc49a 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -979,6 +979,28 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .accessfn = access_gicv5_ich_reg,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_apr_el2),
     },
+    {   .name = "ICH_HFGRTR_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 9, .opc2 = 4,
+        .access = PL2_RW, .type = ARM_CP_NO_RAW,
+        .nv2_redirect_offset = 0xb10,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, cp15.fgt_read[FGTREG_ICH_HFGRTR]),
+        .resetvalue = ICH_HFGRTR_EL2_RES1_MASK,
+    },
+    {   .name = "ICH_HFGWTR_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 9, .opc2 = 6,
+        .access = PL2_RW, .type = ARM_CP_NO_RAW,
+        .nv2_redirect_offset = 0xb10,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, cp15.fgt_write[FGTREG_ICH_HFGWTR]),
+    },
+    {   .name = "ICH_HFGITR_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 9, .opc2 = 7,
+        .access = PL2_RW, .type = ARM_CP_NO_RAW,
+        .nv2_redirect_offset = 0xb10,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, cp15.fgt_exec[FGTREG_ICH_HFGITR]),
+    },
     /*
      * Note that DVIR bits RAZ/WI when the PPI isn't assigned to the
      * current domain, so we will need to mask them when we implement
-- 
2.43.0


