Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96031606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=g1awzGoc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAL3-0008MR-9f; Fri, 11 Dec 2026 18:47:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAKX-0007l5-1n
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:47:15 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAKP-0003ZN-Fa
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:47:08 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f037bc348dso12080435ad.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:47:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032822; x=1797637622; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1/dYJzI8uKWVNaI5T6NpHwAC/OMuyO6/LZejkwyq6jw=;
 b=g1awzGock01b+n89MS0bvxj9pV9JiV5mhF1xtvbXiDKBY96yryw4uwidbsFiIi6XB3
 NzPnc9DLgdXLcmuYyqbXbEcRRd33ciyCXFB1VraVap0LmXx87CBxTDiVwQLQ5ZuodFeK
 dmDfwXDrg+1Q4/VtreQ9YAn8sgSQSLl6jDnxDi+BbCo8bHyq/pWvSWCG455++gflkryc
 JeRraVUjfCa9HrhX+n9ckqvPGlENSO3KQo6nkK7eNmNerUBVXryTMOr2ukYDc/Jq+z6s
 gqD3MiWe5x/EP5v1y4uyjaiJvLNv1EbYubYg8P4Pyg0Lex4xxw3vQXFW0wYJNvk4fCdX
 yYcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032822; x=1797637622;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=1/dYJzI8uKWVNaI5T6NpHwAC/OMuyO6/LZejkwyq6jw=;
 b=xDG+mIH4hYSVIMLk1JszWYQuCnyXmVJW0YXlY4bJQkeIdpv2wVCqE4pUEHUarqpV99
 w9SHTVQ1Ls+VRIsrP4Iv0LUCwM4mx/PAmhOT27fsH71f+kXyx6eiSbm+sKbbQ2o1uGaQ
 765NbtK6ZI1iftqnLKDuj6XAHduhjBofgHyD+Znc/rnG29i1SusQE0jXMXqNNQMblzpA
 WPDZ7zkf0PNVtCEgjfwY3cy13vWRdc65jCfFdHuzRUvnSMYsKXlFieYusADBD6qV0JNJ
 JDkKVjhMPgHwWohJ9qybAeuZ5Q1sYTA5/DY2OA5xPM3GN7d77BEgx1e3X766CyDEcYTf
 njQQ==
X-Gm-Message-State: AB4q+uHCceA2cpR4Elv6oUfsrGJ3CdVMwkoKo4KsJSpXS/6TlU6Mr5MK
 hqIUTxBcS5eFqCQhlTmWrZS7mUTK3sjCK6+Rrl4Y4RwsLEUESL4aF7WCBfRs/nv43TmDXFcdPwb
 mGQMt
X-Gm-Gg: AZFdTZcYZZ2FLc22q5NZIJwFBr4bpWIe38ed5Fo4sjJ93gIKtwCy3gOAdwNj+P5j3GW
 3mmAdmTGT700cqYeFtZW/X/tHdIpb2hgdghCLhcpurOzcoIsFRCyLMvYPTg3sEJCo0/dK+1xlml
 jrL1buHicNQ4gcr+OS8Mj6UWzsuhCdzZ1VpUh/57Lf/L3MVmsx8FtjIHksDD1nj29ff9YEcdHZ5
 TqvkfPffjqNnE57Tn6rR7p1Yx0eQ4cTZTqH2wFwNiLlnH5398YwGl1YTPWNci7bHJPsvGevUjhG
 wqpVf3g6HIFE5QcG8Ryup4CmCWI6oBRD19f7Byy7z0GboFWwei7MGOnjQyB8WKoKBVvApsSn3+r
 Je5+CWjyKl2c6WEXiMLS8Mkh5LVI3bftwgflOf7mMJUDHAgGeT9nDXOcNziU6OmRP8iikEGSJlD
 EefQiLgAYr+zfXK36y36xe5qJp46BqIqQpEz1vGc6ax5ZbQFjLIlh41Mf16jcaQ/vrDQAZND1yx
 L1SEVAKNJtb3tjHKMcxGttK7GEnnZfa1YBWpE649L/XYN48v/jRerU9peAl14xocv1jxrb4WeFi
 wOPy0cV9jKfsLyE8goEHSg0GxM7SXqRvn2C4/TaO3DY/1qNxPAIbf9oqo7ruZhaQueCsogM1y8J
 PcTUlca1VTwhAvDHgiA==
