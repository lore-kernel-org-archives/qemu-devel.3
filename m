Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB27606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 15:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=IQ855Z3E
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcOsp-0003n0-LY; Sat, 12 Dec 2026 10:19:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xcOsk-0003jj-9x; Sat, 12 Dec 2026 10:19:30 -0500
Received: from [115.124.30.111] (helo=out30-111.freemail.mail.aliyun.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xcOsc-0007U2-Gs; Sat, 12 Dec 2026 10:19:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1797088748; h=From:To:Subject:Date:Message-Id:MIME-Version;
 bh=zEeuyU5yW1C+wNVmGAHaC0nIIT/McoCbs/7w145yK4s=;
 b=IQ855Z3ENyw3GL3zp3drzC9/X7duhx4DAobbqSDFA7cbmstQLdOKqw2VBg1lCocHUQasxj8dJL8ivzmEnl4JXcqyQsWL1ebzUHUsKDuhGdqV96RzxaxJezFrB9clYv/mPhiMBYjIdqvV37GcTop9dgEMLwxcxlOMWHRznu7mJkQ=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R161e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033037009110;
 MF=zhiwei_liu@linux.alibaba.com; NM=1; PH=DS; RN=8; SR=0;
 TI=SMTPD_---0XH0D3v-_1797088746; 
Received: from localhost.localdomain(mailfrom:zhiwei_liu@linux.alibaba.com
 fp:SMTPD_---0XH0D3v-_1797088746 cluster:ay36) by smtp.aliyun-inc.com;
 Sat, 12 Dec 2026 23:19:07 +0800
From: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com
Subject: [PATCH v9 3/9] target/riscv: Integrate Smsd MPT checks into the MMU
Date: Sat, 12 Dec 2026 23:18:40 +0800
Message-Id: <22644d356995d15e877a00c97c88d4ae94938bdf.1797007500.git.zhiwei_liu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <cover.1797007500.git.zhiwei_liu@linux.alibaba.com>
References: <cover.1797007500.git.zhiwei_liu@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 115.124.30.111 (deferred)
Received-SPF: pass client-ip=115.124.30.111;
 envelope-from=zhiwei_liu@linux.alibaba.com;
 helo=out30-111.freemail.mail.aliyun.com
X-Spam_score_int: -166
X-Spam_score: -16.7
X-Spam_bar: ----------------
X-Spam_report: (-16.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check final accesses and implicit page-table reads and A/D writes.
Preserve access faults through nested translation. Require read-write
MPT permission for shadow-stack accesses. Use otherwise unused TLB
contexts for HLVX so its MPT read permission is independent of PTE X.

Signed-off-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
---
 target/riscv/internals.h      | 12 +++++
 target/riscv/tcg/cpu_helper.c | 87 ++++++++++++++++++++++++++++++++---
 target/riscv/tcg/op_helper.c  |  3 ++
 3 files changed, 95 insertions(+), 7 deletions(-)

diff --git a/target/riscv/internals.h b/target/riscv/internals.h
index 5466879a4a..5d4a1c0419 100644
--- a/target/riscv/internals.h
+++ b/target/riscv/internals.h
@@ -42,10 +42,22 @@
 #define MMUIdx_M            3
 #define MMU_2STAGE_BIT      (1 << 2)
 #define MMU_IDX_SS_WRITE    (1 << 3)
+/* HLVX uses the otherwise unused M-mode + two-stage TLB entries. */
+#define MMUIdx_HLVX_U       7
+#define MMUIdx_HLVX_S       15
+
+static inline bool mmuidx_hlvx(int mmu_idx)
+{
+    return mmu_idx == MMUIdx_HLVX_U || mmu_idx == MMUIdx_HLVX_S;
+}
 
 static inline privilege_mode_t mmuidx_priv(int mmu_idx)
 {
     privilege_mode_t ret = mmu_idx & 3;
+
+    if (mmuidx_hlvx(mmu_idx)) {
+        return mmu_idx == MMUIdx_HLVX_U ? PRV_U : PRV_S;
+    }
     if (ret == MMUIdx_S_SUM) {
         ret = PRV_S;
     }
diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 0755582402..fa55762084 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -1020,6 +1020,24 @@ static int get_physical_address_pmp(CPURISCVState *env, int *prot, hwaddr addr,
     return TRANSLATE_SUCCESS;
 }
 
+/* MPT permissions do not inherit MXR or HLVX permission overrides. */
+static int get_physical_address_mpt(CPURISCVState *env, int *prot, hwaddr addr,
+                                    MMUAccessType access_type,
+                                    privilege_mode_t mode)
+{
+    if (!riscv_cpu_cfg(env)->ext_smsd || env->mptmode == SMMPTBARE ||
+        mode == PRV_M) {
+        *prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
+        return TRANSLATE_SUCCESS;
+    }
+
+    if (!smmpt_check_access(env, addr, prot, access_type)) {
+        *prot = 0;
+        return TRANSLATE_MPT_FAIL;
+    }
+    return TRANSLATE_SUCCESS;
+}
+
 /* Returns 'true' if a svukte address check is needed */
 static bool do_svukte_check(CPURISCVState *env, bool first_stage,
                             privilege_mode_t mode, bool virt)
@@ -1071,7 +1089,8 @@ static bool check_svukte_addr(CPURISCVState *env, vaddr addr)
 
 static bool is_physical_access_fault(int ret)
 {
-    return ret == TRANSLATE_PMP_FAIL || ret == TRANSLATE_PMA_FAIL;
+    return ret == TRANSLATE_PMP_FAIL || ret == TRANSLATE_PMA_FAIL ||
+           ret == TRANSLATE_MPT_FAIL;
 }
 
 /*
@@ -1116,7 +1135,8 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
     hwaddr ppn;
     int napot_bits = 0;
     target_ulong napot_mask;
-    bool is_sstack_idx = ((mmu_idx & MMU_IDX_SS_WRITE) == MMU_IDX_SS_WRITE);
+    bool is_sstack_idx = (mmu_idx & MMU_IDX_SS_WRITE) &&
+                         access_type != MMU_INST_FETCH;
     bool sstack_page = false;
 
     if (do_svukte_check(env, first_stage, mode, virt) &&
@@ -1277,6 +1297,13 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
             pte_addr = base + idx * ptesize;
         }
 
+        int mpt_prot;
+        int mpt_ret = get_physical_address_mpt(env, &mpt_prot, pte_addr,
+                                               MMU_DATA_LOAD, PRV_S);
+        if (mpt_ret != TRANSLATE_SUCCESS) {
+            return mpt_ret;
+        }
+
         int pmp_prot;
         int pmp_ret = get_physical_address_pmp(env, &pmp_prot, pte_addr,
                                                sxlen_bytes,
@@ -1559,6 +1586,13 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
             }
         }
 
+        int mpt_prot;
+        int mpt_ret = get_physical_address_mpt(env, &mpt_prot, pte_addr,
+                                               MMU_DATA_STORE, PRV_S);
+        if (mpt_ret != TRANSLATE_SUCCESS) {
+            return mpt_ret;
+        }
+
         pmp_ret = get_physical_address_pmp(env, &pmp_prot, pte_addr,
                                            sxlen_bytes, MMU_DATA_STORE, PRV_S);
         if (pmp_ret != TRANSLATE_SUCCESS) {
@@ -1708,6 +1742,9 @@ void riscv_cpu_do_transaction_failed(CPUState *cs, hwaddr physaddr,
     RISCVCPU *cpu = RISCV_CPU(cs);
     CPURISCVState *env = &cpu->env;
 
+    if (access_type == MMU_INST_FETCH && mmuidx_hlvx(mmu_idx)) {
+        access_type = MMU_DATA_LOAD;
+    }
     if (access_type == MMU_DATA_STORE) {
         cs->exception_index = RISCV_EXCP_STORE_AMO_ACCESS_FAULT;
     } else if (access_type == MMU_DATA_LOAD) {
@@ -1728,6 +1765,11 @@ void riscv_cpu_do_unaligned_access(CPUState *cs, vaddr addr,
 {
     RISCVCPU *cpu = RISCV_CPU(cs);
     CPURISCVState *env = &cpu->env;
+    bool hlvx = access_type == MMU_INST_FETCH && mmuidx_hlvx(mmu_idx);
+
+    if (hlvx) {
+        access_type = MMU_DATA_LOAD;
+    }
     switch (access_type) {
     case MMU_INST_FETCH:
         cs->exception_index = RISCV_EXCP_INST_ADDR_MIS;
@@ -1735,14 +1777,14 @@ void riscv_cpu_do_unaligned_access(CPUState *cs, vaddr addr,
     case MMU_DATA_LOAD:
         cs->exception_index = RISCV_EXCP_LOAD_ADDR_MIS;
         /* shadow stack mis aligned accesses are access faults */
-        if (mmu_idx & MMU_IDX_SS_WRITE) {
+        if ((mmu_idx & MMU_IDX_SS_WRITE) && !hlvx) {
             cs->exception_index = RISCV_EXCP_LOAD_ACCESS_FAULT;
         }
         break;
     case MMU_DATA_STORE:
         cs->exception_index = RISCV_EXCP_STORE_AMO_ADDR_MIS;
         /* shadow stack mis aligned accesses are access faults */
-        if (mmu_idx & MMU_IDX_SS_WRITE) {
+        if ((mmu_idx & MMU_IDX_SS_WRITE) && !hlvx) {
             cs->exception_index = RISCV_EXCP_STORE_AMO_ACCESS_FAULT;
         }
         break;
@@ -1790,6 +1832,8 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     bool first_stage_error = true;
     bool two_stage_lookup = mmuidx_2stage(mmu_idx);
     bool two_stage_indirect_error = false;
+    bool hlvx = access_type == MMU_INST_FETCH && mmuidx_hlvx(mmu_idx);
+    MMUAccessType physical_access = hlvx ? MMU_DATA_LOAD : access_type;
     int ret = TRANSLATE_FAIL;
     privilege_mode_t mode = mmuidx_priv(mmu_idx);
     /* default TLB page size */
@@ -1839,7 +1883,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
 
             if (ret == TRANSLATE_SUCCESS) {
                 ret = get_physical_address_pmp(env, &prot_pmp, pa,
-                                               size, access_type, mode);
+                                               size, physical_access, mode);
                 tlb_size = pmp_get_tlb_size(env, pa);
 
                 qemu_log_mask(CPU_LOG_MMU,
@@ -1847,6 +1891,9 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
                               " %d tlb_size %" HWADDR_PRIu "\n",
                               __func__, pa, ret, prot_pmp, tlb_size);
 
+                if (hlvx) {
+                    prot_pmp = (prot_pmp & PAGE_READ) ? PAGE_EXEC : 0;
+                }
                 prot &= prot_pmp;
             } else {
                 /*
@@ -1874,7 +1921,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
 
         if (ret == TRANSLATE_SUCCESS) {
             ret = get_physical_address_pmp(env, &prot_pmp, pa,
-                                           size, access_type, mode);
+                                           size, physical_access, mode);
             tlb_size = pmp_get_tlb_size(env, pa);
 
             qemu_log_mask(CPU_LOG_MMU,
@@ -1882,10 +1929,36 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
                           " %d tlb_size %" HWADDR_PRIu "\n",
                           __func__, pa, ret, prot_pmp, tlb_size);
 
+            if (hlvx) {
+                prot_pmp = (prot_pmp & PAGE_READ) ? PAGE_EXEC : 0;
+            }
             prot &= prot_pmp;
         }
     }
 
+    if (ret == TRANSLATE_SUCCESS) {
+        int mpt_prot;
+
+        ret = get_physical_address_mpt(env, &mpt_prot, pa,
+                                       physical_access, mode);
+        /* Shadow stack instructions require both read and write permissions. */
+        if ((mmu_idx & MMU_IDX_SS_WRITE) &&
+            access_type != MMU_INST_FETCH &&
+            (mpt_prot & (PAGE_READ | PAGE_WRITE)) !=
+            (PAGE_READ | PAGE_WRITE)) {
+            ret = TRANSLATE_MPT_FAIL;
+        }
+        if (riscv_cpu_cfg(env)->ext_smsd) {
+            qemu_log_mask(CPU_LOG_MMU,
+                          "%s MPT address=" HWADDR_FMT_plx " ret %d prot %d\n",
+                          __func__, pa, ret, mpt_prot);
+        }
+        if (hlvx) {
+            mpt_prot = (mpt_prot & PAGE_READ) ? PAGE_EXEC : 0;
+        }
+        prot &= mpt_prot;
+    }
+
     if (is_physical_access_fault(ret)) {
         pmp_pma_violation = true;
     }
@@ -1914,7 +1987,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
         cpu_check_watchpoint(cs, address, size, MEMTXATTRS_UNSPECIFIED,
                              wp_access, retaddr);
 
-        raise_mmu_exception(env, address, access_type, pmp_pma_violation,
+        raise_mmu_exception(env, address, physical_access, pmp_pma_violation,
                             first_stage_error, two_stage_lookup,
                             two_stage_indirect_error);
         cpu_loop_exit_restore(cs, retaddr);
diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
index f9c79fe6b9..159f1ea503 100644
--- a/target/riscv/tcg/op_helper.c
+++ b/target/riscv/tcg/op_helper.c
@@ -722,6 +722,9 @@ static int check_access_hlsv(CPURISCVState *env, bool x, uintptr_t ra)
     if (!x && mode == PRV_S && get_field(env->vsstatus, MSTATUS_SUM)) {
         mode = MMUIdx_S_SUM;
     }
+    if (x && riscv_cpu_cfg(env)->ext_smsd) {
+        return mode == PRV_U ? MMUIdx_HLVX_U : MMUIdx_HLVX_S;
+    }
     return mode | MMU_2STAGE_BIT;
 }
 
-- 
2.43.0


