Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB4CD606A325
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Cegjh5vU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAFz-0004FZ-St; Fri, 11 Dec 2026 18:42:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAFr-0004C1-8i
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:23 -0500
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAFp-0005UN-EC
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:23 -0500
Received: by mail-pj1-x1032.google.com with SMTP id
 98e67ed59e1d1-3b413997581so805214a91.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032538; x=1797637338; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IESBTND5PKaznbm0EjU1gQMx7LXiKwJCwxYg7gw6WaY=;
 b=Cegjh5vUY7f3wZxIibcyQlw/E9tCPdG2Rfbm9tbvOl8QcYIuJMHj4bKPMFi7ppo+Hx
 ECXueLvzuJ0rFosIzKCvkuv9bvv/W9RSbLTv4hWcNrfGq5Tv0Qomvmapjyw8WsocleSj
 WbauCr2XbGjBZF1JxpRyaRQT9+8lfvFHQR1F0yJ1jtIQZY72xSl1ZV1ZZfZRvZ7orgmE
 fZXMvyn1QE7Lr8FuotXjAtPZlANtOKeAjwKy9TbdB/3wlFybiKNnb94hF2WhOylWnNz2
 GMvc7KauR6uYVqDodUH89+vPzUmXTNtH01IVQ8tK4iju8n05kcQU+CDYnzeJMfA9VzW5
 /9YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032538; x=1797637338;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IESBTND5PKaznbm0EjU1gQMx7LXiKwJCwxYg7gw6WaY=;
 b=LQTJ9N5syAiSyv0rSo6zcAg7pLDCpa266sui//i/v5H01UCV1wZ+DKkaWstdlkXQcZ
 /FBaOiRVhZagtdJ2mQxQirXx6HHS1esshHFMKXeUbFcqzOksvDJe4ZA6+ewgrv79cEda
 6DuDDRUT1xnIx8rgowdIOKkNMlfAZUYhGUp9x1xgLyG/wq3OeP6YkFy8KS1Itb9vGYNO
 piNVggCfiOJ2uZSgRgAJLJ94vTer3AZHRoAUXHYlZmLfgJK/G5gqCilQC518nwyJH+QZ
 aF4RtwixRXJXrWZAcplukgJ+vysbRs0OCOrTquv/y7JP9bheproYJypXX7FCkN0jRfdl
 CEVQ==
X-Gm-Message-State: AB4q+uHCPYXlPVk6osFpoLNlp00KbeGnbTEwYnKWNUzlwP5BIuMcsjLk
 1mOxB6dWLZMT1Hf3sDRGMdUUla+hD3z3mPdltWH1FWAGLZmLS/0hwyPECrpBns9XNEqt/iLildU
 bZhsE
X-Gm-Gg: AZFdTZf+C2qQmLXsRVeJG16iUOrMCCwbkzRBkB9Km93D+oMt9ZPQb03RfxQMfqkU/kv
 +STBArvVpFjk+WSUaQJ+XqmvN8UJYdGDx5zdsnGoyhVHqjM3dVcr5YCI7MS/TPKoTRqISiY2+eb
 wcr6rj4hF2hDUwidWldYvcYax2PURPtkwrroFzxMsXypE9ik6n8Ru5SVCfoqG/dJIGrrtKhe7Wn
 Z4Lvgx2UsuZL3p3DMhHRd5vTN+l2FAen+UcHxKiwF2wUb2oHWOYRggP5J/lcwtY7hWt8E5tCLoS
 hCb+7s9XKCw+O33EHdY3GqRJzFFkev1wlvxMOtVp1KCriQ7iXOzvNMh9HcZhhPElplf4nDJQDL3
 lR2FTdvt4WbRpo60bd59C0HkANu6cuT/Ff2rFQSoIxTPgTPQjV1Bh21F+8RBPq+WOwCCisla5WY
 eMj6cIpj5EYI3QKimKeR/t3GTJOxIwx6IA+8HGREctnmjx1RM2xZGA169Lnrg/5u3Hk6zucTS31
 UUBO/8uN5UPhmlpDWOn90VCFGVcsLUJxw0GyBRdolKvBvOy0TZrB34YqZmIHvv9vyvRGnvtuVE3
 kP0CA1wZLZbNijbXtcJbWOI6177WPDh3jh0qvJ3JLZ+P3KLprCSGZoMtmrEm15ceFqfYHyOh
