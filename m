Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 805AD606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:46:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ncdWTxWF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAHm-00077U-Vz; Fri, 11 Dec 2026 18:44:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGx-0004wt-Co
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:31 -0500
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGs-0002M4-Mo
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:31 -0500
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3b877050391so793206a91.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032602; x=1797637402; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=xg3AXgudh3eZOU8b29Xk0Oem0cqT5Vu2q6rbKpErkVU=;
 b=ncdWTxWFfwYI3zwF8QgWZYeeyzx910PRdqy/Fs7tI7j9qTz9ACtvzH+LWTvuSEnZU5
 JEyXIPzJkYn9n5tArgKUnPBt0FTOQFQu5ULig5HVmSSdxcVrAdIJL+KgLxLv+wY2Ayjl
 SImp8Y57GsUHKjpkW3E2gZMFkO+9Z9p5mm1P4vh5sJnxu07rS8stL2mbuP5pakJWZQ1I
 Pkeb2ZW+yTRn7riYaTIuPl3FYeD9LiEUKsROFcMsH1z6Jbt7HCrlQiaYRFMVJlD24SVU
 TnV3aztLtob7eU6rLgL3yM0nLgnxVUvrlQSOi//2dQnU4punNQzHbOS/p0+bTLNf+m8q
 wEWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032602; x=1797637402;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=xg3AXgudh3eZOU8b29Xk0Oem0cqT5Vu2q6rbKpErkVU=;
 b=PKVTClyWXZNsZPrGHAc8w7VHd65UtstnVkJ1kK8yzvxhcvW4Baq94gyWQUnosPvKLw
 tudf1UbEBdplzxcFyGZrQOdgTXui35yxN8UJ8NbhkGJiPSKB5qxVkKLjSU+HjjbIrB7W
 W+x2btnm8nciihq5uF46mS09WvGJds+ohlvWAhL66F7jvU+ptRN4fsnnB0VAuY6yp5Th
 DZ1xczOPdveakgCqt3GXIV77lIEARfktRfiTBTmxVNxy4c24S0A66q0O3S/tfDBAbPe5
 1T/M+hBmqdH7Ai6vmFKmxNI320cxFytnu1FPIsUbFdHtFJHjE28hO4nRcx3k3cxG2Dnw
 rKtA==
X-Gm-Message-State: AB4q+uGH1i+PeP8ogdV9ALxUKBypZULGNcRJ/DHlJDZuC187tuMElQrL
 q06d9B9/hWPK+0ROUI8WzDKsoi+V3TwLDh+it+dVB3VdlpnwBD+aS0H3v0Dtfs7gEW4XwJwOfnr
 5bILL
X-Gm-Gg: AZFdTZcBAGKPxrSmkmt+PhrDpbO/I1xMY8WcB1uzY76tJSMlgBZqIrejtU4rgkZv35S
 H28VWdIFNHfJ2oBfAMZbYzag/xajG8VnUA0RHiND4y371GfWPBiPBihIz1RPm/HbOH7HzsuE1qO
 a43Ebj2iIEyb6wBgCPAPFbBrcgVdM3N2J8/sk5f++B/76joGVxTJY1kiGfdKSH/YdOOaKEf3MJn
 +Ep4xeOqfCD9xfu61swAht1UwKVtC4OX47nVO59ByoE/kGLpf/ZcgpssOZgfcv83ee29LKZUeiq
 cNmjezqHWjgea5ibpRm75NWLr4kqSo71jY+dTvcJ2vCJSv+JVvRmUz21gSLCvY9EDjiJhrR+Zzs
 Tb7jKkdgy+L4soco3sK3BRTc7tNn05SpgsoFeC3Ugr4CorNO2cp2YVXBHQ8uS3AHDv9WiweeYV9
 cMclRwsKuZgmXXEX7+j6zQm505tEXEdSlD+3PgusAO7JZ+jEGqJbODku51ZUaRyXsiewniIoyLS
 XIOpF1akBTl65kch/KWoZR6jR55N2Uiwkd/O4XNpNPbRB9EXIgtyAAs4BFVX4dkZjabGDqD57jr
 PLOEEi/Dm7oSwISaPwFXq7QlhOTNAWIrdUVY1VbbZeuYWoRBeo9HhUJItW8fzeIoldLCux98
