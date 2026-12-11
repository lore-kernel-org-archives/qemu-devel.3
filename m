Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F6E2606A325
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wKxapmGy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAHe-0006AG-8z; Fri, 11 Dec 2026 18:44:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGz-0004xH-T7
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:37 -0500
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGv-0002dw-KJ
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:32 -0500
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b4a93d0814so614976a91.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:43:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032604; x=1797637404; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=35fZs4f/9GGT7tMddakffmN3QlBta0Dl0mgr9VTT+tM=;
 b=wKxapmGyBceXFxH6TpT1zJIIAT+MXskib02+HiqUHTeP18QuZLr0N44yme7hsD4mtD
 zulc53dROQzFiEFGKk7o76rAjC8Lwwo3QQnd7yl4b+O7Bkm5uqFUywNVXKJrGR5pA8g6
 Gp+8sqMPTuxhrYkPpTpjVV2mhWtGM6OPmlA9QuMiU4/8urNiqErGhM8eaAmK+SkgDR4X
 O3V90n4GRCAdGBC3+SKSRQKa0wveGGy3KISNvB4z5V4YLTDyuCV7Lcz+XrDzY9wwu1Gv
 Vq/XjAiRYvGJ7rsmBxee+JQZ0ED8LG3Bkm403cuIykhNHTavRvawp05+XLbP8hBnPQFj
 OmNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032604; x=1797637404;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=35fZs4f/9GGT7tMddakffmN3QlBta0Dl0mgr9VTT+tM=;
 b=YUrS7OaJ4f6/jA0ZdlPClvAU/EUFg85eELOg9VGctfohzkjMsORnRm4Q7W31HIF4d0
 uCTY6X1gM/YArKYh0DPPpKPqYu2H9ILee239qz6cxQlK2GIuC1zue6IvzrUSEyB1+c7g
 z4yRoh3NeRWoRCel9WG+5MUieLbhEMXisEmjaCFfX9UjZ3Pc7/I4b30M/m9Z+ij8y9dF
 JCUxUExe9sszGPt5pdclRF6a+fiTkhzp+dnpyoeC2RJjxI1mO+xXCkt7p14ZRVNlDVxs
 UhukMLgOBtwByeQiRHfcdyLM5SIKEn3WS/0jdgKNsgBPm4EP+MYo5XNR0g04usGPfzuc
 V6Yg==
X-Gm-Message-State: AB4q+uFck4N43uqptSUp6yQ6DOnxm9FH5li2OlZuhMGhxTIq67YOPtIs
 YJ4Z3OZoZfAdlNW0Nrz8ATGL7cwGtmYyS5UJtwb5cg3wOwIZPNywWtkBD1paHJhKLVyZ1B2upBy
 JB3It
X-Gm-Gg: AZFdTZfH7W/sklOee8bFynzwPhQpt+MWr4pOEG8A3Ur4sUv/O7T67q6PVZS8avlpkFa
 wNXDvIhZuKf2dakYnhdHkvn2UHF4fv03bARMFBE1y2L/W/c+UuY7TMYALBZjsEv6JzniV3ZISm0
 /XtpY1rPty0LqVyBKbvqynVqO7wlCG737yh7f5pXOSEQQuimu/I8Oa4AooD+ZCzig99WDBFzeAE
 KEBzzUJts1KbcCxp1TxoxZN7RhYViEqs6d/xH5ygeAbNcfcgXz0J5DyZR9cN8SDepeXrwjqjxb7
 T8n147iXIPcACTtDeqj4b2PqTyiQBs9cw4nWYQmK3kF8AakCj3rfRcYgZcerZ0rcxZPG6IIYIBo
 h4Dn5FmeBjArwuh9zQ/RKMvOZwxmmgq2J98DvfLnHfojJbcpNMPm/ZKXDEJPk4GFcCe93RY7zN3
 Ig+C/Xu4oLqV/Mjo2qTvi+t/uLg6B70HrCr/VrxtSlSXZYQtFqUPWoy16L4OjbDTm8JaQA46z1C
 cOsDCQr/R4+oTvBduZ5nqQA4h5Dq9eszgxL5SHHdWePG2j404YB7jhGVCjiF6HpfrrfPN1aSb68
 rL1RaxJkNGirdr0KnLTZSnZUiBt16HLn4kQ91yEj34w9tt2Ww8JAvH2PiO1TaoVZIe3tKydg
