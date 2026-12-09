Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 944A3606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TJoxT2TO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbO5w-0005La-VY; Wed, 09 Dec 2026 15:16:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5j-0005GE-O6
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:16:46 -0500
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5i-0001gj-77
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:16:43 -0500
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f045b921caso9042375ad.3
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 12:16:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847400; x=1797452200; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sQYbIzhYybqZKpHEFkom106KOJMNZUoms04H7LpX2sA=;
 b=TJoxT2TO7BxwEVT0ZaIlZlAwswofknyr69GrOjthxMJwGYY2DuSv0nLe6sQOimWwH5
 8P5ax+3SDo/QDEMOFhovKEdrNDRzeyqU0K4l2/hQzBe+KwJtfvDS+vOk/GyBuQsStYZF
 jbRuUZ8M4P1o6XvQKjZThnJZCxcCNqOemqOSK+zsYRE4nXGzesqVs+45qN0kC8OAi2TM
 0vY+1DfJG9Y4AcgH9baStTR6yM9UPYptpmfQ8xEAmyj1L69efeVlVtohZIH3lsscWJlp
 sP4WLA1FRWSSiLUsKARaD9kawCwyz5JGpwpE9GyrqKXKVzmVNMuO6ijUF0okqYZuhpEN
 dcVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847400; x=1797452200;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sQYbIzhYybqZKpHEFkom106KOJMNZUoms04H7LpX2sA=;
 b=m6zcOh42+zLxI6nb2nZR2ZO8OQEidU1Wyi2KIRT5gdsBkwj0g1B6HcOV/LTtUOESGu
 q8vu38pKzBuTF6LsivoBBXvAY+8d0A/LTUKz9i70vfBCHjdUnCUKPlj8ZILYLhcE0o69
 ArCj2iftU6rNUzVRTzNnuwUF3QYC5sSW1rLO3lwZFLIupjd43DqHpY/MRBMHrtGAw+jK
 a83VviGIruJJ6xuZKWXbH1jEAej8+RYSvTTnrd4FiIm7AWIRWy8iRLyF5OrVVICYsBcL
 +8CQQt43ckLRxegO+qxHGJU/ZAHkwcKML3ow+BAeuuW7A2p9ljevOGVpTr2DJSoLWoIc
 KIjw==
X-Gm-Message-State: AB4q+uF+RNew3j7b1m1zgO3/VTce7kPy96tAbqhrSdou8sHVYd+xFj94
 K0QCNRVUJt5leNs7FqMEio/EJG47yVnl1bT/UZpEBsthuAhA7wmpYaHqc4ex4p/Zztw=
X-Gm-Gg: AZFdTZe6ZzBwXEdZhe0UViWAIx6xROvf99axf0vq5b9GJe9hn3WXbCvm0rjTABtcqTj
 N7lOWAvzFfbxWAyVF+Sh2iImHYBLHACibQYE4037XYDXVRaU1Kc3H7RBCEUhh8SnPkx2neoAptX
 DClrEYtvhfvj3T3sWn/2yCA4YftTeZZQKlk26Cf0CDsAm516Yw7OcphVUgguSOgL+MYddTXbrTe
 yVClJJVJ2VHIzwTbS7RJPO6qCID9vNR2OaGddDOrhBxLJg3LyxL9hNud+AKXt0V3EgJjOYBf11a
 tjlEeyKb7awC+q5v7b9LtFiR5MYW3JykqQvsWKbqNfY0IrNq6KD5CuMkHwPbDE+ZkzNS9NgkhXV
 SiRtGDDR0RdLW1z6wX5dybr7rBZohVSXIa+ROpQKWJOL+aeK4fw3i2XO1hO6wTOUVgTtdRTO4Og
 7hBCZ20GoxWXw7AEOhLgJhOSrvWj+dORYgNoYDgrdyrpesjowNvR8QQjzVQbjdrFpaeMLFGvemE
 SwxDzuDF7dMVY0CdtNerGfqVbkSkbwCXLJpBBUtg/anfGxB7bdKDqXOuZ83DUHjHbW9n0Y67KRT
 zUcEy9k6Pslgj71BcAHhAurXOCeXGTUuTrQ7A8AGVHHCpOyAOy6P+lnNRsagNwInb8KwmVJpxjP
 e
