Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE63606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PB80d5jF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4j8-0003lv-Nf; Thu, 03 Dec 2026 06:11:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iv-0003cA-7m
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:39 -0500
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iq-00082T-56
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:35 -0500
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso428404f8f.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296290; x=1796901090; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yqeuC5cCLkndX1tUxvm5rfBvyTpEd6RwwuU0lPIvHZY=;
 b=PB80d5jFzek93gWVajX2a3X+3EjK5ld6uPqk+ruJH+uUkw0axSWXva4ESL1lhheVEJ
 PNb0NcFKekqoEpi/g10V4LciAhYxz8ktAlHhx+e34ePos2cx70skgBDiR50t/HhysZ7H
 nXETM9IB26GiofJ7SuywNK0zrAeT13FpAnkFNGvwajewT+O1awsI1o9Tfq98PUuAX/3V
 KQpZduGnVGHMo1gKEgYUXNCcWXHX3tQYGJtTY7VaIUzsa57L6YAX4qeL+Extm8LwIhOM
 S7LpbZJOmYL4oJ14WewGNZLGiHBzBswqCOfi08Bvkx/t37tgna23dAjVKXi9HLL6kobJ
 5fIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296290; x=1796901090;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yqeuC5cCLkndX1tUxvm5rfBvyTpEd6RwwuU0lPIvHZY=;
 b=imU/JNgeFD4gjNUlzjNbkN26luX31jB7S13rCfG4efX+67r11A1xhfc/cYKoERJY3G
 fcQnGBmQfjX99ONJUxQZo5ArxFha2Z3ipMd5h9XwvDvNBWUf4yIUnwv33FtdBzNci6of
 TTP006Cip+kcLznFBb6kVzztoC5VI6lED3QsGEqFJZHRd2gAVl6962aBS6NkerNffYcx
 9W8QrJEU1y+W4x4llIifMB4dg2AZzECX3yfA3octDQYMzSncVQGf3/iZDpx7LHZXezQK
 rYTo/uT2cUfsai+wCxOj4VRR82lPOudmcpcJZ2mQF08Y26/mFQof7KhOaPQbCx3pCsPJ
 j8XA==
X-Forwarded-Encrypted: i=1;
 AL+hErFzwn4HeYYiW2jnez+RF7mVNvDdy45/xOIsgTr6Q5D/3rKlWcN293ZDE8Ky3eubNJC1YwSdeWbIlcHk@nongnu.org
X-Gm-Message-State: APuU4Z+8SsEjEUcEBPe2tvMY9WDAWT5z21a4Em29LObkk5rbcjjmjEXA
 sgGPKeZXK1KgcY4Gfv7ZQ7rvwQR4yN3BR8a8T/QKADbGKe1Azt9kSa/N2ft2bgMIOx8=
X-Gm-Gg: AZFdTZcQWfQfSa3p7eNj++wjwAP8mfg4jbKG3ATuLygSoNWLj6BLI6ln802/lBlKKed
 +Sh9Sa30QbMdx0qnjCHF9jCRdSUPKTY/0zL8y+uGk3uDwTm9IS4SocYfInP0LdJOcYpD/g3i6tJ
 Y0U38xT3rI+J8ZP1Oromk4En+lE3oFIz0CHuXg1F8ZkhJS2k9cJfigUVXMTh7NhmI2TLKBJUChA
 Z7NH6tHzfoiDgWVF5ZsFvgKNIEhg0IluuM1F73D5aE4ZCjhIVcLMXTGiMKNVHnEt+3BnBDQsds+
 vDrdvShhwiru2okkeLSioLC3N2T4aSlnMN+3sjcUFLm5YZFf2C6p+WIMDQTBWcLammhekGfqf/c
 UmgxkcRSumrd/EqnMXYJucScOLIm7kS97qp6PW27Z1ipJZPelpOKg2l/eMhXd+rol3+QXjxHnjH
 8Tt3fH2SrdvVhCmW913H18P6d2LocdU8wyCKlPKPCeV9uWcby5/lfCwDoLdgHukroQtnT4L3X2r
 Sm0IbFJkeU3WiC4bNO2P65LEvlwGzq92ZuqGx85KEs8/ThQIciLE9KaxuPYxBzM+vuByYaboHio
 7xONMj+kDcpjA1mdXTx4kQLHsMWnalwPZ1/OYdvnB/l63GnvGyOeXnK97q6BM984ReC36HVa961
 UrNaC2cDAp7YYzbBvW04BDGDp34t//7/Lfw==
