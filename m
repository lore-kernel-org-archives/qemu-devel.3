Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0682E606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ojg+ISTT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAHm-00070O-5P; Fri, 11 Dec 2026 18:44:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGk-0004kK-Ny
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:20 -0500
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGh-0001NO-6h
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:17 -0500
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8e07f81c279so890569b3a.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:43:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032593; x=1797637393; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+f4wyZpIeKo52o02Uuek0932gXyilPB/ImywhOzkQDM=;
 b=Ojg+ISTTy47Mst7ekC/L5LqzAkbi56K9rL13Zc6S8St6M/D9tHFihh3MwWJ2gALdTr
 qdP3fO67YKgMANofhWTcxsQfVcS5WrVQ0a2+huQikowTXOOtz8Hk0g74pD7kNZT1D8m3
 U5ILedFfyZxno07apX/AynnT1h5al7zSaFm62wR/2w93G233kLavI2bB6dD0r8dKmrYQ
 k9SMnTjAadhqTG7xIvVIF/2jMXndHbYfd4cJy3I6Uv0e3dl/WiLyYMf1Xtg5njsCN5P4
 3mDYWbjkxHljGK4N2NUkpjwdZ5HLa/Pcs+20SJ5DnfakiU1B3zkty3wU6xIhaPDuLnHx
 KCSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032593; x=1797637393;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=+f4wyZpIeKo52o02Uuek0932gXyilPB/ImywhOzkQDM=;
 b=RQYX3E+EdfH/n27SFGTDSyWAQlfuL4k0WRqMl2twF2uhnLqN36deiD5ZzvsDYjRGba
 ZBZZKxnhujLJCd5qoNNGqGxnPAYRPsOOnWWul6S4iIWs82+1nUS2A+3dERDcD2tnrSQP
 8Pkmh2UN4BO+hCc/21shv7KWfm8dJ/yrU4NH3dRIS7Bx61ChohhYtsNg3RyYhi8Dmnpx
 pfiP21fjKtsolDFIZ378cqhz8ImhC45MguSenSp4+7/waSss6l66SNaMFy+QJOW3899n
 sQjhFbpCjCJd2Lpopp498N+qAxzYZAuUh7WLwxqJvLSeW2Ru+4aCtd4oJebH8tq6qZ7M
 qt4g==
X-Gm-Message-State: AB4q+uEi6YU4V3pl7N7DTVys5wr22G9PBvrrBC1NxNBMl5JwqQDMcp6n
 3pjfc52L5fukGpLwrMtFIPnWcr6h9kfLLkjk4+nyLaNv5kKIOM7OYgm94RfsD5Y9PEKsM86EWrt
 AEWvA
X-Gm-Gg: AZFdTZcRwBckFHTilEVk/e0dsw76FmbP8QLzAH9WKSsf0AWQYZ67Fn8i9LnB+aEvnI9
 GupRs3xTOU9lsEH9XbgYDgteS9x2LfdRpP97XKrVTJTzWvzFw6ehNuBIc00bFMxGAwxFtqmaXQh
 bob8/Mi+IKRW8QLRkmMpEUYNINx8BsDOpCHA1/VbIPMyU2VRUPpUV+TwtmhYuUVfSwT5nwnCqmI
 OuzptW3w888nndAzw/pyy2PfXZ/0hk9JNsxppH3sByqX11uPOGw62qir535gv/qtlAEJCCbIGCJ
 KASSY1lLvIquxscYa3FAuVb6QPPu/BqYGomlArLoOBuzzUwvBrq9x3jjielv3vz8vR965RCi26C
 bXE2g10X4Wk7mHwEGWYJaZdKMXaGDNC1CHH5qhpR2+gD31AhavgEGxtrl37n8kYICT5mIWUFMYi
 x2vaJf5ui7oPVefoBIexlf53kMA5cab5emRhpmrIaf820mz65chxN+Ls69RwIVeHbzxp+Bz+d8w
 j8rCgXyq6TYbZe4ftRE5h9CokHz+mF+tW5mjHC/lS3dYmwxZd2eret/6J67BCcCAg/piNYe8bGQ
 k0QwfKrmeuZvNoMos4FBUwT6Zk1TeFt/XlLSof7S6aZj7ypdQZeUleOVtijushCDxa4Y6QMl0YN
 WHWuoe71+REmzdcaPYQ==
