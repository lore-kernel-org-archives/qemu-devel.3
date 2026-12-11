Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56919606A325
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AscT3gkF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAHi-0006V7-6t; Fri, 11 Dec 2026 18:44:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGz-0004xG-Sm
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:37 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGv-0002uG-KX
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:32 -0500
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b43d30822fso841163a91.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:43:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032608; x=1797637408; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=BngXFcNX6d2TC+YxshXVKZaK1IxbYszSUZm9OGDA9S0=;
 b=AscT3gkFRTbzl2O/J9Gw0CHHgpsvsir1kicdeO+xfHg8TAve9Q4nFnLsUB98HsT+e5
 s7nxA0OLL75IaTDXERA3WUqynWN+CX/aITfLUOVCgyl5yiG2XZZG6N2F6bxEFMkFJFd6
 gh0h4hBZN9TMObYF6Js8BI2EodnUsRFmafCSs8NZxbT1XV5iemv4mtiL+EZ7mGxabTPJ
 8UNRS4GTQJsMYbC2x9LIgpOGQa/MX0XXK0YFIstoQ4/vke1YsQqw7cprYMtiRk3xMWaS
 b6iCo2Q3DKI5q/3GFhcMOghO8tP6YsGniMYkWnNFjxbfINYvcoRbAdA7KUF7k5K5nXF4
 Sahg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032608; x=1797637408;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=BngXFcNX6d2TC+YxshXVKZaK1IxbYszSUZm9OGDA9S0=;
 b=2ut1K5St/QVeCvUwKE4pRQXSWpdyWZb5yF05+I4yIIOS5EH1yE344mkxdX2A+feS4y
 yd0EiV7dg77XncyYF5eczkCmp0i6EI8NBunq3sgRAoYsIaFTqvlmojWB/NryudqKInVW
 etuO+TbyutwgVdgaiEHSZkmEfcBaNR8JOfJPHYLvPF1zy3mjd0rwctXSpDFnP0MLuSwq
 IDXLFRYsTEq4pazGbZtMXkdhpEAVgC/uNyLzSA8pqHPFeMIg3MqjClkYwP4muICIESpC
 6MsrIF4HIH0tNlz7yf9ffIXhBtEucsiiAhduLaTCvGQ8n1dB8Sg5NO8Pw4umx8cYugCG
 98/A==
X-Gm-Message-State: AB4q+uGaWw7tuzYyv6TRlLN/cS0PxlO2lG50okkAYlEbOI5sv0rLwNxs
 Ojn+38c0t37M2cnioe/RtgThxHmqpBc+NJsi1Rry8oqlyTLHRn0myi+yp7DosWS4uh2H5eKRzoZ
 YiQnM
X-Gm-Gg: AZFdTZdb3g0BbcZlfX+OeEjO8mY4lhBleM+va3ZAh2LR+vWGHu8rUAYTPgabXdnUGiB
 mpATdNu0sh6hOKvoC7ZJ0dpJRcGYCaWluO2P4FHalRQPq8EmNa8j+kDaYdpjTCTKGEiQ5M7r+xU
 QBTKIGT9nd0D6Cgu29AJEGIcYGV3QA9OCbB3YTYt8j8pa+irn3ocmxuNR/v4e3K04XfKl69pk2U
 P7MuwWny2M0dOWx5vdDnnX2GMm8hQpbCBtevsZP6d6BsqxwPTUZ3Icyjy1LCp7lkIapaOHmTHtI
 ZuJ8bEZhFcj4XI5Of22u7iSoTmsJnGlRwL6f9wzVDz/WGgZd5ENiDAJ8Fen8JbjiWP+AvNQcZGC
 +odnLDBKP8JvS10TCOHGdaTTsGi9wcqwaATK+fTlnHmhLaHcNcQb0h90rMoUX8yQfpj5Jw+MJ/Y
 GkDxU0CxKW+aQ+OwtC3i/5sO5frC93IoUnzUU++n/Eg68vEV69bEMmkv+jC1j0vdroAbI7Z5SQ2
 GvT0nTwtrKduJDlj8QJ1DPSOkaw9daoXRFqBy7UzMJF67n2nGuqKmdkia2TJq5OdJ0Hw9zB4MAf
 YKDbCuFQP3RbmqS+n9HCYB8w7LGmY0j2xwmWyQGHQxFzyvp5GpC6ddTPXh2f8yDIxhegf/RvJPW
 Pa4rOvvNct+PEfjK76Q==
X-Received: by 2002:a17:90b:1d43:b0:3b4:c66c:ba01 with SMTP id
 98e67ed59e1d1-3b8ba7dd8e0mr3556661a91.50.1797032607983; 
 Fri, 11 Dec 2026 15:43:27 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.43.26
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:43:27 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 37/51] target/microblaze: Convert to
 TCGCPUOps.tlb_fill_align
