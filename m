Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98EB1606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OSMA7CQF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAHf-0006FI-6Q; Fri, 11 Dec 2026 18:44:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGg-0004dC-OS
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:18 -0500
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGe-00013B-NH
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:14 -0500
Received: by mail-pj1-x1036.google.com with SMTP id
 98e67ed59e1d1-3b83df6b9baso672104a91.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:43:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032591; x=1797637391; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=HnFKCUWLDIsmMz+AhqwWHr5VprLdbf5i53Lmn6ekQEE=;
 b=OSMA7CQFdp7LsivTaWmWljs7aixrn9Z8UtHjokaNKJEHEnTOpi42EZM0wSjCslKTei
 5edYpqGAm5l9ghP3cEZ0ovSfXc1Grk+zt/U4lRTbzqddVRQ8rNZ5uQ9UjbWTbjntSlJz
 ETq048YzQGZSo1T30EDb+V6/vCKRF2e5oVZnAEPhkd5bH0X0aAtFrJfL47sKzOgT7CLe
 sH9lBaBUL/Wq0DhuBcJSrqGmWTx85LGxIMAEBMrtrfBN43wwkYV0MmqMGNs23T/Lk6+C
 ur6Anj5oECAKHhqOiJxuUpBhgcXncbD4Pfed/BdjEpUdgRRlsHfMaoc8zF8F7kIXZy0X
 vSRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032591; x=1797637391;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=HnFKCUWLDIsmMz+AhqwWHr5VprLdbf5i53Lmn6ekQEE=;
 b=w4qkXh6yKMJ/1GVz+104JwDRTDHsJ7vNRwRPD3LTKRPJL3GmbDWLZHzlerloTucbeG
 90vGZdr10omkqF36wf/v9eLhOC0dD5BpXWBCocVate2FvytLDXfydn4Is/wIA/EE5olU
 eI7MTg1w4jCj6PhmORbFDJn6nF22dA3jq6VLkxJ5U+xJCX8fPPYLm8sGsrz+xvsiYxFy
 H9SOQuTy9okaBWRiQn0Yyfla2VhPMctebCCumuErw/K2Sq5idYBdcqGel2+lN08HIPVk
 MBYghI9Dv9g04CAq741SBPzkYYlx56suoGAfITw3qKpgyZ7kmermLVcptCxftRyRww/6
 HEdQ==
X-Gm-Message-State: AB4q+uFqJBQSOMZItVE3OJSOu9PT52qiV+1NPam+g6lvYmnuX7ioQPLW
 6nzfm4ejCg4OtK2Wb5QrKmUX3PpA1lRRnNhTVCJcrU73DR4cXHUgTd2VTi7wZWQpz2nPkdiBzD5
 vys5t
X-Gm-Gg: AZFdTZfB/gZ6zr4U/xXaORw/po0OREfQxJ3g6MI00KfSe4wIJmlMUzvYWcYOt9P0OUy
 vX8ZjoL07zunEf4TRobJpk0cpkmgdEENCRjimqAD3NWOT65aFdmUnkSUyosa+42vDdQozdjBwds
 wJvTUDyE9MtQccKbybmgz8wy6M/1oTv2gibneLrH57CZr+BaN1N6YCL6jo7PtsRb1B2oGMrwPeH
 kUoJHYObdB6cA4q1H1cK4I8mQUAmQsYqZRHfajxtJNgXIbv/ce1Z1ibDR7yptzeXvqknnMqbqeQ
 /IzGp8cIE4405Q6jS3iV7Kkqtd3ydUdlknikFe9wpm4Q0tVcYX+wPKW67hu44BHyl6gzQrkqD5q
 dPhhOSZAHvjvgKiRb21k/tfiKT8OjysGen24OTi/Hc3uBL4x5PcZJm7Hw+4Dt0KlMgGG4ZVX1Zs
 g0wSHBJXKRjZ4PDZHjM3j4TKEtWJaUjpO+D81lRFR5sAfiGEvVaB6lVxDwUFlLpOHAz7fwNigO6
 1jSpjNqmpAo5zA0ZHFqvKpctOKY6YMPiKkT7HACNFJY9YaVfXZTi9eyCMIHKbXU9HWH/62SDXvd
 vCr2Q/yAcp1077A+u0X3hfzV9wyuaxFY+pmsa2oOBEZqGdpjP4SCO+w5KP4De16dlOSaQn7DBpi
 ivvHF2nmKZoMIoOafbw==
X-Received: by 2002:a17:90b:4d83:b0:3b3:af45:6a6b with SMTP id
 98e67ed59e1d1-3b8ba420f67mr3460522a91.3.1797032590993; 
 Fri, 11 Dec 2026 15:43:10 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.43.09
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:43:10 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 29/51] accel/tcg: Remove CPUTLBDesc.fulltlb
Date: Sat, 12 Dec 2026 10:41:40 +1100
Message-ID: <20261211234202.2345016-30-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1036;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1036.google.com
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

This array is now write-only, and may be removed.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/hw/core/cpu.h |  1 -
 accel/tcg/cputlb.c    | 26 +++++---------------------
 2 files changed, 5 insertions(+), 22 deletions(-)

diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index ace4649d0e..3d38d13abf 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -232,7 +232,6 @@ typedef struct CPUTLBDesc {
     /* maximum number of entries observed in the window */
     size_t window_max_entries;
     size_t n_used_entries;
-    CPUTLBEntryFull *fulltlb;
     /* All active tlb entries for this address space. */
     IntervalTreeRoot iroot;
 } CPUTLBDesc;
diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 942f7901c5..01db166a7b 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -115,13 +115,6 @@ static inline CPUTLBEntry *tlbfast_entry(CPUTLBDescFast *fast, vaddr addr)
     return fast->table + tlbfast_index(fast, addr);
 }
 
-/* Find the TLB index corresponding to the mmu_idx + address pair.  */
-static inline uintptr_t tlb_index(CPUState *cpu, uintptr_t mmu_idx,
-                                  vaddr addr)
-{
-    return tlbfast_index(cpu_tlb_fast(cpu, mmu_idx), addr);
-}
-
 /* Find the TLB entry corresponding to the mmu_idx + address pair.  */
 static inline CPUTLBEntry *tlb_entry(CPUState *cpu, uintptr_t mmu_idx,
                                      vaddr addr)
@@ -236,22 +229,20 @@ static void tlb_mmu_resize_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast,
     }
 
     g_free(fast->table);
-    g_free(desc->fulltlb);
 
     tlb_window_reset(desc, now, 0);
     /* desc->n_used_entries is cleared by the caller */
     fast->mask = (new_size - 1) << CPU_TLB_ENTRY_BITS;
     fast->table = g_try_new(CPUTLBEntry, new_size);
-    desc->fulltlb = g_try_new(CPUTLBEntryFull, new_size);
 
     /*
-     * If the allocations fail, try smaller sizes. We just freed some
+     * If the allocation fails, try smaller sizes. We just freed some
      * memory, so going back to half of new_size has a good chance of working.
      * Increased memory pressure elsewhere in the system might cause the
      * allocations to fail though, so we progressively reduce the allocation
      * size, aborting if we cannot even allocate the smallest TLB we support.
      */
-    while (fast->table == NULL || desc->fulltlb == NULL) {
+    while (fast->table == NULL) {
         if (new_size == (1 << CPU_TLB_DYN_MIN_BITS)) {
             error_report("%s: %s", __func__, strerror(errno));
             abort();
@@ -260,9 +251,7 @@ static void tlb_mmu_resize_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast,
         fast->mask = (new_size - 1) << CPU_TLB_ENTRY_BITS;
 
         g_free(fast->table);
-        g_free(desc->fulltlb);
         fast->table = g_try_new(CPUTLBEntry, new_size);
-        desc->fulltlb = g_try_new(CPUTLBEntryFull, new_size);
     }
 }
 
@@ -322,7 +311,6 @@ static void tlb_mmu_init(CPUTLBDesc *desc, CPUTLBDescFast *fast, int64_t now)
     desc->n_used_entries = 0;
     fast->mask = (n_entries - 1) << CPU_TLB_ENTRY_BITS;
     fast->table = g_new(CPUTLBEntry, n_entries);
-    desc->fulltlb = g_new(CPUTLBEntryFull, n_entries);
     memset(&desc->iroot, 0, sizeof(desc->iroot));
     tlb_mmu_flush_locked(desc, fast);
 }
@@ -348,11 +336,9 @@ void tlb_destroy(CPUState *cpu)
 
     qemu_spin_destroy(&cpu->neg.tlb.c.lock);
     for (i = 0; i < NB_MMU_MODES; i++) {
-        CPUTLBDesc *desc = &cpu->neg.tlb.d[i];
         CPUTLBDescFast *fast = cpu_tlb_fast(cpu, i);
 
         g_free(fast->table);
-        g_free(desc->fulltlb);
         interval_tree_free_nodes(&cpu->neg.tlb.d[i].iroot,
                                  offsetof(CPUTLBEntryTree, itree));
     }
@@ -1017,7 +1003,7 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
     CPUTLB *tlb = &cpu->neg.tlb;
     CPUTLBDesc *desc = &tlb->d[mmu_idx];
     MemoryRegionSection *section;
-    unsigned int index, read_flags, write_flags;
+    unsigned int read_flags, write_flags;
     uintptr_t addend;
     CPUTLBEntry *te;
     CPUTLBEntryTree *node;
@@ -1092,7 +1078,6 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
     wp_flags = cpu_watchpoint_address_matches(cpu, addr_page,
                                               TARGET_PAGE_SIZE);
 
-    index = tlb_index(cpu, mmu_idx, addr_page);
     te = tlb_entry(cpu, mmu_idx, addr_page);
 
     /*
@@ -1130,8 +1115,8 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
      * subtract here is that of the page base, and not the same as the
      * vaddr we add back in io_prepare()/get_page_addr_code().
      */
-    desc->fulltlb[index] = *full;
-    full = &desc->fulltlb[index];
+    node->full = *full;
+    full = &node->full;
     full->xlat_offset = iotlb - addr_page;
     full->section = section;
     full->phys_addr = paddr_page;
@@ -1155,7 +1140,6 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
     tlb_set_compare(full, &node->copy, addr_page, write_flags,
                     MMU_DATA_STORE, prot & PAGE_WRITE);
 
-    node->full = *full;
     copy_tlb_helper_locked(te, &node->copy);
     desc->n_used_entries++;
     qemu_spin_unlock(&tlb->c.lock);
-- 
2.53.0


