Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA91606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:47:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uAzo2dOI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAKD-0007U2-6X; Fri, 11 Dec 2026 18:46:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAK9-0007NR-Id
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:46:49 -0500
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAK7-0001fo-JM
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:46:49 -0500
Received: by mail-pj1-x1035.google.com with SMTP id
 98e67ed59e1d1-3b501791bb5so629415a91.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:46:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032806; x=1797637606; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=NVgu6PBbc/oDPMg+L6uBqYamfgyz/Njzext6TbW+dFc=;
 b=uAzo2dOIQ0Izveg3lrbhg/sPNdB2+XCww/DlelUY+xQ9yKK9w3JIK295LE34y6c/71
 wLwRMGAJS3g+lFNaacdmt2+R15R8nn2bIZUNP/Gsr1vsYn0XnBZuEn+6Zcs0DM7sXBtd
 gvKPrEhU30//u2iMwU+vHap17QWCPR4LP3q4NHXyRFsYLeQlqjLbN6eEdgWMwKk5VfPY
 O76HsJzn4y1gYLv/dpMLZUs5e9JmtwSmKA0B6RZBWFHFdlRqQqLFqA8MoHfdrkA/vcHw
 s1r3IjgM+GK/N5FSrnPiwjeS/clqWJzPvOhYavDm1Y9HwI+lajueW4iPToOW7Gb2cX7R
 FDew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032806; x=1797637606;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=NVgu6PBbc/oDPMg+L6uBqYamfgyz/Njzext6TbW+dFc=;
 b=rcnnJ8EPu5G2laaFDfhnby72zqku/m5z2Cq7lMBFIDId9TLCDjJ8+gddz9OqWXesq/
 HzoFQ2rx15JgDEjOdiGYwEo1UtZZeUZFNuDR3+4aY4D6nyN1zpOJcsmSWCM13l9gcWxo
 j0uarv5D7aSC7I2Ukl3SVmAyZO1BiV6VyoKueFj44cwmCbi/YRlVlmTRewVGPfuXD8yT
 niqqQXFAeoqrjrrBYrVAhVktNML5tTyBWIcEfqM0eX3k4B3qfhxH/5I3l9QfrP5kBLDM
 z+9fFu4nOTgfWBBANvDwKMuguPjmAw0R6VH/peG4X1oYIx08rDNcCIENsdYVkH1ZkBNm
 gQAQ==
X-Gm-Message-State: AB4q+uFzvqOXu34eB9u/GnQyiSjAwWVr1cf+KhfVKeRvc/BrHglX5561
 NODWJmeJaVSkk3/WeSZKRarJ+7EVhA+q8q9CDZKivmJkzqXZ5ZUiV8xDBDZ1Xf1RBjmGkwhh7Dq
 DeIab
X-Gm-Gg: AZFdTZdWanxfP7vTEuLviUGDXZvXedAIdA3SBAdsiM1EU65j4F884XZtMN4YOlCU1Cn
 tDh2YzrQhcbbCVJNj1zrsP6NMVsR5Z1oyotWlygY9uxQYB26kc13sfEHYi4P+1VaclSbVM37gqq
 posfh+gudXA+ifeUdwsSXVm4GHAdKBUurUS1dYkwTNBRQf399daYuLSHLwt944mjqU2EBJGOMBo
 /togBJ9qHfnrO+YkdYErgf/yDHB2zGUftZ0pgZNwQjEyLOYCEN5WRvXgVAFBUzdurLJnMCCWtzN
 /HdEsLyrhKx0ex9pMigcQORSSarFrrtcpjmUFYC1KlA2xxC76wohPE3rgot+DeoVcm3mXXccZdK
 zhEognOsoGK6Vs+hBcfnYWmRqwW0m02yklB7FZZm6+tDm7zNaEtr2vsURZvC+0IYcsMY9x+n6IP
 klTD7aOmxI1lrHfehQtE9c2lAUSLwIXwPrPjPVdUKgizQ5dVQbyrhioFTwUcTXmPUb1tzU3qpGa
 kyfuUrKChonmbTB7lpFOGdaqfxtHL+azP0GL+4L1+FGtaWHLm72pXMdexgD8XBie07qWfxSKHbE
 LWJ5Mj4huEXSHBCMQkbG7gW3OGKcaiT83c0SWkrR1V+j6Ywedq/q88v0d1UR4zCrSg7xEuut1ZV
 0WIdwaDshYd9nYLw58Q==
X-Received: by 2002:a17:90b:5785:b0:3a4:ba6e:65c9 with SMTP id
 98e67ed59e1d1-3b8e075295amr105743a91.59.1797032805949; 
 Fri, 11 Dec 2026 15:46:45 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4c2b03sm5791545a91.8.2026.12.11.15.46.44
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:46:45 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 43/51] target/s390x: Convert to TCGCPUOps.tlb_fill_align
Date: Sat, 12 Dec 2026 10:41:54 +1100
Message-ID: <20261211234202.2345016-44-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1035;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1035.google.com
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
 target/s390x/s390x-internal.h  |  7 ++++---
 target/s390x/cpu.c             |  4 ++--
 target/s390x/tcg/excp_helper.c | 23 ++++++++++++++++++-----
 3 files changed, 24 insertions(+), 10 deletions(-)

