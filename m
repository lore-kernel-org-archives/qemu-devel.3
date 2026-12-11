Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E72F5606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SsJ5JuOy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAG2-0004JK-WE; Fri, 11 Dec 2026 18:42:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAFw-0004FN-0h
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:28 -0500
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAFu-0005gD-DE
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:27 -0500
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8e1e3569cf9so684898b3a.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032545; x=1797637345; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=BgnBVqrrFUiusEcw/V2bjqCio/gtFO4+BfgRlPsEb+s=;
 b=SsJ5JuOynlc7msd+PoBCXfrt28DJj3PcHuMY3YXPYMODM6Z+Q2BCG1RgB4ViBokpPr
 DGrCVs4HdJc7rgLq+iVKHwuAL+DyzHb04UXRrl6WpiOWw6bFNCkfDtoPU7pmTDU6cBD3
 qykQieh6TLjuB3PuG5XXrsddNYB6Lji00nEHxiT+kTda4WREjJOw5AE3Fi8RLJwUOrw+
 NwQrNB7uHO4/5B52nqIbAD7/DZWGapYNHxt4eocKmw4zwNmfB/Jt5YLfwjRvCCu2MYOt
 pUXapI1POaRqDXxIwYwMqQHrfFIGAeoZyl2jwVmbGd21KzLUQC0835LzBjRbtqHI+NoF
 Lf0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032545; x=1797637345;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=BgnBVqrrFUiusEcw/V2bjqCio/gtFO4+BfgRlPsEb+s=;
 b=0eYsstjI551rAWVV/m07jhXAs8SQM09Xs1kSmhLwSsv9YbBJYxIqJN3IR5gRt5N/om
 KfnRhe4cvDCy9k/WuxwD5vHcFWf2+nIradE5R3fuou81abIsfoM6MiHv0W7HTw3Knd7E
 7uQNaRPBMqOYhTg3bAhT0bAaTboApV2Tf2mO8GIBa6/Q9797mhg9504OneZn3wQAD1+F
 pNGZEw141QwdcMDWnVdP3gj7UWoy+d47uWyMLkhNg6qRkmS3SNsNVqtbho+kmnt09bet
 gTwd7UOMA8u3y6srDq4kZpzU7K0AcL4sSeyjvFTkR/UaJDcoZes2hy1fVFiyILRu8JBA
 +NHg==
X-Gm-Message-State: AB4q+uFRcMd+xU2qEab06OF4hCmyeA1d+/d1VtY7+Z8WPzpEYls6uxTM
 s5h/dMVc391SQeHBhPcAvBpJB7bOttOpXtYcDGPaiYAfDbJgz4t8S1jiUnDvJpUxTdktMbT6/SS
 mho/n
X-Gm-Gg: AZFdTZc4C2SIxVNio+XnDEo4ZTZaVM02pJE54+IXKbZ68jj4RMxxDCgZgwABAgjpiZc
 IpMh5xrXlB2hEUbiMFCLUkuyuuTkkE5vEtouuq3pw/iNXH/KR56QZi9kadEydicIQBfWSK5b4qf
 OsRTVJFm3LHzNBDaCQCLdnhDNEuyG+/Eoa692o03NtgoRXbiLR8MVDxPg+Mll942aPna1EXSB7a
 2B6W2LxRnxxMYbj2WMDHS7FRYl+di5qsYETCYupZQ317Icz7VRcmZgDhE/Abf2UENiy612rC+jX
 OSgE2dl4u6gCe1HyCagMZgdwEe7HjXvkZZJPmZ+j0Q2DRQRXrAc2Pp0FyMcEByuaf90sRWKabaA
 qU/mKKck/unN/SRkQ8gawOZbvwpAjLWITpCD424m7uiK1/9brcbCDFFoKIQXU3hMlEGhJfVbMGT
 iZXCipAvOYjIH37NmOrrkIEVZ2X422nMLcNfXkMuPvdKs/Fqe5h2NsBLMnDYVzEOCyzt2G7L0Kn
 6gbjaMrdukoUSnkkeWe/hra1ORKrfDOfGr7kOun543EfPOWbU5YeqTZvejBH0ICoQAk4AvZnZa+
 GAv32m3mjZNQmrKVpx2NQTIvV1Hrh0Gx9UszPXyNB4IqwzBxpeVYaOvaLZLP8y3MhZk3ni9i
X-Received: by 2002:a17:90b:58cf:b0:3ae:9944:3bf0 with SMTP id
 98e67ed59e1d1-3b8ba8384f1mr3668642a91.34.1797032544923; 
 Fri, 11 Dec 2026 15:42:24 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.42.23
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:42:24 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 07/51] accel/tcg: Assert bits in range in
 tlb_flush_range_by_mmuidx*
Date: Sat, 12 Dec 2026 10:41:18 +1100
Message-ID: <20261211234202.2345016-8-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::436;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x436.google.com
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

The only target that does not use TARGET_LONG_BITS is Arm, which
only reduces bits based on TBI.  There is no point in handling
odd combinations of parameters.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index a874a06994..65c954ca3b 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -752,20 +752,17 @@ void tlb_flush_range_by_mmuidx(CPUState *cpu, vaddr addr,
                                unsigned bits)
 {
     TLBFlushRangeData d;
+    vaddr tl_bits = target_long_bits();
 
     assert_cpu_is_self_or_stopped(cpu);
     assert(len != 0);
+    assert(bits >= TARGET_PAGE_BITS && bits <= tl_bits);
 
-    /* If no page bits are significant, this devolves to tlb_flush. */
-    if (bits < TARGET_PAGE_BITS) {
-        tlb_flush_by_mmuidx(cpu, idxmap);
-        return;
-    }
     /*
      * If all bits are significant, and len is small,
      * this devolves to tlb_flush_page.
      */
-    if (len <= TARGET_PAGE_SIZE && bits >= target_long_bits()) {
+    if (len <= TARGET_PAGE_SIZE && bits == tl_bits) {
         tlb_flush_page_by_mmuidx(cpu, addr, idxmap);
         return;
     }
@@ -793,19 +790,16 @@ void tlb_flush_range_by_mmuidx_all_cpus_synced(CPUState *src_cpu,
 {
     TLBFlushRangeData d, *p;
     CPUState *dst_cpu;
+    vaddr tl_bits = target_long_bits();
 
     assert(len != 0);
+    assert(bits >= TARGET_PAGE_BITS && bits <= tl_bits);
 
-    /* If no page bits are significant, this devolves to tlb_flush. */
-    if (bits < TARGET_PAGE_BITS) {
-        tlb_flush_by_mmuidx_all_cpus_synced(src_cpu, idxmap);
-        return;
-    }
     /*
      * If all bits are significant, and len is small,
      * this devolves to tlb_flush_page.
      */
-    if (len <= TARGET_PAGE_SIZE && bits >= target_long_bits()) {
+    if (len <= TARGET_PAGE_SIZE && bits == tl_bits) {
         tlb_flush_page_by_mmuidx_all_cpus_synced(src_cpu, addr, idxmap);
         return;
     }
-- 
2.53.0


