Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9396A606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dkYZP981
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAHr-0007aO-95; Fri, 11 Dec 2026 18:44:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGx-0004wr-7z
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:36 -0500
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGo-000243-8D
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:30 -0500
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8d9a1df134eso689989b3a.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032600; x=1797637400; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=BfSjQj+FGMq8YBUn5nOchRSHfWmCWxqOXySi8SxS0ic=;
 b=dkYZP981eYdLA0f8SQVq0xGCYeomlXFmq9VbFl4ECsLzRg3VLu3wsV/HWyLXeVI68j
 z5yFBT2DQsedgWeCxKz1w8zfN6KsshR/BlFyw8/vQvCjbnhkzfK6j3fcEKAdftLOFkkq
 A4AUiNgl3fEAK/5ndEIIe7H8FIvuX15c+bMBUchXobRHwOzEe/SDndDiCYe93B+HDwEz
 JrPWR2by91McdDBRpKPYNWvyraoIJrXxgzU+YL8a1glWp1oyWWBUdw7HhIPtV5xfyyC3
 lysCYyzVuvJ2uD0L+Bd9DeKVnhjnOGV+j3nampdmtgiNMKyRn7EqWuEy80a2xMtM1rcj
 rONQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032600; x=1797637400;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=BfSjQj+FGMq8YBUn5nOchRSHfWmCWxqOXySi8SxS0ic=;
 b=KzMwlScYXZ5HF35f6HuqTUbJEiVgQqy5A+ka4vokOqvyUgMWhh9Dq34yqI54kUqZPl
 LRr+mQgqCG1SSGFg6q8tRepbi+6B2bosgcAHHbaHMx7QQCd1RP/aNphmTauFcVDkHf2u
 NLGF3NVywESXkaPNzH5b0HyS6zImSQrQGBASSPQueNEMhgn+Xg3Jv1thx7mQbKsIzgGE
 XFVR+4E0Eb1PGOkylvS1RqrbY3X5NncwSBrhCRujE0X0dIkPuDG4mA8VJeWXqRBYerNT
 8a2sZL7SmSSr6JG5G8Wuh/9UxuO1elZ+J9KVRHPjJ0E1wCAaWzkagMJ33kAf57qK/gnJ
 LMIg==
X-Gm-Message-State: AB4q+uFzCsfi5wDSou7+D7KqwObSgxjWshxaa8VAxCKc06RoUlFWFBbd
 WH0U2fDyxpMyc+ulbqT9Uc3BBRgRzXKzh37BW1dy8zDvge/3STBCuMoKhrRcHGtA9omj3affYYN
 beK+M
X-Gm-Gg: AZFdTZfw77OiJ78e54N9N9rE52ugi1CHB8X/o7rduKV1oTJhg+O1TM1cWoNOhCQc+Jp
 DPmYTR8Pr57wl1QlFyAW4+G+OyOf1ppSY8vTZLeNCICRj35BSIbKzBEPHDvXTlquhPR0qEjR/9V
 Db3czfw9VUBnsOB4JrolmgNhS7betF7G9Of1VfTvlC5I50Szcx5Ugkv/jl5+J8LtiEWSLKr+8Ef
 S7E3Cuie1zMJzxerH5yK77mVvD0Ldgfqnk0yJXth/0Ln7l0jCCaNOpgrdXVeAyu2nq55QjSl4j8
 Lg7K1/rZZdHUHys5Sa042ZIzlKCyERSgBzinKAwVYvme+C4Jv4wJm565UPVAdXnKw/XGJCulAbm
 9wkl0jl782vxIkX6RvKQmVHn/DATyc6uAT+C7Zv9L8j8U9tKWt4IT8SiPjHrZ7+MdRjgwMVr47H
 gARoVICAzrTGemju1hQRb2ON9pWZWjjyhDwkO07u/M6N1y9rbpSBTDmwde2icgueC7TQQJZ9WhS
 YPWxhMpbowz2o96iOO4KLAISTdTkPogq3eekpVYoHSb/MaHakzqHZEP+xzaowsVlihyVSkCPPmK
 gwITYm8E8ZmtAG3omHRhLcVKsdGh0w7AlGBg76hewnG82+4jcKHGAJNqo4TPevlmQ1h+KWWggY9
 gAoPr99gbOcj5H6cEixg=
