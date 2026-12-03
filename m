Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67E7606A33D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LrSP/svZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4jj-000404-I7; Thu, 03 Dec 2026 06:12:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iv-0003cF-CQ
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:39 -0500
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ir-00083S-Q4
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:37 -0500
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4c8fef0a906so2316221f8f.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296292; x=1796901092; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TY/swiFTxW3JwXO9A2wY9I6rkAF6arT7JkFJRwddw/M=;
 b=LrSP/svZHQ0g72+2bMPLUkWz8rYz6ThEUa6nAwRvrw1hwb5gnH7dujI/ou57Milhki
 pXL40qQr9+uvFK/50AhbDU2GCspNQl4ao0cw9A/7KL4eOUffi0PxB5YsEl8OIkmCx+FV
 reFstuUgryzDcFoRaccthgv6yHDCnDXaF42XLGGVJURHFHNcTdBjhrf/QK3H/kkluKAb
 VoruMhPphRKn8ZxjcNsTd/JS65RV67lDY/ELKP+0R+Ng/4DZuE6UccmpytPxIarts3x1
 OC9bW2RB74woK38lURZIR8+kLA0r2IgoPLZpvDw46MQLDKmd1qNQqSJCTOoM8OILypJR
 7Caw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296292; x=1796901092;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TY/swiFTxW3JwXO9A2wY9I6rkAF6arT7JkFJRwddw/M=;
 b=0QBMiXcKuYjm0izbPz1ONEQilQkWBWqANzBVrhKkL1//H/KuOxInnhZYp6tpKHAN9u
 Dg/tn/PqP7StIx1z8xsun98z5c/m2JoFPQLe3LTk+ANHRDQiDhcsTa6EB2D943cTjSzK
 zxqHPVoHCHmJB0bGGHTCdiHJzQB40oliNLn9GOY2p+oSndxuxQNMpzMypNaJZQSbul1m
 do+WzGAbgPvB98whEHLL3cEYUHEK5IlSz7ctdiQlCqIs/X9dsR1VsDFDV+bZBuyKKK/+
 s8sOwfLn+zyBXE4dAwuV7bfNYA2MhX3SXiDM7yFLM0wP3elyJDxcavV+qCAlUhBVUIYA
 BuaQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFV9uLISq61fRTG3WlfIX9q3UBcURptgaPj8vY5pSIDUEUo9wu/ZFMiQdcqJJoSb5YdOkMgJQ8asg0B@nongnu.org
X-Gm-Message-State: APuU4Z+pyG+8OGFCovH7Iv5G7K0CWB34RMu2m/xKhqsUdChYpARDmfEe
 p58cV2XETFMpP04I4sbpk2jiH8t/E8wGW19NOlT+4UAlTAPvK/i73YaOQtPTJ7mCUC4=
X-Gm-Gg: AZFdTZemQBnS5hMi3e/UDFThsUCPngzvk/mdvKeeUvf0PHeTKVgnRz3O5g9YG7K3DvG
 3fdlhq64JkidqJ6zi39FdeUgQtFl8l8gZ5TnRc9UtOtDfwENk0jeujoW9MxVC+8d0dvH9hVjP89
 scEsYAa1YWTGpHZTJJ+CYRTJLe0VGp0Xb5X00naoTGiqVh+3jQqUdIC6xMEqpPW1nBDatr2Ao2I
 Ox7odk1gLVOLXFg05jD+Lb8hUwZaCnxDd3wB/XfeVCdlfSBtvWyWrh7R0d0MhdBMyi5WW1XjxRg
 4hQJ6aagpRbyLqW8EOb9U+/Cg0oFMrNXBXia7sai+V5EmRnYXNlW5HmN5kEfAL8F8bQ8TRjGWp5
 H0ULERLLHOTGr0vv8oCTRif9MRcYTY61KlSrf0UQDtDnEvMDYvVnKc38D+jhOkZ+5ll58GwaGQw
 4Zd+KDssJ5m0pVHKBOL6crZdpIKjzx2jOXpDHUMX9AI9VXFqL/Ei2UF1So4Fl8MvuDtaYdL97+u
 L0zJKAUmYdLQdb7BzhuyMnW7hgYI8gIDiIZL0MeFg9AgdDSbRusNe7telv+rXkyQOAsbv7CH1Ik
 pEtA7XXUVypH0tIS1z6mVQGOvKYQvFth+If0FZjohPvnLso9rJtc3YsZV8H6WRcUL37HzAwaZdY
 xGCHVRmy2P/vBhm08TAAmUf3qAohxEns66g==
