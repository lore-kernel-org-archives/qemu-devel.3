Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2BF606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wOWwgkQJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAFw-0004FP-Dp; Fri, 11 Dec 2026 18:42:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAFs-0004DQ-TB
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:25 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAFp-0005Ut-L5
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:24 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8e8f515955eso522090b3a.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:42:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032540; x=1797637340; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1Dq8QscRXj4g1jRkiYGIyV2nKvDQ1OZCGekfbM+N+oY=;
 b=wOWwgkQJNnLn9m1cZ59xTq2CrqKBu1LJGuEQUpsptM0aWzUSQl//Z7IEX3kxxSbqf4
 mZli9kMPLX4n4u1/uyxa8yYOHw8Dp7OL65ad9eAsuVM0YPE/ujjWWtffq1e/BiKdONB6
 VtON43Yjw5wj15bpVeTdUKNuA0Jjgi9kk61RkXHOIy3Ta97kFekXto3lmrV2Lkd0eKl2
 RZfWiCq6Se3bxs6gWzf8un1kR0cm4YXjY55sD4MQTN6zQQWJufwvYB4XRYfuvl441hWM
 tBptaCThxMN6obCtRuM2fZWKqoFXiJKPK2BqW4eL8oGJa+w+BvmPSe2O2u5P2S54cIq6
 9nIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032540; x=1797637340;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=1Dq8QscRXj4g1jRkiYGIyV2nKvDQ1OZCGekfbM+N+oY=;
 b=eIzMcfsb6NSr6znIFr8lFur2+8M3SqErgFxmrrI7VT+J91Zye/f7791qwvVRQKcXvU
 phVJl5UodYP1Apg8RfjB2AA2aIZBc3eYYk3th279fN308w51PEOC9LgjILgq2IagT2BP
 DSoSEnfM1L0TFrgb2+Z0dFtd10jjtkPJkVdDOHTt7JcxsVz+ND4nP2pUZmDsjWNR5Ldx
 Qn6uZgrwsgpLOaUWL3wRdFi1zoFG7J9kuWka5hI19lqRDfQc8+zy2t/QweT2LJCSbnya
 kTe88tkPLgM1nRI6ujF1y6/vjAIRZFMoFGjcQI86GeiC35E40IF9IzGQMXRCbiZt86PG
 tsnA==
X-Gm-Message-State: AB4q+uFX7qPCembjScx4DbGmZE74ijPd44rK3Gx/9Mqfcc1c1GF1tGtQ
 XCUMIpoTWktnX/19O5l/CzOXWM3e9qrKK+RRVamMt9QCcXAreqFgmA6UXGTsaN14tsHSTljpB9I
 roF2A
X-Gm-Gg: AZFdTZejQSPNHnJS4W25zkeMgzKQIm46kLuiEaOR7Y/g73MiGV0vLx8UyCsXAIcUHzN
 doPv4//tNqpZzHebltHsl+Uf11E+2oFroJVl9aNj4mtb+UfsZKt/7E1tYiQa9CunfXxUvsYcwa9
 u51RjxoXS5vRiDxhJQIql9xHvyXAGhxI7VoWvg/qErD8EL+/YyCF9wfAaItBY+IaeG13ncaNpB0
 /j34/bKRBvhLd23B7zh1dN0p5MGXbXeLy5+3Vdi3MfHizBGDlZ+BmAtVj7cbxiE1NyQqrEEC3G5
 JCsrvzYwzVNuxuzkWfYKE6vNH5+XaonyDtLu7Q9UBcK3trnc9mSnWmpy+t6t/9T7v3pwFhs5Nrg
 gY+lo/LYRsdfoIgoT1NVkJ7xe2KFjoPpYRWnRk5GRfb8omiM3X/Rkp/VLyvr2n1omfYHzcS0YTG
 cUEClFW3wgzdHxDOS2AiqaTrI8e5VwfjZ+NXuOyhiEPVuJoTOFfcPmjsAg7lOFM+RWpMCd+vWk/
 QJdF46ayHbIPVy6SehKOTixsAkA9HFL8LmfKIsJDMlvINm6CcUicwlSCFskfvoRuX+M9qgECAXb
 K6Z4hdJXl+PNSToK2igA5gWQzzwv8cygdIKnTirHhzwNHcNwRQlP2qLqeCd5lv51MOOtG2Mz0ML
 fdHeJFckwERiuBnvfIA==
X-Received: by 2002:a17:90b:4a89:b0:3b0:a7e7:68f5 with SMTP id
 98e67ed59e1d1-3b8e03e744cmr151711a91.7.1797032540011; 
 Fri, 11 Dec 2026 15:42:20 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.42.18
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:42:19 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 05/51] accel/tcg: Fix flags usage in mmu_lookup1,
 atomic_mmu_lookup
Date: Sat, 12 Dec 2026 10:41:16 +1100
Message-ID: <20261211234202.2345016-6-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x431.google.com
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

The INVALID bit should only be auto-cleared when we have
just called tlb_fill, not along the victim_tlb_hit path.

