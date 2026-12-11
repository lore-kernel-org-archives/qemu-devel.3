Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B23F606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ufHtHpa0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAGa-0004Ys-Pt; Fri, 11 Dec 2026 18:43:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGI-0004Lw-2p
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:54 -0500
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGG-0007MR-Ct
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:49 -0500
Received: by mail-pj1-x1032.google.com with SMTP id
 98e67ed59e1d1-3b877050391so793043a91.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032567; x=1797637367; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=5s5L20Ai3Xqv/qxBwhXXeLT6rsl3FrmcmkwPXIs/qKg=;
 b=ufHtHpa0cRHh5bStLM30rOB1h1ObfVcGwsHNkBs6BwN9BxFvCaoEe9+UEpSXix7if3
 LHUhn76GPSbFnoeVElbtx9yMWhy4Nh2s7rIATnWoBQLHk3CPTONGs7Cq7mkfcSprK+Eg
 prRY2h2xcfOzxCelatUE2E77LXIW8aE1DabrVLjZiQvBIHbg1od9aCOldQpBDg6MoJks
 4KwxurhothocXy1y1FJd7Vc1qxaKgegTuLHZxFV6fwk5RVfmdZtstwfaX65FG0B/NBJU
 EracBGnc940uY4kgzFwwxo5RidwwYTzmKcTt4VyY089aXwUZ3T5Fa0GfVZOKg5mEtSID
 ZwKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032567; x=1797637367;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=5s5L20Ai3Xqv/qxBwhXXeLT6rsl3FrmcmkwPXIs/qKg=;
 b=LhPtwv5WJYvWwKenW/KThtayOELfqry6jYeesXW1u1Eu4YEWhmGg5+u3Z2ZZYza7SM
 JWjrGxSIFZnZNcJzNC/2viBWp1OsMjf2mfxpQmjpj+TUajh6OveYDF40OZaw1/qaZsVR
 LVMcHifMmOnAVHlNNWgUSMskE/QmhWMZ7cr4Dq/lqTvykVxpNI8Z6BUGQsyqAd72qNdb
 Ax8d1SrG8xOYv3e2Q27dkFD01+NOFUH2LnyjfDkhs7v3OyaRk6dbyK6jrTQGjlQiiNbo
 TS2Y9A/aViDM93VO6zHeKdgpk6OyNKNyNAjZe4gr+QV2KIgVvOyUpRZPbLhR44Us1bEg
 44nw==
X-Gm-Message-State: AB4q+uGws9Vohm/YoMDGheqhoIxOKJon95hZIuXvoeK6zn23ksopALJ5
 ikSq2bS34bhC0dLThT2ZKHl1Wd2j+Nm6Zu3aWgdak/GLu/WNuqic85nJsDwE+MDA4GYOsfei18z
 3qvkl
X-Gm-Gg: AZFdTZck+ZXog6XSERlvye1JnR/SuPaaZJuSVLhQ8a/zEttIJxN+Brnj/RdM7unmi1a
 kipPBGq4K/SX/YJqJ00AmimAhAjEh3uilD8nnIMyqTtCMtDYq4hiUKYo/4jesXbUNH4kkTWJGvr
 QtPLYBKGFv49qxJ+FdSVhxbQIT3Pbkqd9aMHBkmxb7EsVSOGsk1zr+O7LDKwvI0nw0yTyuEib4E
 amrnnQqIz7RQpHsDncYyefR7tlsgp0kRqM19UzMjlITpFpjUJlWCwDFPy3y7dv/78QCjQHpwt3P
 Dp7cIr1T7g5mUYdOmLjqPmUVXh3aOqBV7gD5191Ho3mmdfdll9zBZ+UAAC0NJC7hfg6e9m34/iC
 uEZyEm0w9mhvCV+TaggfgvoHeWcRdfbXg9KgLiPa6XGoZmBhVUHY90hVHNeN/hp3FsR9NhAtK43
 sPpa+PH9LEyE0A/x/wC6dnrjIeSWoWSuj66BXtMXJVsNePi02fFm8+tc6cqsSZc9Nm0X6pEWmxi
 o3q/2y26QL+rXaeDmb9+f7Y4E1KaxKbwppic4Vs16rR/AIC/z/u316pHtA4H+gV+jjODaBt/q2c
 LZoOO2LHlSaXX6C3441BsncgcNwGiHXsw7aUx6RBSlX17XFaoANMyWJcCah5AVlCZiPa8n/o
X-Received: by 2002:a17:90b:17cb:b0:3a0:d82b:237b with SMTP id
 98e67ed59e1d1-3b8dd781cefmr220166a91.25.1797032566828; 
 Fri, 11 Dec 2026 15:42:46 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.42.44
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:42:46 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 17/51] accel/tcg: Replace victim_tlb_hit with tlbtree_hit
Date: Sat, 12 Dec 2026 10:41:28 +1100
Message-ID: <20261211234202.2345016-18-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1032;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1032.google.com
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

