Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40219606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aqQRv3ui
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAHl-0006va-G5; Fri, 11 Dec 2026 18:44:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGm-0004mF-KN
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:21 -0500
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGk-0001dR-DY
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:20 -0500
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b402824d07so963448a91.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032596; x=1797637396; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=mTj8Czw2zcvaPWhIs1/uYNNLRVvfdaGG8IYsDsAgmXY=;
 b=aqQRv3uiWO3J9aTGqEk/PP6aQhI53i/geFFDxn7iaouo1BnkQnp9p1kXJYB/BVUuqZ
 T5mZNSq5aH/Vflyx/IrgEBfimaVU4uUVsWU4/3IHpirXu4sZnMHS7AQG0S/C4qCLs96A
 jHFz4ZZRzpORSv9ZRGvDORF8CVg6/Oh4Rax6x3bIjdgthVrwD/T+sHP5FLWXeep054c1
 VUb/D3ZmxTGnYJKD/2aUxrneTuKXwySAw7A+6m2hVjeOHwLvSB/7yuXvbeXMkcIpkD6M
 NxOsElEUfwMxNZUR56B3Jdp7MvXwZrYWMsoG9ejrvjGvkZnt8fboqGZv4sQXMqnqbM5v
 ZkAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032596; x=1797637396;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=mTj8Czw2zcvaPWhIs1/uYNNLRVvfdaGG8IYsDsAgmXY=;
 b=cExdrvpNeUd/sT2YeJ1ln42f33ZGTWWC3n575xr5nB57vFHtkFdK8FX/X/WyRP+TuJ
 SrAO3h7XX/TiVU/DLano2Zm4Q3C36eLRKfSvzN6OEvg0YD0nnxzVDOZZpNVlTwixKVOx
 VlAKdLqjaOm064f1nRO/3JATDCYkhQ7yE/B6FICZFjfvNPf8KlT4v7eVEyvUktjT0mIw
 Yh4au8TW0ViHqfNYjP3GUJQVulAi+a8WiZx+iwvIQ+ZNlQaG9aSNAH1q8Y/vq+59UGCc
 qipjAGdateHNzct0ZcFmOUqtUKL6wcH9CFkQ/MtcoSCIUs6atfne1VL8O6hBfYTUdJyE
 6Uxw==
X-Gm-Message-State: AB4q+uFEeu3MSYJXoyCJ2FToTQXm+FJvSp337V7OzWMsAkJHqj1wpWPE
 AgXBC4uHy8Wt9R58wsumoi4ztbf3UBrCMpQZFdRtnHuROCbER2sO2kBACTjaOWeiQPw4lmgb0z/
 F9pwP
X-Gm-Gg: AZFdTZeY+ZEhpRG4yFkMXAEfU2AwHs8blWw8ZbhdoDMvuK/xowQ10PrYpCSKoO27cuq
 /oFlkEpjC4T4FZunTwv1Vjh4ngVowEEHELsLst+8cKHT7qztbLYAoweiidHrPlJviBCUhNY3FN0
 50vtNu5/W8ZgsWDF46pUJq9PsJI8kYqkw1YlahCTraC8SFY0HPjGUjgoo8BYTwOD91mj5Fjk0GN
 W7qNWTY9r+nUzJSOLnxv72mjv2NvmiHWVcx2+9hRP8+FMrQbU0izgsc5QuW/5sDpvLyIqImf1gC
 cBi4OT9HKPhWpcLv6vgQ7vwyBtQEdf/4g1MxQddx/KmXEVMBoozMDa85DwbJa25cZWD5QiNvoV6
 EyLlXzuhIEnSSFLQIZHGRk9qFomPhYduer0r8UnIIQjSnob5H4XNBOO3M9U/rwV6aQKhTDJJUO6
 waPXwz774beG0bpvez6A5rESUmNGVvveDpJKxl//HoYKLTXsJbTAAil0+GYbA6cIrN0ILpeCOZy
 m4AOJ6kd1DqnxLW0Vc0L5OvjYdbmnVJLGaq+GzQhume3f+PDi4SPamFL+JiMYKDlc8HO8ltRluu
 rKAJ9IbXqwsGVuBZw9l5xoMpy6qpCQ2q8VmTqT7sF1NO6mCHHKLNq9pTajSo9FbWi754OjpK
