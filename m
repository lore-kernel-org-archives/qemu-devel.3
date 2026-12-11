Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B9D2606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Glskjn2q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAGZ-0004UI-8n; Fri, 11 Dec 2026 18:43:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGG-0004Lt-IE
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:54 -0500
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGE-00079L-Nj
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:48 -0500
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-8c70c2ab5a2so635546b3a.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032564; x=1797637364; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=PWa5b7qB6/VzE/XApCUoQVZFL8CJGIEbyy7v1ERWfGo=;
 b=Glskjn2qtDJvNzvsPNOdOcHhcVMLMnxrsvOzKXJLcmqb/If2DC6uiKwNLcFXPZFw6x
 gaL5VVqhPstffwqKuQGF3lKCkRbS+5TPhDoy0GYVkj2/ZHnY/LCyuhL+IH1gYXxqwMo6
 ocvXPuocpeZSj/FEVIgKaHDUDEksXY/A7SDUl6YQ6zx3Qvl3I/JWv/YbDkaAR/ixKL+R
 quvQZKjTSuzTIQwqSOk/3+lz0kiKQxZ5ja/dQp+ec84ZiFMLFzIw/30rzzqUEqWvBg5a
 WJqbBLOrr09nCijJSfdP4MtJCZJ7d7duEfsNpDtDMHSKWTAuGrpOlG2MvV09gLx8LBM4
 1IpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032564; x=1797637364;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=PWa5b7qB6/VzE/XApCUoQVZFL8CJGIEbyy7v1ERWfGo=;
 b=EWtTBN0yCmq8I9aWoJGb4imKvt+mOLLjKwguB7JFQasDoVGBFvk4gX1r9/vqyfPlZG
 ygOHLjFaKlHOQuqm/4LmY57/sqtCO1gFt1SgL0UMwbxG8ybdyKRcJSh7V+rkIlGU0AuP
 CwwbLXsb0/Jh/O3K+inoOBzrD2F0AsdsgAmQfDhQulzUS6+FSfwHWEg/u3s5+9M+9Mui
 EhhOBIDe+MjOewuGl//MLDbgygkUXedWcBxG5F+Y3xAQiHcsNLsLk99SiavGuaPk/tTO
 e+mnvTX+/s/9kb3n+FprG5pJGqjd54iFKZrspmcjLcq/o3ED32j8YuUsyH+mKC7NktGd
 /7dA==
X-Gm-Message-State: AB4q+uGVf6QltW8oGATlHgvjalhLqfhEIrqcX/8qmcTGD+0Oca5KIcN1
 Kc08TwORgUhHi3sTBwq+uH0UKKNwEYYa3Lm9i9tp8MVJzGG2dRdubugX3t/IiBE7mB6zav0wAhh
 3KIFj
X-Gm-Gg: AZFdTZeh2SF7H3k1WcI74rCYwiS4U+MmnyMJUpKWn+BYXr8lgNoNwE8kNiPS64erBoH
 pw6r9ckwTrXzKN/qwd2hdHTsytl62TkbHd/dkTWYWczFYnJpVoZ1rP9ttENuM03xttcD9fRd5DF
 Avmu8sIM2/thVHxLEFo9SE6cOQtVZTYFGHrydC6B/RfHtaRl5htxzdNWPPYP5OQaaCdMRv9GD0W
 EyYQLpn6pO3eswGZsdKp0yrrbDiKMslTi5y4X2Obbj/eLNw6MKyXLm6BhSpg2iJS6+mTdQfrMjq
 lNTC0TdPIBnkyvIqUSBZAeR59GifiqWzB+A6C6LT2Vcw944+t9pYwAJh7yNUG9RqewNbtG5B589
 ng+3eIVzI3LXpMC7249CgTz2EH4WYRyeMh4gyRzA58lkL0/szfKHN+UldHuNKfDSYQkowYtmb7g
 zCJMXIHvjlwROnKygZibEDAJYpmJK+9shXJ0vNwpgEO45xXh/7GIGPPfMgQYOn69SlkS23xYZus
 LtjNyai4X5Nl41nedwtsB3mNd5CrFkKnEk1/oPrIgLsQoSFHL33WpMa7HWRX+3BUjUL6UZyb/CY
 KeaqxC2wQNgJjWvfV3s+INMbfNkj9y5OLkFGpSfuYca1l2EE20RdZUdtLSuYDDAptkT8NzE40Vi
 75np6OtRDsHiUodQxCQ==
