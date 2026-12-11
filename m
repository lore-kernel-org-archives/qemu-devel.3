Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D547606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:45:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=saDt/Mjl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAHk-0006pM-P5; Fri, 11 Dec 2026 18:44:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGe-0004d7-Q5
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:14 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGc-0000kr-EA
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:12 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b5e1644e2fso734177a91.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032589; x=1797637389; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ug7s5qd+/0HhZZ4tGQIghK2Zj364mQO4rSlZXw4Zbmk=;
 b=saDt/MjlCBthzk0BUrku5QUtgYeG2iCSBUW9UcjS/uFIRy9QxDWQe7c58U2/nHjZrd
 vU12Ch5WmBcgzlfiNf46ah6KRojAzB6jiRxP7QuhgzyLjz6PVYjASGevWx4vnTrBR8ut
 e4RVb+kjJOggOMLmdL1LhAQ4a5K3GYDIL6iWiUfGUf2uGmQSyN86K4kq1lBOKhTzya7Z
 ifHA1LLbkOmfMMgBzm44/VVlBfcffuTUgpM6gEMIqLsV4Nl4uSd+EMRSB6HMfkj6stOr
 0odJIEAJomJTaZR9RiP1sGgVSVlkfWxJh/brNSkgILwnKXCd/YO5nTSiibfHzKgfqRGX
 zC5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032589; x=1797637389;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ug7s5qd+/0HhZZ4tGQIghK2Zj364mQO4rSlZXw4Zbmk=;
 b=u50BbYQAvGDj0ExfWTW4l2ItHZuN/KfWvYbLkMAwxU5qrLlbxE1TTuawiQ5BkSM2l6
 uYx4sazdz5/tiNza2oq3EKszGEXbNWeMql99Y+obalu9AI/oV8dRBlPQfj283uolGzu8
 8j6oFWy9zkyteJnCDW5eU91JpK7L3IXzFj2Di5wl6sfIBxHBDi1qT6hq87RHq8oRrgFd
 diU3oSb7FwA6J5iWlcn8h5erY4a9mFjKmqLXgmIWw1baQ2dzl3jcTqiQBA+nQWca612m
 E406uDiWnKE0rJafCLyLHPY5MvGthPxN+W2WYxkPvLyzBx5lC2NBmIqjG8iZ71T9kUr/
 KUdQ==
X-Gm-Message-State: AB4q+uHus/Ww6hzuS6AGOVQeXPcSj6RM7r3Vbi2MZ2TolxsldwBGaTV4
 9MCnyMtXGbOkx7iPbYBJ0L6Cw5P/FnsE2FaGC7SR894obfFMZmiFfIYskBVyWWsCrqWvB2+Uwzj
 HXvwh
X-Gm-Gg: AZFdTZffgE0TOl6u2vTY8VI2XW/YF1a/B8YtW4PmK0JVzpUO//7TjJDekKIF1df+Jq7
 znTGG6/eHmO1AHcEnQqPyPh85FiTGQ0VfEu2hGJ+BCB94TNx5hlwTl0QB4AS2gZFOHrnsoo2z2G
 mC8D5XOLF0tI1PZaYw8K8jVHFOdNJFKEZm6Z6Wm4ux6LJi/8DVm6sweDvcgkLVGCDxTJeGT6UdG
 0uzOQQEgUt0yXVI/g5eCaugc84RrYtDbCeE+LnXQxAprEdcCOBu916bPJU5oNREY3sdSpNZ0aFW
 4HB2VGwQaaOJXdiK3QY9swaB4tNQl/8RlPPVSRHdb0zvGQxXJVh9jzhQrVt0WHc+diNfV4Uqaht
 64l3yqPJ7FhkeihcB/T/CwRnYiQBpcnru/mZ/dqZSqZLQz8JKD/rz3UFc1MakHXOg1LyYt13kyQ
 LdHs7tYzmXo2Y7+bxbAwDSZkC/BvweepZtLfVhAPSoV5pK+VD0dbuBP9u/1RKSBx6LIWlgxBJY0
 r86pmnVVgOfPx0No/VNaydAmlDLULhMqA1+siv64kF8s1D1zXtchF7J65EIzaYkvrBmpvBQgyMF
 C+Z/3GSCV00FdipWGk4DeriGkW6tPbv6Yu4Azw+AIDxUViMn1+cWl5CrwrbRWgDI82iJ7Zi6