X-Received: by 2002:a17:90b:4d0b:b0:3b0:ac2c:1619 with SMTP id
 98e67ed59e1d1-3b8e06c0891mr127447a91.39.1797032537468; 
 Fri, 11 Dec 2026 15:42:17 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.42.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:42:16 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@linaro.org>
Subject: [PATCH v3 04/51] accel/tcg: Split out tlbfast_flush_range_locked
Date: Sat, 12 Dec 2026 10:41:15 +1100
Message-ID: <20261211234202.2345016-5-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1032;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1032.google.com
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

While this may at present be overly complicated for use
by single page flushes, do so with the expectation that
this will eventually allow simplification of large pages.

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 35 ++++++++++++++++++++---------------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 71417fc640..96289ea86e 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -458,11 +458,6 @@ static bool tlb_flush_entry_mask_locked(CPUTLBEntry *tlb_entry,
     return false;
 }
 
-static inline bool tlb_flush_entry_locked(CPUTLBEntry *tlb_entry, vaddr page)
-{
-    return tlb_flush_entry_mask_locked(tlb_entry, page, -1);
-}
-
 /* Called with tlb_c.lock held */
 static void tlb_flush_vtlb_page_mask_locked(CPUState *cpu, int mmu_idx,
                                             vaddr page,
@@ -485,20 +480,33 @@ static inline void tlb_flush_vtlb_page_locked(CPUState *cpu, int mmu_idx,
     tlb_flush_vtlb_page_mask_locked(cpu, mmu_idx, page, -1);
 }
 
+static void tlbfast_flush_range_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast,
+                                       vaddr addr, vaddr len, vaddr mask)
+{
+    for (vaddr i = 0; i < len; i += TARGET_PAGE_SIZE) {
+        vaddr page = addr + i;
+        CPUTLBEntry *entry = tlbfast_entry(fast, page);
+
+        if (tlb_flush_entry_mask_locked(entry, page, mask)) {
+            desc->n_used_entries--;
+        }
+    }
+}
+
 /* Return true if the entire tlb was flushed. */
 static bool tlb_flush_page_locked(CPUState *cpu, int midx, vaddr page)
 {
-    vaddr lp_addr = cpu->neg.tlb.d[midx].large_page_addr;
-    vaddr lp_mask = cpu->neg.tlb.d[midx].large_page_mask;
+    CPUTLBDesc *desc = &cpu->neg.tlb.d[midx];
+    vaddr lp_addr = desc->large_page_addr;
+    vaddr lp_mask = desc->large_page_mask;
 
     /* Check if we need to flush due to large pages.  */
     if ((page & lp_mask) == lp_addr) {
         tlb_flush_one_mmuidx_locked(cpu, midx, get_clock_realtime());
         return true;
     }
-    if (tlb_flush_entry_locked(tlb_entry(cpu, midx, page), page)) {
-        tlb_n_used_entries_dec(cpu, midx);
-    }
+    tlbfast_flush_range_locked(desc, cpu_tlb_fast(cpu, midx),
+                               page, TARGET_PAGE_SIZE, -1);
     tlb_flush_vtlb_page_locked(cpu, midx, page);
     return false;
 }
@@ -678,13 +686,10 @@ static bool tlb_flush_range_locked(CPUState *cpu, int midx,
         return true;
     }
 
+    tlbfast_flush_range_locked(d, f, addr, len, mask);
+
     for (vaddr i = 0; i < len; i += TARGET_PAGE_SIZE) {
         vaddr page = addr + i;
-        CPUTLBEntry *entry = tlb_entry(cpu, midx, page);
-
-        if (tlb_flush_entry_mask_locked(entry, page, mask)) {
-            tlb_n_used_entries_dec(cpu, midx);
-        }
         tlb_flush_vtlb_page_mask_locked(cpu, midx, page, mask);
     }
     return false;
-- 
2.53.0


