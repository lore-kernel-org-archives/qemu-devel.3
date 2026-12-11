Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E185B606A331
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u9+fikz/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAGQ-0004O1-Bi; Fri, 11 Dec 2026 18:42:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAG2-0004JF-Hk
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:34 -0500
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAG0-0006DM-Qk
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:34 -0500
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b421e8d111so899051a91.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032551; x=1797637351; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=yChuWLKfvX5MbGBLPrUyHFb2StXzuF1oE90GY2IOYRk=;
 b=u9+fikz/I0g5/v4XFh51VMEmsYsMCODqtdD2FARsGIwMy32dUTPdkcL4GFwKZDwp2E
 HFMJLFdo+9lFIbV3A6ubf6ZubudGo9t1+aRdTiwcMY7MC8TBECjf8ZdI68212KzYZDjB
 fS1ElPNHmi8ig7PYK2j2F2NQ2/1qED8gOq4WUvQ9i0Bb0ysNQ9gqZEY9qlRkybBFV1wn
 iiKa6nW7/qpnJV//ug99QaHK1WShlfYAo55pp+Z/oB3/EXTt2kL2SNYbsQ3hFTLcOzBG
 VeSg0QRkVIYJt2LFh4fr4zwXEmU2vlweKU3+FEB4Qerj8Ol0/ew1ql/OdjvVsBFlcILj
 ussQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032551; x=1797637351;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=yChuWLKfvX5MbGBLPrUyHFb2StXzuF1oE90GY2IOYRk=;
 b=L7dPaSdc4AhHtiAKOM1DRaYFaE0/MmMElKEQG7RLMYIy9ceWgYgJvjcio9svZDDEtW
 0k+UZ+13ic8PxwC5FJ+IW0vfZ3Rg9NLs88hfLJmLBdRhH6vXt2YNKpw4gCdlYBS4K1n4
 g8x53XMmoySCjA+ADAs/IINb3qGjsUjOC3Izpyego7xfD6JvQiJXeVaOWXVleLyOxKof
 4UqK8FZSKwzwN1MarYXxmU3dAJ/WHmyvFCrkHe3RMrzbTRdUMu86lyiEhz633ehoKGxN
 cuU+s/p4vVsFYoNy2OLNWkPESgh8CvFYYs58funA3PzMb0v/tvQq9zHrzEJ4Wkmfzv/m
 lZ+Q==
X-Gm-Message-State: AB4q+uEz2nAuTRYmsFN3OMKENBhmZq7WNYmLFkf4gKFYJZOyOrdDktKR
 oMpzGMKpzXvAIXxZlbvKvOENgpB4UjNnhbi2/gKeuZiD8mHCZkJcukWeTHdPvxb2I8AemzvU+9f
 9o35I
X-Gm-Gg: AZFdTZfHT67UzhyQi9DGQhTXMhMiw5OXaFWBXtMxFiP9PIN4jVtWN8ALRbLbEaxngKn
 Sa3rzD9tX54Fsceu+1W9RiQDRLs/LuBrJApRSKiyPSHAc+q29KKwLdp2iCxmcmTYO/HPYyrwEq+
 TDJld5Gy9FNNRJfTM1rBS3IzdS6/UtzjMGo9gjQXjzjxrzhvMwZ4xqAeJ4/krCvfm9X4XYMddJd
 jMxuy1aapb369BsmlIWJABxFCj4PK7Vr5OPEXSWMXYW/2cDINFoTOBgl5Vfu02fsUy1NUS4loFd
 eSwjCAgyuNx3thPZhNFdi6piNLNph8f5o774zG3PtuYR6O/mUclTAwW0+4iMdU5XuFQohigBR6K
 oKoiEyUz9wQU81T6h3PrK+pI8MpUwwQBIGudA5OzpmwK46yjTV1h/M5GnyJ9d7ldjIU8a9LUZyF
 C4vWd8NGFNxvIk/NiY4M1VmTSMXkGw0S0tUeZFLo6iXMmqqCKkTxqrlni3Yw0RkeLa5ufT7cUyY
 ArIv3y7h4xMWCDykL/9pjmoFzixw0obqdCJSIpZMDD6pg3SgkSGGQHiVD+uR+mTHrxxaI1wCzeU
 SqkMOYFQO92BhnCFFBbhluG66uaoP4d+DOfLSE3BsqUo5LMbMf/REWHapDoWH3Pcfe0elRNm
