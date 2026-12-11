Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85B9606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BZ/tBgMr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAL3-0008QB-GM; Fri, 11 Dec 2026 18:47:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAKE-0007gG-8p
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:47:15 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAKC-0002I6-66
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:46:53 -0500
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b421e8d111so900229a91.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032811; x=1797637611; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=deqovtzusli/dCVJN2FDy351i/NpuD7XonHgHs18rSg=;
 b=BZ/tBgMrcIUG7GJONHs0sanU9vpvZqD8yhmjgbYQdD7ewv3jAwl6oVz846UpD+Fa3Q
 3Jt/MBdhZLGSeJVUzsetB2DYeDTZ8vOz4cepkF/7du3I+LvbMSH4oUSl+xTE1nMR6P0V
 ApOf+Y26dvUjfcwXcUjbCd5oSlYP1TUD0dLZzrH3J7wjAJZFRPDJGXa23trVU3zKqAPp
 V2loKRH8iyKXOWXE8LIM8xEOHy6BvsIdX6GvqUZ7NcqfGzH9oXK/R6e6hprQ5qcu7DP7
 w2Zd//JI8ncINOou/WRF2kS7c8miWO/VVJUpPnpECCfPqzz63gPiNBSU4j3y1KLVf7IO
 MXEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032811; x=1797637611;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=deqovtzusli/dCVJN2FDy351i/NpuD7XonHgHs18rSg=;
 b=AdssP9eJvreBfQa6mPCYIzRrs4LtN21z3crZ7Yr0YFzLfC6CHuKtsabezS5tnopIE3
 qzBkRrext9Sj4xd2ci3SyGyP08ZL00W6NQH2TjKLGBQXCdCz9KMYU1UzhyHa6MA4g/nS
 bm+WQo4HA3Wz6QuT5k2ekxPNBO3un8CbKQkKoHQV4NjE9ob+/XFwIZwmqRoZeAMDjTc/
 9PkrOypcRYEI6Gm1unJ6trlOuZ7c3D1T2ZbiA+tLXFdwYeiiHq6qq5P/cAnHX42pNxpp
 kH/Z2LhrU1wuYafxX6PK7dJLQ267/TP+upSPMa3INNyhGsY+A4BclWIzMKkq/a2tIPR5
 UwXA==
X-Gm-Message-State: AB4q+uErTUt21+t2Yp/oyqlYeaVoxhbZOGHqDGKep1yRLyMPhp0ZJsQ9
 YPEx0nW6qoTp0QlVkR6jKu5sGqtgJ6d5z9KCXQmbgM9GYL5n/fsNjHspff9Rb9Z0oe0viQCigug
 Qmcxf
X-Gm-Gg: AZFdTZdbXcA03CbRHVKUw28Jlhk1D3rddjjbRKDDdEQ7sUGbxXDZWhPR5bFNP4fPvkw
 /daQiP4+mDun0hBBzdqaZQj+RyjSf7U2gUh2vvKAh/eCzhIPvEtQa+SJjO9bhiHh6VUgAyjnSAU
 0ZS0EtQLdfp/wY+vKV+oSrE0mPiSrYtzLsJFM6exbcC+07vHpRhhi6cmHPz5ovVl/ZwRAOCJgNj
 Oh1dEt0RmLr4A2KpQTYjdLrMbf/rIlUviIbMZPZgO/5b3ai+cBUQsajATzUP8b1poQGyn0nOqFi
 owpHfqXGL6N2BlMzlM9ou1ndpYetBSu8HQza98vrbaq6E/lUc3vCKXc/8nnGa8POOI3fgAYM/36
 u2UzeTTwdqdh5o4UCu9B0qaeZnc6KAsjU2wOoEvLmaudiMqwQFhCuRFokMLgJOuncBrlYYRLbCk
 okhdpEUkFEmj/RbGSozUfPba7ld8QX8F/WL58ddaB8pqswyiIpVkoEEdD6jaWwgL6eozdhwL87S
 KGXHcuzzfeaC9G7YOABx+nJzmYZTIs2a51a8cBDiwrunbI+JpVJ5kngJQ+8FsVOPWl/vM93Thxb
 lKgLjio+OJsqT+12aStRXMaF5G2igwuUhf0Mbr5JIKJXlkWKpeEcveowdwqp5lkT5YKlRNISp5o
 d+nJ5KLYCCinoSVAo8g==
X-Received: by 2002:a17:90a:e7c2:b0:3b5:aa21:c5e2 with SMTP id
 98e67ed59e1d1-3b8ba856d17mr3924261a91.49.1797032810561; 
 Fri, 11 Dec 2026 15:46:50 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4c2b03sm5791545a91.8.2026.12.11.15.46.49
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:46:50 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 45/51] target/sparc: Convert to TCGCPUOps.tlb_fill_align
Date: Sat, 12 Dec 2026 10:41:56 +1100
Message-ID: <20261211234202.2345016-46-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x102d.google.com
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

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/sparc/cpu.h        |  7 ++++---
 target/sparc/cpu.c        |  2 +-
 target/sparc/mmu_helper.c | 44 +++++++++++++++++++++++++--------------
 3 files changed, 33 insertions(+), 20 deletions(-)

