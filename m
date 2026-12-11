Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F36B606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LStcHM+P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAKC-0007Tj-VC; Fri, 11 Dec 2026 18:46:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAK7-0007KZ-LH
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:46:47 -0500
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAK5-0001OQ-DH
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:46:47 -0500
Received: by mail-pj1-x102b.google.com with SMTP id
 98e67ed59e1d1-3b54096b2d0so985144a91.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032804; x=1797637604; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=lNnLo/dPZ9leEoe+EgyitHFwRztOqwnvaQWjWJ/Yt1g=;
 b=LStcHM+P+CP+D3u2EDmFLv5P7n5uicgHpvzWvPwbIGJd9oHVHIBPjQUqoGGc3Bd+DX
 aAEg05h834+gNSKZYav5x0U8+Skx6PFb7/KdoDdhgwvHGMW/b/6EkwtnZrOfjuLZL3Kt
 FCIleADXnbTCoN/IFT/atn5/CMTsroyacEyvzCcmKSvlp10Y9wJZr44TgeqQovf+UcWp
 SaEUKHe6HTEIim1JJ3qAlzZG6LWxN3hdNRkYX9X3wBJGO/3sc0DO1wFhnCpbtIoP554u
 zBtpdgU4aauX2eXgksSfTaGUK/6TmsyGgcByh9OoLsiQ5xE8YkHVYpWUlfQuvqEFkXCI
 B8nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032804; x=1797637604;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=lNnLo/dPZ9leEoe+EgyitHFwRztOqwnvaQWjWJ/Yt1g=;
 b=vJtRFJ9onWWHNVBI3+9lZPSR3YPiA30ZSBry4hBMPObwbqxSHS3pJ1+GIXMmO50gCy
 sw1F8oKn2OLgO3h2Mim0c75wdraIqsyK5iRbb3cr+WAztBOG199usTHWB1WkDN018e0o
 ffeK96ma6HwcoBdFTqklfCtuOTvQsjZhbKMAlCoC0C8w9ua6+w6hXmUeF9m/4EX8/44G
 iBeBfo9qbFwDC+e3e3sxjnSPOPBCRMJTwdk29Vw21+E4O2JKloW/h8kPq/igjdZIQeMS
 vlhUeF0yvGnLxpvqkTg6H1L8xrrWtdhZMEZzc5hdbrjDwqBpn1TG47VP4Tp4aVq466zd
 9J8Q==
X-Gm-Message-State: AB4q+uFA6eXrw1eswHloE2PyfnXpcB2cHBI6ILbjLNREZAuv/JuWA6i5
 lmsh6Rrqjj/P6xperw/br9MShoBBrwGm09h/hk0Ypy3B+iHf2gurdfyheLMfaP2ejZd8Qir3gRD
 s45xG
X-Gm-Gg: AZFdTZcSbqFU5aPQTi3b0Kb/jm2kElE3mUf8Kt9QeV7QJzSNv4kUhN+/t9z20hhyahQ
 nd2W9TfJ43RpGUNqz6XPUMhG1v/+0coTUhaTP4bJ9l/XvEHMrr/1RBaBA+4sGC6GHqiOSTDaIPZ
 a/BZ4QMYB7LCZEBo0sc3YL4TkGdnDzp0uISZnX7pIud7LaLEn7NolBNAkHfukT/jShGwb2LAaNN
 ropeZ9JqeUsGnPJMoAUExGUnWJySnewKFm09E0TPEcZmOaUo8ly/SDHnzz6F4EBjzBtZMt0lAYP
 ZV5VHKgqgtclUkEAvto1CW6c6faCQUqBLoqhyip7IBl17FEz3ZRurDdqxde3MSnWMqOBBQmM7rh
 z0ZKvMAB1ggeCEMoR3hwozdEbtkwjT3W3LCHUYxBvxTusTBhpjHNLx/R/DLd9DzkjqtipbRWtU3
 u+R9Cgv0SjtRhj8GB30wHDbN0HcbBPQn8FfbAgjYUr+rCE2KMINre1FI7QBEeXug3jhgvvUoh/2
 VQApm+vCdjPJtFRmJwllhzJN9C6PxpJigxmxumwxjBtXX9BbFycZnhhFgXhTrEwf4ZA7iL6LnzT
 gL9Mt7nuuJTvm6G66CPHc9lIojPKSwdGc+xgzY3pV5st/BIhkv68zRCxAmhpPTMKBeq4EXwYtQ=
 =
X-Received: by 2002:a17:90b:518f:b0:3b8:b73b:7333 with SMTP id
 98e67ed59e1d1-3b8ba80b81bmr3666161a91.54.1797032803904; 
 Fri, 11 Dec 2026 15:46:43 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4c2b03sm5791545a91.8.2026.12.11.15.46.41
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:46:43 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 42/51] target/rx: Convert to TCGCPUOps.tlb_fill_align
Date: Sat, 12 Dec 2026 10:41:53 +1100
Message-ID: <20261211234202.2345016-43-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x102b.google.com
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
 target/rx/cpu.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/target/rx/cpu.c b/target/rx/cpu.c
index c35a98f7ce..cf861eeb1d 100644
--- a/target/rx/cpu.c
+++ b/target/rx/cpu.c
@@ -185,16 +185,19 @@ static void rx_cpu_disas_set_info(const CPUState *cpu, disassemble_info *info)
     info->print_insn = print_insn_rx;
 }
 
-static bool rx_cpu_tlb_fill(CPUState *cs, vaddr addr, int size,
-                            MMUAccessType access_type, int mmu_idx,
-                            bool probe, uintptr_t retaddr)
+static bool rx_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                                  vaddr addr, MMUAccessType access_type,
+                                  int mmu_idx, MemOp memop, int size,
+                                  bool probe, uintptr_t retaddr)
 {
-    uint32_t address, physical, prot;
+    /* TODO: alignment faults not currently handled. */
 
     /* Linear mapping */
-    address = physical = addr & TARGET_PAGE_MASK;
-    prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
-    tlb_set_page(cs, address, physical, prot, mmu_idx, TARGET_PAGE_SIZE);
+    memset(out, 0, sizeof(*out));
+    out->phys_addr = addr;
+    out->prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
+    out->lg_page_size = TARGET_PAGE_BITS;
+    out->attrs = MEMTXATTRS_UNSPECIFIED;
     return true;
 }
 
@@ -223,7 +226,7 @@ static const TCGCPUOps rx_tcg_ops = {
     .synchronize_from_tb = rx_cpu_synchronize_from_tb,
     .restore_state_to_opc = rx_restore_state_to_opc,
     .mmu_index = rx_cpu_mmu_index,
-    .tlb_fill = rx_cpu_tlb_fill,
+    .tlb_fill_align = rx_cpu_tlb_fill_align,
     .pointer_wrap = cpu_pointer_wrap_uint32,
 
     .cpu_exec_interrupt = rx_cpu_exec_interrupt,
-- 
2.53.0


