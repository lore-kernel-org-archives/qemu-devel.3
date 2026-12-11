Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF1B606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w/6SJPvl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAH6-0004vo-UB; Fri, 11 Dec 2026 18:43:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGZ-0004WS-GZ
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:07 -0500
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGX-0000CD-FK
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:07 -0500
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8dfbecb6b2eso800216b3a.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032583; x=1797637383; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=kjHD3LcmPKDiFsR5m3+wmDeO1syKM3ODQne2TqosEh0=;
 b=w/6SJPvl1sAUMiNqiyKitez/uto48Sz8bsl8mcdZ7HzKZ38c1Ps3X5/jNpNNFaiWqs
 NG7CzMolMAHMnY/lj3+tYkWhLaiOdskkY35GqfmSpCKlwitoAH10K2sflnb1j/QZJ+3l
 ARR+4QDLJWakg1xzea48H6hqYoF3LAXP3AkIq3osGpiMw2Mn1+sESLeXGHqmGJIc9egq
 O5Gw477APNI+h9H8UflacvJ6OsH9owToQeqEJ06WQTtzVNDW8pjyWkpDCA+ZcIIUidQf
 ZIA0uTTZwj2Q31TGqaUUi9DRIFApaj2XSkmD1c4xj/siHs6+K/gXgdGeFvnbN6AlJrSS
 58bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032583; x=1797637383;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=kjHD3LcmPKDiFsR5m3+wmDeO1syKM3ODQne2TqosEh0=;
 b=WGtWzXHt3RbXnm40+EOs7bleODBOMKCIYFoRJJKU0Hl1gBumNK6XAJnxcowtnyETVr
 7tXFPSavIVKnOVUpU2P4V/IU5ffN0uacij0N/QZ7ZKpJUpBlHpulfWOq9BkHjPl88KNs
 BvLs+Z9JFdOBEuUEOTwGPkG7m7Bw2HEoxQEHhOYDHwSwo0ZrWA6zRDCfrg0jrD5U9oYj
 p1iuXw/iqiJO1azbAGpOecKStWN6zywRkdtg80iGyzpZTgI0IidBDQzu+GlS/fzPk3cn
 MiCWjvbSquKFDYgBMeVy3lQnrHiiGDgKtjM2n2pMcq/ATsqKCRXbNmJ2i4ZHab39BhMD
 awiw==
X-Gm-Message-State: AB4q+uHJBBrH+NYz8mGd6aoQ4glLQaS8GoV9uQULk9M4pwO4CQ7BV/on
 LehW+BNJYGqsAj9KgH2zTtOMNiGywhwiHLu8kMxU22a/MilpsiLpwCSdNsl3Wsah+8n+B69DJry
 6XeOv
X-Gm-Gg: AZFdTZee1JrQLA0bV8cjCq5X/tgxkYJj7cmEImMpa2i8IvXrDNj5Adpe22gHP39t4m9
 ZBoBwIdJ4BdPvQ2j/rZKvfn7oTciPulIaLjb4eTbBYGMk+ryGuM6lNZ8daOW57e3UGEgnEXRVl9
 Kp/sSubxMdEhsGJ+E6Cnkw/7DmPASKNtc++mAKzStXWGlLAcwA/yXG3/pPPClI3uqrF1NT3EiD5
 vcPFvI+XqugZ8qrKkU9tWOMgKc0+AiIJ0iPnGeE8E1Vompqr9LmYtWJwl/YAcrMiXCMz8sAeWQW
 kcgUJFe1JGaAOtHbAtG2kW54LDxQLEsc7E6apg55atMzdf868ub6iwNrAhHMTlGhVB8E9wd0S9L
 uuVKjY1kTVjwzQ88GdZhCJnkDSIof46Xo/xPipNnyH6j/2+0lzvW/LjpYRsrQQKyMB/VUNSeRCy
 6V/9Hd3ME7t67fLWihSdRpOfhQOWXLrhHMBjUVdbdN2UllRrAa5ONqA3UaSHQAZbtCoV5LQC+YR
 qPgsByJkOka+8uAc+I2gDODBjEnjZyYRW6VWu6FyFt/xjb+0fIpQ48mRRJfESe8J9KZB09JzF/J
 dclH0mOH/7sSS5MzdO+qxfORUbKPK5F+2MtmetH+6hN4kVUyVEI9193M7TNJW8exEPaiMUqt
