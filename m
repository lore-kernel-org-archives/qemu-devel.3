Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41204606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 22:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=QrBacnGe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xegGT-0003he-KP; Fri, 18 Dec 2026 17:17:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <magnuskulke@linux.microsoft.com>)
 id 1xegGC-0003Yo-Ks
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:17:10 -0500
Received: from linux.microsoft.com ([13.77.154.182])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <magnuskulke@linux.microsoft.com>) id 1xegGA-0007ow-1q
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:17:07 -0500
Received: from DESKTOP-TUU1E5L.localdomain (p50892ec8.dip0.t-ipconnect.de
 [80.137.46.200])
 by linux.microsoft.com (Postfix) with ESMTPSA id BE62120B7172;
 Fri, 18 Dec 2026 14:17:02 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com BE62120B7172
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1797632223;
 bh=+wAqRtyTLgv3UPyjMS+dsshNzq5DjyDeLodt/z8ztkE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=QrBacnGemtVntflpvepHMtTQT9I4Or60ly6D7MYKDpeBiaAzF+9UJbM3mJR/bh8bC
 S3AQZUS8ASoyhUPKiGZzT/+1XF+h6hskGkwyHxw42I99ayVy/JgFpFUgT4JPMRTGLT
 8IqaWzKoBZpwFq6L3MtNoOJM5yhgUWR4puk7wsro=
From: Magnus Kulke <magnuskulke@linux.microsoft.com>
To: qemu-devel@nongnu.org
Cc: Wei Liu <wei.liu@kernel.org>,
 =?UTF-8?q?Doru=20Bl=C3=A2nzeanu?= <dblanzeanu@linux.microsoft.com>,
 Magnus Kulke <magnuskulke@microsoft.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: [PULL 10/12] target/i386/mshv: add SynIC MSR init routine
Date: Fri, 18 Dec 2026 23:16:15 +0100
Message-Id: <20261218221617.266954-11-magnuskulke@linux.microsoft.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218221617.266954-1-magnuskulke@linux.microsoft.com>
References: <20261218221617.266954-1-magnuskulke@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=13.77.154.182;
 envelope-from=magnuskulke@linux.microsoft.com; helo=linux.microsoft.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Windows guests on Microsoft Hypervisor expect to be initialized with a
specific set of values in its SynIC MSRs, otherwise the paravirtualized
timers will not work and boot will stall.

Reference:

https://github.com/microsoft/openvmm/blob/8d4e0313/vmm_core/virt/src/x86/vp.rs

L1801-L1813

Signed-off-by: Magnus Kulke <magnuskulke@linux.microsoft.com>
Acked-by: Wei Liu <wei.liu@kernel.org>
---
 include/system/mshv.h       |  3 +++
 include/system/mshv_int.h   |  1 +
 target/i386/cpu.c           |  4 ++++
 target/i386/mshv/mshv-cpu.c |  5 +++++
 target/i386/mshv/synic.c    | 14 ++++++++++++++
 5 files changed, 27 insertions(+)

diff --git a/include/system/mshv.h b/include/system/mshv.h
index 864f2aa34d..1c80916619 100644
--- a/include/system/mshv.h
+++ b/include/system/mshv.h
@@ -79,4 +79,7 @@ void mshv_init_irq_routing(MshvState *s);
 /* cpuid */
 uint32_t mshv_get_supported_cpuid(uint32_t func, uint32_t idx, int reg);
 
+/* cpu */
+void mshv_arch_reset_vcpu(CPUState *cpu);
+
 #endif
diff --git a/include/system/mshv_int.h b/include/system/mshv_int.h
index a8d29edfd7..0bf07243f8 100644
--- a/include/system/mshv_int.h
+++ b/include/system/mshv_int.h
@@ -176,5 +176,6 @@ int mshv_set_siefp(int cpu_fd, const uint8_t *page);
 bool mshv_synic_enabled(const CPUState *cpu);
 int mshv_get_synthetic_timers(int cpu_fd, uint8_t *state);
 int mshv_set_synthetic_timers(int cpu_fd, const uint8_t *state);
+void mshv_init_synic(CPUState *cpu);
 
 #endif
diff --git a/target/i386/cpu.c b/target/i386/cpu.c
index 40974bee26..ae1ee69b5c 100644
--- a/target/i386/cpu.c
+++ b/target/i386/cpu.c
@@ -9568,6 +9568,10 @@ static void x86_cpu_reset_hold(Object *obj, ResetType type)
         kvm_arch_reset_vcpu(cpu);
     }
 
+    if (mshv_enabled()) {
+        mshv_arch_reset_vcpu(cs);
+    }
+
     x86_cpu_set_sgxlepubkeyhash(env);
 
     env->amd_tsc_scale_msr =  MSR_AMD64_TSC_RATIO_DEFAULT;
diff --git a/target/i386/mshv/mshv-cpu.c b/target/i386/mshv/mshv-cpu.c
index e8c65a1980..08603ef584 100644
--- a/target/i386/mshv/mshv-cpu.c
+++ b/target/i386/mshv/mshv-cpu.c
@@ -2599,6 +2599,11 @@ static int set_unimplemented_msr_action(int vm_fd)
     return 0;
 }
 
+void mshv_arch_reset_vcpu(CPUState *cpu)
+{
+    mshv_init_synic(cpu);
+}
+
 int mshv_arch_post_init_vm(int vm_fd)
 {
     int ret;
diff --git a/target/i386/mshv/synic.c b/target/i386/mshv/synic.c
index 4c629adc3a..7bd6727376 100644
--- a/target/i386/mshv/synic.c
+++ b/target/i386/mshv/synic.c
@@ -204,3 +204,17 @@ int mshv_set_siefp(int cpu_fd, const uint8_t *page)
 
     return 0;
 }
+
+void mshv_init_synic(CPUState *cpu)
+{
+    X86CPU *x86_cpu = X86_CPU(cpu);
+    CPUX86State *env = &x86_cpu->env;
+    size_t i;
+
+    env->msr_hv_synic_control  = 1;
+    env->msr_hv_synic_evt_page = 0;
+    env->msr_hv_synic_msg_page = 0;
+    for (i = 0; i < HV_SINT_COUNT; i++) {
+        env->msr_hv_synic_sint[i] = 0x10000;
+    }
+}
-- 
2.34.1


