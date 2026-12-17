Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81938606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:52:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GudBDSRz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKKn-0007iW-3c; Thu, 17 Dec 2026 17:52:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJB7-0001uS-83
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:31 -0500
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJB1-0001PG-Nd
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:20 -0500
Received: by mail-pj1-x1031.google.com with SMTP id
 98e67ed59e1d1-3b59eb092f9so869240a91.1
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 13:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543486; x=1798148286; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R6shKTPJO2OMKOtP1Scv42yaR7N4lg4logstoB5OC0Q=;
 b=GudBDSRzlJjgzWV64tkGyeZqMVk2SFHXaItC0yL0oMe2yMtSDYNsPoUzYVpnlAa1+v
 xxcfKdIjYIX35/O87f9128971bzGPaoiZrGGQ9OHBADWOzN0IH/BvFqBy14CcImjo66r
 wuYO4f2t3wb5RFXWS7l4hNpoGge5SsRIzUHnqZqcCxtRkB8CIAVW/3KTWkKww2AcQ8ic
 O9ZN0TOT+EKmm5PXCsLEOres1Gx/CiPDLF9PRsInxRppqf8Iuomn0C/HMW8RMEhE1KBj
 41eYx5enKLq34qdgxkax5Aomb5RPHckDXgPp5D8asJ/MLM0bSR7mdK7kyr71Mw/rM4Dr
 rHMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543486; x=1798148286;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=R6shKTPJO2OMKOtP1Scv42yaR7N4lg4logstoB5OC0Q=;
 b=hLsu1b+l8l65JL/LzYSg6hAJKTTczlwnAlYs7eFmXk30L8BQql6RLWN2drKC0Hwgik
 /Nceej3vK9PUFqxOgq7mFQAOXoA4+UeZeA+0e7JwJNRN1UGntLmsELv8SF84dP6+QdRw
 tLViH6IVQA0mo8ISz0JDuGCle2aQf5IsET6MeKQyOxhFE1vnzEqpePlYkBk9l2yjpGTZ
 kdIjmKmF2oSrtWVKdJqcaDOheaqWHQWdFYvv8p96eoHXdyeuvkOiyj266mLQ8u+uhP+M
 DjEbdJU2UGtbq5ZkGrMBp0wDR9K7A8vL1aUtmKdGGensw+Z0sOgcFgddyMy6ZjEC62JR
 Imhw==
X-Gm-Message-State: AB4q+uEPWjtycJToLJZG7giIbxF9wMoLFXWYD0UKFhQYbWyRhGn3EMiM
 +sEThai+oGEKix9ULzIhyZ2MKHOgSfcLYkm7tIZjQsoEEbRRkyA4/NSAtqqCz5dYinI=
X-Gm-Gg: AZFdTZfKKgujvM27U+c8w7glCFnlYZRBzrxoFlP/Med8spCvm2a3p1hKFCVgmPY1HFa
 Y54+qnVfy7pB0uxddvmnV6t6DXIoV1NdFf0VyFbW03VKi0Nm3Y62NW4qkrWHVYogNfIng2Ll5t9
 mhCFatqQKaTw22Ig3DdFLGTppr67LYOzz0B1haZoX67yPDMg9mD9SyjYmk6fpmjiVC6aOnIGAP1
 kaVC/Mx75w6f1TuSP5YtfAKd0cL2CBKaMraUeyxPfqlPkH3bTCVl7UiCRW29gfNlbvizRgzkcvX
 3/2cEECEVZmFquZTvMGgeF4+3eYorRabBOH11n2hfWyWIRRVQbqD1NtIgtc/Fni7SJkwggyIdou
 wqaUxffsKfgLBbijlvKPsjbShwMaQPO1KIrg1SMRntFw5X8qZZz7eis8O88vcd7L2qHtsTIE3T5
 PcdnBoipQVXfWpOYEgSDZU4jQE61DTRZpkxPj/R3OiXZIwT75eppRX1Dggzd5j3Lh37qLvIQs/V
 SXdNJYKrf5GlQfq0/q0rfCczS9b4ZLFipTK28px6yI58tCtjBHGQ/+64wcyxjVyvJownELq2Ko5
 ohyKu9UpzZ9xHJGdk2QHWywpt2Hsldo0xSkIJtE9wPcGjR0Xk/7GB4hnMC5yIDISXbzlvwUi/jc
 A
X-Received: by 2002:a17:90b:3952:b0:3b4:fcba:8c50 with SMTP id
 98e67ed59e1d1-3b97013dd72mr1566255a91.23.1797543485603; 
 Thu, 17 Dec 2026 13:38:05 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:05 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 04/24] target/arm/kvm: Split kvm_arch_get/put_registers
Date: Thu, 17 Dec 2026 15:37:37 -0600
Message-ID: <20261217213757.2945959-5-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1031;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pj1-x1031.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

For a Realm, KVM is much more restrictive on the registers a VMM can
initialize.  To prepare for Realm VM initialization, split the get/put
register functions for a non-secure VM in their own function.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm.c | 30 ++++++++++++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index 04dd85ee2776..5f40b665cb7d 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -2257,7 +2257,7 @@ static int kvm_arch_put_sve(CPUState *cs, uint32_t vq, bool have_ffr)
     return 0;
 }
 
-int kvm_arch_put_registers(CPUState *cs, KvmPutState level, Error **errp)
+static int kvm_arm_put_core_regs(CPUState *cs, Error **errp)
 {
     uint64_t val;
     uint32_t fpr;
@@ -2360,6 +2360,19 @@ int kvm_arch_put_registers(CPUState *cs, KvmPutState level, Error **errp)
         return ret;
     }
 
+    return 0;
+}
+
+int kvm_arch_put_registers(CPUState *cs, KvmPutState level, Error **errp)
+{
+    int ret;
+    ARMCPU *cpu = ARM_CPU(cs);
+
+    ret = kvm_arm_put_core_regs(cs, errp);
+    if (ret) {
+        return ret;
+    }
+
     write_cpustate_to_list(cpu, true);
 
     if (!write_list_to_kvmstate(cpu, level)) {
@@ -2442,7 +2455,7 @@ static int kvm_arch_get_sve(CPUState *cs, uint32_t vq, bool have_ffr)
     return 0;
 }
 
-int kvm_arch_get_registers(CPUState *cs, Error **errp)
+static int kvm_arm_get_core_regs(CPUState *cs, Error **errp)
 {
     uint64_t val;
     unsigned int el;
@@ -2545,6 +2558,19 @@ int kvm_arch_get_registers(CPUState *cs, Error **errp)
     }
     vfp_set_fpcr(env, fpr);
 
+    return 0;
+}
+
+int kvm_arch_get_registers(CPUState *cs, Error **errp)
+{
+    int ret;
+    ARMCPU *cpu = ARM_CPU(cs);
+
+    ret = kvm_arm_get_core_regs(cs, errp);
+    if (ret) {
+        return ret;
+    }
+
     ret = kvm_get_vcpu_events(cpu);
     if (ret) {
         return ret;
-- 
2.53.0


