Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722F0606A684
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kzMe/LMV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4jH-0003vE-54; Thu, 03 Dec 2026 06:11:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ip-0003YN-Na
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:32 -0500
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ik-0007iF-G0
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:30 -0500
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so11730875f8f.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296284; x=1796901084; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wHFSUPhPbmVccLRPXLyAa4BImNRbBX1g9lh3mR0Hggc=;
 b=kzMe/LMVvjW05IePABd8Pwuv2Uq5UYjnjgZ8Xg1pKDKF/uOFjfy7j9NQuIEHla8cMu
 0NKIQiogkTGgwYW+uARaPCxB8V6o8aqMh55/c6bQif8rQSbx9t2TOtrp5EEgmhtcFPqv
 ULP2IA+rQlNJEZHRIAU2htumYlZcUo+YO9Qa4WPo+uzcCsgqWJDN0eh9RKjL3eGDTxRz
 3VfMaRWKE5ANeDLx6aJZ4QAscUuYKDSzQ10TcQgg4s8DNgoJn4wM2A7W+1iz53uA58hD
 WKVeytBwZVUyHbYUmE3LCiogSeTWZzzvCW639dzirfYjZFBF5whcwHpmCdI9H4LoBLR+
 /1ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296284; x=1796901084;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wHFSUPhPbmVccLRPXLyAa4BImNRbBX1g9lh3mR0Hggc=;
 b=Z7uvE88xZ22Bdta1ihuXjXuMcblZkO79NvGZ6PxIp54K1pXELYsUzCaVpaXBv281NT
 tUp9GF8iRk8dTIbgPGp91V71ETT/t0Tq9ngtuheCR0eujUDEqR1BHK4nez/2Ro5Vol94
 TZYaqjLITXe0biIpVWt5DMf4fuSrEFLz9x5b/MwMYaMjOYFXqxVgM7FB/a+7A0J2z0SP
 ni+QYwJvPs8XWaeIh181JhzkEwocX3JwNr8aw/5Jz88n25tVg7bly6RBXkKH60Wit+yw
 j/2Ase2XH0qGTbYsuLjUWTyHP8IAJ5/yHScogFlb2hwWph6Tzxaumqble5t7UXnscAd7
 rlvg==
X-Forwarded-Encrypted: i=1;
 AL+hErFpBMOozJXvGxP7GRvWjQ5lPoSUvZz8bKnf4H3iOSy8V214o5xxbhmZlFtHVTrZ0bAIv8CHxmRv/ons@nongnu.org
X-Gm-Message-State: APuU4Z/Idl0SJftsaeToI7UuTQFGxwYudl08ejVOFjOJ+1ie/tdLIe01
 ikPi2cC5zwhA3Sslf7Z4lDX2tsGyfKCkK9si0C1A/O47VaPwdnkqjgIq8zvm7wKg3Do=
X-Gm-Gg: AZFdTZcuEj/8hhHxrET+VKEnXAnvYbxqRvh7uzLWPgtTnodb4qPMY4q/2ax91+rBaJ6
 fi1DvawuS74I4pVNNADxBC08FD0T5utl4rE0xNfMhzrKO0ZhTopXz0YObuSXGPuyCehWtELgBwQ
 2WhWf/K/DDCpF1uHdzQDXuF7GecM+xv1l8Sf1SbSUWfZWt6wzxFx+yd6aJcJJ2IuWdpJUMNLBoT
 p+CLS/UnKumIUl5Iq3GytraoZVdQmfuz17y0GwN+Z8FqLZjBnBiCgXICTVnL/PS3uqUKR4bIO88
 vS8wNIfiLn8qRnvg4lf6V6oOrR1jyEfzuIZ6ZaivkYrqumgLSEM6PkCt2JLaoDhmciBmHlVuVg9
 fZ03AINgZ1yd6j4azxUS2FrJiKT7ao7XgivHT2h4DMV/Kp2o09TbKaosHrogei7WiueyFM1PYzE
 LQVqW4UE/AMTFrO705SqdXCpWwLR4oW0bEHoUfNfaaRIaaURPNU2I3dv3hHqI01gCBNEnXYaHmo
 E8d534hkEhIdRQ/jOu3e1TEphVzOxlWao+39GZAJeR5yi40KYlQhz/FrOm7IBu7IMsJaLltquLS
 T0gX3luoydb+P/L61PFLjdqi9BiJBeA2ZtWltEiUkM+6oTFl9ioUiguQ8nwQUSEE+KWAm+s5fch
 k23yTdmX5An1EL1GgqOPzW4JDi+b09CvtY+VXEj0GMeNZPnIvwyEIdmg=
