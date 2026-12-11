Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A169606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Vt/LLOdg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAHg-0006Lz-83; Fri, 11 Dec 2026 18:44:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGc-0004ct-UP
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:14 -0500
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGa-0000Tp-JU
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:10 -0500
Received: by mail-pg1-x52c.google.com with SMTP id
 41be03b00d2f7-ce16b3e3f93so797226a12.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032587; x=1797637387; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=wFd6r6TJN7NgmPu8YnUWfvVrdTr7oBZc5YzKPfSECn0=;
 b=Vt/LLOdgQ/lnVJQEDsRTzusDI/XofUNKw3XUfkSfOD6H864LNBzestawqRe8BMHC2T
 dNL255CAFUjWX18va9Os7Kuzy2U+ilWYDMz8XEsGUvnItE6re3MPyEe4mncP8MsWGujb
 OJ7gwWNpoLrbyvOBaupSDS2WSXrkSD+voAzExe2fdca+wrE+ivOQ8Xtnk5QKb2h36ziE
 PK8RWihDiQ4LZNbHBPuEBxvCQ33GROWuM6O8xUFdXRXOStxZLz5NloyAoOsiaQgJB+eW
 K56vk1+ywTwBn/ImoVqOTk6T3MU/PC+mWIhiSBXLcofTV7RbSwK0Zd/mfY8gv5gGv/G7
 2aKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032587; x=1797637387;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=wFd6r6TJN7NgmPu8YnUWfvVrdTr7oBZc5YzKPfSECn0=;
 b=QeEmB+GMeofmC6hGMPOw3W4RfVX5Rsz+NI2RfA7a8qDezWMlXuD2nx7ghkPWnz3Bg/
 kauNzzhgRkPfIObzBmoQkKuMY3Wb5M729nb8Is0QVrae3XkVRvss+beeL5aFAZk2c1Lt
 q/8n1xUEyu3HXSO1BBw/H7PNiQAZlPja0Zc/WWadBum4eHWkhFdEqUFghJGc+mIz/67P
 STpKjlKVmj/c4+YOD2iJW7El51p0AF7Q+vyXOOXMZKzcFaiViiltL4E5cbqyH6u2G4Jf
 9FJE8Hx+lFImLwCl0X1zuv+6RGJIhvUqtgGDEkOoDQ+QLpf275tOsKuPdc0hQhG4N6o3
 gWOA==
X-Gm-Message-State: AB4q+uFVTb6BsfoSCScD9edqjH4ReJXrChUbJzifmaYZXZ883YL7ZdeR
 wCrMStd3uAjK3BFd8WXH8JMHktvQtjoLYWgVvS57eOwsfAve+/pK3QwGmTDg/Gfksv2Nwabk7VU
 JRIlr
X-Gm-Gg: AZFdTZfs77IBWIRT2/RuMW7qlRLmAyXAmmEqodGQc9/YyT0Jg9w2C4ljtsD/blJPSds
 eoXiTy5Yoik78nrHObvp9cVNKepKjKB8PfAaOx3avH9wlRaHNAGFl7TlVEYRZeM8CimLHX1LLs7
 9UlME4BRGZ45CG1PmE2F82+MViyZEdJluvXbDvSVU8La2RerfomGYxZa+RuwIifoM9DBUoOv9ZB
 h9/Zo+82te5YViK9zFWwiWCNQQVJDv6bYpWWLb7/BKWFsA5rvdglSI7mxNKuYa0VCZ9HGgMJAHj
 Df2fvMOP0kW0dFFG3lnP8QJnWTwemgjz3JctKQ/DcqtVYeNp5XJFP6giRhdDtPdl5tb5Wc6x4/d
 DcW4Ee2mu3qHCVhCiFUarS0w/byZilW2oStxwMCHHAKpISTOZuZKuc2O1U0VzsBsHSzUFz+Fr5M
 8YyqFs+x0fbOJw62Np0J8fJ3viJB5FZ1MdW6CBGwd2AcKKF5HlAhGXp5tB1nGuk2sInPFV6olns
 LCVxYnI1X/RzZ9Ew99xatmmPVk7yMbdPUGBCJOXgmq2vZTLc/hZdXR46Av4/NPeGYP9u/SlYQiC
 ndBcbhivfFUlEDC89kDMALF5jo+Lj9SIFYUPiOcREi7459SrNgukuQO/c6Dxwv44hAjXiSdy
X-Received: by 2002:a17:90b:3ecd:b0:3a7:9e3d:b3 with SMTP id
 98e67ed59e1d1-3b8ba824f11mr3479111a91.66.1797032586903; 
 Fri, 11 Dec 2026 15:43:06 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.43.05
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:43:06 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 27/51] accel/tcg: Link CPUTLBEntry to CPUTLBEntryTree
Date: Sat, 12 Dec 2026 10:41:38 +1100
Message-ID: <20261211234202.2345016-28-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52c;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x52c.google.com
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

Link from the fast tlb entry to the interval tree node.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/exec/tlb-common.h |  2 ++
 accel/tcg/cputlb.c        | 38 +++++++++++++++++++-------------------
 2 files changed, 21 insertions(+), 19 deletions(-)

