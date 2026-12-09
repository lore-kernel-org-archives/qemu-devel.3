Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49680606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=U/LJxb5P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbO5t-0005JT-QA; Wed, 09 Dec 2026 15:16:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5g-0005FR-Er
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:16:40 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5e-0001fG-82
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:16:40 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f052ae3c86so7849285ad.1
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 12:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847396; x=1797452196; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R6shKTPJO2OMKOtP1Scv42yaR7N4lg4logstoB5OC0Q=;
 b=U/LJxb5PyftoX8xizf4k5By7wPLiPu53qtz+dGgeDtNBNca5FAvMlx7jrmMKurR1AJ
 doHfR5Brfy26WwId7vBpKM7wwolX3Mcj33VNfzfaS2BvAQDvN+ZyviGpaNdwR4Gk3Wyd
 wXvc8Mh0kZvscP2x3wYJYCDqcpC/VHZN/Hotzra7wzUw6K9fWJAnCUuS3zkDxdclSpST
 gBNkz3PLduRyUunlDBeSBFir54phNsZSsJX7qStrDte5ZMp3b3wyK/T2MRbrj57M6Tts
 YCk30BK0Xn9wUMvLzKgP2DNJl5AasnO924fbou4qRESItTECj5B1CFsKzlYp/sIULeS8
 7Rjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847396; x=1797452196;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=R6shKTPJO2OMKOtP1Scv42yaR7N4lg4logstoB5OC0Q=;
 b=b8W0fgcs9GpU4zV/Pq56/njo40ISr1XWoAPmvUg4CGZJ+Atv0LV8h7PPE+32yg7lOD
 h2KiKOBDt0BNXDku8TIDfmVxWKdLo5C2KAZODqyXjTZ5lgljgeEHu/g4mmMstMMKy+1Z
 F3S9eqz/cyCzYIVz2GRr5bm/SAoLwBp6DTBvgoAZb6lpA9Fowg8ABsS7zU1+zo6kbsb2
 udEwKbX/sXVEOCmU7A7uYbyppT4mjakb3406QENw/3lrFw5PJQ8VV246rTLbYryf7VT7
 NGkrf8js77Ooh+0ZJof6xAiAjdeSKxm44cJkJLmrcj7twITOy6nBzqhgyDwyaktggV9E
 6fNw==
X-Gm-Message-State: AB4q+uEzXlNb7nwhiwy96dGjMjiEZJi/FS76exWmzlINdjdhQEwzmLnO
 Yfv37MtysgcXPQ+7YMAjG3i6JetMFc9xsd1qE4qrAwhS2hxcjdhw4L/5du7brOVHRXDke4qpv3A
 3dbhs
X-Gm-Gg: AZFdTZeccqWRbywL2ly1nUa1pJ3DtZ1lcdna/SZhTsQfKJTFP/2CPY8ehpg76KhIWcY
 OGJiHmUOb2D3H3g//+QIVclOUVSb9h73tF5ph6Qx8+81B6vlKwux9PJ7C/JFReqhLGtc7RHyfpP
 yd4YTfVvLa0u40mLr5+msv/+Azi9M/gFgFREml7KvgNbHvrE8DmdHUrQvzH0mzYQJb72zh1NDjp
 J6KJmM6Z6U7ay0KlV6UC7hhazsJ3QIE8QgvU/D48sHBEHXGfi+oY7dH3h5VjDkYfpvX+xSPNPPO
 wPwYWvG5CXebLORQ9MqMewX29rfTj//dFOSAU9Yv+tpPO4RZYXspMl8XIQ3CSw1EthPzlTMAdtf
 4bJsaKcn3IVacUfeBK4H+SALA2e9Qs2vqUD/Jp9DhYYtGcJthVH7Q/W2MZyYXsSugMMnDKzzq9R
 +uja8e901hCCfAtFo1WiG03bIDe0qCiqyaJWaINiKvRA0xr4bUISaz8JZB1xRTkHrAf95OEMYDh
 It4ieC2k4TQGMSpk1BRqmuI0RBuAwSqAmfsgIF+tykcPnZi898Y4GCRUybugSgT2EWjOpsry1tF
 14DOJGoGC3CqinYOHBwiI6bsJkiG2WWQs3MYA6VlqVy75TtHc8MQVDht
X-Received: by 2002:a17:902:dacc:b0:2e9:5175:2eb with SMTP id
 d9443c01a7336-2f42c33e816mr40494795ad.1.1796847395578; 
 Wed, 09 Dec 2026 12:16:35 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:35 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 04/24] target/arm/kvm: Split kvm_arch_get/put_registers
Date: Wed,  9 Dec 2026 14:16:07 -0600
Message-ID: <20261209201627.358877-5-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x634.google.com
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