diff --git a/target/s390x/s390x-internal.h b/target/s390x/s390x-internal.h
index 1dfd4317d2..63344074ec 100644
--- a/target/s390x/s390x-internal.h
+++ b/target/s390x/s390x-internal.h
@@ -275,9 +275,10 @@ void s390_cpu_record_sigsegv(CPUState *cs, vaddr address,
 void s390_cpu_record_sigbus(CPUState *cs, vaddr address,
                             MMUAccessType access_type, uintptr_t retaddr);
 #else
-bool s390_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                       MMUAccessType access_type, int mmu_idx,
-                       bool probe, uintptr_t retaddr);
+bool s390x_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                              vaddr addr, MMUAccessType access_type,
+                              int mmu_idx, MemOp memop, int size,
+                              bool probe, uintptr_t retaddr);
 G_NORETURN void s390x_cpu_do_unaligned_access(CPUState *cs, vaddr addr,
                                               MMUAccessType access_type, int mmu_idx,
                                               uintptr_t retaddr);
diff --git a/target/s390x/cpu.c b/target/s390x/cpu.c
index d1250945d4..d790d7b44a 100644
--- a/target/s390x/cpu.c
+++ b/target/s390x/cpu.c
@@ -326,7 +326,7 @@ static TCGTBCPUState s390x_get_tb_cpu_state(CPUState *cs)
          * Instructions must be at even addresses.
          * This needs to be checked before address translation.
          */
-        env->int_pgm_ilen = 2; /* see s390_cpu_tlb_fill() */
+        env->int_pgm_ilen = 2; /* see s390x_cpu_tlb_fill_align() */
         tcg_s390_program_interrupt(env, PGM_SPECIFICATION, 0);
     }
 
@@ -381,7 +381,7 @@ static const TCGCPUOps s390_tcg_ops = {
     .record_sigsegv = s390_cpu_record_sigsegv,
     .record_sigbus = s390_cpu_record_sigbus,
 #else
-    .tlb_fill = s390_cpu_tlb_fill,
+    .tlb_fill_align = s390x_cpu_tlb_fill_align,
     .pointer_wrap = s390_pointer_wrap,
     .cpu_exec_interrupt = s390_cpu_exec_interrupt,
     .cpu_exec_reset = cpu_reset,
diff --git a/target/s390x/tcg/excp_helper.c b/target/s390x/tcg/excp_helper.c
index 83fe65e1f8..c8b61c759d 100644
--- a/target/s390x/tcg/excp_helper.c
+++ b/target/s390x/tcg/excp_helper.c
@@ -145,9 +145,10 @@ static inline uint64_t cpu_mmu_idx_to_asc(int mmu_idx)
     }
 }
 
-bool s390_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                       MMUAccessType access_type, int mmu_idx,
-                       bool probe, uintptr_t retaddr)
+bool s390x_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                              vaddr address, MMUAccessType access_type,
+                              int mmu_idx, MemOp memop, int size,
+                              bool probe, uintptr_t retaddr)
 {
     CPUS390XState *env = cpu_env(cs);
     vaddr vaddr;
@@ -158,6 +159,14 @@ bool s390_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     qemu_log_mask(CPU_LOG_MMU, "%s: addr 0x%" VADDR_PRIx " rw %d mmu_idx %d\n",
                   __func__, address, access_type, mmu_idx);
 
+    if (address & ((1 << memop_alignment_bits(memop)) - 1)) {
+        if (probe) {
+            return false;
+        }
+        s390x_cpu_do_unaligned_access(cs, address, access_type,
+                                      mmu_idx, retaddr);
+    }
+
     vaddr = address;
 
     if (mmu_idx < MMU_REAL_IDX) {
@@ -184,8 +193,12 @@ bool s390_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
         qemu_log_mask(CPU_LOG_MMU,
                       "%s: set tlb %" PRIx64 " -> %" PRIx64 " (%x)\n",
                       __func__, (uint64_t)vaddr, (uint64_t)raddr, prot);
-        tlb_set_page(cs, address & TARGET_PAGE_MASK, raddr, prot,
-                     mmu_idx, TARGET_PAGE_SIZE);
+
+        memset(out, 0, sizeof(*out));
+        out->phys_addr = raddr;
+        out->prot = prot;
+        out->lg_page_size = TARGET_PAGE_BITS;
+        out->attrs = MEMTXATTRS_UNSPECIFIED;
         return true;
     }
     if (probe) {
-- 
2.53.0