X-Received: by 2002:a17:90b:2b8c:b0:3ac:9e76:aa97 with SMTP id
 98e67ed59e1d1-3b8ba1c730amr3457824a91.6.1797032593239; 
 Fri, 11 Dec 2026 15:43:13 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.43.11
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:43:12 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 30/51] target/alpha: Convert to TCGCPUOps.tlb_fill_align
Date: Sat, 12 Dec 2026 10:41:41 +1100
Message-ID: <20261211234202.2345016-31-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42e;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x42e.google.com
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
 target/alpha/cpu.h    |  6 +++---
 target/alpha/cpu.c    |  2 +-
 target/alpha/helper.c | 23 +++++++++++++++++------
 3 files changed, 21 insertions(+), 10 deletions(-)

diff --git a/target/alpha/cpu.h b/target/alpha/cpu.h
index 5b2280c609..ab651736a7 100644
--- a/target/alpha/cpu.h
+++ b/target/alpha/cpu.h
@@ -452,9 +452,9 @@ void alpha_cpu_record_sigsegv(CPUState *cs, vaddr address,
 void alpha_cpu_record_sigbus(CPUState *cs, vaddr address,
                              MMUAccessType access_type, uintptr_t retaddr);
 #else
-bool alpha_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                        MMUAccessType access_type, int mmu_idx,
-                        bool probe, uintptr_t retaddr);
+bool alpha_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out, vaddr addr,
+                              MMUAccessType access_type, int mmu_idx,
+                              MemOp memop, int size, bool probe, uintptr_t ra);
 G_NORETURN void alpha_cpu_do_unaligned_access(CPUState *cpu, vaddr addr,
                                               MMUAccessType access_type, int mmu_idx,
                                               uintptr_t retaddr);
diff --git a/target/alpha/cpu.c b/target/alpha/cpu.c
index fd099c8e70..783a890872 100644
--- a/target/alpha/cpu.c
+++ b/target/alpha/cpu.c
@@ -262,7 +262,7 @@ static const TCGCPUOps alpha_tcg_ops = {
     .record_sigsegv = alpha_cpu_record_sigsegv,
     .record_sigbus = alpha_cpu_record_sigbus,
 #else
-    .tlb_fill = alpha_cpu_tlb_fill,
+    .tlb_fill_align = alpha_cpu_tlb_fill_align,
     .pointer_wrap = cpu_pointer_wrap_notreached,
     .cpu_exec_interrupt = alpha_cpu_exec_interrupt,
     .cpu_exec_reset = cpu_reset,
diff --git a/target/alpha/helper.c b/target/alpha/helper.c
index 55c7782b4d..0f0dff6789 100644
--- a/target/alpha/helper.c
+++ b/target/alpha/helper.c
@@ -338,14 +338,21 @@ bool alpha_cpu_translate_for_debug(CPUState *cs, vaddr addr,
     return true;
 }
 
-bool alpha_cpu_tlb_fill(CPUState *cs, vaddr addr, int size,
-                        MMUAccessType access_type, int mmu_idx,
-                        bool probe, uintptr_t retaddr)
+bool alpha_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out, vaddr addr,
+                              MMUAccessType access_type, int mmu_idx,
+                              MemOp memop, int size, bool probe, uintptr_t ra)
 {
     CPUAlphaState *env = cpu_env(cs);
     hwaddr phys;
     int prot, fail;
 
+    if (addr & ((1 << memop_alignment_bits(memop)) - 1)) {
+        if (probe) {
+            return false;
+        }
+        alpha_cpu_do_unaligned_access(cs, addr, access_type, mmu_idx, ra);
+    }
+
     fail = get_physical_address(env, addr, 1 << access_type,
                                 mmu_idx, &phys, &prot);
     if (unlikely(fail >= 0)) {
@@ -358,11 +365,15 @@ bool alpha_cpu_tlb_fill(CPUState *cs, vaddr addr, int size,
         env->trap_arg2 = (access_type == MMU_DATA_LOAD ? 0ull :
                           access_type == MMU_DATA_STORE ? 1ull :
                           /* access_type == MMU_INST_FETCH */ -1ull);
-        cpu_loop_exit_restore(cs, retaddr);
+        cpu_loop_exit_restore(cs, ra);
     }
 
-    tlb_set_page(cs, addr & TARGET_PAGE_MASK, phys & TARGET_PAGE_MASK,
-                 prot, mmu_idx, TARGET_PAGE_SIZE);
+    memset(out, 0, sizeof(*out));
+    out->phys_addr = phys;
+    out->prot = prot;
+    out->attrs = MEMTXATTRS_UNSPECIFIED;
+    out->lg_page_size = TARGET_PAGE_BITS;
+
     return true;
 }
 
-- 
2.53.0


