Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C3D606A325
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OeAxMUdg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAGk-0004cn-Pb; Fri, 11 Dec 2026 18:43:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGb-0004ZQ-0B
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:09 -0500
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGY-0000FS-Oa
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:08 -0500
Received: by mail-pg1-x52f.google.com with SMTP id
 41be03b00d2f7-ce18a820a28so909000a12.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032585; x=1797637385; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=jfHCbzfWV1uJoC6tLy7o5918KCVv8i/DFEH+TW+t/9U=;
 b=OeAxMUdgbMgaVMKvuUak1Wo5P5UjNMTZGZR6Rjjkxgu02q9Zc9NtQG9mQjluAA8ES0
 tU4CitbnPdl9OfqkRvk1T+TaSXmE3avqpAhnmWGm6/DSfBzTN2okHbjP7EHUmPZtYtIu
 DNi5BNrtvPR2NCtGQJ60TK2AAD2J7/AFgMl7pQgAem/9Io8THC37ArrYrtQWhdujvYR4
 1tT+O3hB6Aus90fuiB7BfyrcA54O7l+B0H6ZagGb/7z7v06pamrg75d/MCJvgZKDERFr
 8vZGO6Gk7X9VH9NkoMxJmvEB1alyFN+VSPQQGnPdvKsEerQ/UQ42tLGdSEakebvFpyjx
 aZOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032585; x=1797637385;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=jfHCbzfWV1uJoC6tLy7o5918KCVv8i/DFEH+TW+t/9U=;
 b=1L1A3XlGHVXgaZLtGnqsZn7jecomo6ZJs4jXlYUdM/yJlZmy4FLDj42EWDWTljrw5v
 5YfczYrpHFsxnTuXfUpvZ8xZ5vYQ2iRyI4zVCD77mh+aMgcjE7JuM+a7gQUkEPJl+oTc
 cLPLjcvQCRWkkih7bjrd1DVow/rGy8EpE0Ldmc8rGXCRaCMyC6edAA6TTEQTHK8g5E/E
 PHZ+tPGkW4phu3demuLOXCFeg94dIBgAq5IVyQeR/jFm8dYmbL65pZMyOmyxEnYnv7jR
 W+IfnCzGhnb4satxJddmB6FiEcOePEys9uzTAMICwbf3nSJAUDKsTkyfv0lefOlFLYLs
 ldDQ==
X-Gm-Message-State: AB4q+uGXoIEY8rDllE+WuH1iHhAiGB4ygTB07GF9DGITTLmQEZhl1O+B
 eoCvRQuKWoGBXwHRO8PQQTUGqXFDnI5MyQLLo7lbeq4nIMf2gUjIyiPIz/a3KMpMiNTySNiWji0
 fr4LX
X-Gm-Gg: AZFdTZcBxuTb88NvEqxuCs6nljF2vtrtriOzbflCxYYstumDtRI4uYVlZoXAiRzZNHM
 +Qby/IxB2vT8tXZJEqSpqvH9Gqxc7ChgyZtceWHjxOfda0I2Sd/QAGbQ68FU9KRWtPDfvuKkzFG
 Y8C8aV3QiibduoAt/GcSX3dPPbecPne0wtHusVBewcnMGNiwsYmx1uEPC1/Ez6tYxtIz6pWqr9P
 H9Xrkz+0ZYO44FIWbTYXSfrujr5UGiOVBg4V9CCEvPg7Ewgy+MuF4b5xJwGE1qncTXAIHVBXpar
 xF3FzmGM6/Rm0HW8BFfY+aBuq33fkFcZXZqpJs0BI5s9csdF23nI9SvTBzgherhMPDkM0WLLyRa
 D5iLltUOdAZYnsmZO7uyVsiRAPHcSrDZV50aUpxhyL9pA/HhNhonMWS4qNtReoSOlFoXULl/vpW
 Gg//XKvaU6LlT4mK0A2LYRAsxSii46nOIWABdTxVxQKPU0N8+1LNpW0Vw0ZsyW6X5I0hTlOPazR
 QLqQVThGeJAaO+9ymE7NH2H+brGfHTR1MpiD9R+2Dq/95dx1A+RcumNMND+RwqDdZo/I8CqpJde
 +VyLpOFfmzLhsC6NEyJCKpxDKxCC6EkvKd1NJqTX9r0QansEbjyK12d9zDKrRTBI6X6OPsqf
X-Received: by 2002:a17:90b:3d86:b0:3a0:7261:d58e with SMTP id
 98e67ed59e1d1-3b8e0623ef5mr137411a91.22.1797032584937; 
 Fri, 11 Dec 2026 15:43:04 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.43.03
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:43:04 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 26/51] accel/tcg: Always use IntervalTree for code lookups
Date: Sat, 12 Dec 2026 10:41:37 +1100
Message-ID: <20261211234202.2345016-27-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52f;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x52f.google.com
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

