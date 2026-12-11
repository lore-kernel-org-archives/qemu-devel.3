Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 326A9606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HxkKnFYZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAL8-0000ay-P9; Fri, 11 Dec 2026 18:47:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAKJ-0007kF-OX
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:47:15 -0500
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAKG-0002oC-98
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:46:58 -0500
Received: by mail-pj1-x1032.google.com with SMTP id
 98e67ed59e1d1-3b4cd193b50so750897a91.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032815; x=1797637615; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=E/m6Ys5C4Zc5O6w41oL6O0YKsvFbY841lBPKKmfawQo=;
 b=HxkKnFYZzARg5KuBJQQNC8i5P+zz0ezgBGpjg2GRaIYwDULHf0yGCXmLuRCTVD1h5i
 Dh/U6kWE0xj4/1tnAKecg88RmgfQn3DXr9QKGDECCMuVRZBx9gXUBngmwi+VQJ6O049G
 HMUkzYYaWcra7crJqTwyP4QPe3aR3+AqYOQJpb/QoDLKa9Rq+RVUuTBsWKcyydjiNPsZ
 S3pZ9cxiUg5ugU/83JF/apknECqNweTyAwGLZMNnD9ZVE3DHnn6v9ldKjBsDHeZZFycC
 RumAPh79wTvLfhcv0A46oPZGNrop1vCmXKrgiSbzDIp5Ph4uPIdaXuId5CFtYjAEeOoI
 e5HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032815; x=1797637615;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=E/m6Ys5C4Zc5O6w41oL6O0YKsvFbY841lBPKKmfawQo=;
 b=WMmtdTO3x1aK88e2I/M5q5F3+GTQFmxeRb0c1pG4J1fHBUZHgKmy+PtN/iUn65e/jo
 P2Na7Txje8zyxp+uxkeznIrrUn3fq4GXrNOKYTAeA8qw3pexXOhNUBw6+v1pYB15AwfJ
 KIHVl6gzmUwJOpN6d2oa8WW0wFT9rqzdK826AG9Y5fo/yRxMGmOy8adN/pW5gdPrOPnq
 t0UNKN36ZJXX2UEDAcZY7MKbxei8WG4KD/zfufrl5+dF8Re0ycHVPNj166Up25eRE6nc
 6URODQs8ZMH+6XIxT5NVgpDFbo48g4riSaTUQ4P5C/Ad/SB/6Wx+1JtVuTMy0xmgQpJy
 Kpgw==
X-Gm-Message-State: AB4q+uF0YnPkQ9LJlzitlVWrkRHv0HVvHqUHBbRzA9f10uVTuHBo56kx
 Ep2gjuVZPCYQ2sqPykg3WeEHDLRfAPmyjpKa6FGUYArlOu/dQuudrUvzeNgFxbB5t9k9PTe0Nn+
 dpHQe
X-Gm-Gg: AZFdTZf/8TdIksG/2C5rwHVHShCpGPsBBgXIwwFYVte31JceqAqlvGFBs72R5w6nNml
 7AKYdq7f6Jur1lBn0fek2lq56Snlh6ZX9qC4cgG0/Fv4bLAyuFVjpS8Agt9gGf6KPmYx+zKpy9z
 +/xG4qHJXCHVdoL0UAAXwVdkhvUJgrAY4DSjIj39BYifbPPvSsWT3ZgjvSo4sJIiPf/rhxT5JPJ
 M+LTCLdkPpdyg885WMg4JXNsTl1G3n6X9cf/wEkrXJO8LK/NhlQy/II/HhsoV2hkxwslgJK1gPm
 Fdi0CqANIueUEfEOjQ5nNr3lrT6T8Bq0kzNAc9EctzYEGTKxdrEEWwRmLKCOKiEgrP6KITtNxM3
 thAs9fiGS14g9qPBRKcSJn4M5ygYg8VGNAmnUU71UUZCVdJl5mVMXoCi8mmmtoceYjXrchcHftR
 fI8RARkHB1X4g3jJcGiG6JKl3RPyfGndavQT5N5ClGBEH3op+Yxaeo+qfU998pcdccCYhHlg70q
 2cDLWoDZI3vZ9CDPIIhIRVlV/Y7n+tWS/xRYIeoGuMGT1TSnmbt4iILTm1QeAXZM0laOLRw2Zxo
 vMhgowXs5e7c8hbVidcD/LQP4Vw1cW7gY70HpK97cHKRbDXCbkR0VDb/KFCmhFbJ+rAHCTt8
