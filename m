Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF049606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xseRuAV5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAL1-0008Go-HE; Fri, 11 Dec 2026 18:47:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAKO-0007kT-Jh
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:47:15 -0500
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAKJ-00037K-HV
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:47:01 -0500
Received: by mail-pj1-x102b.google.com with SMTP id
 98e67ed59e1d1-3b532dfb874so942062a91.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:46:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032817; x=1797637617; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=LrQqv7idCp3ijzbv7RVkA4hp98q15Hs/h2KObXAg/fg=;
 b=xseRuAV53SNslW65hA3nIL7xQLm1TGUphX/JfvZ5+sXg+0qqwVX4jVWdcB+UESwJIU
 Pcjf5LdVzV41sOU/pd4vm1RZI8TGN1eeQyjY0BWrO3ZpfB6sMRRwH/c3C/0aYZQLBSwu
 blezE9vu7SGnQOVipGjdOHLqJByIQfkQr7tjTI4FqJLJJ6Mn34LoGE05QVW9Y9uiFjiY
 5CCbV9fV5uJ+BFOtQTnUJWaUIBIaZ9yIgFHPGCUcGpT05D3muyKJ9BLRMZ5SOb6U35ye
 Q//QaX/wiv0CdSz22NVFToMQyUkrrpP+wiCwoNO/+nluC6etlf8W9SR8DC4pkoKJF4Jm
 k+jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032817; x=1797637617;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=LrQqv7idCp3ijzbv7RVkA4hp98q15Hs/h2KObXAg/fg=;
 b=q74e0Tuo0h5XBhLCoQC2xF2vQXap4TV6SDvdy2ORK9NQdP7s2EK1G/qh9yslA3n38g
 OYRL0e2Wy5MVg7wlQmyN3sJBOFajZAoQ7J9JASh6lC4ZebFawRGivBv8oU5k/WkQh1zU
 hvDA2ddl8Wl8W59Dx368jrmQdZzgQUmCcy+b/hBjnIJ1lrBZG4dKr/TJluolRQg0EITG
 cesy6bgnNDTbrlun3P+Q6koaT4GvsOyyuIOlgsuPKnYSZC6gI1CFM7oXMVqldQ/yYQfI
 pmx5iItIPe3iQPxB6fAZR6ZbOTNd96L2ipI8oFhKx8lDJHKgPJkcs2UNSJkLty1sycyr
 TCXg==
X-Gm-Message-State: AB4q+uFtE/LmqhHHb+ypQIo4zdAMJBTVrVGNaJHWcJCzZFYrDEST5HYS
 tTrzTFhvpUEpN/bRIf0ULg9sIVxx1snDdwc6YkCvmfCToHLMxxExfA5hp1DAkxOsmIPQkXObt2b
 /dtMx
X-Gm-Gg: AZFdTZc/eGVp+F7ef/FQUufQhCJNnYuj62G2p05G75vHxy/ouFcTP8buhDGiIXmnhpO
 fLLx7PJDCXgXgFccsVNhacP6Vh6bXWQeCbvK2VcOAqj4DDTTxc1vXOj+vIQh8tUTHx6OZynaoQz
 ixHb3gcpxiKUetKiIE5iA5BV+mqUnJFw3IFK6YjZ/KOaYP79Oe4DkcxCAWBIHZoTdNC0C8c8RYI
 3vhQZCC/hp/NTnYHG/V9avrBcevyNIplyiDMGTm6+ewwEQCTsOxcVC+l4pUuqPy2/Q4o4IjrylE
 ZpD6jNUalpoGIDosRYlOlxMKFInxCCoN3ZXw3WhZADMq4B4Q9JMLQUALfzDWjfpiCp0e5k9SU3+
 H3xoqcByrxfqauTiY/kvL8Mtnj97zdSz+E32gX1d2YWf2srDn8VsI+zqePtqxk8XcPifN2+WAvO
 PT9l58i3Ml+e21ljk00wzy/O2VpjXNW9vSe/bClOUJMSoveQk9nIu3jCT5NZSwnlO9IdXOwtIX5
 NMkoXEP77G11/PUSQz2cvIOQQTHf21hFMDkuk2PK9ER7u5k6hPprjhFCGJVG/U9srgmiqg6j9oR
 1zww/94WoRwW/s4fVNJ7MO69s00Mb/SYdwK0e41ECPprGDDRPfEKKDX+Rx8v4ER4RTADoT69jC9
 ItuIqKSm25irLqwjlDQ==
