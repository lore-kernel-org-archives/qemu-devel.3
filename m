Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B116A606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QXdnwQT/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAHs-0007kW-Ln; Fri, 11 Dec 2026 18:44:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGz-0004xI-TA
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:37 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGx-00032N-Ex
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:33 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8dfbecb6b2eso800318b3a.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032610; x=1797637410; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=2YjnpXNRU+yVfi0UoJBrT2s03t9brTK+1W8ewCdrILs=;
 b=QXdnwQT/ai3u39LLfECu/KhmA6xrbw/lEIBkDoUxMvppvm04hF6n9yS+kZDeDPDLjk
 YksSKPrOfcjYepEJ4w+ZrFcsJ/Hif32FAZTs4JBee1BLtFLoIOco7EWnxkgZ3uUEP5W9
 v508/bDzBPNz5+gdyWSwgQRUBr90UahHmRMqTOMonkqrkCX7lktX4eXm/6ncMe93L+Ok
 j74E0Cl6sPVrxbNh1hUhIpov85l7FsnIXD5EvBp5ZKB7cVLHHoV5TQCg8aE0l10O3hTP
 QBndQ46hOZKK55XRvKvRB8wgOubwRKCs9h2wj+ILaSyrTdt4fTFYKOMtNSyJGKzFBmZF
 Y3ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032610; x=1797637410;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=2YjnpXNRU+yVfi0UoJBrT2s03t9brTK+1W8ewCdrILs=;
 b=WmFhz1YizZWEHOjxJciA2P8Zo+Q2vcXqXZZr5K/yLu6cFndRNM2ftCoQwr6AdC+zP3
 GNM4/ogWcmfCVcYaS2OF53yv1j795yATy6G8kC3KxRYG6HJ2d8Y659Rz1ptouYk7AA6z
 Dw4ACrsgdPFpuKP/WvTDzsndWsL+8hRlArIQnh8+3J//XjidiWVl2gj+dyi1YWWCTIQE
 MLAP3TpQPlDit1DJLvuXkpMi5Uk6Cy00gsP6HJUJvV4cLtGut86fqBPVViNKNDDUCW42
 yZzzJc01cyRmFpiIrs/KElRMBd87QdCrGtQpfswsVpKEeRUTa/VonjDQOzgmuo788NUw
 Vc1w==
X-Gm-Message-State: AB4q+uF/vPmlrcP4aP1PQFVYDY7/1kUNhcqZc0mXbMt0iO4dbFQUHHNX
 307/QlNxrOuq6+BMElfNjvd2pzcxqjd709ck1RE1s40RD4iEq0eudn7Wa92du6+ZIM5+KsfZT86
 nAp8t
X-Gm-Gg: AZFdTZe9HUS7uJK7J/RTBXf5mHobXs6etTLeeuA35WZRftJQe6YMGXbGcIdKkKuw7Sl
 5aMefrbKNFqjPqCb41bfu1+Y/n+nNf3ySMomp1wV1lirAYU6p6GvXd8nLWYhf/p1ByXN3cJB+gA
 Apzn5VUR5fQ1P281LuRhgUXScc9q6LnxMcqw8H4oVB/+T7qDTrS7DeDTEYN81z9pOpcQe2tppsZ
 dnLYH9Jy8NpwYQzbW46XS/+T2pMYB5EZm5T8ZbyasuA6vLM/PLkCsBee5edBpZgG4MjxbizVH9W
 yJkhed+/kKvGHjyyw4fx7Kb9kpLG8fEyJstpKIOMy5gIpGTgh1BAo5en7xG240OhKUx0ad5JBLn
 quYzLOC2m2fE/9vJG0amiS1lsGbiEz9pNF0w/wQ/v8vEWBeFjWOtIwfB97qgNlVBv08Yt+R1ZTZ
 9a9qjBkV72A7GOpSOM2Hl4V94Wn4LujUKmgcHYYqU31GnGU7z9clb4ELjUwV9pzGDDTqowFDNR1
 nAw32uRO+GmF2bH4soD6tyc1f9lYPBxHTIMJbUYRzik5ulR21Equq7ZSARnGbsuAXGG8r4+2JPa
 XOzz5I0HiER4fOYlRjsXnG++XN9iKbIWBM9ePUeSbh+VXZVU8/EqY4kjGC9hQL6UiX+5ObPB