X-Received: by 2002:a17:90b:4a08:b0:3b5:32db:130 with SMTP id
 98e67ed59e1d1-3b8dd738c9bmr265557a91.13.1797032601942; 
 Fri, 11 Dec 2026 15:43:21 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.43.20
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:43:21 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 34/51] target/loongarch: Convert to TCGCPUOps.tlb_fill_align
Date: Sat, 12 Dec 2026 10:41:45 +1100
Message-ID: <20261211234202.2345016-35-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1033;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1033.google.com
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
 target/loongarch/tcg/tcg_loongarch.h |  7 ++++---
 target/loongarch/tcg/tcg_cpu.c       |  2 +-
 target/loongarch/tcg/tlb_helper.c    | 17 +++++++++++------
 3 files changed, 16 insertions(+), 10 deletions(-)

diff --git a/target/loongarch/tcg/tcg_loongarch.h b/target/loongarch/tcg/tcg_loongarch.h
index 9c8627972f..309cbee457 100644
--- a/target/loongarch/tcg/tcg_loongarch.h
+++ b/target/loongarch/tcg/tcg_loongarch.h
@@ -12,9 +12,10 @@
 extern const TCGCPUOps loongarch_tcg_ops;
 void loongarch_csr_translate_init(void);
 
-bool loongarch_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                            MMUAccessType access_type, int mmu_idx,
-                            bool probe, uintptr_t retaddr);
+bool loongarch_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                                  vaddr addr, MMUAccessType access_type,
+                                  int mmu_idx, MemOp memop, int size,
+                                  bool probe, uintptr_t ra);
 G_NORETURN void loongarch_cpu_do_unaligned_access(CPUState *cs, vaddr vaddr,
                                                   MMUAccessType access_type,
                                                   int mmu_idx,
diff --git a/target/loongarch/tcg/tcg_cpu.c b/target/loongarch/tcg/tcg_cpu.c
index 0549506035..c1c6d0fc3c 100644
--- a/target/loongarch/tcg/tcg_cpu.c
+++ b/target/loongarch/tcg/tcg_cpu.c
@@ -284,7 +284,7 @@ const TCGCPUOps loongarch_tcg_ops = {
     .mmu_index = loongarch_cpu_mmu_index,
 
 #ifndef CONFIG_USER_ONLY
-    .tlb_fill = loongarch_cpu_tlb_fill,
+    .tlb_fill_align = loongarch_cpu_tlb_fill_align,
     .pointer_wrap = loongarch_pointer_wrap,
     .cpu_exec_interrupt = loongarch_cpu_exec_interrupt,
     .cpu_exec_reset = cpu_reset,
diff --git a/target/loongarch/tcg/tlb_helper.c b/target/loongarch/tcg/tlb_helper.c
index 5662b2c49a..4597caebd5 100644
--- a/target/loongarch/tcg/tlb_helper.c
+++ b/target/loongarch/tcg/tlb_helper.c
@@ -629,9 +629,10 @@ static void ptw_update_tlb(CPULoongArchState *env, MMUContext *context)
     update_tlb_index(env, context, index);
 }
 
-bool loongarch_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                            MMUAccessType access_type, int mmu_idx,
-                            bool probe, uintptr_t retaddr)
+bool loongarch_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                                  vaddr address, MMUAccessType access_type,
+                                  int mmu_idx, MemOp memop, int size,
+                                  bool probe, uintptr_t retaddr)
 {
     CPULoongArchState *env = cpu_env(cs);
     hwaddr physical;
@@ -687,12 +688,16 @@ bool loongarch_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
             prot &= ~PAGE_WRITE;
         }
 
-        tlb_set_page(cs, address & TARGET_PAGE_MASK,
-                     physical & TARGET_PAGE_MASK, prot,
-                     mmu_idx, TARGET_PAGE_SIZE);
         qemu_log_mask(CPU_LOG_MMU,
                       "%s address=%" VADDR_PRIx " physical " HWADDR_FMT_plx
                       " prot %d\n", __func__, address, physical, prot);
+
+        memset(out, 0, sizeof(*out));
+        out->phys_addr = physical;
+        out->prot = prot;
+        out->attrs = MEMTXATTRS_UNSPECIFIED;
+        out->lg_page_size = TARGET_PAGE_BITS;
+
         return true;
     } else {
         qemu_log_mask(CPU_LOG_MMU,
-- 
2.53.0