X-Received: by 2002:a17:90b:4a91:b0:3a0:516d:9f88 with SMTP id
 98e67ed59e1d1-3b8e063bd44mr128209a91.26.1797032564177; 
 Fri, 11 Dec 2026 15:42:44 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.42.42
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:42:43 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 16/51] accel/tcg: Pass full addr to victim_tlb_hit
Date: Sat, 12 Dec 2026 10:41:27 +1100
Message-ID: <20261211234202.2345016-17-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::434;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x434.google.com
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

Do not mask the address to the page in these calls.
It is easy enough to use a different helper instead.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 4c0712dd17..f0977614bf 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1367,7 +1367,7 @@ static void io_failed(CPUState *cpu, CPUTLBEntryFull *full, vaddr addr,
 /* Return true if ADDR is present in the victim tlb, and has been copied
    back to the main tlb.  */
 static bool victim_tlb_hit(CPUState *cpu, size_t mmu_idx, size_t index,
-                           MMUAccessType access_type, vaddr page)
+                           MMUAccessType access_type, vaddr addr)
 {
     size_t vidx;
 
@@ -1375,7 +1375,7 @@ static bool victim_tlb_hit(CPUState *cpu, size_t mmu_idx, size_t index,
     for (vidx = 0; vidx < CPU_VTLB_SIZE; ++vidx) {
         CPUTLBEntry *vtlb = &cpu->neg.tlb.d[mmu_idx].vtable[vidx];
 
-        if (tlb_hit_page(tlb_read_idx(vtlb, access_type), page)) {
+        if (tlb_hit(tlb_read_idx(vtlb, access_type), addr)) {
             /* Found entry in victim tlb, swap tlb and iotlb.  */
             CPUTLBEntry tmptlb, *tlb = &cpu_tlb_fast(cpu, mmu_idx)->table[index];
 
@@ -1428,12 +1428,11 @@ static int probe_access_internal(CPUState *cpu, vaddr addr,
     uintptr_t index = tlb_index(cpu, mmu_idx, addr);
     CPUTLBEntry *entry = tlb_entry(cpu, mmu_idx, addr);
     uint64_t tlb_addr = tlb_read_idx(entry, access_type);
-    vaddr page_addr = addr & TARGET_PAGE_MASK;
     int flags = TLB_FLAGS_MASK & ~TLB_FORCE_SLOW;
     CPUTLBEntryFull *full;
 
-    if (!tlb_hit_page(tlb_addr, page_addr)) {
-        if (!victim_tlb_hit(cpu, mmu_idx, index, access_type, page_addr)) {
+    if (!tlb_hit(tlb_addr, addr)) {
+        if (!victim_tlb_hit(cpu, mmu_idx, index, access_type, addr)) {
             if (!tlb_fill_align(cpu, addr, access_type, mmu_idx,
                                 0, fault_size, nonfault, retaddr)) {
                 /* Non-faulting page table read failed.  */
@@ -1708,8 +1707,7 @@ static bool mmu_lookup1(CPUState *cpu, MMULookupPageData *data, MemOp memop,
 
     /* If the TLB entry is for a different page, reload and try again.  */
     if (!tlb_hit(tlb_addr, addr)) {
-        if (!victim_tlb_hit(cpu, mmu_idx, index, access_type,
-                            addr & TARGET_PAGE_MASK)) {
+        if (!victim_tlb_hit(cpu, mmu_idx, index, access_type, addr)) {
             tlb_fill_align(cpu, addr, access_type, mmu_idx,
                            memop, data->size, false, ra);
             maybe_resized = true;
@@ -1883,8 +1881,7 @@ static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
     /* Check TLB entry and enforce page permissions.  */
     flags = TLB_FLAGS_MASK;
     if (!tlb_hit(tlb_addr_write(tlbe), addr)) {
-        if (!victim_tlb_hit(cpu, mmu_idx, index, MMU_DATA_STORE,
-                            addr & TARGET_PAGE_MASK)) {
+        if (!victim_tlb_hit(cpu, mmu_idx, index, MMU_DATA_STORE, addr)) {
             tlb_fill_align(cpu, addr, MMU_DATA_STORE, mmu_idx,
                            mop, size, false, retaddr);
             did_tlb_fill = true;
-- 
2.53.0


