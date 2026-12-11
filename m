Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B24606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pFop0voI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAL6-0000OS-HC; Fri, 11 Dec 2026 18:47:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAKX-0007l6-EK
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:47:16 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAKR-0003go-37
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:47:10 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8b2382bf051so824998b3a.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:47:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032823; x=1797637623; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=VVWitiueLHojiRZd/YAtNdkHIyd4khGAPIEzcgdlNJM=;
 b=pFop0voIYSR45qNfZt3znOHkzB3otOM1Sdqk6fTMfDXD0XLIIZCef6rxcjjwNbbSDQ
 HrJeZUwKcJn1pkalwrRdfCX7c8COOmmPF7sI66G475HmdGW26+6rnGG3z3J2LXBA4ELZ
 I/v3xzuI7DVSsQSdd+x7HIAG67IMR1Ham/JRjScRwC552WBN7jt3HUn+bOTJbeEP8hT6
 qju7vWCLJEdLl/TqAOiAp/x+cCWOoZ28zRfY/JjrEtsRI5aH9PtBEJ/lFqloKyDXm3VU
 xiD7tbwp8Wcovf02K7rZ6UXPw5UxjxOjsQwW0Dahq3xgPnVklKhGPaGXn+c89krdEWDc
 Iwzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032823; x=1797637623;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=VVWitiueLHojiRZd/YAtNdkHIyd4khGAPIEzcgdlNJM=;
 b=RDDSlmTThxKjEadivU217qZn3CUGCXrhHj8+K/rxLToK16E22kyKOYLunJtPpiOom8
 /NpGmuEp9QGpahd1h6uzTdhSuCVSAWNvvlCRGpTPkaOQgEShmFTejz+NBdLVN1af2lym
 QkqalOXrTisl7w4mipiuvKHVhJ6PHmiNJG2tJkFJke6t+AftgR7saAuY1O0h224LH2lT
 Qv5dky/H08ROR8dIbQT2lcauwrmhnvtpFP1ETNMAgDQpzl5+x0rHNvDVse/wsPR/0KfJ
 04j4/pgzOLJdMwAmqM0UqnhwXcOdGgw8jv77p3cs9Hdau3cEMM3Z18VcsMEzn+CJSZIe
 Hrgg==
X-Gm-Message-State: AB4q+uGKtejuRrQ6bSdOASiDqX9ZrqhgN6zjLa4kP1k1fp29VBASLiUx
 1A3PuLicBXRDowR9WzZFv51O+5mDh2o+IRk81Dy0M2cSxV77aqOa+qdUEhP05jOIzlRS9phs79j
 tQOmP
X-Gm-Gg: AZFdTZdHIbU4HGQxCH59tYIr5tNiUCfUiMTO6V0QsrB9Ngtbc+FgKYvn9g3knN+kCMF
 9vqoScdtu9VY32Mxs03ja0eVrux7Yz52mxigODL96zAr83U+LlkqOJVx0RxYs6/LYyATwHrPvMk
 UCLVMljmT+6R1is2tL8Lh4MR5+q4oX+cX+OQMvm3jYQrdP90NobGpP+TGhYDsfTY71GPb1DBgTw
 ubMqPElSQRRmtGXabiF8l31S69lUX2YlFjbY00BE3SrRP/4D+a7JgTIA5K3OQ8w93xnVkyQERZm
 2FJzRYOubZD3O+Gwfpb90voLpHAbQHm+BE5nFyXmKnijPg+KOvTTE9HWhC259ejk2esVJyXXbet
 dkBM9CjakHrEKs9AOAAEMLKUXtoXtb6Y4EiIY8zPYj69Sps9KzUwvowTbbbmJ9mHJKY9iiiPcyv
 MISB/WpVYr7866suxnKLALuTLiKTvbjP3GjS8JbnirOQdiSyezzdT9x303lfcfeE4T5RPfnHFKF
 dThaLQ/NzLwy33ZQprCMOm4YNyMlsU76xWU3UFRPsRjS3SBT5/AovVOY0F9lGOgkdtLO/UucBps
 xFbzYnMuUD1aR558UFCRvFb7EECyzXzxjdinMTTjxHiVlD09OFIdNFQztWGnshWs4/wlVKov
X-Received: by 2002:a17:90b:4c05:b0:3b0:a3eb:759d with SMTP id
 98e67ed59e1d1-3b8ba810b21mr3260212a91.10.1797032823404; 
 Fri, 11 Dec 2026 15:47:03 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4c2b03sm5791545a91.8.2026.12.11.15.47.02
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:47:03 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 51/51] accel/tcg: Return CPUTLBEntryTree from
 tlb_set_page_full
Date: Sat, 12 Dec 2026 10:42:02 +1100
Message-ID: <20261211234202.2345016-52-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x433.google.com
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

Avoid a lookup to find the node that we have just inserted.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 1ad83c9a44..9e14642e03 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -997,8 +997,8 @@ static inline void tlb_set_compare(CPUTLBEntryFull *full, CPUTLBEntry *ent,
  * Called from TCG-generated code, which is under an RCU read-side
  * critical section.
  */
-static void tlb_set_page_full(CPUState *cpu, int mmu_idx,
-                              vaddr addr, CPUTLBEntryFull *full)
+static CPUTLBEntryTree *tlb_set_page_full(CPUState *cpu, int mmu_idx,
+                                          vaddr addr, CPUTLBEntryFull *full)
 {
     CPUTLB *tlb = &cpu->neg.tlb;
     CPUTLBDesc *desc = &tlb->d[mmu_idx];
@@ -1143,6 +1143,8 @@ static void tlb_set_page_full(CPUState *cpu, int mmu_idx,
     copy_tlb_helper_locked(te, &node->copy);
     desc->n_used_entries++;
     qemu_spin_unlock(&tlb->c.lock);
+
+    return node;
 }
 
 /**
@@ -1244,15 +1246,11 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
             tcg_debug_assert(probe);
             return false;
         }
-        tlb_set_page_full(cpu, i->mmu_idx, addr, &full);
+        node = tlb_set_page_full(cpu, i->mmu_idx, addr, &full);
     }
     o->did_tlb_fill = true;
 
-    /* Find the node just inserted by tlb_fill_align. */
-    node = tlbtree_lookup_addr(desc, addr);
-    tcg_debug_assert(node);
     entry = &node->copy;
-
     if (access_type != MMU_INST_FETCH) {
         goto found_data;
     }
-- 
2.53.0