X-Received: by 2002:a17:90b:3909:b0:3b5:e0e9:21d2 with SMTP id
 98e67ed59e1d1-3b8ba6daaf0mr3446973a91.22.1797032551164; 
 Fri, 11 Dec 2026 15:42:31 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.42.29
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:42:30 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 10/51] accel/tcg: Populate IntervalTree in tlb_set_page_full
Date: Sat, 12 Dec 2026 10:41:21 +1100
Message-ID: <20261211234202.2345016-11-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1029;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1029.google.com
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

Add or replace an entry in the IntervalTree for each
page installed into softmmu.  We do not yet use the
tree for anything else.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 34 ++++++++++++++++++++++++++++------
 1 file changed, 28 insertions(+), 6 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 71f25170bd..f070e3af52 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -276,6 +276,17 @@ static void tlbfast_flush_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast)
     memset(fast->table, -1, sizeof_tlb(fast));
 }
 
+static CPUTLBEntryTree *tlbtree_lookup_range(CPUTLBDesc *desc, vaddr s, vaddr l)
+{
+    IntervalTreeNode *i = interval_tree_iter_first(&desc->iroot, s, l);
+    return i ? container_of(i, CPUTLBEntryTree, itree) : NULL;
+}
+
+static CPUTLBEntryTree *tlbtree_lookup_addr(CPUTLBDesc *desc, vaddr addr)
+{
+    return tlbtree_lookup_range(desc, addr, addr);
+}
+
 static void tlb_mmu_flush_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast)
 {
     tlbfast_flush_locked(desc, fast);
@@ -1031,7 +1042,8 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
     MemoryRegionSection *section;
     unsigned int index, read_flags, write_flags;
     uintptr_t addend;
-    CPUTLBEntry *te, tn;
+    CPUTLBEntry *te;
+    CPUTLBEntryTree *node;
     hwaddr iotlb, xlat, sz, paddr_page;
     vaddr addr_page;
     int asidx, wp_flags, prot;
@@ -1135,6 +1147,15 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
         tlb_n_used_entries_dec(cpu, mmu_idx);
     }
 
+    /* Replace an old IntervalTree entry, or create a new one. */
+    node = tlbtree_lookup_addr(desc, addr_page);
+    if (!node) {
+        node = g_new(CPUTLBEntryTree, 1);
+        node->itree.start = addr_page;
+        node->itree.last = addr_page + TARGET_PAGE_SIZE - 1;
+        interval_tree_insert(&node->itree, &desc->iroot);
+    }
+
     /* refill the tlb */
     /*
      * When memory region is ram, iotlb contains a TARGET_PAGE_BITS
@@ -1156,15 +1177,15 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
     full->phys_addr = paddr_page;
 
     /* Now calculate the new entry */
-    tn.addend = addend - addr_page;
+    node->copy.addend = addend - addr_page;
 
-    tlb_set_compare(full, &tn, addr_page, read_flags,
+    tlb_set_compare(full, &node->copy, addr_page, read_flags,
                     MMU_INST_FETCH, prot & PAGE_EXEC);
 
     if (wp_flags & BP_MEM_READ) {
         read_flags |= TLB_WATCHPOINT;
     }
-    tlb_set_compare(full, &tn, addr_page, read_flags,
+    tlb_set_compare(full, &node->copy, addr_page, read_flags,
                     MMU_DATA_LOAD, prot & PAGE_READ);
 
     if (prot & PAGE_WRITE_INV) {
@@ -1173,10 +1194,11 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
     if (wp_flags & BP_MEM_WRITE) {
         write_flags |= TLB_WATCHPOINT;
     }
-    tlb_set_compare(full, &tn, addr_page, write_flags,
+    tlb_set_compare(full, &node->copy, addr_page, write_flags,
                     MMU_DATA_STORE, prot & PAGE_WRITE);
 
-    copy_tlb_helper_locked(te, &tn);
+    node->full = *full;
+    copy_tlb_helper_locked(te, &node->copy);
     tlb_n_used_entries_inc(cpu, mmu_idx);
     qemu_spin_unlock(&tlb->c.lock);
 }
-- 
2.53.0