X-Received: by 2002:a17:90b:394c:b0:3b3:b453:2453 with SMTP id
 98e67ed59e1d1-3b8ba6ca084mr3667139a91.37.1797032816929; 
 Fri, 11 Dec 2026 15:46:56 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4c2b03sm5791545a91.8.2026.12.11.15.46.55
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:46:56 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 48/51] accel/tcg: Drop TCGCPUOps.tlb_fill
Date: Sat, 12 Dec 2026 10:41:59 +1100
Message-ID: <20261211234202.2345016-49-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x102b.google.com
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

Now that all targets have been converted to tlb_fill_align,
remove the tlb_fill hook.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/accel/tcg/cpu-ops.h | 10 ----------
 accel/tcg/cputlb.c          | 19 ++++---------------
 2 files changed, 4 insertions(+), 25 deletions(-)

diff --git a/include/accel/tcg/cpu-ops.h b/include/accel/tcg/cpu-ops.h
index 4195a29e1e..b8c80755d6 100644
--- a/include/accel/tcg/cpu-ops.h
+++ b/include/accel/tcg/cpu-ops.h
@@ -220,16 +220,6 @@ struct TCGCPUOps {
     bool (*tlb_fill_align)(CPUState *cpu, CPUTLBEntryFull *out, vaddr addr,
                            MMUAccessType access_type, int mmu_idx,
                            MemOp memop, int size, bool probe, uintptr_t ra);
-    /**
-     * @tlb_fill: Handle a softmmu tlb miss
-     *
-     * If the access is valid, call tlb_set_page and return true;
-     * if the access is invalid and probe is true, return false;
-     * otherwise raise an exception and do not return.
-     */
-    bool (*tlb_fill)(CPUState *cpu, vaddr address, int size,
-                     MMUAccessType access_type, int mmu_idx,
-                     bool probe, uintptr_t retaddr);
     /**
      * @pointer_wrap:
      *
diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 01db166a7b..271894122c 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1201,23 +1201,12 @@ static bool tlb_fill_align(CPUState *cpu, vaddr addr, MMUAccessType type,
                            int mmu_idx, MemOp memop, int size,
                            bool probe, uintptr_t ra)
 {
-    const TCGCPUOps *ops = cpu->cc->tcg_ops;
     CPUTLBEntryFull full;
 
-    if (ops->tlb_fill_align) {
-        if (ops->tlb_fill_align(cpu, &full, addr, type, mmu_idx,
-                                memop, size, probe, ra)) {
-            tlb_set_page_full(cpu, mmu_idx, addr, &full);
-            return true;
-        }
-    } else {
-        /* Legacy behaviour is alignment before paging. */
-        if (addr & ((1u << memop_alignment_bits(memop)) - 1)) {
-            ops->do_unaligned_access(cpu, addr, type, mmu_idx, ra);
-        }
-        if (ops->tlb_fill(cpu, addr, size, type, mmu_idx, probe, ra)) {
-            return true;
-        }
+    if (cpu->cc->tcg_ops->tlb_fill_align(cpu, &full, addr, type, mmu_idx,
+                                         memop, size, probe, ra)) {
+        tlb_set_page_full(cpu, mmu_idx, addr, &full);
+        return true;
     }
     assert(probe);
     return false;
-- 
2.53.0


