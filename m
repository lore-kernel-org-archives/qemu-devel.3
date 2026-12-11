Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE83606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Jq88zQEz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAKh-0007ts-Io; Fri, 11 Dec 2026 18:47:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAKC-0007Uu-BE
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:46:52 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAKA-00022y-F4
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:46:52 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3b877050391so794244a91.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:46:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032809; x=1797637609; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Mo9GezktXVo8TWqTsXg6xL5W4pI5M7kfPua1Srxp/3k=;
 b=Jq88zQEz21naElj/wJ9ymItDjXNsCIktQGVYdyV9+ZU5QuTUOqqmUXZRTfBsDCWVRG
 SSEBToODQbqz7vNX2F8m2K23PlbnZLZC3mgcam2pyWHmCvt6WF58HNuIjfZ+Tt1ouyWM
 o7yB0PGhJ3aFnSOMNQvPD6H1tVA/T3s4X4IFVnuDiCwpoAcp9+5dDzUQlnLx4SRMI3pu
 rhe4eQ/ZtJQYwiQl0VGWl8yeSxo8cv5RXCqmTr/G6dpj8jl4a1Z+Rw0svK1eOIF1TMzY
 jhYsfTVw7EzoseVnHD3j2ch6z8lTPKdgsFqe9l1KO9ehVCSMmmbELxSZxvXzcdjmmp2i
 HubA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032809; x=1797637609;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Mo9GezktXVo8TWqTsXg6xL5W4pI5M7kfPua1Srxp/3k=;
 b=ijEKKsvWQDtegghNfssIYrRj30AQapX1jUnQFZWKFH7z2/j/Xxjut5G/68e4Y8g90X
 FOTabRyASxcNk+BCypU1imudDZdQXMt0Zt7M+KaYd8/josyzzZlkP8wB/ZP3JL45frK7
 WxDTjpTFZOt5qXsn3+QzaQ573LhR2ay1A36mS/YRugMwttjT60n3jE+IqmGnNlTO6xop
 XqJgWB7hNRvmUoN3nFwuIMBAkWbNHpU9yMp/YbzgTrdRLsJdDqZSnOrc2GgcqLAza+4d
 U2LLw8Ky/OPQIzLii9XhMRo5Nj67fUhfJt5Er4UgKxAEABL0pXt2ER0ZI6201vLWJ2Hk
 kjxw==
X-Gm-Message-State: AB4q+uG9YVdaIjOPTcZJd5grUr51zBCCZ9SjEE9bJR2kKXOgpmKiwxvy
 upkXrPhNPm3ZY6XNG80lsZByW5fRbJeShMMTYT0L2E4mLQ4B/eNQn3imvOZWwXkdytS4lA24+hv
 eVabO
X-Gm-Gg: AZFdTZflvr1edwN8LekPpiPDUGEYwhlieDyJdFRo1RvKLaBXBYlEEysC7+C8R67DWsz
 NJdV2q0i2ve4Ji6MnKdippBBCYdxxat/PRG9v/6/+qyZCmeuDFQo4XpQIC2cy41sOo1z7bYr4tn
 5XtZBwiJFU4w7TAZzZz3tKEQSuKAMGdN2QF88v7WQdJQK/NG8V5uhCWPJ5w2hvbW2YZ2oyWew2r
 fkX/QEh7xD8RpS2CeXWLupd5cvshPPryTMuhRCGIt80AZnWQKx8cOx7STyrFhsMoNgOoeNZG4Oq
 f7aqlY/TENcNrXdnPenU5GpW0IwV1Io5Ri4rWrgYt0ZGmGvyd6oVyETN2NXCTkwibu24SIicOJa
 C0QFvkWGuQ7ckPlHrnaO5uah8ErtRRB+CQlvENOaaleGSYZA1ZALUKBXnjiVF7iBSvULj8gv3qa
 gV7fgPvsP+Gxqcr8SzVfv0d6DdLW7NwFEcMkV/975uwbBZ1YDj1ZUxS1aZweU0q684ftWZMMhuN
 SX4vmjal+/evz0oafvTpUqtNozR1fZPBaSBlriOeDO5TUtzA0fAwGORshDnl/vrDmGn/5DPicvO
 tLw+/CoA4mAvzrKmU0JFE9PzEELkMR8bJcOfbIcH/8fWOMAzb8bDWhpH2J4bxu+XLGaHiVDa