Date: Sat, 12 Dec 2026 10:41:48 +1100
Message-ID: <20261211234202.2345016-38-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x102d.google.com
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
 target/microblaze/cpu.h    |  7 +++----
 target/microblaze/cpu.c    |  2 +-
 target/microblaze/helper.c | 33 ++++++++++++++++++++-------------
 3 files changed, 24 insertions(+), 18 deletions(-)

diff --git a/target/microblaze/cpu.h b/target/microblaze/cpu.h
index fc2783693e..f714fd3b13 100644
--- a/target/microblaze/cpu.h
+++ b/target/microblaze/cpu.h
@@ -415,10 +415,9 @@ void mb_translate_code(CPUState *cs, TranslationBlock *tb,
 QEMU_BUILD_BUG_ON(MSR_TB_MASK & IFLAGS_TB_MASK);
 
 #if !defined(CONFIG_USER_ONLY)
-bool mb_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                     MMUAccessType access_type, int mmu_idx,
-                     bool probe, uintptr_t retaddr);
-
+bool mb_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out, vaddr address,
+                            MMUAccessType access_type, int mmu_idx,
+                           MemOp memop, int size, bool probe, uintptr_t ra);
 void mb_cpu_transaction_failed(CPUState *cs, hwaddr physaddr, vaddr addr,
                                unsigned size, MMUAccessType access_type,
                                int mmu_idx, MemTxAttrs attrs,
diff --git a/target/microblaze/cpu.c b/target/microblaze/cpu.c
index 6d3f7cdae8..9f530f796f 100644
--- a/target/microblaze/cpu.c
+++ b/target/microblaze/cpu.c
@@ -459,7 +459,7 @@ static const TCGCPUOps mb_tcg_ops = {
     .mmu_index = mb_cpu_mmu_index,
 
 #ifndef CONFIG_USER_ONLY
-    .tlb_fill = mb_cpu_tlb_fill,
+    .tlb_fill_align = mb_cpu_tlb_fill_align,
     .pointer_wrap = cpu_pointer_wrap_uint32,
     .cpu_exec_interrupt = mb_cpu_exec_interrupt,
     .cpu_exec_reset = cpu_reset,
diff --git a/target/microblaze/helper.c b/target/microblaze/helper.c
index 05a90f5ecb..497c2a5c8f 100644
--- a/target/microblaze/helper.c
+++ b/target/microblaze/helper.c
@@ -85,37 +85,44 @@ static bool mb_cpu_access_is_secure(MicroBlazeCPU *cpu,
     }
 }
 
-bool mb_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                     MMUAccessType access_type, int mmu_idx,
-                     bool probe, uintptr_t retaddr)
+bool mb_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out, vaddr address,
+                           MMUAccessType access_type, int mmu_idx,
+                           MemOp memop, int size,
+                           bool probe, uintptr_t retaddr)
 {
     MicroBlazeCPU *cpu = MICROBLAZE_CPU(cs);
     CPUMBState *env = &cpu->env;
     MicroBlazeMMULookup lu;
     unsigned int hit;
-    int prot;
-    MemTxAttrs attrs = {};
 
-    attrs.secure = mb_cpu_access_is_secure(cpu, access_type);
+    if (address & ((1 << memop_alignment_bits(memop)) - 1)) {
+        if (probe) {
+            return false;
+        }
+        mb_cpu_do_unaligned_access(cs, address, access_type, mmu_idx, retaddr);
+    }
+
+    memset(out, 0, sizeof(*out));
+    out->attrs.secure = mb_cpu_access_is_secure(cpu, access_type);
+    out->lg_page_size = TARGET_PAGE_BITS;
 
     if (mmu_idx == MMU_NOMMU_IDX) {
         /* MMU disabled or not available.  */
-        address &= TARGET_PAGE_MASK;
-        prot = PAGE_RWX;
-        tlb_set_page_with_attrs(cs, address, address, attrs, prot, mmu_idx,
-                                TARGET_PAGE_SIZE);
+        out->phys_addr = address;
+        out->prot = PAGE_RWX;
         return true;
     }
 
     hit = mmu_translate(cpu, &lu, address, access_type, mmu_idx);
     if (likely(hit)) {
-        uint32_t vaddr = address & TARGET_PAGE_MASK;
+        uint32_t vaddr = address;
         uint32_t paddr = lu.paddr + vaddr - lu.vaddr;
 
         qemu_log_mask(CPU_LOG_MMU, "MMU map mmu=%d v=%x p=%x prot=%x\n",
                       mmu_idx, vaddr, paddr, lu.prot);
-        tlb_set_page_with_attrs(cs, vaddr, paddr, attrs, lu.prot, mmu_idx,
-                                TARGET_PAGE_SIZE);
+
+        out->phys_addr = paddr;
+        out->prot = lu.prot;
         return true;
     }
 
-- 
2.53.0


