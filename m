Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C3D606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:47:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=chnutm/A
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAK6-0007Ef-6r; Fri, 11 Dec 2026 18:46:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAK3-00077C-3M
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:46:43 -0500
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAK1-0000nx-0t
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:46:42 -0500
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f01f296937so12722505ad.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:46:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032799; x=1797637599; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=AhkYgD4s/RiiVxWIlDDqAkoeAMyVbslu5vxyFus1y0o=;
 b=chnutm/AHcHM8tyoLDW2u+vTyUdyRl46EHz/a3W4sp0fu3x5l8CYusnkaSSz3UlnVO
 jVf0+jZPwHop0nXKzEpGWuBkRZF+fWdfeUcGM09h2WzWsV9zxLQZcGy9JcVZ5/88i+fX
 koJzKnQuU2gxnkHSYqhYza6JnEZ2Ebr3pIdZOmJDuD6diY3jgT4EnWkjM1a/u/7Y8fTR
 GewJHYaPZGAbQOD9IOwp3qKhfEsCvaQ6MvncZtK792qmV/7e/YcHRSncYtEMxI9PsO9K
 a2xlY/0F9Y52uJz5h+gy/RUdlGsCFzzNVH3RguNzKgvw/Y54P6pp32UhQ2NQ+P8Igex+
 +t9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032799; x=1797637599;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=AhkYgD4s/RiiVxWIlDDqAkoeAMyVbslu5vxyFus1y0o=;
 b=YhOJ3y3Z7K2e7Ndw1aKRvVAMhdlopsJ8MadT+5aIyXrP8OYK0CGVSxbVMvC85Kwn3g
 Qlhvtrjy8gr9fsf3AVbRipbLX2pE6uOiVzyWPW254ywsdFGjOo6AQcogNZXqJnwGu9Za
 ZmPqIO6RauaPFbR8IxLDqIgHhz/tTEvGIgKHgMuF6fX++KKDtkDRoYntOOPh+W83n2M7
 VcrKC3K+AZWxZMsGbYv8GHu8KrJ3LsX6ZExwuhE6rf3SihwU/U920y9nC6Z4nUwQMiEf
 lM+Qn18Hm0qKhB0KsHSbkRcJ//JzJVDQL+ljR5/vtPSFR+SykMuvDuWifDHXcJVcJ42u
 cTmg==
X-Gm-Message-State: AB4q+uH5NPZzsRZHvSiAP5hgffa+l+CGD+rHtufn04Ptt/+nW4pKJkA3
 CycaMNbBiGduZ3scF8FqpBV7qVXocQgL+bizbcPG2l5ryBI5GHJwzHf+65vKHF9Cp4M0Is9N09x
 3eLmf
X-Gm-Gg: AZFdTZfjFJ7T2P8X9C7nzxAECwjEJclJVxCrFUGPFv14ZRB0OdS4qzQwRexrLdLHbu7
 zz68WQL7vS0/19vv3nIarnCl3JRiSevLQu/LZH50avaBC5uNQIbFNdwNpUFcPxKm5HYf3fkpNOp
 teaz7ZF1mfNigKt3biUjagyQO3VHyY3/jYh7Un2h+oDXOTb4iSfecBfqvGzgUfuEMuC7WptNMe8
 mE62BzA2cyJEpQxcb8EJtiXU1gDDT7gAeAoAZFf4Roq+7ZLWcM5Q8xAYTErZUS1LVsqWMwyb0ZO
 hZF+wRfkqjSAyWkkWFaYQf9heYE/sIvhPe9nBLSMUFq0HuNkQSYgsQMc7ayZGjIrjU4N1GENuhB
 4D5TAf85k96c0kyBhqPHE5GZ7jmMTlb5IflfwaX6+y1LZ67deHS15t0EVLf5ps2liUt7vywQxAY
 EXNq1NY3t0f90CASzqZeblgnKuB17aBs4B5l8t9XDGpPSQK1zEOzKekRFwn+SSfDFxSlzEaHmgt
 N8vhBYJ8wpofciYTG06AU9AoKCdfj+JtXluEP+e3Oy598hqMnQXZ9YRDqbMdGnhWIRWn/aACRs2
 ThrznlquHjd47InUGeqBzD+fdVPy4lzPRzkaVol+q+R47oYJc2bZu2V7XWHXkQRWjdo2Kxhm