X-Received: by 2002:a17:90b:314e:b0:3b4:f260:72c7 with SMTP id
 98e67ed59e1d1-3b8e06a150emr143564a91.31.1797032609946; 
 Fri, 11 Dec 2026 15:43:29 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.43.28
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:43:29 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 38/51] target/mips: Convert to TCGCPUOps.tlb_fill_align
Date: Sat, 12 Dec 2026 10:41:49 +1100
Message-ID: <20261211234202.2345016-39-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x42f.google.com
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

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/mips/tcg/tcg-internal.h      |  6 +++---
 target/mips/cpu.c                   |  2 +-
 target/mips/tcg/system/tlb_helper.c | 29 ++++++++++++++++++++---------
 3 files changed, 24 insertions(+), 13 deletions(-)

diff --git a/target/mips/tcg/tcg-internal.h b/target/mips/tcg/tcg-internal.h
index e055040b09..17d0416b59 100644
--- a/target/mips/tcg/tcg-internal.h
+++ b/target/mips/tcg/tcg-internal.h
@@ -61,9 +61,9 @@ void mips_cpu_do_transaction_failed(CPUState *cs, hwaddr physaddr,
                                     MemTxResult response, uintptr_t retaddr);
 void cpu_mips_tlb_flush(CPUMIPSState *env);
 
-bool mips_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                       MMUAccessType access_type, int mmu_idx,
-                       bool probe, uintptr_t retaddr);
+bool mips_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out, vaddr address,
+                             MMUAccessType access_type, int mmu_idx,
+                             MemOp memop, int size, bool probe, uintptr_t ra);
 
 void mips_semihosting(CPUMIPSState *env);
 
diff --git a/target/mips/cpu.c b/target/mips/cpu.c
index 324e5989cc..e5457b426d 100644
--- a/target/mips/cpu.c
+++ b/target/mips/cpu.c
@@ -716,7 +716,7 @@ static const TCGCPUOps mips_tcg_ops = {
     .mmu_index = mips_cpu_mmu_index,
 
 #if !defined(CONFIG_USER_ONLY)
-    .tlb_fill = mips_cpu_tlb_fill,
+    .tlb_fill_align = mips_cpu_tlb_fill_align,
     .pointer_wrap = mips_pointer_wrap,
     .cpu_exec_interrupt = mips_cpu_exec_interrupt,
     .cpu_exec_reset = cpu_reset,
diff --git a/target/mips/tcg/system/tlb_helper.c b/target/mips/tcg/system/tlb_helper.c
index 976226a548..fa7d54c110 100644
--- a/target/mips/tcg/system/tlb_helper.c
+++ b/target/mips/tcg/system/tlb_helper.c
@@ -907,15 +907,28 @@ refill:
 }
 #endif
 
-bool mips_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                       MMUAccessType access_type, int mmu_idx,
-                       bool probe, uintptr_t retaddr)
+bool mips_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out, vaddr address,
+                             MMUAccessType access_type, int mmu_idx,
+                             MemOp memop, int size,
+                             bool probe, uintptr_t retaddr)
 {
     CPUMIPSState *env = cpu_env(cs);
     hwaddr physical;
     int prot;
     int ret = TLBRET_BADADDR;
 
+    if (address & ((1 << memop_alignment_bits(memop)) - 1)) {
+        if (probe) {
+            return false;
+        }
+        mips_cpu_do_unaligned_access(cs, address, access_type,
+                                     mmu_idx, retaddr);
+    }
+
+    memset(out, 0, sizeof(*out));
+    out->attrs = MEMTXATTRS_UNSPECIFIED;
+    out->lg_page_size = TARGET_PAGE_BITS;
+
     /* data access */
     /* XXX: put correct access by using cpu_restore_state() correctly */
     ret = get_physical_address(env, &physical, &prot, address,
@@ -933,9 +946,8 @@ bool mips_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
         break;
     }
     if (ret == TLBRET_MATCH) {
-        tlb_set_page(cs, address & TARGET_PAGE_MASK,
-                     physical & TARGET_PAGE_MASK, prot,
-                     mmu_idx, TARGET_PAGE_SIZE);
+        out->phys_addr = physical;
+        out->prot = prot;
         return true;
     }
 #if !defined(TARGET_MIPS64)
@@ -951,9 +963,8 @@ bool mips_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
             ret = get_physical_address(env, &physical, &prot, address,
                                        access_type, mmu_idx);
             if (ret == TLBRET_MATCH) {
-                tlb_set_page(cs, address & TARGET_PAGE_MASK,
-                             physical & TARGET_PAGE_MASK, prot,
-                             mmu_idx, TARGET_PAGE_SIZE);
+                out->phys_addr = physical;
+                out->prot = prot;
                 return true;
             }
         }
-- 
2.53.0