X-Received: by 2002:a17:903:4b07:b0:2ed:38c0:3328 with SMTP id
 d9443c01a7336-2f42c5725fdmr34504325ad.28.1796847399898; 
 Wed, 09 Dec 2026 12:16:39 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:39 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 07/24] target/arm/kvm: Use kvm_vm_check_extension() where
 necessary
Date: Wed,  9 Dec 2026 14:16:10 -0600
Message-ID: <20261209201627.358877-8-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::631;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x631.google.com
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

The Arm KVM code can return different values from KVM_CHECK_EXTENSION
depending on the VM type. Use kvm_vm_check_extension() where necessary
to ensure we get the right response from KVM.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Lorenzo Pieralisi <lorenzo.pieralisi@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index 63a3e78efd53..dc1004785cb0 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -384,7 +384,7 @@ static void kvm_arm_get_host_cpu_features(ARMHostCPUFeatures *ahcf, Error **errp
                              1 << KVM_ARM_VCPU_PTRAUTH_GENERIC);
     }
 
-    if (kvm_check_extension(kvm_state, KVM_CAP_ARM_PMU_V3)) {
+    if (kvm_vm_check_extension(kvm_state, KVM_CAP_ARM_PMU_V3)) {
         init.features[0] |= 1 << KVM_ARM_VCPU_PMU_V3;
         pmu_supported = true;
         features |= 1ULL << ARM_FEATURE_PMU;
@@ -695,7 +695,7 @@ int kvm_arch_init(MachineState *ms, KVMState *s)
         return -EINVAL;
     }
 
-    if (kvm_check_extension(s, KVM_CAP_ARM_NISV_TO_USER)) {
+    if (kvm_vm_check_extension(s, KVM_CAP_ARM_NISV_TO_USER)) {
         if (kvm_vm_enable_cap(s, KVM_CAP_ARM_NISV_TO_USER, 0)) {
             error_report("Failed to enable KVM_CAP_ARM_NISV_TO_USER cap");
         } else {
@@ -726,11 +726,11 @@ int kvm_arch_init(MachineState *ms, KVMState *s)
         }
     }
 
-    max_hw_wps = kvm_check_extension(s, KVM_CAP_GUEST_DEBUG_HW_WPS);
+    max_hw_wps = kvm_vm_check_extension(s, KVM_CAP_GUEST_DEBUG_HW_WPS);
     hw_watchpoints = g_array_sized_new(true, true,
                                        sizeof(HWWatchpoint), max_hw_wps);
 
-    max_hw_bps = kvm_check_extension(s, KVM_CAP_GUEST_DEBUG_HW_BPS);
+    max_hw_bps = kvm_vm_check_extension(s, KVM_CAP_GUEST_DEBUG_HW_BPS);
     hw_breakpoints = g_array_sized_new(true, true,
                                        sizeof(HWBreakpoint), max_hw_bps);
 
@@ -1978,7 +1978,7 @@ void kvm_arm_pvtime_init(ARMCPU *cpu, uint64_t ipa)
 
 void kvm_arm_steal_time_finalize(ARMCPU *cpu, Error **errp)
 {
-    bool has_steal_time = kvm_check_extension(kvm_state, KVM_CAP_STEAL_TIME);
+    bool has_steal_time = kvm_vm_check_extension(kvm_state, KVM_CAP_STEAL_TIME);
 
     if (cpu->kvm_steal_time == ON_OFF_AUTO_AUTO) {
         if (!has_steal_time || !arm_feature(&cpu->env, ARM_FEATURE_AARCH64)) {
-- 
2.53.0


