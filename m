Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407DE606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WTvHPhvS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4j7-0003kp-JC; Thu, 03 Dec 2026 06:11:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4is-0003bA-Lp
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:38 -0500
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4in-0007w1-U1
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:34 -0500
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so9330286f8f.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296288; x=1796901088; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=f7pmUnZAOjoTkgrv5/zOoa8REK14bIlRfY8JdCSufvQ=;
 b=WTvHPhvSgdURu7Yv5ovVMHCal9XmsgtCI/Yg7xN2LG8kt+QvVo/opPiqlZJ7B7Mf+b
 xQLuH4XthA+V8Zhdr+DbolVC4Rw5QeMp0w6NF5XQI+3LYR1NVT88kW+0CD5sbBIOSuWh
 jgKMBk3PIf38SYhyNXeWVrYR0s8mCY2doAbu3szckdpM9oWzj+zSlvkOK1TfVLaVxH43
 IrSbC7WyO7OB/0JYBxnPTLRtLMYf5q1vvSm6N9zUV21oaX8a3JgTMOSdxr17yLYPxZGu
 Mn09LDqR99FyK9Rmkzgz9cp3BaIdRgOag3IEs5tQPLQSXC/uu31WEhEZMoCNStaaZhzk
 +nVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296288; x=1796901088;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=f7pmUnZAOjoTkgrv5/zOoa8REK14bIlRfY8JdCSufvQ=;
 b=yPjQJHaiZKiuL4IaosgpBt6RTtS26ZA8TY/YRwJTNk+PjPUbFoIpZ7zeLo6ZIaUR4p
 LYC7P+Z4inv1R/aZOzjlrpydwJsSAwM7jNYpdZgfQEGGXoPvJrVv+QLglp7xsN0iCsTI
 ZMkv5+ThHew2jTJG858Z7xzamn1Ue4JBIXaJEXjOQ4ElVJwCDDSiwQ/aYZEPAyW5Qk6O
 s2Xa604otrOBxq12H9ZiAH5erIcd5QBfqxa/u2jEdp5sI6BbhoOOSR5q2i5w5dtS1zew
 Y/Hm77d+JsJ9ruVP9LiLP8e30jmkWLZIPa6nLH0NemndABJG+heZGhlNKMjTmZNFAf/K
 5kQQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFYcP/7OYe1LD5MH3oTPurkTtPLw+xYOCeJQQqFmd6dFl+bV8LPcOOUllpkU+cP66szd8p5nH26CeJ5@nongnu.org
X-Gm-Message-State: APuU4Z/AKsZtOc6KKZ/Yc6k+MmuozwmajsEPk4zaqh+4ljyU4Y/npMlv
 KrqfHoFGC1XPIym07o26myrMFv2JpUoGa4RE8Fg306xGEqoWpZNWB/5a8mm1fWJdfYCefiVmIS8
 2zxRY
X-Gm-Gg: AZFdTZcTpBO7v+oLtQz6XmyxOEjS1E7AfjKzlYPpoWMrF8oHtFEHFkt15IBNheUx6r3
 raFz8d8m+xH4eWRCoVMyv8qWsOUd7N7JNIZJQbOW9H4yA8IaFNHHYKbup8avnMZD7lyW5X7StMf
 gOBTXKi76jncxiUFbFxaGrIPWvaCiIWtzzpEILikgiKLvpzBkImSGKHs9BAWizzuOkjkaunzGHG
 w4kJ6MSHXOqbW7KBYIsqFievoJt8/cjn2FRsfoHYcvNL5mnfZqrk294iYMkhE5h9HHYxKFGXEfZ
 ekf4oOhufuWPY6hGpS5zdIPqSeVdPpJ+1RuAv2LilXuLNEpRJLZfaLqKGJrX0JaQgePfUq4ky1j
 +RNc6lVx3CaigEO1ySnR+n/CzB4zm63Ud0Eiozvl41+V0zAYScaplnx1VFz7YRZElOFfcZ5UXMU
 yXHrBOKE1K//dDw3iFQgvJ/QSaUXHg+9iFpTpXQyU/GSzg8P2O8oVM9E+LwbP+REfvFAEJpugtl
 HXckUoCiNvb+7TwLAMW7bLnlxrjPYgxU1SAhT7k310dbQjSX+0lbrHVPQFxvubeKg+X0Z01iNP0
 jjaobwF9EreojK/qIRreD8j4Nn8EP8sQyW/IANt36iuoDkbhP79sG32otGGpwWasIKAGWEVePN2
 q1P/SiaHN7decG5HQWAcZYnmkkp2Ibgu+kiCqc1/VbmMipBJMCxBmQZA=