X-Received: by 2002:a17:90b:1c0f:b0:3b5:728d:2d27 with SMTP id
 98e67ed59e1d1-3b8e06763b8mr165855a91.38.1797032821588; 
 Fri, 11 Dec 2026 15:47:01 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4c2b03sm5791545a91.8.2026.12.11.15.46.59
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:47:00 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 50/51] accel/tcg: Merge tlb_fill_align into callers
Date: Sat, 12 Dec 2026 10:42:01 +1100
Message-ID: <20261211234202.2345016-51-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x62f.google.com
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

In tlb_lookup, we still call tlb_set_page_full.
In atomic_mmu_lookup, we're expecting noreturn.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 40 +++++++++++++---------------------------
 1 file changed, 13 insertions(+), 27 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 4d9cd8006c..1ad83c9a44 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1168,27 +1168,6 @@ static inline bool tlb_hit(uint64_t tlb_addr, vaddr addr)
     return tlb_hit_page(tlb_addr, addr & TARGET_PAGE_MASK);
 }
 
-/*
- * Note: tlb_fill_align() can trigger a resize of the TLB.
- * This means that all of the caller's prior references to the TLB table
- * (e.g. CPUTLBEntry pointers) must be discarded and looked up again
- * (e.g. via tlb_entry()).
- */
-static bool tlb_fill_align(CPUState *cpu, vaddr addr, MMUAccessType type,
-                           int mmu_idx, MemOp memop, int size,
-                           bool probe, uintptr_t ra)
-{
-    CPUTLBEntryFull full;
-
-    if (cpu->cc->tcg_ops->tlb_fill_align(cpu, &full, addr, type, mmu_idx,
-                                         memop, size, probe, ra)) {
-        tlb_set_page_full(cpu, mmu_idx, addr, &full);
-        return true;
-    }
-    assert(probe);
-    return false;
-}
-
 static inline void cpu_unaligned_access(CPUState *cpu, vaddr addr,
                                         MMUAccessType access_type,
                                         int mmu_idx, uintptr_t retaddr)
@@ -1257,10 +1236,15 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
     }
 
     /* Finally, query the target hook. */
-    if (!tlb_fill_align(cpu, addr, access_type, i->mmu_idx,
-                        memop, i->size, probe, i->ra)) {
-        tcg_debug_assert(probe);
-        return false;
+    {
+        CPUTLBEntryFull full;
+        if (!cpu->cc->tcg_ops->tlb_fill_align(cpu, &full, addr, access_type,
+                                              i->mmu_idx, memop, i->size,
+                                              probe, i->ra)) {
+            tcg_debug_assert(probe);
+            return false;
+        }
+        tlb_set_page_full(cpu, i->mmu_idx, addr, &full);
     }
     o->did_tlb_fill = true;
 
@@ -1750,8 +1734,10 @@ static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
      * We have just verified that the page is writable.
      */
     if (unlikely(!(o.full->prot & PAGE_READ))) {
-        tlb_fill_align(cpu, addr, MMU_DATA_LOAD, i.mmu_idx,
-                       0, i.size, false, i.ra);
+        CPUTLBEntryFull discard;
+
+        cpu->cc->tcg_ops->tlb_fill_align(cpu, &discard, addr, MMU_DATA_LOAD,
+                                         i.mmu_idx, 0, i.size, false, i.ra);
         /*
          * Since we don't support reads and writes to different
          * addresses, and we do have the proper page loaded for
-- 
2.53.0


