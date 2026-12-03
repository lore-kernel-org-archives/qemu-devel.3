Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05E6606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wnqSIamM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4jx-0004YL-9P; Thu, 03 Dec 2026 06:12:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ix-0003cj-DW
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:40 -0500
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iv-00085N-0t
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:38 -0500
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4b52fcb410dso513110f8f.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296295; x=1796901095; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YtAlm7oGxK3hv0uGEcoYaZ7NNavUybFGpZxnY86hWv8=;
 b=wnqSIamMPIf9m5gDZecg4TfRp39hv/JzOZEFDOPCJzuBQ+5tyQYjtP8k+z8RFjVrPx
 Q8Im81CS81UXqx8pmqjV5ZF+E9/iDS5FpvZhIZ2H29v0zN+76dFmm0eYWpsdEHStGox4
 GJG83xV/8NeIPpHgesm1FFAZVqo+zLTGpre070FksDMNKByVOTBkvB9tbMWJI84RE99R
 HtGyMVMQfCPvDVLTMQTYC83QBrL5aGeU/ZB3H5HmM2CenthKWv4EgkfW8gJiYkL+Q87O
 Cr8v88ueOrPYNGfeUCVMNqsTHaTZthQgcx2atcZz7yl0xW9gSCElzEZ2o0DluB+fWI6w
 1pyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296295; x=1796901095;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YtAlm7oGxK3hv0uGEcoYaZ7NNavUybFGpZxnY86hWv8=;
 b=CG02NM3utaJ2sogyZ5IoNxhDhG9Srp8s2fAtPcJVxj+Bbwfmp5diUMZ4Dx0Q0iuqIo
 5mWy4WK5nwQTtXO0e3MznR4/zlTfBHavjaS1T7TgtPlDMoomDReGs12HDlt3H87tPCyK
 Mn7BytbYOMmiMd/ngp+ooOYFKw5m7f8RfRovh+JrgTImqhoobTX2dxwiXjDnsJqj6hwD
 ZnsGvVl2TrWvcJGujvHDD8sT8NEMJUMY/Dv4GuIkvwjeFLsCf/tuBohcD7hCjLOR69Pe
 H9jSJiolAcnDCWNL7LPqU8Ed9vhuiZz75AoY+w3bPLOgzPt6+ytLdVNFlndQ2hF1GkFd
 A3/A==
X-Forwarded-Encrypted: i=1;
 AL+hErG8eijuXaXgIWHs1pMMTgyiKNtJdrki/HrUlmuv5FP4vSJ0JpqSQgAz3FI+7L6Y5uhwI1jW6ZrhCfiY@nongnu.org
X-Gm-Message-State: APuU4Z9OPcx2t7kGbC0J+uAG+wWbz+eAvIW8DHYe5xuRc7LRvJBcjlZ1
 Dw39UwrSrHWL16LbpQS0D7jWZNnKfJYfSnGP512gAmQjMZDr3YmVPF7K5uTfCrKh018=
X-Gm-Gg: AZFdTZczqo0W1eheRdfF9EiDbh3gsJOsttjPE3QlLLtN1cd+7jS3bnRDxo6qka0DBr+
 0bAwsetNU1AqRp5Sn4C/ZCGVFiJAvx1Kp0x5IQUvsuSMerwwZiIPBcqB7zK2sUoTrLpxLx2fTHg
 gdwr/LpsDb5ON+tVjk3zGLjFt2GpRhXmdunhfPPvtoubVVUch+/rJYQpXqmsI8uHmLiBwlKeqUe
 LKt/7DaNIR3hfgP7ca1/wfqnjopcQzo4WhUAqGecqVKNygpMuj5I3yUNCD/qgLQK3HBdEBFdCUC
 pd2vIeVadD0arEuQXnkovnZLRKWQ7RZ5cxu9ZyywKeg/WlvdSGRJg8QG9uZatzxjhwgBdJk+m3+
 8LTzWseJuOUtIkemTe3lbAck6W6YCPUdBtQ0Q0lPBI0nsLz6DQcaaF0gtLX0Ui21Blu77oSoR8A
 OkdrO6Im6EqjfNtRCMT7kn3zBuqkaWJfzUamb2qBIKGuAgImelD3m343Hhf8OkmdROp3cmLkpS0
 ksjURAU7KdqKJ2T/HVEvaFjllDudzXT/e8WMtUcHp+Q4QknQs0K/kaVacPy631xtswhVkGk8c43
 Ez9Ou9naDg+Uv+WccbmvMSEWdq94tLPwlz4bE5wOZ/jI+upJyThnAJp4oUAHKQ9X8btE7hzZ0ts
 9FsPMSX2yr1TbiVB8effH1ECFhiVCAgzazw==
