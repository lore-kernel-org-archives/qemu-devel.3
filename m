Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CAA8606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TxmH87KG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAL7-0000ST-Ao; Fri, 11 Dec 2026 18:47:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAKG-0007jq-Lx
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:47:15 -0500
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAKE-0002ZI-94
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:46:55 -0500
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-8e0bcaeed37so1266749b3a.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032813; x=1797637613; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=s4iPR3k1Xl+P1Kb/i1npUf+pYHQZzbjJhN3CGa9cuaE=;
 b=TxmH87KG3pUuReeryclhsJsBBtSC5/ctoAnYOghYMd7ed+I2BU2MICuXFg9fygEp86
 q38p6SDrNdsck26/4/D3bcZQ8VahH6pp1tnt/mtKd6ReFXu2L6vGu9dvn5Ma2LYiiTjh
 TK5eVHn+0e97QRsN6qvP9NQJgg7s2jbTFLvKtlu7+Y86oWQ+VNZG0/omt22EUlqeLO7U
 OJ5MwiMVTwFPNzvTvsxv9ARdHX4CxYkSYK23UO3UJoGw/qre5GSIK4dGBmmeIKfEcHoi
 1ItVVfhklVcjE0axMs06j9jcIMRQZLzKZlZBCJ6djIwzQgE73FXROiNXpcTM5dkYQw1d
 Dr/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032813; x=1797637613;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=s4iPR3k1Xl+P1Kb/i1npUf+pYHQZzbjJhN3CGa9cuaE=;
 b=LwQFrbCrAkVLd7bMESnpzjzssZo4os5xCq7x3vUqlzWPAA+5t6jD7aoL7jfniEi4UE
 m3eYSM8Php5LARmLFVJNUgaLQSEq3s3LqgiGYM4KCDSxVutzGBjoBXN0e9nPJdmebGDZ
 OTTftbHmmMLohE6JmKd5eKTR0sP+Scn+VvjmPMHP5do9guE7Q48mQ615/eMsOwNwcLBT
 PGZpX9j6gFjpyCZ10AK29J8L1txgD+1FZmvXmkFvKFUKnmOP1xAggqAVKLFWdb/BxGAL
 S1HEpNCD81PnfJOi2YhBxzT8wQ5fzJRHYyXy9dge6ppij9OcLJuA2qpc8ZgDhOl6OsxD
 XyhQ==
X-Gm-Message-State: AB4q+uGPt5DPwIBP4FfpBSMNlkL7njk/mFWd2hsZvit7xvNR3Hm0S6ho
 vFC/8aIM1nqF2AuWC3ylywWpndfDjN1+0Gqi4ZyN/lRz2BVCOAJ6ANSYYfalLRV14CdoCaJJ6ot
 /4h2a
X-Gm-Gg: AZFdTZd8wXsxhvAf8fxhrHuiIhlbNmScXT6OfywZaSk74iC2PLON9bY1wHL4p01tdaT
 K6PaNmvccehN0czIy//zIT0SHsILgnPzvoA+20Slvwi3vPY6dECU4RB+f+ASJeuUNdmq9nbzfuy
 5DdPV7h10Z7jJjcrp3xqcKjyPqGQIQ4X+Bx0azi6bVQqClPg3APxIK1MVooz7XjMYueON0qKE1j
 vvfCBop6FcZr2xZa/QM0r/1SKYswSXOmkUZkJFlAOKLjULSjgP9ELP/dsh/UmdB4OAUX2K5rQSE
 wjrpHv8N3XfSN+hLi0AzXNV7ikOob0wDjeMqNGHNQLWTZoE6IpRlRTY+/GnoCLD4X5R0C8HoTVl
 UBFUi5Wkx022txRWlVdBsX2/J5fWGYz2WTBVAVm6lZMruZCAlesMUD91ckHiRmmaNv/eKQw46uZ
 ckFnp3eTit72WEeu/bHno8i3nXSYNorqL3utgMuBbi7SFbOVnl5YvwzZibsXD0knBIYTaVPmWAR
 Jf8TTuTtANcCJGbTo0chhM2ThVHrZwAsfQim7PFlhXDIxz73O0qgmR6GATMTrF53UCUqGM9zI2Z
 v1i9vXK9lT82Vr2XLrjPwAyNmUkAb/TEEGEMpW7muVmIyHbsHk6sUSLnq8WMJom+PQ4imC2i