X-Received: by 2002:a17:90b:1fc7:b0:3b6:2023:699f with SMTP id
 98e67ed59e1d1-3b8e06e08a7mr133604a91.59.1797032799209; 
 Fri, 11 Dec 2026 15:46:39 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4c2b03sm5791545a91.8.2026.12.11.15.46.37
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:46:38 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 40/51] target/ppc: Convert to TCGCPUOps.tlb_fill_align
Date: Sat, 12 Dec 2026 10:41:51 +1100
Message-ID: <20261211234202.2345016-41-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::631;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x631.google.com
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
 target/ppc/internal.h   |  7 ++++---
 target/ppc/cpu_init.c   |  2 +-
 target/ppc/mmu_helper.c | 21 ++++++++++++++++-----
 3 files changed, 21 insertions(+), 9 deletions(-)

diff --git a/target/ppc/internal.h b/target/ppc/internal.h
index 8ba12eb63d..f3fb7bf288 100644
--- a/target/ppc/internal.h
+++ b/target/ppc/internal.h
@@ -297,9 +297,10 @@ void ppc_cpu_record_sigsegv(CPUState *cs, vaddr addr,
                             MMUAccessType access_type,
                             bool maperr, uintptr_t ra);
 #else
-bool ppc_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                      MMUAccessType access_type, int mmu_idx,
-                      bool probe, uintptr_t retaddr);
+bool ppc_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                            vaddr addr, MMUAccessType access_type,
+                            int mmu_idx, MemOp memop, int size,
+                            bool probe, uintptr_t ra);
 G_NORETURN void ppc_cpu_do_unaligned_access(CPUState *cs, vaddr addr,
                                             MMUAccessType access_type, int mmu_idx,
                                             uintptr_t retaddr);
diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
index 7f3036d903..4943128010 100644
--- a/target/ppc/cpu_init.c
+++ b/target/ppc/cpu_init.c
@@ -7495,7 +7495,7 @@ static const TCGCPUOps ppc_tcg_ops = {
 #ifdef CONFIG_USER_ONLY
   .record_sigsegv = ppc_cpu_record_sigsegv,
 #else
-  .tlb_fill = ppc_cpu_tlb_fill,
+  .tlb_fill_align = ppc_cpu_tlb_fill_align,
   .pointer_wrap = ppc_pointer_wrap,
   .cpu_exec_interrupt = ppc_cpu_exec_interrupt,
   .cpu_exec_reset = cpu_reset,
diff --git a/target/ppc/mmu_helper.c b/target/ppc/mmu_helper.c
index 5a3e3a7bea..84239aefa9 100644
--- a/target/ppc/mmu_helper.c
+++ b/target/ppc/mmu_helper.c
@@ -1358,18 +1358,29 @@ void HELPER(check_tlb_flush_global)(CPUPPCState *env)
 }
 
 
-bool ppc_cpu_tlb_fill(CPUState *cs, vaddr eaddr, int size,
-                      MMUAccessType access_type, int mmu_idx,
-                      bool probe, uintptr_t retaddr)
+bool ppc_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                            vaddr eaddr, MMUAccessType access_type,
+                            int mmu_idx, MemOp memop, int size,
+                            bool probe, uintptr_t retaddr)
 {
     PowerPCCPU *cpu = POWERPC_CPU(cs);
     hwaddr raddr;
     int page_size, prot;
 
+    if (eaddr & ((1 << memop_alignment_bits(memop)) - 1)) {
+        if (probe) {
+            return false;
+        }
+        ppc_cpu_do_unaligned_access(cs, eaddr, access_type, mmu_idx, retaddr);
+    }
+
     if (ppc_xlate(cpu, eaddr, access_type, &raddr,
                   &page_size, &prot, mmu_idx, !probe)) {
-        tlb_set_page(cs, eaddr & TARGET_PAGE_MASK, raddr & TARGET_PAGE_MASK,
-                     prot, mmu_idx, 1UL << page_size);
+        memset(out, 0, sizeof(*out));
+        out->phys_addr = raddr;
+        out->prot = prot;
+        out->lg_page_size = page_size;
+        out->attrs = MEMTXATTRS_UNSPECIFIED;
         return true;
     }
     if (probe) {
-- 
2.53.0


