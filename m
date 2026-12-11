Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A47606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s0tr2x6g
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAFu-0004Em-BW; Fri, 11 Dec 2026 18:42:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAFr-0004C2-Ar
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:24 -0500
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAFp-0005U2-CI
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:23 -0500
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b40f4d4b5dso657306a91.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:42:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032535; x=1797637335; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=2CCXYkGlorhs6ymuNz08gm6fpCmWUZu5FhVkfes3zyc=;
 b=s0tr2x6g1sQNDLHikrFRHwQ4T3WTqRF+qs9SHFPgNpHgz/p4WdtbidoPKgLr+WuFu9
 YzksJYXlDBCr8Nzzu78eqejyI4fuG3qphQeg0reUUiRWvGQn7RrtXgSYlw7SVhqQYVby
 zfxddpqEkO310MuseR55wHzIdtAmDaPusbZcAQ6XbEuXzdxXsQstQ4GZH24oeUCkGOI2
 jc9Bn6mtSrpcHCjE0c6RCVVwM2wiLgr/JAp4feLqYeUNnN1jNmkcqObY9aDznEmbe5gH
 RRBmPOgQcfbDABe9hTmKbp+Di9ITk2m41wkcYmDWkB6AciFuTadUzXoP9XefPexjYIc8
 G2tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032535; x=1797637335;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=2CCXYkGlorhs6ymuNz08gm6fpCmWUZu5FhVkfes3zyc=;
 b=O5LIYiukvL5TRxaAPW6cM8gJIqUjSt0DIPW/GD90H/5s1Fhhz9HJoulV/QpCUPlCfx
 jMkYzFOL/dY0jLYKm+jy77+0JRmDDLYI/haDPY0VndwPIzy1AlDT75PHjYpSTR5xwCr+
 wHHce+aMkytEbfxnRRf1sug/jQt46zyNG6t78X9DRT+LS0xg/mdo6VHPxSne+Hc0Quof
 cO4rRIR6a34bzDLgOLRj/1/r5m7So62VzcnaOt+EFoWHSdx8TpiwhN+Lm9ZzM5ZehVLW
 cqntfk1BQ2BDb3HBR40xUlofM7phqGosknTxk8Z94X/ldQkW5EfOZJsJinwdJqKmX4IN
 5CJg==
X-Gm-Message-State: AB4q+uGOOIBXVKMvekZ2MSvdbyupX7VpGsOHOM2Uiu3c+034tez3LzdM
 KSli9kNOoH+tf16XJejH6AaK+NObe0tWs9VZ2n9kzRpNvkQ0li2eh6b2TN3XTrwqjAXO3hbIauD
 0f7Ns
X-Gm-Gg: AZFdTZfKP1g89blnQrzc1t98hvJO1Hi6LpU0QaAsNSYRD3W+xNRAMA7GWydaX755yul
 5y2xQkxubuVtJI50NtYXvfttUQWr7MPPIEyk3eQlfCyI2uPpkhF61dAo/LiyK+yOshIFcDVJWs/
 cqJxJmB8KBj6bbPvbyiv91W4FB2/k8e/s176dCRvQqSJs6aazjXmDEhWs1jurAlJZHKvNrqEj2P
 6t4KZNbecbhF7HbIUp/1ga3s4Wr19ysv3EgyW/q3y6zlWMkH8tZrPIGmwBKhHnVkVJ77ZM4XhCV
 MxFidhc6qYpGdxxdSj5WQhfPLqHuVoKMML2wwn/pTlM1H+BJZjbB3WOcK9hns6VlkLUIA7gkaz0
 3VBkqc7Es7PKfNr+a3lO3b7SgQfzRF99vcOly7qqO/pBoR1nrkJrwR3TAZW1tLG8uV8bT4uWgJ/
 gNHFfwBDL4QetQ/xS2SkMWcagYut9cP/FWWN5W7VUEaWclXfy/g6yI4QEMIqXWZDFDWEH34kvZV
 xaZod2IL3sCGiDtb9j7iTqWmQpFwkWG9K5M174qrTIcFpG+E6fPjlRmQBytNtKVBhY3fl3OE1E2
 CRdehMSbthkJT4fVleexDsoZl5jcEfKrcaj/h+0GbAENjRwvj8HJAkHAro5X5X2q37Go27hW
X-Received: by 2002:a17:90b:528a:b0:3a8:545a:9e87 with SMTP id
 98e67ed59e1d1-3b8ba7ea0ccmr3456393a91.15.1797032534567; 
 Fri, 11 Dec 2026 15:42:14 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.42.13
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:42:14 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 03/51] accel/tcg: Split out tlbfast_{index,entry}
Date: Sat, 12 Dec 2026 10:41:14 +1100
Message-ID: <20261211234202.2345016-4-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1030.google.com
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

Often we already have the CPUTLBDescFast structure pointer.
Allows future code simplification.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index b56b3f1728..71417fc640 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -102,20 +102,28 @@ static inline uint64_t tlb_addr_write(const CPUTLBEntry *entry)
     return tlb_read_idx(entry, MMU_DATA_STORE);
 }
 
+static inline uintptr_t tlbfast_index(CPUTLBDescFast *fast, vaddr addr)
+{
+    return (addr >> TARGET_PAGE_BITS) & (fast->mask >> CPU_TLB_ENTRY_BITS);
+}
+
+static inline CPUTLBEntry *tlbfast_entry(CPUTLBDescFast *fast, vaddr addr)
+{
+    return fast->table + tlbfast_index(fast, addr);
+}
+
 /* Find the TLB index corresponding to the mmu_idx + address pair.  */
 static inline uintptr_t tlb_index(CPUState *cpu, uintptr_t mmu_idx,
                                   vaddr addr)
 {
-    uintptr_t size_mask = cpu_tlb_fast(cpu, mmu_idx)->mask >> CPU_TLB_ENTRY_BITS;
-
-    return (addr >> TARGET_PAGE_BITS) & size_mask;
+    return tlbfast_index(cpu_tlb_fast(cpu, mmu_idx), addr);
 }
 
 /* Find the TLB entry corresponding to the mmu_idx + address pair.  */
 static inline CPUTLBEntry *tlb_entry(CPUState *cpu, uintptr_t mmu_idx,
                                      vaddr addr)
 {
-    return &cpu_tlb_fast(cpu, mmu_idx)->table[tlb_index(cpu, mmu_idx, addr)];
+    return tlbfast_entry(cpu_tlb_fast(cpu, mmu_idx), addr);
 }
 
 static void tlb_window_reset(CPUTLBDesc *desc, int64_t ns,
-- 
2.53.0


