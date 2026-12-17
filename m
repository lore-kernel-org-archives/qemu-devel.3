Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECEF606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uopL82Wf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKLJ-0002Yp-5R; Thu, 17 Dec 2026 17:52:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJB5-0001uL-TH
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:31 -0500
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJAz-0002HH-R0
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:19 -0500
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-8e62bd929acso820359b3a.1
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 13:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543491; x=1798148291; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sQYbIzhYybqZKpHEFkom106KOJMNZUoms04H7LpX2sA=;
 b=uopL82WfiuuJxKEMKefNN2ToYRfHEpDJa0I7cSJ/6rIIWZyeAEm0dDmyf6TpoL2yFu
 630nxbPWCmuLbe5lFF3BGf7bDyez/mxGvSWXbdLTiChKizlaT4ZRr95hflfqeo2QfwSk
 Js5LfSfIWXc5O6Mv4nhlXALV1XU2ri7ln93NHcxSgAeN2Q+DEROWiGg/SlDZGSSzXNkZ
 fs7FrViFCedPUcp8J1smm9GTntrqiY4r8TnZ7Xc5FCtAvrZWFfMBmIpZASd+0RwFHJS8
 Dcy3qeawDvgIWtkSA21S4b2HzR6WuiTw6So81BsTHNShDm08xgTaGmQPL+XmAbGgSZIw
 uzJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543491; x=1798148291;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sQYbIzhYybqZKpHEFkom106KOJMNZUoms04H7LpX2sA=;
 b=Lgojltg++57qLtaLxQbhurNHiKe0f0F96mH1MGYa3ox1XAjPByuRtZjKBIMCru/XlH
 TB2udRpJtn0gEm1/GicpJnnDSweJWJZwryM7eVinl8TTRqDJo5nWaiSNVPlEb9iCNFxI
 2L+IdkOzRotOogodjC7YgGDuf0zpxDzhICKilLMONMHnOKnAVrwkKy4H0DYG9FLVWe0v
 x4Zp5JIOtnZ/+9SSgJ6m/xTAys9RsVm4QECGWeOe0xWHCVJxFw9obR8TC6T+9EdnPa7V
 /bz3Q+Pu9m8zB1oLwp173u5pcV4QnP6MLfWksAualE/qjCkyxYQWXfw/Z7ICP/1UunDp
 M7mg==
X-Gm-Message-State: AB4q+uHS8W/coBY9XsnT242EBy3KN15LU4FVoOrZyBTjjtWTeYwc3AVC
 HhD0ngosiWb58x0tVhJSNn8q5dWx5rvnqpL5B4xn9TZ9uDhPbS4kGq+lzXrVZw4n49Y=
X-Gm-Gg: AZFdTZesbMc0DmSiR0CX/VWGVBiTpwbhlFhCtp42trfywUGpUymudzgqMkAXv//diC0
 5uSPS1U8A2QGnqUO9UbIRVp9+CRzCSX4QyfUCp/iFS8kRsNEBFHxbeLQLSyHazHmdH9K4NUOZFl
 YCJ/mblc6lS/+8VzURPzhe1d7Bzikz28OKiaWWNuiMyi4oGkEK1N2CuC+4UZCmhW+d3+GgXAgAt
 okMb3eBeSy6eSnfW2htvtPyMkbeC5BFaCYio+CnaXJllcwpGgQ4l5RFiZ25UYsax3RBFplrEhHe
 3WwMCSvdYDJXqAamuqEG+dnK5qbDWwsptsYOOPnjzyZVlR3lB2+l1c028+Fhz7PtW7uhVPi93XE
 vnyEtzBSQacmVJQrnLJWUGmGQhQHk8VjCbb3G7NjdKLem+H/u4Q7wjUdLTY+xlpoGYPDxBypdwy
 Flu8KwTplDwYv0M9Jnc+DTS8FoHWe2pyIbwNiKDPzjP2UB6nSsg90SP9dBGgLqTJuHEtNlteNPn
 9W8y2pOJabg//aocikL2KSo5l1hK/W6DjK3xfQSF+REPafY/0qkVyUYYQFIhCR06ncRRPx2zEv+
 HTqFcr+TKhygipMcF/1zc7oqrKlhyDFWlP6jeKSTk1Mw+SyKstDQtCdr8ijAijuWDm1RSaKzio9
 +
X-Received: by 2002:a17:90a:1648:b0:3b9:7576:354b with SMTP id
 98e67ed59e1d1-3b975763cb2mr1713634a91.39.1797543491164; 
 Thu, 17 Dec 2026 13:38:11 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:10 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 07/24] target/arm/kvm: Use kvm_vm_check_extension() where
 necessary
Date: Thu, 17 Dec 2026 15:37:40 -0600
Message-ID: <20261217213757.2945959-8-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::434;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pf1-x434.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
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