X-Received: by 2002:a17:90a:e7ca:b0:3ac:a11a:7c7f with SMTP id
 98e67ed59e1d1-3b8e0696d0cmr131360a91.23.1797032599832; 
 Fri, 11 Dec 2026 15:43:19 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.43.18
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:43:19 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 33/51] target/i386: Convert to TCGCPUOps.tlb_fill_align
Date: Sat, 12 Dec 2026 10:41:44 +1100
Message-ID: <20261211234202.2345016-34-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::435;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x435.google.com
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
 target/i386/tcg/helper-tcg.h         |  6 +++---
 target/i386/tcg/system/excp_helper.c | 28 ++++++++++++++++------------
 target/i386/tcg/tcg-cpu.c            |  2 +-
 3 files changed, 20 insertions(+), 16 deletions(-)

diff --git a/target/i386/tcg/helper-tcg.h b/target/i386/tcg/helper-tcg.h
index 4d543556a9..a9c87b3289 100644
--- a/target/i386/tcg/helper-tcg.h
+++ b/target/i386/tcg/helper-tcg.h
@@ -79,9 +79,9 @@ void x86_cpu_record_sigsegv(CPUState *cs, vaddr addr,
 void x86_cpu_record_sigbus(CPUState *cs, vaddr addr,
                            MMUAccessType access_type, uintptr_t ra);
 #else
-bool x86_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                      MMUAccessType access_type, int mmu_idx,
-                      bool probe, uintptr_t retaddr);
+bool x86_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out, vaddr addr,
+                            MMUAccessType access_type, int mmu_idx,
+                            MemOp memop, int size, bool probe, uintptr_t ra);
 G_NORETURN void x86_cpu_do_unaligned_access(CPUState *cs, vaddr vaddr,
                                             MMUAccessType access_type,
                                             int mmu_idx, uintptr_t retaddr);
diff --git a/target/i386/tcg/system/excp_helper.c b/target/i386/tcg/system/excp_helper.c
index 44be98a3c9..b9b97431cd 100644
--- a/target/i386/tcg/system/excp_helper.c
+++ b/target/i386/tcg/system/excp_helper.c
@@ -610,25 +610,29 @@ static bool get_physical_address(CPUX86State *env, vaddr addr,
     return true;
 }
 
-bool x86_cpu_tlb_fill(CPUState *cs, vaddr addr, int size,
-                      MMUAccessType access_type, int mmu_idx,
-                      bool probe, uintptr_t retaddr)
+bool x86_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *full, vaddr addr,
+                            MMUAccessType access_type, int mmu_idx,
+                            MemOp memop, int size, bool probe,
+                            uintptr_t retaddr)
 {
     CPUX86State *env = cpu_env(cs);
     TranslateResult out;
     TranslateFault err;
 
+    if (addr & ((1 << memop_alignment_bits(memop)) - 1)) {
+        if (probe) {
+            return false;
+        }
+        x86_cpu_do_unaligned_access(cs, addr, access_type, mmu_idx, retaddr);
+    }
+
     if (get_physical_address(env, addr, access_type, mmu_idx, &out, &err,
                              retaddr)) {
-        /*
-         * Even if 4MB pages, we map only one 4KB page in the cache to
-         * avoid filling it too fast.
-         */
-        assert(out.prot & (1 << access_type));
-        tlb_set_page_with_attrs(cs, addr & TARGET_PAGE_MASK,
-                                out.paddr & TARGET_PAGE_MASK,
-                                cpu_get_mem_attrs(env),
-                                out.prot, mmu_idx, out.page_size);
+        memset(full, 0, sizeof(*full));
+        full->phys_addr = out.paddr;
+        full->prot = out.prot;
+        full->lg_page_size = ctz32(out.page_size);
+        full->attrs = cpu_get_mem_attrs(env);
         return true;
     }
 
diff --git a/target/i386/tcg/tcg-cpu.c b/target/i386/tcg/tcg-cpu.c
index 167ff7695a..737d6a3d61 100644
--- a/target/i386/tcg/tcg-cpu.c
+++ b/target/i386/tcg/tcg-cpu.c
@@ -179,7 +179,7 @@ const TCGCPUOps x86_tcg_ops = {
     .record_sigsegv = x86_cpu_record_sigsegv,
     .record_sigbus = x86_cpu_record_sigbus,
 #else
-    .tlb_fill = x86_cpu_tlb_fill,
+    .tlb_fill_align = x86_cpu_tlb_fill_align,
     .pointer_wrap = x86_pointer_wrap,
     .do_interrupt = x86_cpu_do_interrupt,
     .poll_during_halt = x86_cpu_poll_during_halt,
-- 
2.53.0