X-Received: by 2002:a17:90b:4acc:b0:3b3:ab74:cc9a with SMTP id
 98e67ed59e1d1-3b8ba09cb39mr3416527a91.0.1797032812674; 
 Fri, 11 Dec 2026 15:46:52 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4c2b03sm5791545a91.8.2026.12.11.15.46.51
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:46:52 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 46/51] target/tricore: Convert to TCGCPUOps.tlb_fill_align
Date: Sat, 12 Dec 2026 10:41:57 +1100
Message-ID: <20261211234202.2345016-47-richard.henderson@linaro.org>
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

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/tricore/cpu.h    |  7 ++++---
 target/tricore/cpu.c    |  2 +-
 target/tricore/helper.c | 19 ++++++++++++-------
 3 files changed, 17 insertions(+), 11 deletions(-)

diff --git a/target/tricore/cpu.h b/target/tricore/cpu.h
index 17e3d1fe80..bf9730c5df 100644
--- a/target/tricore/cpu.h
+++ b/target/tricore/cpu.h
@@ -261,8 +261,9 @@ void tricore_translate_code(CPUState *cs, TranslationBlock *tb,
 #define CPU_RESOLVING_TYPE TYPE_TRICORE_CPU
 
 /* helpers.c */
-bool tricore_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                          MMUAccessType access_type, int mmu_idx,
-                          bool probe, uintptr_t retaddr);
+bool tricore_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                                vaddr addr, MMUAccessType access_type,
+                                int mmu_idx, MemOp memop, int size,
+                                bool probe, uintptr_t retaddr);
 
 #endif /* TRICORE_CPU_H */
diff --git a/target/tricore/cpu.c b/target/tricore/cpu.c
index fa782f82f0..929f272f14 100644
--- a/target/tricore/cpu.c
+++ b/target/tricore/cpu.c
@@ -220,7 +220,7 @@ static const TCGCPUOps tricore_tcg_ops = {
     .synchronize_from_tb = tricore_cpu_synchronize_from_tb,
     .restore_state_to_opc = tricore_restore_state_to_opc,
     .mmu_index = tricore_cpu_mmu_index,
-    .tlb_fill = tricore_cpu_tlb_fill,
+    .tlb_fill_align = tricore_cpu_tlb_fill_align,
     .pointer_wrap = cpu_pointer_wrap_uint32,
     .cpu_exec_interrupt = tricore_cpu_exec_interrupt,
     .cpu_exec_reset = cpu_reset,
diff --git a/target/tricore/helper.c b/target/tricore/helper.c
index 9cc80b14c8..87203c9af9 100644
--- a/target/tricore/helper.c
+++ b/target/tricore/helper.c
@@ -74,16 +74,19 @@ static void raise_mmu_exception(CPUTriCoreState *env, vaddr address,
 {
 }
 
-bool tricore_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                          MMUAccessType rw, int mmu_idx,
-                          bool probe, uintptr_t retaddr)
+bool tricore_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                                vaddr address, MMUAccessType access_type,
+                                int mmu_idx, MemOp memop, int size,
+                                bool probe, uintptr_t retaddr)
 {
     CPUTriCoreState *env = cpu_env(cs);
     hwaddr physical;
     int prot;
     int ret = 0;
+    int rw = access_type & 1;
+
+    /* TODO: alignment faults not currently handled. */
 
-    rw &= 1;
     ret = get_physical_address(env, &physical, &prot,
                                address, rw, mmu_idx);
 
@@ -92,9 +95,11 @@ bool tricore_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
                   __func__, address, ret, physical, prot);
 
     if (ret == TLBRET_MATCH) {
-        tlb_set_page(cs, address & TARGET_PAGE_MASK,
-                     physical & TARGET_PAGE_MASK, prot | PAGE_EXEC,
-                     mmu_idx, TARGET_PAGE_SIZE);
+        memset(out, 0, sizeof(*out));
+        out->phys_addr = physical;
+        out->prot = prot | PAGE_EXEC;
+        out->lg_page_size = TARGET_PAGE_BITS;
+        out->attrs = MEMTXATTRS_UNSPECIFIED;
         return true;
     } else {
         assert(ret < 0);
-- 
2.53.0


