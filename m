Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983E7606A688
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a55hQlB2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfo9R-0004jg-5O; Mon, 21 Dec 2026 19:54:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8o-0004ej-7U
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:17 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8m-0000OH-Di
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:09 -0500
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b567ae3d54so98150a91.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900846; x=1798505646; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Gffs3NzNyhPaTu7w77QXfFbHAkn0sYhQ/NpzT1cvPew=;
 b=a55hQlB2RR5+swMil8CRDMbnkrr7IBNltejNAgs/0dnsKoM/2liOsG8Zc5qJrbNwwU
 C9ll7tYLPAJ8VycBZCmlBlkhO63MuMIFKMXA5gfZEeB4G2rCmlD4N2lCz363hkjfWOV/
 WfqjiSp4Lj0JVzBa28ZD2sMD9DwjYnHQ51YlYaN08zNszcHZp5A4I72d+PWbDHnV5DVC
 Q09BO05ZWAt84M5RbQZ+akjaNPpnfCqPE9KG+WD4vilMLO2ngmXaVLC5qigCGg19RDI1
 hFTMGiloCHdUbSrTfTt8CtmqAsIrT16dSbmpxe9aBK6FyARDfa1s/C7H54aOSnG8hDeD
 kC8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900846; x=1798505646;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Gffs3NzNyhPaTu7w77QXfFbHAkn0sYhQ/NpzT1cvPew=;
 b=fa30bV74fXFHmSiVp0PR2F+0TAYVQwkvt3GbUl48CglC6P1IStXMHJdOgi8bSpg70D
 3G9OrUQ2tMGGEcHorGqFMJDnFPYayxK011+svS8dQTCVEUqis2lJ1H05t93I4ejscao7
 8z2E0VXBYctx2l6z4rBzdmr+mZMs7JgrWkcgUtWNrq3lKOpyMjGf1laHnZnXAPDtT9aA
 FiQ7sVWCawLnCYlPhBwdOUSszalw9oH6oCXJpVUTas+vOj17tjC0MrTBccwCxraOCspJ
 CLJpJP279FDh2gK96LsE6sGILUUvZ2EnGr3imrg867sGj2GLhToeLA83rlwPiZxstEWv
 5+Ig==
X-Gm-Message-State: AB4q+uFlyA9kaFML+a4blwzsqRKyUJnBsP2DFtS91cHGvoTH0QlaEU95
 rv6YEkyXIinIVQVJgyCG1Z65Z+fWZFj3uGhT2bFgmSfCsTmkcQpjG6+ULtda3/Vq
X-Gm-Gg: AZFdTZcQN1gkOf6hFJ0UroGWkWy/T7iw8Hz3Q7p09ZmZt0xpPwM2y5G4FOI4U/B9B1+
 odGCXI/XBT0z/npeY20SLjdcSX9qR4avAX4aBzyf1timFP0us+BE4NZGfG9McoKhFwjnwrpM8z3
 r2AZOXcGrIpQ1DvmdSfXdxzsz/Ay5A9asJlzsQLGj3UaU97a3RmymK81uKsqS++KM/+g0ZIjMTV
 3NxirPgFfBLtnVJH5wN/8JbvnXp35lcgu6jMnDyygdMgph6Bywi1Jl0gOXjmxCPlCkxZ7T/WoTa
 DcMLPsK8jK+kUM6qijIf7vXeQP95pM0SP2Xn9JG1ZVSWGDFWEbmASyjZan59xGAvFdsyGdfBPKa
 gsEcT+d7v5XrCbw1wlklD3ZAw6aM507Cs5KyNLhu+7DuXgJFrn3ss4kp9Dzpsls+/d1CPoYatUc
 tglE3Ix/QTVc/iHYU3xr5a+NPgcnRHSsOGT4/zy+aW6CCzCdNJpVQRnfeKdnfJ/pqXCH1m1l2na
 wnLUqSgIBHThwSoqUNN5/uTdZ58NmHCOi1IPyvigz2VM0ktkpty05m7Bym6gQ7vD1CSVHwoY/eT
 WJHzkdXbq/+Xo6WcG+2XCKwO9fB996WU93lqT7KhV03EVrgX5BrCgXix1CLz38MlBvU8
X-Received: by 2002:a17:90b:4b04:b0:3bb:abc9:bdd5 with SMTP id
 98e67ed59e1d1-3bbbb226fadmr422765a91.15.1797900845523; 
 Mon, 21 Dec 2026 16:54:05 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.54.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:54:04 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Wang Yechao <wang.yechao255@zte.com.cn>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 11/91] target/riscv/kvm: Sync SBI STA shmem registers with KVM
Date: Tue, 22 Dec 2026 10:50:02 +1000
Message-ID: <20261222005122.284896-12-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=alistair23@gmail.com; helo=mail-pj1-x102d.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wang Yechao <wang.yechao255@zte.com.cn>

Now that SBI STA support is detected, synchronize the shared memory
address (shmem_lo and shmem_hi) between KVM and QEMU using the
KVM_REG_RISCV_SBI_STA one-reg interface.

The shmem address is configured by the guest, so QEMU does not
need to perform put reg operations during reset.

Signed-off-by: Wang Yechao <wang.yechao255@zte.com.cn>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Message-ID: <20261022022535.437892-3-wang.yechao255@zte.com.cn>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/cpu.h         |  6 +++
 target/riscv/kvm/kvm-cpu.c | 97 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 103 insertions(+)