X-Received: by 2002:a05:6000:4616:b0:4a8:cf12:6f34 with SMTP id
 ffacd0b85a97d-4abaab6318fmr82740774f8f.4.1796296292030; 
 Thu, 03 Dec 2026 03:11:32 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:31 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 12/77] target/arm: GICv5 cpuif: Implement ICC_SRE_ELx
Date: Thu,  3 Dec 2026 11:10:13 +0000
Message-ID: <20261203111118.1380524-13-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42a.google.com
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

When FEAT_GCIE and FEAT_EL2 are implemented, the GICv5 specification
requires that the old GICv3 ICC_SRE_EL1 and ICC_SRE_EL2 registers are
present, with RAO/WI bits, even if FEAT_GCIE_LEGACY is not
implemented or enabled.  ICC_SRE_EL3 is not present, but the CPU
behaves as if its Enable and SRE bits are always set. (See R_SLVXV,
R_MCTMX, R_HQBBN.)

Implement the ICC_SRE_EL1 and ICC_SRE_EL2 registers.  For QEMU, this
"all bits RAO" is identical to how we implemented it for GICv3,
because we didn't implement the memory-map register interface, we
didn't support IRQ or FIQ bypass and we took advantage of the IMPDEF
option to make the ENABLE bit RAO so we didn't need to trap lower-EL
accesses to ICC_SRE_ELx.  The RAO behaviours correspond to "do
nothing" -- don't trap system register accesses, no IRQ/FIQ bypass
handling -- so we don't need any special handling in any part of the
CPU implementation, just as we didn't for GICv3.

Because ICC_SRE_EL1 is EL1-visible but only present when FEAT_EL2
is implemented, we need to put it in a cpreg array that we only
register when ARM_FEATURE_EL2 is set, rather than being able to
list it in the main gicv5_cpuif_reginfo array and relying on the
access field as we do for other FEAT_EL2 GICv5 registers.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 76c7e9f86e8..89b50cf1165 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -1017,6 +1017,11 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .fieldoffset = offsetof(CPUARMState, cp15.fgt_read[FGTREG_ICH_HFGRTR]),
         .resetvalue = ICH_HFGRTR_EL2_RES1_MASK,
     },
+    {   .name = "ICC_SRE_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 9, .opc2 = 5,
+        .access = PL2_RW, .type = ARM_CP_NO_RAW | ARM_CP_CONST,
+        .resetvalue = 0xf,
+    },
     {   .name = "ICH_HFGWTR_EL2", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 9, .opc2 = 6,
         .access = PL2_RW, .type = ARM_CP_NO_RAW,
@@ -1116,6 +1121,14 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
     },
 };
 
+static const ARMCPRegInfo gicv5_cpuif_el2_reginfo[] = {
+    {   .name = "ICC_SRE_EL1", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 0, .crn = 12, .crm = 12, .opc2 = 5,
+        .access = PL1_RW, .type = ARM_CP_NO_RAW | ARM_CP_CONST,
+        .resetvalue = 0x7,
+    },
+};
+
 void define_gicv5_cpuif_regs(ARMCPU *cpu)
 {
     if (cpu_isar_feature(aa64_gcie, cpu)) {
@@ -1153,5 +1166,9 @@ void define_gicv5_cpuif_regs(ARMCPU *cpu)
             };
             define_one_arm_cp_reg(cpu, &ppi_prio);
         }
+
+        if (arm_feature(&cpu->env, ARM_FEATURE_EL2)) {
+            define_arm_cp_regs(cpu, gicv5_cpuif_el2_reginfo);
+        }
     }
 }
-- 
2.43.0