X-Received: by 2002:a05:600c:5395:b0:4b1:4017:c4f4 with SMTP id
 5b1f17b1804b1-4bb8880ca2fmr831083745e9.20.1796296283606; 
 Thu, 03 Dec 2026 03:11:23 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:22 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 04/77] target/arm: GICv5 cpuif: Implement ICH_APR_EL2
Date: Thu,  3 Dec 2026 11:10:05 +0000
Message-ID: <20261203111118.1380524-5-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42f.google.com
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

Implement the ICH_APR_EL2 register.  This is part of the hypervisor
control register interface, and is the hypervisor-facing access to
the state which holds the guest's its active priority register.

The only slightly non-straightforward part of this is that because
the GICv5 allows a hypervisor to give its guest a GICv3-compatible
virtual CPU interface, this register has to UNDEF to the inner guest
when legacy-vcpu operation is enabled.  We don't implement
GCIE_LEGACY in QEMU yet, but since we expect to do so in future, the
handling for this is implemented here.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/cpu.h             |  2 ++
 target/arm/tcg/gicv5-cpuif.c | 44 ++++++++++++++++++++++++++++++++++++
 2 files changed, 46 insertions(+)

diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index b2f393f5018..5985e0a86e1 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -596,6 +596,8 @@ typedef struct CPUArchState {
 
         /* Cached highest-priority pending PPI for each domain */
         GICv5PendingIrq ppi_hppi[NUM_GICV5_DOMAINS];
+
+        uint64_t ich_apr_el2;
     } gicv5_cpuif;
 
     struct {
diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 46039fe4a4c..a9308d8b2eb 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -90,6 +90,15 @@ static GICv5Common *gicv5_get_gic(CPUARMState *env)
     return env->gicv5.gicv5state;
 }
 
+/*
+ * Return true if GIC virtual interface legacy operation is enabled.
+ * We don't currently implement FEAT_GCIE_LEGACY.
+ */
+static bool gicv5_legacy_enabled(CPUARMState *env)
+{
+    return false;
+}
+
 static GICv5Domain gicv5_logical_domain(CPUARMState *env)
 {
     /*
@@ -696,6 +705,34 @@ static void gic_cddi_write(CPUARMState *env, const ARMCPRegInfo *ri,
     }
 }
 
+static CPAccessResult access_gicv5_ich_reg(CPUARMState *env,
+                                           const ARMCPRegInfo *ri,
+                                           bool isread)
+{
+    /*
+     * accessfn for GICv5 ICH regs. The NV behaviour here is a little
+     * different from usual because of the optional legacy GIC feature.
+     *
+     * At EL1, if GCIE_LEGACY is disabled or not implemented, these
+     * behave like normal EL2 registers, which is that they redirect
+     * to memory if NV2 is enabled and trap to EL2 if not.  If legacy
+     * operation is enabled, these registers must UNDEF to EL1
+     * (because from the inner guest's point of view it has a GICv3
+     * and this sysreg doesn't exist).
+     *
+     * The UNDEF at EL1 when NV==0 is handled already because of the
+     * .access = PL2_RW setting on the cpreg.
+     */
+    if (arm_current_el(env) == 1 && gicv5_legacy_enabled(env)) {
+        return CP_ACCESS_UNDEFINED;
+    }
+    /*
+     * continue to either redirect-to-memory, trap-to-EL2 or (if
+     * current EL is 2 or 3) access the register
+     */
+    return CP_ACCESS_OK;
+}
+
 static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
     /*
      * Barrier: wait until the effects of a cpuif system register
@@ -893,6 +930,13 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .writefn = gic_icc_pcr_el1_write,
         .resetfn = gic_icc_pcr_el1_reset,
     },
+    {   .name = "ICH_APR_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 8, .opc2 = 4,
+        .access = PL2_RW, .type = ARM_CP_NO_RAW,
+        .nv2_redirect_offset = 0xb00,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_apr_el2),
+    },
 };
 
 void define_gicv5_cpuif_regs(ARMCPU *cpu)
-- 
2.43.0