Change from a linear search on the victim tlb
to a balanced binary tree search on the interval tree.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 59 ++++++++++++++++++++++++----------------------
 1 file changed, 31 insertions(+), 28 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index f0977614bf..9b8dc64812 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1364,35 +1364,38 @@ static void io_failed(CPUState *cpu, CPUTLBEntryFull *full, vaddr addr,
     }
 }
 
-/* Return true if ADDR is present in the victim tlb, and has been copied
-   back to the main tlb.  */
-static bool victim_tlb_hit(CPUState *cpu, size_t mmu_idx, size_t index,
-                           MMUAccessType access_type, vaddr addr)
+/*
+ * Return true if ADDR is present in the interval tree,
+ * and has been copied back to the main tlb.
+ */
+static bool tlbtree_hit(CPUState *cpu, int mmu_idx,
+                        MMUAccessType access_type, vaddr addr)
 {
-    size_t vidx;
+    CPUTLBDesc *desc = &cpu->neg.tlb.d[mmu_idx];
+    CPUTLBDescFast *fast = cpu_tlb_fast(cpu, mmu_idx);
+    CPUTLBEntryTree *node;
+    size_t index;
 
     assert_cpu_is_self_or_stopped(cpu);
-    for (vidx = 0; vidx < CPU_VTLB_SIZE; ++vidx) {
-        CPUTLBEntry *vtlb = &cpu->neg.tlb.d[mmu_idx].vtable[vidx];
-
-        if (tlb_hit(tlb_read_idx(vtlb, access_type), addr)) {
-            /* Found entry in victim tlb, swap tlb and iotlb.  */
-            CPUTLBEntry tmptlb, *tlb = &cpu_tlb_fast(cpu, mmu_idx)->table[index];
-
-            qemu_spin_lock(&cpu->neg.tlb.c.lock);
-            copy_tlb_helper_locked(&tmptlb, tlb);
-            copy_tlb_helper_locked(tlb, vtlb);
-            copy_tlb_helper_locked(vtlb, &tmptlb);
-            qemu_spin_unlock(&cpu->neg.tlb.c.lock);
-
-            CPUTLBEntryFull *f1 = &cpu->neg.tlb.d[mmu_idx].fulltlb[index];
-            CPUTLBEntryFull *f2 = &cpu->neg.tlb.d[mmu_idx].vfulltlb[vidx];
-            CPUTLBEntryFull tmpf;
-            tmpf = *f1; *f1 = *f2; *f2 = tmpf;
-            return true;
-        }
+    node = tlbtree_lookup_addr(desc, addr);
+    if (!node) {
+        /* There is no cached mapping for this page. */
+        return false;
     }
-    return false;
+
+    if (!tlb_hit(tlb_read_idx(&node->copy, access_type), addr)) {
+        /* This access is not permitted. */
+        return false;
+    }
+
+    /* Install the cached entry. */
+    index = tlbfast_index(fast, addr);
+    qemu_spin_lock(&cpu->neg.tlb.c.lock);
+    copy_tlb_helper_locked(&fast->table[index], &node->copy);
+    qemu_spin_unlock(&cpu->neg.tlb.c.lock);
+
+    desc->fulltlb[index] = node->full;
+    return true;
 }
 
 static void notdirty_write(CPUState *cpu, vaddr mem_vaddr, unsigned size,
@@ -1432,7 +1435,7 @@ static int probe_access_internal(CPUState *cpu, vaddr addr,
     CPUTLBEntryFull *full;
 
     if (!tlb_hit(tlb_addr, addr)) {
-        if (!victim_tlb_hit(cpu, mmu_idx, index, access_type, addr)) {
+        if (!tlbtree_hit(cpu, mmu_idx, access_type, addr)) {
             if (!tlb_fill_align(cpu, addr, access_type, mmu_idx,
                                 0, fault_size, nonfault, retaddr)) {
                 /* Non-faulting page table read failed.  */
@@ -1707,7 +1710,7 @@ static bool mmu_lookup1(CPUState *cpu, MMULookupPageData *data, MemOp memop,
 
     /* If the TLB entry is for a different page, reload and try again.  */
     if (!tlb_hit(tlb_addr, addr)) {
-        if (!victim_tlb_hit(cpu, mmu_idx, index, access_type, addr)) {
+        if (!tlbtree_hit(cpu, mmu_idx, access_type, addr)) {
             tlb_fill_align(cpu, addr, access_type, mmu_idx,
                            memop, data->size, false, ra);
             maybe_resized = true;
@@ -1881,7 +1884,7 @@ static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
     /* Check TLB entry and enforce page permissions.  */
     flags = TLB_FLAGS_MASK;
     if (!tlb_hit(tlb_addr_write(tlbe), addr)) {
-        if (!victim_tlb_hit(cpu, mmu_idx, index, MMU_DATA_STORE, addr)) {
+        if (!tlbtree_hit(cpu, mmu_idx, MMU_DATA_STORE, addr)) {
             tlb_fill_align(cpu, addr, MMU_DATA_STORE, mmu_idx,
                            mop, size, false, retaddr);
             did_tlb_fill = true;
-- 
2.53.0