diff --git a/target/sparc/cpu.h b/target/sparc/cpu.h
index 3c1ba223eb..5ee5e5a0c0 100644
--- a/target/sparc/cpu.h
+++ b/target/sparc/cpu.h
@@ -597,9 +597,10 @@ G_NORETURN void cpu_raise_exception_ra(CPUSPARCState *, int, uintptr_t);
 /* cpu_init.c */
 void cpu_sparc_set_id(CPUSPARCState *env, unsigned int cpu);
 /* mmu_helper.c */
-bool sparc_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                        MMUAccessType access_type, int mmu_idx,
-                        bool probe, uintptr_t retaddr);
+bool sparc_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                              vaddr addr, MMUAccessType access_type,
+                              int mmu_idx, MemOp memop, int size,
+                              bool probe, uintptr_t retaddr);
 target_ulong mmu_probe(CPUSPARCState *env, target_ulong address, int mmulev);
 void dump_mmu(CPUSPARCState *env);
 
diff --git a/target/sparc/cpu.c b/target/sparc/cpu.c
index 7729413698..2859c533e9 100644
--- a/target/sparc/cpu.c
+++ b/target/sparc/cpu.c
@@ -1076,7 +1076,7 @@ static const TCGCPUOps sparc_tcg_ops = {
     .mmu_index = sparc_cpu_mmu_index,
 
 #ifndef CONFIG_USER_ONLY
-    .tlb_fill = sparc_cpu_tlb_fill,
+    .tlb_fill_align = sparc_cpu_tlb_fill_align,
     .pointer_wrap = sparc_pointer_wrap,
     .cpu_exec_interrupt = sparc_cpu_exec_interrupt,
     .cpu_exec_reset = cpu_reset,
diff --git a/target/sparc/mmu_helper.c b/target/sparc/mmu_helper.c
index 07ba25dfce..e3525f6560 100644
--- a/target/sparc/mmu_helper.c
+++ b/target/sparc/mmu_helper.c
@@ -211,12 +211,12 @@ static int get_physical_address(CPUSPARCState *env, CPUTLBEntryFull *full,
 }
 
 /* Perform address translation */
-bool sparc_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                        MMUAccessType access_type, int mmu_idx,
-                        bool probe, uintptr_t retaddr)
+bool sparc_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                              vaddr address, MMUAccessType access_type,
+                              int mmu_idx, MemOp memop, int size,
+                              bool probe, uintptr_t retaddr)
 {
     CPUSPARCState *env = cpu_env(cs);
-    CPUTLBEntryFull full = {};
     target_ulong vaddr;
     int error_code = 0, access_index;
 
@@ -228,16 +228,21 @@ bool sparc_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
      */
     assert(!probe);
 
+    if (address & ((1 << memop_alignment_bits(memop)) - 1)) {
+        sparc_cpu_do_unaligned_access(cs, address, access_type,
+                                      mmu_idx, retaddr);
+    }
+
+    memset(out, 0, sizeof(*out));
     address &= TARGET_PAGE_MASK;
-    error_code = get_physical_address(env, &full, &access_index,
+    error_code = get_physical_address(env, out, &access_index,
                                       address, access_type, mmu_idx);
     vaddr = address;
     if (likely(error_code == 0)) {
         qemu_log_mask(CPU_LOG_MMU,
                       "Translate at %" VADDR_PRIx " -> "
                       HWADDR_FMT_plx ", vaddr " TARGET_FMT_lx "\n",
-                      address, full.phys_addr, vaddr);
-        tlb_set_page_full(cs, mmu_idx, vaddr, &full);
+                      address, out->phys_addr, vaddr);
         return true;
     }
 
@@ -252,8 +257,7 @@ bool sparc_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
            permissions. If no mapping is available, redirect accesses to
            neverland. Fake/overridden mappings will be flushed when
            switching to normal mode. */
-        full.prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
-        tlb_set_page_full(cs, mmu_idx, vaddr, &full);
+        out->prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
         return true;
     } else {
         if (access_type == MMU_INST_FETCH) {
@@ -776,22 +780,30 @@ static int get_physical_address(CPUSPARCState *env, CPUTLBEntryFull *full,
 }
 
 /* Perform address translation */
-bool sparc_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                        MMUAccessType access_type, int mmu_idx,
-                        bool probe, uintptr_t retaddr)
+bool sparc_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                              vaddr address, MMUAccessType access_type,
+                              int mmu_idx, MemOp memop, int size,
+                              bool probe, uintptr_t retaddr)
 {
     CPUSPARCState *env = cpu_env(cs);
-    CPUTLBEntryFull full = {};
     int error_code = 0, access_index;
 
+    if (address & ((1 << memop_alignment_bits(memop)) - 1)) {
+        if (probe) {
+            return false;
+        }
+        sparc_cpu_do_unaligned_access(cs, address, access_type,
+                                      mmu_idx, retaddr);
+    }
+
+    memset(out, 0, sizeof(*out));
     address &= TARGET_PAGE_MASK;
-    error_code = get_physical_address(env, &full, &access_index,
+    error_code = get_physical_address(env, out, &access_index,
                                       address, access_type, mmu_idx);
     if (likely(error_code == 0)) {
-        trace_mmu_helper_mmu_fault(address, full.phys_addr, mmu_idx, env->tl,
+        trace_mmu_helper_mmu_fault(address, out->phys_addr, mmu_idx, env->tl,
                                    env->dmmu.mmu_primary_context,
                                    env->dmmu.mmu_secondary_context);
-        tlb_set_page_full(cs, mmu_idx, address, &full);
         return true;
     }
     if (probe) {
-- 
2.53.0