X-Received: by 2002:a5d:5f86:0:b0:4ac:f79a:28ab with SMTP id
 ffacd0b85a97d-4acf79a2aa2mr81714335f8f.8.1796296288098; 
 Thu, 03 Dec 2026 03:11:28 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:26 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 08/77] target/arm: GICv5 cpuif: Implement ICH_VCTLR_EL2 and
 ICH_VCMR_EL2
Date: Thu,  3 Dec 2026 11:10:09 +0000
Message-ID: <20261203111118.1380524-9-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x430.google.com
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

Implement the ICH_VCTLR_EL2 and ICH_VMCR_EL2 registers, which hold
hypervisor state for controlling its guest's GICv5 virtual cpu
interface.

We give these write functions and mark them as ARM_CP_IO even though
they currently don't do anything special on write, because later on
we will need changes to fields in these registers to trigger a
recalculation of whether the VIRQ and VFIQ interrupts are signalled.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/cpu.h             |  2 ++
 target/arm/tcg/gicv5-cpuif.c | 28 ++++++++++++++++++++++++++++
 2 files changed, 30 insertions(+)

diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index 384c15586eb..5e52d552a8a 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -598,6 +598,8 @@ typedef struct CPUArchState {
         GICv5PendingIrq ppi_hppi[NUM_GICV5_DOMAINS];
 
         uint64_t ich_apr_el2;
+        uint64_t ich_vctlr_el2;
+        uint64_t ich_vmcr_el2;
         uint64_t ich_ppi_active[GICV5_NUM_PPIS / 64];
         uint64_t ich_ppi_pend[GICV5_NUM_PPIS / 64];
         uint64_t ich_ppi_enable[GICV5_NUM_PPIS / 64];
diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 233adc42440..1a89f56b94c 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -493,6 +493,18 @@ static void gic_ich_ppi_dvi_write(CPUARMState *env, const ARMCPRegInfo *ri,
     raw_write(env, ri, value);
 }
 
+static void gic_ich_vctlr_write(CPUARMState *env, const ARMCPRegInfo *ri,
+                                uint64_t value)
+{
+    raw_write(env, ri, value);
+}
+
+static void gic_ich_vmcr_write(CPUARMState *env, const ARMCPRegInfo *ri,
+                               uint64_t value)
+{
+    raw_write(env, ri, value);
+}
+
 /*
  * ICC_APR_EL1 is banked and reads/writes as the version for the
  * current logical interrupt domain.
@@ -1034,6 +1046,22 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_ppi_active[1]),
         .writefn = gic_ich_ppi_active_write,
     },
+    {   .name = "ICH_VCTLR_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 11, .opc2 = 4,
+        .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .nv2_redirect_offset = 0xb28,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_vctlr_el2),
+        .writefn = gic_ich_vctlr_write,
+    },
+    {   .name = "ICH_VMCR_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 11, .opc2 = 7,
+        .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .nv2_redirect_offset = 0x4c8,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_vmcr_el2),
+        .writefn = gic_ich_vmcr_write,
+    },
 };
 
 void define_gicv5_cpuif_regs(ARMCPU *cpu)
-- 
2.43.0


