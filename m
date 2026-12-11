Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C62BE606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ww7BqvPP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAG4-0004JY-4M; Fri, 11 Dec 2026 18:42:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAFy-0004Fy-12
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:31 -0500
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAFw-0005qN-Ex
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:29 -0500
Received: by mail-pg1-x52f.google.com with SMTP id
 41be03b00d2f7-ce19c50af01so729933a12.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032547; x=1797637347; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=lW8sIlV5SNQwo0DajmOihoLVmq61pJPLNNIrv1XE1BU=;
 b=Ww7BqvPP/LgHdBEvjNcBpIH+arikYbbREAIMgf0io34azWdoLf3FDCaUIlVbXYLexO
 OGaoNrNqyopu+noGQB6K30LoaNzkICbZjpm7ycRSWRlft+XNn3QnJzRzF/3dJ5wLWDVN
 azEeRZ3MOuhZ3MCSboHvJ+Dv1whQ4LbVWlk1ih5oDQdCW71QUrIZT+CJY+98whdpLtHD
 ARPCYe8d67Eo+bbdT/z7TjJ8pBDoHrOId5DndUr7i0HzcQeSodCeNvM9Oz+um6xN+Zqk
 HRgQZMVJGMrZQDAoG6wKb9mlg4GrRKmEkc051sgw6MGLU9CUz726+GOTcSRSpc5P1HYh
 wBNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032547; x=1797637347;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=lW8sIlV5SNQwo0DajmOihoLVmq61pJPLNNIrv1XE1BU=;
 b=10QxzdtJIRoQTHGYlwX+foQPJDVFLEoZa+GmxzKcGR8/wbiG5xRUnnW7W3ZwKmZA1K
 pDezrAQ+5ICvqciNo3kSZa9pw3zYh8s8Ep9ylrph61lNO/ZUnfPhRRNzGlc0yrKcghcB
 tYWW+BmgFGkGzvUj+JEd78ReEbJC0NFy/ky2w5i9SygpK57B+8/n2P1MdRuM88YY/iJP
 hLAFJ+12nqWx42vH3vaDgLOHfdEjmZQZHnkO6ceyT45onHv7ickx+j7YNM7+iX6KsTQY
 TWKv35FEvDLpLPJDR7Z7bPLze8aNx48MW619ieUh9685EElaa/MeWxw2eN1trqySt8B6
 Txvg==
X-Gm-Message-State: AB4q+uGmXPLVNlWeooGCP1InygY6HJp3jLdqTYbygKAGjf70f8/irtah
 ZNdY4nOq1AHZ1MOfkCphQ0aRLFdZqp7uwYC3y+APoJXWczZIG3HsLCYi5+ApRVwcmR7IJfLuzzp
 PWDnN
X-Gm-Gg: AZFdTZeVe6j5SiV3VW/43yoVMSe7UXYh1wK8NksHMpz45eV2LK/ltuBNc2di5uNF2qZ
 ky4+4zYI97yk4TkchDwoS7Asyip4exl4DTJ+p2S1n56ByiBRFD1hPf0SUe8Rr1HafQ27gzcl+Dz
 FWN7O6U25EIZteRfk4ToulZUXRWGcTxG6ki8mo8mkA7bpeqJkK379lKH4+OmYGSh9+FZA/22imZ
 UmKUCihWzlKnlGaShEIAfeevWTyEX4f4BrQ1i56kgZuuaUTeD3S0HBsppgx+blDbwMri9vorOfF
 sP7uN3fHUem9pP5+TPGRLAks6D5/TNxXjdOWfWZ8hvfTPyGXrdi4hjDRGooTnvxHp8PMmvRsIe+
 LOxBP4MI6Bj0bbe23Alo0iYj4Vuqi0jW7Mqz/4171kQyAXgpV2gZhxzrX+pQ6VWn+NYITsWqQVa
 iaNoO+hy7xwM1wEkfZG4XAzjWnPQCvzrqq/ZrxP0n2JTRfhOk5r4mloUSB4Ze4EUW0WErlgVwoc
 ma+fmCPYGtdRu90D2FjnjMeifr90IlLEY7yE6J9gqsW8XEbpAe3qdiygV6qmP7NmlsijpRlWWi9
 tPEG5JtSo3/GCeQF/Y/Cku4tSKvjpj8PMoljWw5cgvZdMik5UWcqR5xXN4XcEmsMY7Z9oP3X
X-Received: by 2002:a17:90b:254e:b0:3b8:b7c8:a863 with SMTP id
 98e67ed59e1d1-3b8e06c2a50mr129092a91.53.1797032546961; 
 Fri, 11 Dec 2026 15:42:26 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.42.25
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:42:26 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 08/51] accel/tcg: Flush entire tlb when a masked range wraps
Date: Sat, 12 Dec 2026 10:41:19 +1100
Message-ID: <20261211234202.2345016-9-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52f;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x52f.google.com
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

We expect masked address spaces to be quite large, e.g. 56 bits
for AArch64 top-byte-ignore mode.  We do not expect addr+len to
wrap around, but it is possible with AArch64 guest flush range
instructions.

Convert this unlikely case to a full tlb flush.  This can simplify
the subroutines actually performing the range flush.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 65c954ca3b..817d01ad69 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -766,6 +766,11 @@ void tlb_flush_range_by_mmuidx(CPUState *cpu, vaddr addr,
         tlb_flush_page_by_mmuidx(cpu, addr, idxmap);
         return;
     }
+    /* If addr+len wraps in len bits, fall back to full flush. */
+    if (bits < tl_bits && ((addr ^ (addr + len - 1)) >> bits)) {
+        tlb_flush_by_mmuidx(cpu, idxmap);
+        return;
+    }
 
     /* This should already be page aligned */
     d.addr = addr & TARGET_PAGE_MASK;
@@ -803,6 +808,11 @@ void tlb_flush_range_by_mmuidx_all_cpus_synced(CPUState *src_cpu,
         tlb_flush_page_by_mmuidx_all_cpus_synced(src_cpu, addr, idxmap);
         return;
     }
+    /* If addr+len wraps in len bits, fall back to full flush. */
+    if (bits < tl_bits && ((addr ^ (addr + len - 1)) >> bits)) {
+        tlb_flush_by_mmuidx_all_cpus_synced(src_cpu, idxmap);
+        return;
+    }
 
     /* This should already be page aligned */
     d.addr = addr & TARGET_PAGE_MASK;
-- 
2.53.0


