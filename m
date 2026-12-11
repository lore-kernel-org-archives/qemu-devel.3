Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC25B606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vumtcM/w
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAK6-0007Fc-FV; Fri, 11 Dec 2026 18:46:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAK4-0007BJ-Pq
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:46:44 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAK2-00010d-TI
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:46:44 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3b564fe29cfso736319a91.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032801; x=1797637601; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=p+rYM5Gsp7ZAACqEdsj14XtyjLpUu+o4P0lZYMyxRd4=;
 b=vumtcM/waYcvLk/j4Dro78pF8A4pvkTcB3tWVo7CfkP4ZyaBQzcPWpA1jX2LLqHSN9
 1wkiJd5k5H5hSPnsQ6z2qssd9YNs0OCnpQqKg2iPRL2wquQvm7JQN5eTosj0Rsp5cxgX
 +AyWCwpY9qYlS/pZH6OntDn60CX0/EICqFzvAZYmiH0h54E4S/GDZ2LjMgGGJWbaiH4K
 bZAI7vCpj5B0ooj3KBBewHpzB6c3nrjTkm/Zhov90Cr10jLuA9O4zJXK0K1xeskynsQh
 AFYKjdHtti/f/rntWdYSBeYoqJPtZorcgJjDTMDbeEJC0gj350cJJwb3j3ThEtrP8PyG
 8kHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032801; x=1797637601;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=p+rYM5Gsp7ZAACqEdsj14XtyjLpUu+o4P0lZYMyxRd4=;
 b=ML9ExLGz0zZ8nYxvSi9pwlctL08kaHV5aTHf4FjR6StBO+0LvUXZZ1iUy49OIs64w9
 vbHCTWXhD6EEgejmPogOnLvP7URsUMKuXKVKT581KG8V66m7QUsx+A0GFl4sOkYPn3mD
 XnQyt0ZR94ClnQMCAa0UstLWKcv524PIwdBByzcaHMM2RUAlUBA16e3hFJruQMg7uF//
 taI1keItz8Pu7UthSkPf2l5a7yrP0q7nE7IxB1RJwE2UQTz/rQqUPGwjJi21HhIRVP/x
 ZXaSH6x1NTA6OvmQXhpaYuGWYEqi6aBgeDB+bEEGvOH9rd97Aia0FFoQybq31NokyowC
 4z0g==
X-Gm-Message-State: AB4q+uEq7Z5jQWI12JlJvW3uAT2FdFuY31UYdcDoy4IIypa6GWMeXIYo
 CeQZzqM4QaQv0VQEGIN9Nm+rE5A2+Qd2QKuGzFhx11O/gSvVoj6tk08pksO7muMJ8VQ8MFEIxn3
 8jodz
X-Gm-Gg: AZFdTZd/3PUKGEKsf4zrH52OXmiNKap17f2sP7OS4HNU3Bgmt8dA7DhcyyLOP844I0P
 rJkS/cVl3h8+Esrd0tDC9DWeOvgjQyCaBYA2iu/mvALAgBeQNcMO4ukri0kCyBirxipZQg002nD
 2jLNB9KYZFFbj7oFW1n1U3iYaizT1UH1h8hqVleJhmcbkCbpcs750kVbycyDcSxm8ZKsfWAWf2b
 HHKpHy41SHMewWX4t47283pZ2XtHUcdjJ2A5ANR4cda9fTYYb5kMTxNX4SFvURhALFKjODfv6m7
 8nTUbtg8Etwz7RmWY4W2G1+FOdDoePe+l2DVegQEm1bJ9+vuOA5N0UJvZA9wZTCsoK2ANCjPWrr
 VHINPpDPgCbm2FucPFE6JYpRz7HhKonuBa1NA/R6AJxdgnbdRAdbhMAW0904BgY+1nTwHL9sIWP
 zRBIO7hEzLQjobzi9z6E3NGvUv3CPNvOdps3hlXktDarQl1VRB9NBgh2bySe2qG2VpdcVICINBU
 AXcWjUdF+Z7CDEn78jwo5gMkLmLRfWiZyFQP1/mZRdpBdzBnpSWWtfpDm7DuQyHf6XdK7gtsisL
 nDRlTmIzcOTxTUV9UAtB/LbsINmWdOZ5BTCbxHOXIoLGYVUkYoZPnfui3+JmMMkvU7R1HiAR