X-Received: by 2002:a05:6000:4606:b0:4ce:4963:cbdd with SMTP id
 ffacd0b85a97d-4cf4413ff91mr3354721f8f.5.1796296295178; 
 Thu, 03 Dec 2026 03:11:35 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:34 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 15/77] target/arm: GICv5 cpuif: Implement ICV_CR0_EL1
Date: Thu,  3 Dec 2026 11:10:16 +0000
Message-ID: <20261203111118.1380524-16-peter.maydell@linaro.org>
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

Implement the redirection of the ICC_CR0_EL1 encoding to the
hypervisor guest's view ICV_CR0_EL1.  This has only one bit in it,
the enable (EN) bit, which is stored in ICH_VMCR_EL2.EN at the
same bit location (0).

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 41 +++++++++++++++++++++++++-----------
 1 file changed, 29 insertions(+), 12 deletions(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index ef37e33fded..67ffd259595 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -67,6 +67,9 @@ FIELD(ICC_HPPIR_EL1, ID, 0, 24)
 FIELD(ICC_HPPIR_EL1, TYPE, 29, 3)
 FIELD(ICC_HPPIR_EL1, HPPIV, 32, 1)
 
+FIELD(ICH_VMCR_EL2, EN, 0, 1)
+FIELD(ICH_VMCR_EL2, VPMR, 27, 5)
+
 /*
  * We implement 24 bits of interrupt ID, the mandated 5 bits of priority,
  * and no legacy GICv3.3 vcpu interface (yet)
@@ -564,24 +567,38 @@ static void gic_icc_apr_el1_reset(CPUARMState *env, const ARMCPRegInfo *ri)
 /* ICC_CR0_EL1 is also banked */
 static uint64_t gic_icc_cr0_el1_read(CPUARMState *env, const ARMCPRegInfo *ri)
 {
-    GICv5Domain domain = gicv5_logical_domain(env);
-    return env->gicv5_cpuif.icc_cr0[domain];
+    if (gicv5_icv_access(env)) {
+        /* ICV_CR0_EL1 has only an EN bit, stored in ICH_VMCR_EL2.EN */
+        return FIELD_EX64(env->gicv5_cpuif.ich_vmcr_el2, ICH_VMCR_EL2, EN);
+    } else {
+        GICv5Domain domain = gicv5_logical_domain(env);
+        return env->gicv5_cpuif.icc_cr0[domain];
+    }
 }
 
 static void gic_icc_cr0_el1_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                   uint64_t value)
 {
-    /*
-     * For our implementation the link to the IRI is always connected,
-     * so LINK and LINK_IDLE are always 1. Without EL3, PID and IPPT
-     * are RAZ/WI, so the only writeable bit is the main enable bit EN.
-     */
-    GICv5Domain domain = gicv5_logical_domain(env);
-    value &= R_ICC_CR0_EN_MASK;
-    value |= R_ICC_CR0_LINK_MASK | R_ICC_CR0_LINK_IDLE_MASK;
+    if (gicv5_icv_access(env)) {
+        /* Only the EN bit is writeable, and it lives in ICH_VMCR_EL2 */
+        uint64_t vmcr = env->gicv5_cpuif.ich_vmcr_el2;
 
-    env->gicv5_cpuif.icc_cr0[domain] = value;
-    gicv5_update_irq_fiq(env);
+        vmcr = FIELD_DP64(vmcr, ICH_VMCR_EL2, EN,
+                          FIELD_EX64(value, ICC_CR0, EN));
+        env->gicv5_cpuif.ich_vmcr_el2 = vmcr;
+    } else {
+        /*
+         * For our implementation the link to the IRI is always connected,
+         * so LINK and LINK_IDLE are always 1. Without EL3, PID and IPPT
+         * are RAZ/WI, so the only writeable bit is the main enable bit EN.
+         */
+        GICv5Domain domain = gicv5_logical_domain(env);
+        value &= R_ICC_CR0_EN_MASK;
+        value |= R_ICC_CR0_LINK_MASK | R_ICC_CR0_LINK_IDLE_MASK;
+
+        env->gicv5_cpuif.icc_cr0[domain] = value;
+        gicv5_update_irq_fiq(env);
+    }
 }
 
 static void gic_icc_cr0_el1_reset(CPUARMState *env, const ARMCPRegInfo *ri)
-- 
2.43.0