X-Received: by 2002:a17:90b:4c12:b0:3b3:b414:9aaf with SMTP id
 98e67ed59e1d1-3b8dd7826d0mr259535a91.27.1797032808552; 
 Fri, 11 Dec 2026 15:46:48 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4c2b03sm5791545a91.8.2026.12.11.15.46.46
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:46:47 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 44/51] target/sh4: Convert to TCGCPUOps.tlb_fill_align
Date: Sat, 12 Dec 2026 10:41:55 +1100
Message-ID: <20261211234202.2345016-45-richard.henderson@linaro.org>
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
 target/sh4/cpu.h    |  7 ++++---
 target/sh4/cpu.c    |  2 +-
 target/sh4/helper.c | 24 +++++++++++++++++-------
 3 files changed, 22 insertions(+), 11 deletions(-)

diff --git a/target/sh4/cpu.h b/target/sh4/cpu.h
index 94f2f1278b..afe9bd86f2 100644
--- a/target/sh4/cpu.h
+++ b/target/sh4/cpu.h
@@ -272,9 +272,10 @@ void sh4_translate_code(CPUState *cs, TranslationBlock *tb,
 
 #if !defined(CONFIG_USER_ONLY)
 hwaddr superh_cpu_get_phys_addr_debug(CPUState *cpu, vaddr addr);
-bool superh_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                         MMUAccessType access_type, int mmu_idx,
-                         bool probe, uintptr_t retaddr);
+bool superh_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                               vaddr addr, MMUAccessType access_type,
+                               int mmu_idx, MemOp memop, int size,
+                               bool probe, uintptr_t retaddr);
 void superh_cpu_do_interrupt(CPUState *cpu);
 bool superh_cpu_exec_interrupt(CPUState *cpu, int int_req);
 void cpu_sh4_invalidate_tlb(CPUSH4State *s);
diff --git a/target/sh4/cpu.c b/target/sh4/cpu.c
index 1773193577..2deae84045 100644
--- a/target/sh4/cpu.c
+++ b/target/sh4/cpu.c
@@ -309,7 +309,7 @@ static const TCGCPUOps superh_tcg_ops = {
     .mmu_index = sh4_cpu_mmu_index,
 
 #ifndef CONFIG_USER_ONLY
-    .tlb_fill = superh_cpu_tlb_fill,
+    .tlb_fill_align = superh_cpu_tlb_fill_align,
     .pointer_wrap = cpu_pointer_wrap_notreached,
     .cpu_exec_interrupt = superh_cpu_exec_interrupt,
     .cpu_exec_reset = cpu_reset,
diff --git a/target/sh4/helper.c b/target/sh4/helper.c
index 96465dd94f..3b574733bf 100644
--- a/target/sh4/helper.c
+++ b/target/sh4/helper.c
@@ -779,22 +779,32 @@ bool superh_cpu_exec_interrupt(CPUState *cs, int interrupt_request)
     return false;
 }
 
-bool superh_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                         MMUAccessType access_type, int mmu_idx,
-                         bool probe, uintptr_t retaddr)
+bool superh_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                               vaddr address, MMUAccessType access_type,
+                               int mmu_idx, MemOp memop, int size,
+                               bool probe, uintptr_t retaddr)
 {
     CPUSH4State *env = cpu_env(cs);
     int ret;
-
     hwaddr physical;
     int prot;
 
+    if (address & ((1 << memop_alignment_bits(memop)) - 1)) {
+        if (probe) {
+            return false;
+        }
+        superh_cpu_do_unaligned_access(cs, address, access_type,
+                                       mmu_idx, retaddr);
+    }
+
     ret = get_physical_address(env, &physical, &prot, address, access_type);
 
     if (ret == MMU_OK) {
-        address &= TARGET_PAGE_MASK;
-        physical &= TARGET_PAGE_MASK;
-        tlb_set_page(cs, address, physical, prot, mmu_idx, TARGET_PAGE_SIZE);
+        memset(out, 0, sizeof(*out));
+        out->phys_addr = physical;
+        out->prot = prot;
+        out->lg_page_size = TARGET_PAGE_BITS;
+        out->attrs = MEMTXATTRS_UNSPECIFIED;
         return true;
     }
     if (probe) {
-- 
2.53.0