X-Received: by 2002:a17:90b:3911:b0:3b3:a74d:f848 with SMTP id
 98e67ed59e1d1-3b8e05e0b4amr145819a91.15.1797032603895; 
 Fri, 11 Dec 2026 15:43:23 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.43.22
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:43:23 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 35/51] target/m68k: Convert to TCGCPUOps.tlb_fill_align
Date: Sat, 12 Dec 2026 10:41:46 +1100
Message-ID: <20261211234202.2345016-36-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1030.google.com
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
 target/m68k/cpu.h    |  6 +++---
 target/m68k/cpu.c    |  2 +-
 target/m68k/helper.c | 22 +++++++++++++---------
 3 files changed, 17 insertions(+), 13 deletions(-)

diff --git a/target/m68k/cpu.h b/target/m68k/cpu.h
index 5adca8ed49..781006f5a5 100644
--- a/target/m68k/cpu.h
+++ b/target/m68k/cpu.h
@@ -588,10 +588,10 @@ enum {
 #define MMU_KERNEL_IDX 0
 #define MMU_USER_IDX 1
 
-bool m68k_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                       MMUAccessType access_type, int mmu_idx,
-                       bool probe, uintptr_t retaddr);
 #ifndef CONFIG_USER_ONLY
+bool m68k_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out, vaddr addr,
+                             MMUAccessType access_type, int mmu_idx,
+                             MemOp memop, int size, bool probe, uintptr_t ra);
 void m68k_cpu_transaction_failed(CPUState *cs, hwaddr physaddr, vaddr addr,
                                  unsigned size, MMUAccessType access_type,
                                  int mmu_idx, MemTxAttrs attrs,
diff --git a/target/m68k/cpu.c b/target/m68k/cpu.c
index f7d289e591..2ef7e9df87 100644
--- a/target/m68k/cpu.c
+++ b/target/m68k/cpu.c
@@ -707,7 +707,7 @@ static const TCGCPUOps m68k_tcg_ops = {
     .mmu_index = m68k_cpu_mmu_index,
 
 #ifndef CONFIG_USER_ONLY
-    .tlb_fill = m68k_cpu_tlb_fill,
+    .tlb_fill_align = m68k_cpu_tlb_fill_align,
     .pointer_wrap = cpu_pointer_wrap_uint32,
     .cpu_exec_interrupt = m68k_cpu_exec_interrupt,
     .cpu_exec_reset = cpu_reset,
diff --git a/target/m68k/helper.c b/target/m68k/helper.c
index c30854a674..620fee18ec 100644
--- a/target/m68k/helper.c
+++ b/target/m68k/helper.c
@@ -962,9 +962,10 @@ void m68k_set_irq_level(M68kCPU *cpu, int level, uint8_t vector)
     }
 }
 
-bool m68k_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                       MMUAccessType qemu_access_type, int mmu_idx,
-                       bool probe, uintptr_t retaddr)
+bool m68k_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                             vaddr address, MMUAccessType qemu_access_type,
+                             int mmu_idx, MemOp memop, int size,
+                             bool probe, uintptr_t retaddr)
 {
     CPUM68KState *env = cpu_env(cs);
     hwaddr physical;
@@ -973,12 +974,14 @@ bool m68k_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     int ret;
     target_ulong page_size;
 
+    memset(out, 0, sizeof(*out));
+    out->attrs = MEMTXATTRS_UNSPECIFIED;
+
     if ((env->mmu.tcr & M68K_TCR_ENABLED) == 0) {
         /* MMU disabled */
-        tlb_set_page(cs, address & TARGET_PAGE_MASK,
-                     address & TARGET_PAGE_MASK,
-                     PAGE_READ | PAGE_WRITE | PAGE_EXEC,
-                     mmu_idx, TARGET_PAGE_SIZE);
+        out->phys_addr = address;
+        out->prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
+        out->lg_page_size = TARGET_PAGE_BITS;
         return true;
     }
 
@@ -997,8 +1000,9 @@ bool m68k_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     ret = get_physical_address(env, &physical, &prot,
                                address, access_type, &page_size);
     if (likely(ret == 0)) {
-        tlb_set_page(cs, address & TARGET_PAGE_MASK,
-                     physical & TARGET_PAGE_MASK, prot, mmu_idx, page_size);
+        out->phys_addr = physical;
+        out->prot = prot;
+        out->lg_page_size = ctz32(page_size);
         return true;
     }
 
-- 
2.53.0


