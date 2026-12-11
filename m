Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6FBB606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vxSQfTmW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAHe-00069t-99; Fri, 11 Dec 2026 18:44:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGD-0004LP-GD
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:54 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGB-0006yK-Ox
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:44 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f066274caeso10002795ad.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:42:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032562; x=1797637362; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=TPGShzlPH3DrdHrO2eCOv3lX1OgSNCdRrIyCPymSlLs=;
 b=vxSQfTmWVoCr4It9wSpmr46hfF1SGRD+kPUcn6EWEYsewB9tMM0yMThUk0jgBJMkk5
 Tk4CiSowm1CS8aUc/yahdA2jxLOfsFyyRnd/7GAxPn3nmb9Io9I5t7DfSIxlnN96OWLd
 YWsXMFpF1UJplzRygr0cVvl6VAfAsqZqf8/SNUtVSchAWvKMuGbaFEbOW2MvArjpFsXF
 eZadq9b6SI/mtLOvzzwPFpRZ0KjiduBf74sHP7MuPPh9r8n9VyDVbBTKu0fgaMOVmSTL
 y+fSdO/2XZq42WE5ybog40XIW8VRBe6cHJB5cwqhRGlPL7GOG7i65Ult7K29QA6IVuFC
 j/nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032562; x=1797637362;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=TPGShzlPH3DrdHrO2eCOv3lX1OgSNCdRrIyCPymSlLs=;
 b=qt0BmtFRPcfGFs/7yPdDAiYNKwpN6UWAD0PnyoIBq3yGWY7CZEqCf4Rp0mFiA3Q541
 G3yT+3djP2XvOESQJ7fmnVtt7N9t1MPF5J748Ueimo21Unay47hLFewQO6vq3JmyJXf/
 kBJpCCmz4Ld7Xl1x86284Cf2SB/OCV/go0VYkADZ3rk69zQyEdbpmoXHoZRDph00LKzt
 LApbfz57MeycMLjE/C8fVareCWmPVKshMgsrtQJkFFakv8zKQ4Gk7xzM2rZoxKn0IQ0A
 8Oeu35+S+UdwZ3qGqGIw1sueMP1Q1jR+zrSFP9tjaR/w8A61wucsKgZlt/SJl7T6OdPO
 fw4w==
X-Gm-Message-State: AB4q+uFUhPeX1ymalQ0CzY3I0P2ff0ISx7afN1FXh5PoVabFkF/wYam4
 dYlKY6R4WG2bnD10xzwBarW8yPMWoKKh47qOxJHrOmBfFIea+Z1yjbyrluSBWCm/EHiKJOw071g
 vMD79
X-Gm-Gg: AZFdTZc5sKPfHuKlMz8DlvUuwogkEl8jjaE/8CdQCdYz3aAH+vkcxc57orrCPymkWAQ
 ih6pWg3sZ/lettW0QW51xAKU2eJSmDQ0qTNMrhndUROWzVwSV9BLjwclbkOAZ53T+Q0CoicyQrX
 6IkJS5loOpYPkFYgNF7jJBq8DlmQeiBed32ZA20JGigryYK74ntk+JR4rW5/lOPjLxkxU08xqyS
 9/3S3PuFwAtQpSPmoz/tPI3Fv4G2/yYXEADbFCcdLlGZTmCRM3uoCP60QwV3Steq0rWEymby5Dc
 eyczO5F98XZZSezNardgxBk/CzUGm1p2bGjM1J9vkvCOlQduUoHaJnLztnXt+WrMA0B56tdRy8u
 yK0CFSBIT/6MXzeGv2LhqdDpBj4Q24/Kmd+/oykqyRaGQS+/KfKibmmDcLvLgKJ/aiS59D+v0pF
 KqT4xP2uSRm4g1ey1NmfQYkp1smIPvot4b57FnSubunM9r5V4pn0FHwx3u4TSw61NifuEnCC38m
 fGV78IwXsRlCCQHYZ20PiCTryH4CzLkCOU+SjDHkp5yMY0fb6CHNLm50Ii/QR3oYX/zWJ72LYBp
 yDE9d0l5cgf52jx8tZTrnFHXU6GNNCmCvIqKvcUY9mgbBcZmuPq3bC1ZIN5hStzznb/tbayG
X-Received: by 2002:a17:90b:4d05:b0:3b4:12a9:2dc with SMTP id
 98e67ed59e1d1-3b8ba41fccemr3547495a91.8.1797032562214; 
 Fri, 11 Dec 2026 15:42:42 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.42.40
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:42:41 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 15/51] accel/tcg: Use tlb_hit_page in victim_tlb_hit
Date: Sat, 12 Dec 2026 10:41:26 +1100
Message-ID: <20261211234202.2345016-16-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x635.google.com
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

This is clearer than directly comparing the
page address and the comparator.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index f526b24c19..4c0712dd17 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1374,9 +1374,8 @@ static bool victim_tlb_hit(CPUState *cpu, size_t mmu_idx, size_t index,
     assert_cpu_is_self_or_stopped(cpu);
     for (vidx = 0; vidx < CPU_VTLB_SIZE; ++vidx) {
         CPUTLBEntry *vtlb = &cpu->neg.tlb.d[mmu_idx].vtable[vidx];
-        uint64_t cmp = tlb_read_idx(vtlb, access_type);
 
-        if (cmp == page) {
+        if (tlb_hit_page(tlb_read_idx(vtlb, access_type), page)) {
             /* Found entry in victim tlb, swap tlb and iotlb.  */
             CPUTLBEntry tmptlb, *tlb = &cpu_tlb_fast(cpu, mmu_idx)->table[index];
 
-- 
2.53.0


