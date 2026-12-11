Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 360CB606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=d6KPvGrK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAHj-0006j6-Vl; Fri, 11 Dec 2026 18:44:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAH1-0004xL-Bj
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:40 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGz-0003Ht-Kn
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:35 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b59eb092f9so1504666a91.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032612; x=1797637412; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=n7XBegL/uwJMYteVGmTGmO6Z/xpuzg+tp5O8zAMQSfs=;
 b=d6KPvGrK9b/kailJpYkn2Iz0mqUICPsE/9gMD37BDevqSS0vvizsoemE5ChPBuTMgV
 FeBd0yJg6uXS2JaQworFBBI70ifxTWHyPIL6eF0bgQiRPcj6+HtcIJl0vYrI+YJzZKoB
 W9VNeLjOvCD7k/3ZP2FsmpPQOp5ity1jjH4diHJj3wv3DCExovkUTBnS1W58S4IlSViN
 BfQPbutWTC1lC5sTaVDMnDh9g0tf8wB2BV7sx1rudSyTXDxN9SDjCJpoDdl3fzneLJnH
 hkGrY0zgi4Rqo0ADpASQORUMRW8QsQiMz48XmpUr0cG6bWkC4PQC0bYWsEjCcu1BQZow
 d7vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032612; x=1797637412;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=n7XBegL/uwJMYteVGmTGmO6Z/xpuzg+tp5O8zAMQSfs=;
 b=HxO3JEm6OdlOlQb+f4xEdn4yT6AVI2RoSVOIfevLBlWrG4h2YTEot/IJzjvSZgMFPC
 G5vijjVjl30bKqXeLlSRAzsH8NyYRQHcdgekj35d+XH4m2D/nIELJgkmEmz5bg2Tc+Ol
 PDbO5vMpjznO3J+NBIyE1vbWi6Q/ECdpfCXVqty111Blmtpz9XBMp0fT+/T/X7IcZ9VJ
 as/Coin+MjwHswHrfIkrP83eaXXTdF4Lpo6IjzT2sHGoPZVBvHy9uQahXqHhvofkys5/
 H+FyPFEwV1hLXQ+P4qHLjGZCCI4O3aIQYdoiznoJ3jayuKhLskN5bvgOQVenZvTMzf0E
 aj5w==
X-Gm-Message-State: AB4q+uF28yCoqRmfqlLPXUSU6hCo0zSlMaCj6UnfOq249Oj4dTnHCP6w
 VfAj7tfrX+AKMJC9hxb1nTvNBXrfgCdzdeaWHC6MPAhMxD/4Ute0mSjh1cb74ZFB4m1wqTBrPX+
 gemJ4
X-Gm-Gg: AZFdTZfhiNv1N3k5bJbyhuku/FsCT6GSTDB2undlPDjVmyOmHnQ4pjVl+pK2QK5NXEi
 Ck7h7rt7Cbu/a+0LDlj6EE4c/nbEVnx8ASplcpcUEcGPm0pLNQF/FuxkNbV+Sp+HKCX0J0PLzuF
 inJ1Q3NQ6XL8l32QP0sUe2Wn8+2EVpe2MRimpKTHb1XraGgBW1qTkoGvoQbNDaGGkNk2mbM2ypg
 lz7sdkrtanE2iX/Vsh4zfCPTjyyT3ECRFmmZ7FVgkpaz8hKLdJMg07oZPgtTPzU0I79vK5Yqinh
 ROkdAH6vx24ZiYiMIVFCHYCeVJWgx7ynFZW1qfZqlb57kKkRchxYEZd795B5KEhp15k4L1rBEZV
 e8tkUlbsFMK1yvjQinHtoq3tkflxp+l0rIhDuyg5iAEAmjFSygUUE0HhIo+s5wLdldvmMk80myG
 Ygt0yoDKPKXHHIwiOhuDhdlikvjv42tD7JeIu9xJhL4qvf+ZQwdB8YzgV5wanfFYyMsYAvh9A33
 7RsykRlbVnzVZEbREU54Ctbm2pTpg+dqctghzyEw3R3Gb30HCuW/SP6YzXET9h+q3mmob9d0Kha
 XpO1nuJeGY5HA7X7zkUaGRg8rOS7lPFi5r6amvUtCYjZqxyZlXBW3INCX6cz92An7+MMvYLUmiA
 cLVnrVtyod/5vqnOfPw==
X-Received: by 2002:a17:90a:d885:b0:3b8:84a7:d71a with SMTP id
 98e67ed59e1d1-3b8dd7390b6mr265776a91.15.1797032611995; 
 Fri, 11 Dec 2026 15:43:31 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.43.30
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:43:31 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 39/51] target/openrisc: Convert to TCGCPUOps.tlb_fill_align
Date: Sat, 12 Dec 2026 10:41:50 +1100
Message-ID: <20261211234202.2345016-40-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1034.google.com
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
 target/or1k/cpu.h |  7 ++++---
 target/or1k/cpu.c |  2 +-
 target/or1k/mmu.c | 39 +++++++++++++++++++++------------------
 3 files changed, 26 insertions(+), 22 deletions(-)