Because translation is special, we don't need the speed
of the direct-mapped softmmu tlb.  We cache lookups in
DisasContextBase within the translator loop anyway.

Drop the addr_code comparator from CPUTLBEntry.
Go directly to the IntervalTree for MMU_INST_FETCH.
Derive exec flags from read flags.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/exec/mmu-access-type.h |  1 -
 include/exec/tlb-common.h      |  7 ++-
 accel/tcg/cputlb.c             | 95 ++++++++++++++++++++--------------
 3 files changed, 58 insertions(+), 45 deletions(-)

diff --git a/include/exec/mmu-access-type.h b/include/exec/mmu-access-type.h
index 28bbb05b94..e3fba07f82 100644
--- a/include/exec/mmu-access-type.h
+++ b/include/exec/mmu-access-type.h
@@ -12,7 +12,6 @@ typedef enum MMUAccessType {
     MMU_DATA_LOAD  = 0,
     MMU_DATA_STORE = 1,
     MMU_INST_FETCH = 2
-#define MMU_ACCESS_COUNT 3
 } MMUAccessType;
 
 #endif
diff --git a/include/exec/tlb-common.h b/include/exec/tlb-common.h
index 0a6a0a2924..099b3917d4 100644
--- a/include/exec/tlb-common.h
+++ b/include/exec/tlb-common.h
@@ -19,14 +19,13 @@
 #ifndef EXEC_TLB_COMMON_H
 #define EXEC_TLB_COMMON_H 1
 