In atomic_mmu_lookup, rename tlb_addr to flags, as that
is what we're actually carrying around.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 36 +++++++++++++++++++++++-------------
 1 file changed, 23 insertions(+), 13 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 96289ea86e..714e5dbf4e 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1622,7 +1622,7 @@ static bool mmu_lookup1(CPUState *cpu, MMULookupPageData *data, MemOp memop,
     uint64_t tlb_addr = tlb_read_idx(entry, access_type);
     bool maybe_resized = false;
     CPUTLBEntryFull *full;
-    int flags;
+    int flags = TLB_FLAGS_MASK & ~TLB_FORCE_SLOW;
 
     /* If the TLB entry is for a different page, reload and try again.  */
     if (!tlb_hit(tlb_addr, addr)) {
@@ -1633,8 +1633,14 @@ static bool mmu_lookup1(CPUState *cpu, MMULookupPageData *data, MemOp memop,
             maybe_resized = true;
             index = tlb_index(cpu, mmu_idx, addr);
             entry = tlb_entry(cpu, mmu_idx, addr);
+            /*
+             * With PAGE_WRITE_INV, we set TLB_INVALID_MASK immediately,
+             * to force the next access through tlb_fill.  We've just
+             * called tlb_fill, so we know that this entry *is* valid.
+             */
+            flags &= ~TLB_INVALID_MASK;
         }
-        tlb_addr = tlb_read_idx(entry, access_type) & ~TLB_INVALID_MASK;
+        tlb_addr = tlb_read_idx(entry, access_type);
     }
 
     full = &cpu->neg.tlb.d[mmu_idx].fulltlb[index];
@@ -1779,10 +1785,10 @@ static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
     MemOp mop = get_memop(oi);
     uintptr_t index;
     CPUTLBEntry *tlbe;
-    vaddr tlb_addr;
     void *hostaddr;
     CPUTLBEntryFull *full;
     bool did_tlb_fill = false;
+    int flags;
 
     tcg_debug_assert(mmu_idx < NB_MMU_MODES);
 
@@ -1793,8 +1799,8 @@ static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
     tlbe = tlb_entry(cpu, mmu_idx, addr);
 
     /* Check TLB entry and enforce page permissions.  */
-    tlb_addr = tlb_addr_write(tlbe);
-    if (!tlb_hit(tlb_addr, addr)) {
+    flags = TLB_FLAGS_MASK;
+    if (!tlb_hit(tlb_addr_write(tlbe), addr)) {
         if (!victim_tlb_hit(cpu, mmu_idx, index, MMU_DATA_STORE,
                             addr & TARGET_PAGE_MASK)) {
             tlb_fill_align(cpu, addr, MMU_DATA_STORE, mmu_idx,
@@ -1802,8 +1808,13 @@ static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
             did_tlb_fill = true;
             index = tlb_index(cpu, mmu_idx, addr);
             tlbe = tlb_entry(cpu, mmu_idx, addr);
+            /*
+             * With PAGE_WRITE_INV, we set TLB_INVALID_MASK immediately,
+             * to force the next access through tlb_fill.  We've just
+             * called tlb_fill, so we know that this entry *is* valid.
+             */
+            flags &= ~TLB_INVALID_MASK;
         }
-        tlb_addr = tlb_addr_write(tlbe) & ~TLB_INVALID_MASK;
     }
 
     /*
@@ -1841,13 +1852,12 @@ static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
 
     /* Finish collecting tlb flags for both read and write. */
     full = &cpu->neg.tlb.d[mmu_idx].fulltlb[index];
-    tlb_addr |= tlbe->addr_read;
-    tlb_addr &= TLB_FLAGS_MASK & ~TLB_FORCE_SLOW;
-    tlb_addr |= full->slow_flags[MMU_DATA_STORE];
-    tlb_addr |= full->slow_flags[MMU_DATA_LOAD];
+    flags &= tlbe->addr_read | tlb_addr_write(tlbe);
+    flags |= full->slow_flags[MMU_DATA_STORE];
+    flags |= full->slow_flags[MMU_DATA_LOAD];
 
     /* Notice an IO access or a needs-MMU-lookup access */
-    if (unlikely(tlb_addr & (TLB_MMIO | TLB_DISCARD_WRITE))) {
+    if (unlikely(flags & (TLB_MMIO | TLB_DISCARD_WRITE))) {
         /* There's really nothing that can be done to
            support this apart from stop-the-world.  */
         goto stop_the_world;
@@ -1855,11 +1865,11 @@ static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
 
     hostaddr = (void *)((uintptr_t)addr + tlbe->addend);
 
-    if (unlikely(tlb_addr & TLB_NOTDIRTY)) {
+    if (unlikely(flags & TLB_NOTDIRTY)) {
         notdirty_write(cpu, addr, size, full, retaddr);
     }
 
-    if (unlikely(tlb_addr & TLB_WATCHPOINT)) {
+    if (unlikely(flags & TLB_WATCHPOINT)) {
         int wp_flags = 0;
 
         if (full->slow_flags[MMU_DATA_STORE] & TLB_WATCHPOINT) {
-- 
2.53.0