diff --git a/target/or1k/cpu.h b/target/or1k/cpu.h
index 50a665eec0..580facf1e9 100644
--- a/target/or1k/cpu.h
+++ b/target/or1k/cpu.h
@@ -301,9 +301,10 @@ int print_insn_or1k(bfd_vma addr, disassemble_info *info);
 bool openrisc_cpu_translate_for_debug(CPUState *cpu, vaddr addr,
                                       TranslateForDebugResult *result);
 
-bool openrisc_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                           MMUAccessType access_type, int mmu_idx,
-                           bool probe, uintptr_t retaddr);
+bool openrisc_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                                 vaddr addr, MMUAccessType access_type,
+                                 int mmu_idx, MemOp memop, int size,
+                                 bool probe, uintptr_t ra);
 
 extern const VMStateDescription vmstate_openrisc_cpu;
 
diff --git a/target/or1k/cpu.c b/target/or1k/cpu.c
index 8537d1a032..3050f7d2ab 100644
--- a/target/or1k/cpu.c
+++ b/target/or1k/cpu.c
@@ -263,7 +263,7 @@ static const TCGCPUOps openrisc_tcg_ops = {
     .mmu_index = openrisc_cpu_mmu_index,
 
 #ifndef CONFIG_USER_ONLY
-    .tlb_fill = openrisc_cpu_tlb_fill,
+    .tlb_fill_align = openrisc_cpu_tlb_fill_align,
     .pointer_wrap = cpu_pointer_wrap_uint32,
     .cpu_exec_interrupt = openrisc_cpu_exec_interrupt,
     .cpu_exec_reset = cpu_reset,
diff --git a/target/or1k/mmu.c b/target/or1k/mmu.c
index a78e8c8ca2..7a7c265372 100644
--- a/target/or1k/mmu.c
+++ b/target/or1k/mmu.c
@@ -104,39 +104,42 @@ static void raise_mmu_exception(OpenRISCCPU *cpu, vaddr address,
     cpu->env.lock_addr = -1;
 }
 
-bool openrisc_cpu_tlb_fill(CPUState *cs, vaddr addr, int size,
-                           MMUAccessType access_type, int mmu_idx,
-                           bool probe, uintptr_t retaddr)
+bool openrisc_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                                 vaddr addr, MMUAccessType access_type,
+                                 int mmu_idx, MemOp memop, int size,
+                                 bool probe, uintptr_t retaddr)
 {
     OpenRISCCPU *cpu = OPENRISC_CPU(cs);
-    int excp = EXCP_DPF;
     int prot;
     hwaddr phys_addr;
 
+    /* TODO: alignment faults not currently handled. */
+
     if (mmu_idx == MMU_NOMMU_IDX) {
         /* The mmu is disabled; lookups never fail.  */
         get_phys_nommu(&phys_addr, &prot, addr);
-        excp = 0;
     } else {
         bool super = mmu_idx == MMU_SUPERVISOR_IDX;
         int need = (access_type == MMU_INST_FETCH ? PAGE_EXEC
                     : access_type == MMU_DATA_STORE ? PAGE_WRITE
                     : PAGE_READ);
-        excp = get_phys_mmu(cpu, &phys_addr, &prot, addr, need, super);
+        int excp = get_phys_mmu(cpu, &phys_addr, &prot, addr, need, super);
+
+        if (unlikely(excp)) {
+            if (probe) {
+                return false;
+            }
+            raise_mmu_exception(cpu, addr, excp);
+            cpu_loop_exit_restore(cs, retaddr);
+        }
     }
 
-    if (likely(excp == 0)) {
-        tlb_set_page(cs, addr & TARGET_PAGE_MASK,
-                     phys_addr & TARGET_PAGE_MASK, prot,
-                     mmu_idx, TARGET_PAGE_SIZE);
-        return true;
-    }
-    if (probe) {
-        return false;
-    }
-
-    raise_mmu_exception(cpu, addr, excp);
-    cpu_loop_exit_restore(cs, retaddr);
+    memset(out, 0, sizeof(*out));
+    out->phys_addr = phys_addr;
+    out->prot = prot;
+    out->lg_page_size = TARGET_PAGE_BITS;
+    out->attrs = MEMTXATTRS_UNSPECIFIED;
+    return true;
 }
 
 bool openrisc_cpu_translate_for_debug(CPUState *cs, vaddr addr,
-- 
2.53.0