X-Received: by 2002:a17:90b:4f48:b0:3ad:aa1a:312e with SMTP id
 98e67ed59e1d1-3b8e03edfb6mr181803a91.3.1797032595653; 
 Fri, 11 Dec 2026 15:43:15 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.43.13
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:43:14 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 31/51] target/avr: Convert to TCGCPUOps.tlb_fill_align
Date: Sat, 12 Dec 2026 10:41:42 +1100
Message-ID: <20261211234202.2345016-32-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1029;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1029.google.com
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
 target/avr/cpu.h    |  6 +++---
 target/avr/cpu.c    |  2 +-
 target/avr/helper.c | 13 +++++++++----
 3 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/target/avr/cpu.h b/target/avr/cpu.h
index a98fa6cead..4c143e6f45 100644
--- a/target/avr/cpu.h
+++ b/target/avr/cpu.h
@@ -236,9 +236,9 @@ static inline void cpu_set_sreg(CPUAVRState *env, uint8_t sreg)
     env->sregI = (sreg >> 7) & 0x01;
 }
 
-bool avr_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                      MMUAccessType access_type, int mmu_idx,
-                      bool probe, uintptr_t retaddr);
+bool avr_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out, vaddr addr,
+                            MMUAccessType access_type, int mmu_idx,
+                            MemOp memop, int size, bool probe, uintptr_t ra);
 
 extern const MemoryRegionOps avr_cpu_reg1;
 extern const MemoryRegionOps avr_cpu_reg2;
diff --git a/target/avr/cpu.c b/target/avr/cpu.c
index 83710f5651..24964dd78a 100644
--- a/target/avr/cpu.c
+++ b/target/avr/cpu.c
@@ -248,7 +248,7 @@ static const TCGCPUOps avr_tcg_ops = {
     .mmu_index = avr_cpu_mmu_index,
     .cpu_exec_interrupt = avr_cpu_exec_interrupt,
     .cpu_exec_reset = cpu_reset,
-    .tlb_fill = avr_cpu_tlb_fill,
+    .tlb_fill_align = avr_cpu_tlb_fill_align,
     .do_interrupt = avr_cpu_do_interrupt,
     /*
      * TODO: code and data wrapping are different, but for the most part
diff --git a/target/avr/helper.c b/target/avr/helper.c
index 49bd2f57c9..ff73a8143e 100644
--- a/target/avr/helper.c
+++ b/target/avr/helper.c
@@ -120,9 +120,9 @@ bool avr_cpu_translate_for_debug(CPUState *cs, vaddr addr,
     return true;
 }
 
-bool avr_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                      MMUAccessType access_type, int mmu_idx,
-                      bool probe, uintptr_t retaddr)
+bool avr_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out, vaddr address,
+                            MMUAccessType access_type, int mmu_idx,
+                            MemOp memop, int size, bool probe, uintptr_t ra)
 {
     int prot;
     uint32_t paddr;
@@ -151,7 +151,12 @@ bool avr_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
         prot = PAGE_READ | PAGE_WRITE;
     }
 
-    tlb_set_page(cs, address, paddr, prot, mmu_idx, TARGET_PAGE_SIZE);
+    memset(out, 0, sizeof(*out));
+    out->phys_addr = paddr;
+    out->prot = prot;
+    out->attrs = MEMTXATTRS_UNSPECIFIED;
+    out->lg_page_size = TARGET_PAGE_BITS;
+
     return true;
 }
 
-- 
2.53.0