X-Received: by 2002:a17:90b:5706:b0:3b5:32db:12a with SMTP id
 98e67ed59e1d1-3b8ba80f6famr3655209a91.19.1797032801226; 
 Fri, 11 Dec 2026 15:46:41 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4c2b03sm5791545a91.8.2026.12.11.15.46.39
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:46:40 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 41/51] target/riscv: Convert to TCGCPUOps.tlb_fill_align
Date: Sat, 12 Dec 2026 10:41:52 +1100
Message-ID: <20261211234202.2345016-42-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x102f.google.com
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
 target/riscv/cpu.h            |  7 ++++---
 target/riscv/tcg/cpu_helper.c | 22 +++++++++++++++++-----
 target/riscv/tcg/tcg-cpu.c    |  2 +-
 3 files changed, 22 insertions(+), 9 deletions(-)

diff --git a/target/riscv/cpu.h b/target/riscv/cpu.h
index 49a1186bdb..574c6645b4 100644
--- a/target/riscv/cpu.h
+++ b/target/riscv/cpu.h
@@ -669,9 +669,10 @@ bool riscv_env_smode_dbltrp_enabled(CPURISCVState *env, bool virt);
 G_NORETURN void  riscv_cpu_do_unaligned_access(CPUState *cs, vaddr addr,
                                                MMUAccessType access_type,
                                                int mmu_idx, uintptr_t retaddr);
-bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                        MMUAccessType access_type, int mmu_idx,
-                        bool probe, uintptr_t retaddr);
+bool riscv_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                              vaddr addr, MMUAccessType access_type,
+                              int mmu_idx, MemOp memop, int size,
+                              bool probe, uintptr_t ra);
 const char *riscv_excp_name(int excp);
 char *riscv_isa_string(RISCVCPU *cpu);
 int riscv_cpu_max_xlen(RISCVCPUClass *mcc);
diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 58e98e975c..325012517c 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -1766,9 +1766,10 @@ static void pmu_tlb_fill_incr_ctr(RISCVCPU *cpu, MMUAccessType access_type)
     riscv_pmu_incr_ctr(cpu, pmu_event_type);
 }
 
-bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                        MMUAccessType access_type, int mmu_idx,
-                        bool probe, uintptr_t retaddr)
+bool riscv_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                              vaddr address, MMUAccessType access_type,
+                              int mmu_idx, MemOp memop, int size,
+                              bool probe, uintptr_t retaddr)
 {
     RISCVCPU *cpu = RISCV_CPU(cs);
     CPURISCVState *env = &cpu->env;
@@ -1789,6 +1790,14 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     qemu_log_mask(CPU_LOG_MMU, "%s ad %" VADDR_PRIx " rw %d mmu_idx %d\n",
                   __func__, address, access_type, mmu_idx);
 
+    if (address & ((1 << memop_alignment_bits(memop)) - 1)) {
+        if (probe) {
+            return false;
+        }
+        riscv_cpu_do_unaligned_access(cs, address, access_type,
+                                      mmu_idx, retaddr);
+    }
+
     pmu_tlb_fill_incr_ctr(cpu, access_type);
     if (two_stage_lookup) {
         /* Two stage lookup */
@@ -1880,8 +1889,11 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     }
 
     if (ret == TRANSLATE_SUCCESS) {
-        tlb_set_page(cs, address & ~(tlb_size - 1), pa & ~(tlb_size - 1),
-                     prot, mmu_idx, tlb_size);
+        memset(out, 0, sizeof(*out));
+        out->phys_addr = pa;
+        out->prot = prot;
+        out->lg_page_size = ctz64(tlb_size);
+        out->attrs = MEMTXATTRS_UNSPECIFIED;
         return true;
     } else if (probe) {
         return false;
diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
index 5834ec1524..1dab5a55b7 100644
--- a/target/riscv/tcg/tcg-cpu.c
+++ b/target/riscv/tcg/tcg-cpu.c
@@ -303,7 +303,7 @@ const TCGCPUOps riscv_tcg_ops = {
     .mmu_index = riscv_cpu_mmu_index,
 
 #ifndef CONFIG_USER_ONLY
-    .tlb_fill = riscv_cpu_tlb_fill,
+    .tlb_fill_align = riscv_cpu_tlb_fill_align,
     .pointer_wrap = riscv_pointer_wrap,
     .cpu_exec_enter = riscv_cpu_exec_enter,
     .cpu_exec_interrupt = riscv_cpu_exec_interrupt,
-- 
2.53.0