X-Received: by 2002:a17:90b:5188:b0:3b1:8380:a9a0 with SMTP id
 98e67ed59e1d1-3b8ba7d74c2mr3378171a91.46.1797032814782; 
 Fri, 11 Dec 2026 15:46:54 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4c2b03sm5791545a91.8.2026.12.11.15.46.53
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:46:54 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 47/51] target/xtensa: Convert to TCGCPUOps.tlb_fill_align
Date: Sat, 12 Dec 2026 10:41:58 +1100
Message-ID: <20261211234202.2345016-48-richard.henderson@linaro.org>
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

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/xtensa/cpu.h    |  7 ++++---
 target/xtensa/cpu.c    |  2 +-
 target/xtensa/helper.c | 28 ++++++++++++++++++++--------
 3 files changed, 25 insertions(+), 12 deletions(-)

diff --git a/target/xtensa/cpu.h b/target/xtensa/cpu.h
index 3440c27862..6ede1445de 100644
--- a/target/xtensa/cpu.h
+++ b/target/xtensa/cpu.h
@@ -583,9 +583,10 @@ struct XtensaCPUClass {
 };
 
 #ifndef CONFIG_USER_ONLY
-bool xtensa_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                         MMUAccessType access_type, int mmu_idx,
-                         bool probe, uintptr_t retaddr);
+bool xtensa_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                               vaddr addr, MMUAccessType access_type,
+                               int mmu_idx, MemOp memop, int size,
+                               bool probe, uintptr_t retaddr);
 void xtensa_cpu_do_interrupt(CPUState *cpu);
 bool xtensa_cpu_exec_interrupt(CPUState *cpu, int interrupt_request);
 void xtensa_cpu_do_transaction_failed(CPUState *cs, hwaddr physaddr, vaddr addr,
diff --git a/target/xtensa/cpu.c b/target/xtensa/cpu.c
index c193396928..e1be18f5b5 100644
--- a/target/xtensa/cpu.c
+++ b/target/xtensa/cpu.c
@@ -345,7 +345,7 @@ static const TCGCPUOps xtensa_tcg_ops = {
     .mmu_index = xtensa_cpu_mmu_index,
 
 #ifndef CONFIG_USER_ONLY
-    .tlb_fill = xtensa_cpu_tlb_fill,
+    .tlb_fill_align = xtensa_cpu_tlb_fill_align,
     .pointer_wrap = cpu_pointer_wrap_uint32,
     .cpu_exec_interrupt = xtensa_cpu_exec_interrupt,
     .cpu_exec_reset = cpu_reset,
diff --git a/target/xtensa/helper.c b/target/xtensa/helper.c
index 5a0e865514..ed0199d7ad 100644
--- a/target/xtensa/helper.c
+++ b/target/xtensa/helper.c
@@ -264,15 +264,26 @@ void xtensa_cpu_do_unaligned_access(CPUState *cs,
                                   addr);
 }
 
-bool xtensa_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                         MMUAccessType access_type, int mmu_idx,
-                         bool probe, uintptr_t retaddr)
+bool xtensa_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                               vaddr address, MMUAccessType access_type,
+                               int mmu_idx, MemOp memop, int size,
+                               bool probe, uintptr_t retaddr)
 {
     CPUXtensaState *env = cpu_env(cs);
     uint32_t paddr;
     uint32_t page_size;
     unsigned access;
-    int ret = xtensa_get_physical_addr(env, true, address, access_type,
+    int ret;
+
+    if (address & ((1 << memop_alignment_bits(memop)) - 1)) {
+        if (probe) {
+            return false;
+        }
+        xtensa_cpu_do_unaligned_access(cs, address, access_type,
+                                       mmu_idx, retaddr);
+    }
+
+    ret = xtensa_get_physical_addr(env, true, address, access_type,
                                        mmu_idx, &paddr, &page_size, &access);
 
     qemu_log_mask(CPU_LOG_MMU, "%s(%08" VADDR_PRIx
@@ -280,10 +291,11 @@ bool xtensa_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
                   __func__, address, access_type, mmu_idx, paddr, ret);
 
     if (ret == 0) {
-        tlb_set_page(cs,
-                     address & TARGET_PAGE_MASK,
-                     paddr & TARGET_PAGE_MASK,
-                     access, mmu_idx, page_size);
+        memset(out, 0, sizeof(*out));
+        out->phys_addr = paddr;
+        out->prot = access;
+        out->lg_page_size = ctz32(page_size);
+        out->attrs = MEMTXATTRS_UNSPECIFIED;
         return true;
     } else if (probe) {
         return false;
-- 
2.53.0