X-Received: by 2002:a17:90b:35cf:b0:3aa:f2c4:12e9 with SMTP id
 98e67ed59e1d1-3b8e04295e0mr170627a91.3.1797032582812; 
 Fri, 11 Dec 2026 15:43:02 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.43.01
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:43:02 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 25/51] accel/tcg: Merge mmu_lookup1 into mmu_lookup
Date: Sat, 12 Dec 2026 10:41:36 +1100
Message-ID: <20261211234202.2345016-26-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::429;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x429.google.com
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

Reuse most of TLBLookupInput between calls to tlb_lookup.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 56 +++++++++++++++++-----------------------------
 1 file changed, 20 insertions(+), 36 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index c25ef1494b..88167af46c 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1651,34 +1651,6 @@ typedef struct MMULookupLocals {
     int mmu_idx;
 } MMULookupLocals;
 
-/**
- * mmu_lookup1: translate one page
- * @cpu: generic cpu state
- * @data: lookup parameters
- * @memop: memory operation for the access, or 0
- * @mmu_idx: virtual address context
- * @access_type: load/store/code
- * @ra: return address into tcg generated code, or 0
- *
- * Resolve the translation for the one page at @data.addr, filling in
- * the rest of @data with the results.  If the translation fails,
- * tlb_fill_align will longjmp out.
- */
-static void mmu_lookup1(CPUState *cpu, MMULookupPageData *data, MemOp memop,
-                        int mmu_idx, MMUAccessType access_type, uintptr_t ra)
-{
-    TLBLookupInput i = {
-        .addr = data->addr,
-        .ra = ra,
-        .access_type = access_type,
-        .memop_probe = memop,
-        .size = data->size,
-        .mmu_idx = mmu_idx,
-    };
-
-    tlb_lookup_nofail(cpu, &data->o, &i);
-}
-
 /**
  * mmu_watch_or_dirty
  * @cpu: generic cpu state
@@ -1725,22 +1697,32 @@ static void mmu_watch_or_dirty(CPUState *cpu, MMULookupPageData *data,
 static bool mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
                        uintptr_t ra, MMUAccessType type, MMULookupLocals *l)
 {
+    MemOp memop = get_memop(oi);
+    int mmu_idx = get_mmuidx(oi);
+    TLBLookupInput i = {
+        .addr = addr,
+        .ra = ra,
+        .access_type = type,
+        .memop_probe = memop,
+        .size = memop_size(memop),
+        .mmu_idx = mmu_idx,
+    };
     bool crosspage;
     vaddr last;
     int flags;
 
-    l->memop = get_memop(oi);
-    l->mmu_idx = get_mmuidx(oi);
+    l->memop = memop;
+    l->mmu_idx = mmu_idx;
 
-    tcg_debug_assert(l->mmu_idx < NB_MMU_MODES);
+    tcg_debug_assert(mmu_idx < NB_MMU_MODES);
 
     l->page[0].addr = addr;
-    l->page[0].size = memop_size(l->memop);
+    l->page[0].size = i.size;
     l->page[1].addr = 0;
     l->page[1].size = 0;
 
     /* Lookup and recognize exceptions from the first page. */
-    mmu_lookup1(cpu, &l->page[0], l->memop, l->mmu_idx, type, ra);
+    tlb_lookup_nofail(cpu, &l->page[0].o, &i);
 
     last = addr + l->page[0].size - 1;
     crosspage = (addr ^ last) & TARGET_PAGE_MASK;
@@ -1756,13 +1738,15 @@ static bool mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
         /* Finish compute of page crossing. */
         vaddr addr1 = last & TARGET_PAGE_MASK;
         int size0 = addr1 - addr;
-        l->page[1].size = l->page[0].size - size0;
+
+        l->page[1].size = i.size - size0;
         l->page[0].size = size0;
         l->page[1].addr = cpu->cc->tcg_ops->pointer_wrap(cpu, l->mmu_idx,
                                                          addr1, addr);
 
-        /* Lookup and recognize exceptions from the second page. */
-        mmu_lookup1(cpu, &l->page[1], 0, l->mmu_idx, type, ra);
+        i.addr = l->page[1].addr;
+        i.size = l->page[1].size;
+        tlb_lookup_nofail(cpu, &l->page[1].o, &i);
 
         flags = l->page[0].o.flags | l->page[1].o.flags;
         if (unlikely(flags & (TLB_WATCHPOINT | TLB_NOTDIRTY))) {
-- 
2.53.0