diff --git a/target/riscv/cpu.h b/target/riscv/cpu.h
index 49a1186bdbb2..59de6129a812 100644
--- a/target/riscv/cpu.h
+++ b/target/riscv/cpu.h
@@ -34,6 +34,9 @@
 #include "cpu_cfg.h"
 #include "qapi/qapi-types-common.h"
 #include "cpu-qom.h"
+#ifdef CONFIG_KVM
+#include <linux/kvm.h>
+#endif
 
 typedef struct CPUArchState CPURISCVState;
 
@@ -550,6 +553,9 @@ struct CPUArchState {
     /* KVM multiprocessor state */
     uint32_t kvm_mp_state;
     bool kvm_mp_state_loaded;
+
+    /* kvm sbi state */
+    struct kvm_riscv_sbi_sta kvm_sbi_sta;
 #endif /* CONFIG_KVM */
 };
 
diff --git a/target/riscv/kvm/kvm-cpu.c b/target/riscv/kvm/kvm-cpu.c
index 01642c6b49ce..7c9c7f04f756 100644
--- a/target/riscv/kvm/kvm-cpu.c
+++ b/target/riscv/kvm/kvm-cpu.c
@@ -125,6 +125,11 @@ static uint64_t kvm_riscv_vector_reg_id(RISCVCPU *cpu,
     KVM_RISCV_REG_ID_ULONG(KVM_REG_RISCV_VECTOR, \
                            KVM_REG_RISCV_VECTOR_CSR_REG(name))
 
+#define RISCV_SBI_STA_REG(name) \
+    KVM_RISCV_REG_ID_ULONG(KVM_REG_RISCV_SBI_STATE, \
+                           KVM_REG_RISCV_SBI_STA | \
+                           KVM_REG_RISCV_SBI_STA_REG(name))
+
 #define KVM_RISCV_GET_TIMER(cs, name, reg) \
     do { \
         int ret = kvm_get_one_reg(cs, RISCV_TIMER_REG(name), &reg); \
@@ -1012,6 +1017,88 @@ static int kvm_riscv_put_regs_vector(CPUState *cs)
     return ret;
 }
 
+static int kvm_riscv_get_regs_sbi_sta(CPUState *cs)
+{
+    RISCVCPU *cpu = RISCV_CPU(cs);
+    CPURISCVState *env = &cpu->env;
+    target_ulong reg;
+    int ret = 0;
+
+    if (!kvm_sbi_sta.supported) {
+        return 0;
+    }
+
+    ret = kvm_get_one_reg(cs, RISCV_SBI_STA_REG(shmem_lo), &reg);
+    if (ret) {
+        return ret;
+    }
+    env->kvm_sbi_sta.shmem_lo = reg;
+
+    ret = kvm_get_one_reg(cs, RISCV_SBI_STA_REG(shmem_hi), &reg);
+    if (ret) {
+        return ret;
+    }
+    env->kvm_sbi_sta.shmem_hi = reg;
+
+    return ret;
+}
+
+static int kvm_riscv_get_regs_sbi_state(CPUState *cs)
+{
+    int ret = 0;
+
+    ret = kvm_riscv_get_regs_sbi_sta(cs);
+    if (ret) {
+        return ret;
+    }
+
+    return 0;
+}
+
+static int kvm_riscv_put_regs_sbi_sta(CPUState *cs)
+{
+    RISCVCPU *cpu = RISCV_CPU(cs);
+    CPURISCVState *env = &cpu->env;
+    target_ulong reg;
+    int ret = 0;
+
+    if (!kvm_sbi_sta.supported) {
+        return 0;
+    }
+
+    reg = env->kvm_sbi_sta.shmem_lo;
+    ret = kvm_set_one_reg(cs, RISCV_SBI_STA_REG(shmem_lo), &reg);
+    if (ret) {
+        return ret;
+    }
+
+    reg = env->kvm_sbi_sta.shmem_hi;
+    ret = kvm_set_one_reg(cs, RISCV_SBI_STA_REG(shmem_hi), &reg);
+    if (ret) {
+        return ret;
+    }
+
+    return ret;
+}
+
+static int kvm_riscv_put_regs_sbi_state(CPUState *cs, KvmPutState level)
+{
+    int ret = 0;
+
+    /*
+     * The shmem address of SBI STA is configured by the guest. During reset,
+     * QEMU does not need to perform put reg operations.
+     */
+    if (level != KVM_PUT_RESET_STATE) {
+        ret = kvm_riscv_put_regs_sbi_sta(cs);
+        if (ret) {
+            return ret;
+        }
+    }
+
+    return ret;
+}
+
 typedef struct KVMScratchCPU {
     int kvmfd;
     int vmfd;
@@ -1435,6 +1522,11 @@ int kvm_arch_get_registers(CPUState *cs, Error **errp)
         return ret;
     }
 
+    ret = kvm_riscv_get_regs_sbi_state(cs);
+    if (ret) {
+        return ret;
+    }
+
     if (cap_has_mp_state) {
         struct kvm_mp_state mp_state;
 
@@ -1522,6 +1614,11 @@ int kvm_arch_put_registers(CPUState *cs, KvmPutState level, Error **errp)
         return ret;
     }
 
+    ret = kvm_riscv_put_regs_sbi_state(cs, level);
+    if (ret) {
+        return ret;
+    }
+
     if (KVM_PUT_RESET_STATE == level) {
         CPURISCVState *env = &RISCV_CPU(cs)->env;
 
-- 
2.56.1