X-Received: by 2002:a05:6000:184a:b0:48d:fd4d:7fbe with SMTP id
 ffacd0b85a97d-4abad6a42f2mr94227126f8f.2.1796296290255; 
 Thu, 03 Dec 2026 03:11:30 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:29 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 10/77] target/arm: GICv5 cpuif: Mark GIC registers for
 fine-grained traps
Date: Thu,  3 Dec 2026 11:10:11 +0000
Message-ID: <20261203111118.1380524-11-peter.maydell@linaro.org>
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

Annotate the GICv5 cpuif register cpreg structs with the
fine-grained trap information. This covers all the bits in
ICH_HFGRTR_EL2 and ICH_HFGWTR_EL2.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 7ce3a2cc49a..b636a8fa6b9 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -855,17 +855,20 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
     {   .name = "ICC_IDR0_EL1", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 0, .crn = 12, .crm = 10, .opc2 = 2,
         .access = PL1_R, .type = ARM_CP_CONST | ARM_CP_NO_RAW,
+        .fgt = FGT_ICC_IDRN_EL1,
         .resetvalue = QEMU_ICC_IDR0,
     },
     {   .name = "ICC_ICSR_EL1", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 0, .crn = 12, .crm = 10, .opc2 = 4,
         .access = PL1_RW, .type = ARM_CP_NO_RAW,
+        .fgt = FGT_ICC_ICSR_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.icc_icsr_el1),
         .resetvalue = 0,
     },
     {   .name = "ICC_IAFFIDR_EL1", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 0, .crn = 12, .crm = 10, .opc2 = 5,
         .access = PL1_R, .type = ARM_CP_NO_RAW,
+        .fgt = FGT_ICC_IAFFIDR_EL1,
         /* ICC_IAFFIDR_EL1 holds the IAFFID only, in its low bits */
         .fieldoffset = offsetof(CPUARMState, gicv5.iaffid),
         /*
@@ -877,83 +880,97 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
     {   .name = "ICC_PPI_CACTIVER0_EL1", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 0, .crn = 12, .crm = 13, .opc2 = 0,
         .access = PL1_RW, .type = ARM_CP_ALIAS | ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_ICC_PPI_ACTIVERN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_active[0]),
         .writefn = gic_ppi_cactive_write,
     },
     {   .name = "ICC_PPI_CACTIVER1_EL1", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 0, .crn = 12, .crm = 13, .opc2 = 1,
         .access = PL1_RW, .type = ARM_CP_ALIAS | ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_ICC_PPI_ACTIVERN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_active[1]),
         .writefn = gic_ppi_cactive_write,
     },
     {   .name = "ICC_PPI_SACTIVER0_EL1", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 0, .crn = 12, .crm = 13, .opc2 = 2,
         .access = PL1_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_ICC_PPI_ACTIVERN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_active[0]),
         .writefn = gic_ppi_sactive_write,
     },
     {   .name = "ICC_PPI_SACTIVER1_EL1", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 0, .crn = 12, .crm = 13, .opc2 = 3,
         .access = PL1_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_ICC_PPI_ACTIVERN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_active[1]),
         .writefn = gic_ppi_sactive_write,
     },
     {   .name = "ICC_PPI_HMR0_EL1", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 0, .crn = 12, .crm = 10, .opc2 = 0,
         .access = PL1_R, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_ICC_PPI_HMRN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_hm[0]),
         .resetvalue = PPI_HMR0_RESET,
     },
     {   .name = "ICC_PPI_HMR1_EL1", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 0, .crn = 12, .crm = 10, .opc2 = 1,
         .access = PL1_R, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_ICC_PPI_HMRN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_hm[1]),
         .resetvalue = PPI_HMR1_RESET,
     },
     {   .name = "ICC_HPPIR_EL1", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 0, .crn = 12, .crm = 10, .opc2 = 3,
         .access = PL1_R, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_ICC_HPPIR_EL1,
         .readfn = gic_icc_hppir_el1_read,
     },
     {   .name = "ICC_PPI_ENABLER0_EL1", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 0, .crn = 12, .crm = 10, .opc2 = 6,
         .access = PL1_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_ICC_PPI_ENABLERN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_enable[0]),
         .writefn = gic_ppi_enable_write,
     },
     {   .name = "ICC_PPI_ENABLER1_EL1", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 0, .crn = 12, .crm = 10, .opc2 = 7,
         .access = PL1_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_ICC_PPI_ENABLERN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_enable[1]),
         .writefn = gic_ppi_enable_write,
     },
     {   .name = "ICC_PPI_CPENDR0_EL1", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 0, .crn = 12, .crm = 13, .opc2 = 4,
         .access = PL1_RW, .type = ARM_CP_ALIAS | ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_ICC_PPI_PENDRN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_pend[0]),
         .writefn = gic_ppi_cpend_write,
     },
     {   .name = "ICC_PPI_CPENDR1_EL1", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 0, .crn = 12, .crm = 13, .opc2 = 5,
         .access = PL1_RW, .type = ARM_CP_ALIAS | ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_ICC_PPI_PENDRN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_pend[1]),
         .writefn = gic_ppi_cpend_write,
     },
     {   .name = "ICC_PPI_SPENDR0_EL1", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 0, .crn = 12, .crm = 13, .opc2 = 6,
         .access = PL1_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_ICC_PPI_PENDRN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_pend[0]),
         .writefn = gic_ppi_spend_write,
     },
     {   .name = "ICC_PPI_SPENDR1_EL1", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 0, .crn = 12, .crm = 13, .opc2 = 7,
         .access = PL1_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_ICC_PPI_PENDRN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_pend[1]),
         .writefn = gic_ppi_spend_write,
     },
     {   .name = "ICC_APR_EL1", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 1, .crn = 12, .crm = 0, .opc2 = 0,
         .access = PL1_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_ICC_APR_EL1,
         .readfn = gic_icc_apr_el1_read,
         .writefn = gic_icc_apr_el1_write,
         .resetfn = gic_icc_apr_el1_reset,
@@ -961,6 +978,7 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
     {   .name = "ICC_CR0_EL1", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 1, .crn = 12, .crm = 0, .opc2 = 1,
         .access = PL1_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_ICC_CR0_EL1,
         .readfn = gic_icc_cr0_el1_read,
         .writefn = gic_icc_cr0_el1_write,
         .resetfn = gic_icc_cr0_el1_reset,
@@ -968,6 +986,7 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
     {   .name = "ICC_PCR_EL1", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 1, .crn = 12, .crm = 0, .opc2 = 2,
         .access = PL1_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_ICC_PCR_EL1,
         .readfn = gic_icc_pcr_el1_read,
         .writefn = gic_icc_pcr_el1_write,
         .resetfn = gic_icc_pcr_el1_reset,
@@ -1102,6 +1121,7 @@ void define_gicv5_cpuif_regs(ARMCPU *cpu)
                 .opc0 = 3, .opc1 = 0, .crn = 12,
                 .crm = 14 + (i >> 3), .opc2 = i & 7,
                 .access = PL1_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+                .fgt = FGT_ICC_PPI_PRIORITYRN_EL1,
                 .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_priority[i]),
                 .writefn = gic_ppi_priority_write, .raw_writefn = raw_write,
             };
-- 
2.43.0