diff --git a/include/exec/tlb-common.h b/include/exec/tlb-common.h
index 099b3917d4..2239a1226f 100644
--- a/include/exec/tlb-common.h
+++ b/include/exec/tlb-common.h
@@ -31,6 +31,8 @@ typedef union CPUTLBEntry {
          * use the corresponding iotlb value.
          */
         uintptr_t addend;
+        /* The defining IntervalTree entry. */
+        struct CPUTLBEntryTree *tree;
     };
     /*
      * Padding to get a power of two size, as well as index
diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index a6c6d492ce..e8bcd6cc57 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -83,11 +83,6 @@ static inline size_t tlb_n_entries(CPUTLBDescFast *fast)
     return (fast->mask >> CPU_TLB_ENTRY_BITS) + 1;
 }
 
-static inline size_t sizeof_tlb(CPUTLBDescFast *fast)
-{
-    return fast->mask + (1 << CPU_TLB_ENTRY_BITS);
-}
-
 static inline uint64_t tlb_read_idx(const CPUTLBEntry *entry,
                                     MMUAccessType access_type)
 {
@@ -274,7 +269,13 @@ static void tlb_mmu_resize_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast,
 static void tlbfast_flush_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast)
 {
     desc->n_used_entries = 0;
-    memset(fast->table, -1, sizeof_tlb(fast));
+    for (size_t i = 0, n = tlb_n_entries(fast); i < n; ++i) {
+        CPUTLBEntry *e = &fast->table[i];
+        e->addr_read = -1;
+        e->addr_write = -1;
+        e->addend = 0;
+        e->tree = NULL;
+    }
 }
 
 static CPUTLBEntryTree *tlbtree_lookup_range(CPUTLBDesc *desc, vaddr s, vaddr l)
@@ -455,7 +456,10 @@ static bool tlb_flush_entry_mask_locked(CPUTLBEntry *tlb_entry,
                                         vaddr mask)
 {
     if (tlb_hit_page_mask_anyprot(tlb_entry, page, mask)) {
-        memset(tlb_entry, -1, sizeof(*tlb_entry));
+        tlb_entry->addr_read = -1;
+        tlb_entry->addr_write = -1;
+        tlb_entry->addend = 0;
+        tlb_entry->tree = NULL;
         return true;
     }
     return false;
@@ -1139,6 +1143,7 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
 
     /* Now calculate the new entry */
     node->copy.addend = addend - addr_page;
+    node->copy.tree = node;
 
     if (wp_flags & BP_MEM_READ) {
         read_flags |= TLB_WATCHPOINT;
@@ -1274,7 +1279,6 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
     MemOp memop = probe ? 0 : i->memop_probe;
     int flags = TLB_FLAGS_MASK & ~TLB_FORCE_SLOW;
     CPUTLBEntry *entry = NULL;
-    CPUTLBEntryFull *full = NULL;
     CPUTLBEntryTree *node;
 
     o->did_tlb_fill = false;
@@ -1282,8 +1286,8 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
     /* Primary lookup in the fast tlb, data only. */
     if (access_type != MMU_INST_FETCH) {
         entry = tlbfast_entry(fast, addr);
-        full = &desc->fulltlb[tlbfast_index(fast, addr)];
         if (tlb_hit(tlb_read_idx(entry, access_type), addr)) {
+            node = entry->tree;
             goto found_data;
         }
     }
@@ -1293,6 +1297,7 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
     if (node) {
         if (access_type == MMU_INST_FETCH) {
             if (node->full.prot & PAGE_EXEC) {
+                entry = &node->copy;
                 goto found_code;
             }
         } else {
@@ -1301,7 +1306,6 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
                 qemu_spin_lock(&cpu->neg.tlb.c.lock);
                 copy_tlb_helper_locked(entry, &node->copy);
                 qemu_spin_unlock(&cpu->neg.tlb.c.lock);
-                *full = node->full;
                 goto found_data;
             }
         }
@@ -1318,23 +1322,20 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
     /* Find the node just inserted by tlb_fill_align. */
     node = tlbtree_lookup_addr(desc, addr);
     tcg_debug_assert(node);
+    entry = &node->copy;
 
     if (access_type != MMU_INST_FETCH) {
-        full = &node->full;
-        entry = &node->copy;
         goto found_data;
     }
 
  found_code:
-    full = &node->full;
-    entry = &node->copy;
-    flags = full->slow_flags[MMU_DATA_LOAD] & TLB_MMIO;
+    flags = node->full.slow_flags[MMU_DATA_LOAD] & TLB_MMIO;
     goto done;
 
  found_data:
     flags = TLB_FLAGS_MASK & ~TLB_FORCE_SLOW;
     flags &= tlb_read_idx(entry, access_type);
-    flags |= full->slow_flags[access_type];
+    flags |= node->full.slow_flags[access_type];
 
     if (o->did_tlb_fill) {
         /*
@@ -1353,7 +1354,7 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
 
  done:
     o->flags = flags;
-    o->full = full;
+    o->full = &node->full;
     o->haddr = (void *)((uintptr_t)addr + entry->addend);
     return true;
 }
@@ -1624,7 +1625,6 @@ bool tlb_plugin_lookup(CPUState *cpu, vaddr addr, int mmu_idx,
                        bool is_store, struct qemu_plugin_hwaddr *data)
 {
     CPUTLBEntry *tlbe = tlb_entry(cpu, mmu_idx, addr);
-    uintptr_t index = tlb_index(cpu, mmu_idx, addr);
     MMUAccessType access_type = is_store ? MMU_DATA_STORE : MMU_DATA_LOAD;
     uint64_t tlb_addr = tlb_read_idx(tlbe, access_type);
     CPUTLBEntryFull *full;
@@ -1633,7 +1633,7 @@ bool tlb_plugin_lookup(CPUState *cpu, vaddr addr, int mmu_idx,
         return false;
     }
 
-    full = &cpu->neg.tlb.d[mmu_idx].fulltlb[index];
+    full = &tlbe->tree->full;
     data->phys_addr = full->phys_addr | (addr & ~TARGET_PAGE_MASK);
 
     /* We must have an iotlb entry for MMIO */
-- 
2.53.0