-#define CPU_TLB_ENTRY_BITS (HOST_LONG_BITS == 32 ? 4 : 5)
+#define CPU_TLB_ENTRY_BITS  5
 
 /* Minimalized TLB entry for use by TCG fast path. */
 typedef union CPUTLBEntry {
     struct {
         uintptr_t addr_read;
         uintptr_t addr_write;
-        uintptr_t addr_code;
         /*
          * Addend to virtual address to get host address.  IO accesses
          * use the corresponding iotlb value.
@@ -35,7 +34,7 @@ typedef union CPUTLBEntry {
     };
     /*
      * Padding to get a power of two size, as well as index
-     * access to addr_{read,write,code}.
+     * access to addr_{read,write}.
      */
     uintptr_t addr_idx[(1 << CPU_TLB_ENTRY_BITS) / sizeof(uintptr_t)];
 } CPUTLBEntry;
@@ -93,7 +92,7 @@ struct CPUTLBEntryFull {
      * Additional tlb flags for use by the slow path. If non-zero,
      * the corresponding CPUTLBEntry comparator must have TLB_FORCE_SLOW.
      */
-    uint8_t slow_flags[MMU_ACCESS_COUNT];
+    uint8_t slow_flags[2];
 
     /*
      * Allow target-specific additions to this structure.
diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 88167af46c..a6c6d492ce 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -96,8 +96,9 @@ static inline uint64_t tlb_read_idx(const CPUTLBEntry *entry,
                       MMU_DATA_LOAD * sizeof(uintptr_t));
     QEMU_BUILD_BUG_ON(offsetof(CPUTLBEntry, addr_write) !=
                       MMU_DATA_STORE * sizeof(uintptr_t));
-    QEMU_BUILD_BUG_ON(offsetof(CPUTLBEntry, addr_code) !=
-                      MMU_INST_FETCH * sizeof(uintptr_t));
+
+    tcg_debug_assert(access_type == MMU_DATA_LOAD ||
+                     access_type == MMU_DATA_STORE);
 
     const uintptr_t *ptr = &entry->addr_idx[access_type];
     /* ofs might correspond to .addr_write, so use qatomic_read */
@@ -445,8 +446,7 @@ static bool tlb_hit_page_mask_anyprot(CPUTLBEntry *tlb_entry,
     mask &= TARGET_PAGE_MASK | TLB_INVALID_MASK;
 
     return (page == (tlb_entry->addr_read & mask) ||
-            page == (tlb_addr_write(tlb_entry) & mask) ||
-            page == (tlb_entry->addr_code & mask));
+            page == (tlb_addr_write(tlb_entry) & mask));
 }
 
 /* Called with tlb_c.lock held */
@@ -1140,9 +1140,6 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
     /* Now calculate the new entry */
     node->copy.addend = addend - addr_page;
 
-    tlb_set_compare(full, &node->copy, addr_page, read_flags,
-                    MMU_INST_FETCH, prot & PAGE_EXEC);
-
     if (wp_flags & BP_MEM_READ) {
         read_flags |= TLB_WATCHPOINT;
     }
@@ -1273,35 +1270,40 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
     CPUTLBDescFast *fast = cpu_tlb_fast(cpu, i->mmu_idx);
     vaddr addr = i->addr;
     MMUAccessType access_type = i->access_type;
-    CPUTLBEntryFull *full;
-    CPUTLBEntryTree *node;
-    CPUTLBEntry *entry;
-    uint64_t cmp;
     bool probe = i->memop_probe < 0;
     MemOp memop = probe ? 0 : i->memop_probe;
     int flags = TLB_FLAGS_MASK & ~TLB_FORCE_SLOW;
+    CPUTLBEntry *entry = NULL;
+    CPUTLBEntryFull *full = NULL;
+    CPUTLBEntryTree *node;
 
     o->did_tlb_fill = false;
 
-    /* Primary lookup in the fast tlb. */
-    entry = tlbfast_entry(fast, addr);
-    full = &desc->fulltlb[tlbfast_index(fast, addr)];
-    cmp = tlb_read_idx(entry, access_type);
-    if (tlb_hit(cmp, addr)) {
-        goto found;
+    /* Primary lookup in the fast tlb, data only. */
+    if (access_type != MMU_INST_FETCH) {
+        entry = tlbfast_entry(fast, addr);
+        full = &desc->fulltlb[tlbfast_index(fast, addr)];
+        if (tlb_hit(tlb_read_idx(entry, access_type), addr)) {
+            goto found_data;
+        }
     }
 
     /* Secondary lookup in the IntervalTree. */
     node = tlbtree_lookup_addr(desc, addr);
     if (node) {
-        cmp = tlb_read_idx(&node->copy, access_type);
-        if (tlb_hit(cmp, addr)) {
-            /* Install the cached entry. */
-            qemu_spin_lock(&cpu->neg.tlb.c.lock);
-            copy_tlb_helper_locked(entry, &node->copy);
-            qemu_spin_unlock(&cpu->neg.tlb.c.lock);
-            *full = node->full;
-            goto found;
+        if (access_type == MMU_INST_FETCH) {
+            if (node->full.prot & PAGE_EXEC) {
+                goto found_code;
+            }
+        } else {
+            if (tlb_hit(tlb_read_idx(&node->copy, access_type), addr)) {
+                /* Install the cached entry. */
+                qemu_spin_lock(&cpu->neg.tlb.c.lock);
+                copy_tlb_helper_locked(entry, &node->copy);
+                qemu_spin_unlock(&cpu->neg.tlb.c.lock);
+                *full = node->full;
+                goto found_data;
+            }
         }
     }
 
@@ -1311,23 +1313,38 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
         tcg_debug_assert(probe);
         return false;
     }
-
     o->did_tlb_fill = true;
 
-    entry = tlbfast_entry(fast, addr);
-    full = &desc->fulltlb[tlbfast_index(fast, addr)];
-    cmp = tlb_read_idx(entry, access_type);
-    /*
-     * With PAGE_WRITE_INV, we set TLB_INVALID_MASK immediately,
-     * to force the next access through tlb_fill_align.  We've just
-     * called tlb_fill_align, so we know that this entry *is* valid.
-     */
-    flags &= ~TLB_INVALID_MASK;
+    /* Find the node just inserted by tlb_fill_align. */
+    node = tlbtree_lookup_addr(desc, addr);
+    tcg_debug_assert(node);
+
+    if (access_type != MMU_INST_FETCH) {
+        full = &node->full;
+        entry = &node->copy;
+        goto found_data;
+    }
+
+ found_code:
+    full = &node->full;
+    entry = &node->copy;
+    flags = full->slow_flags[MMU_DATA_LOAD] & TLB_MMIO;
     goto done;
 
- found:
-    /* Alignment has not been checked by tlb_fill_align. */
-    {
+ found_data:
+    flags = TLB_FLAGS_MASK & ~TLB_FORCE_SLOW;
+    flags &= tlb_read_idx(entry, access_type);
+    flags |= full->slow_flags[access_type];
+
+    if (o->did_tlb_fill) {
+        /*
+         * With PAGE_WRITE_INV, we set TLB_INVALID_MASK immediately,
+         * to force the next access through tlb_fill_align.  We've just
+         * called tlb_fill_align, so we know that this entry *is* valid.
+         */
+        flags &= ~TLB_INVALID_MASK;
+    } else {
+        /* Alignment has not been checked by tlb_fill_align. */
         int a_bits = memop_tlb_alignment_bits(memop, flags & TLB_CHECK_ALIGNED);
         if (unlikely(addr & ((1 << a_bits) - 1))) {
             cpu_unaligned_access(cpu, addr, access_type, i->mmu_idx, i->ra);
@@ -1335,8 +1352,6 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
     }
 
  done:
-    flags &= cmp;
-    flags |= full->slow_flags[access_type];
     o->flags = flags;
     o->full = full;
     o->haddr = (void *)((uintptr_t)addr + entry->addend);
-- 
2.53.0