X-Received: by 2002:a17:90b:1c07:b0:3b8:b65e:264b with SMTP id
 98e67ed59e1d1-3b8ba8af259mr3893185a91.55.1797032588950; 
 Fri, 11 Dec 2026 15:43:08 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.43.07
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:43:08 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 28/51] accel/tcg: Drop CPUTLBEntryFull argument from
 tlb_reset_dirty_range_locked
Date: Sat, 12 Dec 2026 10:41:39 +1100
Message-ID: <20261211234202.2345016-29-richard.henderson@linaro.org>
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

In tlb_reset_dirty_range_locked we're really only interested
in INVALID or existing NOTDIRTY flags; we don't need to
recompute the complete tlb flags for the entry.

This will be important with the next patch when we can't find
the CPUTLBEntryFull without first checking INVALID.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 21 ++++++++-------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index e8bcd6cc57..942f7901c5 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -882,15 +882,13 @@ void tlb_unprotect_code(ram_addr_t ram_addr)
  *
  * Called with tlb_c.lock held.
  */
-static void tlb_reset_dirty_range_locked(CPUTLBEntryFull *full, CPUTLBEntry *ent,
-                                         uintptr_t start, uintptr_t length)
+static void tlb_reset_dirty_range_locked(CPUTLBEntry *ent, uintptr_t start,
+                                         uintptr_t length)
 {
-    const uintptr_t addr = ent->addr_write;
-    int flags = addr | full->slow_flags[MMU_DATA_STORE];
+    const uintptr_t addr = qatomic_read(&ent->addr_write);
 
-    flags &= TLB_INVALID_MASK | TLB_MMIO | TLB_DISCARD_WRITE | TLB_NOTDIRTY;
-    if (flags == 0) {
-        uintptr_t host = (addr & TARGET_PAGE_MASK) + ent->addend;
+    if (!(addr & (TLB_INVALID_MASK | TLB_NOTDIRTY))) {
+        uintptr_t host = (addr & ~TLB_FLAGS_MASK) + ent->addend;
         if ((host - start) < length) {
             qatomic_set(&ent->addr_write, addr | TLB_NOTDIRTY);
         }
@@ -919,17 +917,14 @@ void tlb_reset_dirty(CPUState *cpu, uintptr_t start, uintptr_t length)
     for (mmu_idx = 0; mmu_idx < NB_MMU_MODES; mmu_idx++) {
         CPUTLBDesc *desc = &cpu->neg.tlb.d[mmu_idx];
         CPUTLBDescFast *fast = cpu_tlb_fast(cpu, mmu_idx);
-        unsigned int n = tlb_n_entries(fast);
-        unsigned int i;
 
-        for (i = 0; i < n; i++) {
-            tlb_reset_dirty_range_locked(&desc->fulltlb[i], &fast->table[i],
-                                         start, length);
+        for (size_t i = 0, n = tlb_n_entries(fast); i < n; i++) {
+            tlb_reset_dirty_range_locked(&fast->table[i], start, length);
         }
 
         for (CPUTLBEntryTree *t = tlbtree_lookup_range(desc, 0, -1); t;
              t = tlbtree_lookup_range_next(t, 0, -1)) {
-            tlb_reset_dirty_range_locked(&t->full, &t->copy, start, length);
+            tlb_reset_dirty_range_locked(&t->copy, start, length);
         }
     }
     qemu_spin_unlock(&cpu->neg.tlb.c.lock);
-- 
2.53.0


