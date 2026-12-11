Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CBBF606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WXsfkh1m
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAFv-0004F8-W7; Fri, 11 Dec 2026 18:42:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAFt-0004ER-Vd
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:25 -0500
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAFs-0005ay-A1
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:25 -0500
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f04e3bf46dso12424275ad.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:42:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032543; x=1797637343; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6gZpFZXj39RuQ42947x1vy2nUcAWuuCUpGU+ufNAYGo=;
 b=WXsfkh1mZWCRwxVSDuNKPvY4Ok5EHj4HBzezUVrFJ+9LypAPTmnvSAKuv+nVmT5uPE
 jVK9P4yK4cluVwmMQFDxkpA7+8JXcF0EKm4xrUzvLopPwotVj1NJfHEMhBjiGYbwm36D
 EuJ4AYgJQry1Czvo6AC2yJzQDZQnYKTB7ZAogRbsCWTDBuie1sOwQQJeESFeePc/CU3e
 8N9+w24uHzhMxWnWTia6/kis0jojozlGUUTzc4a1RA9/yjyBtssbuXEzFlA2P1E3p8mu
 dRVuqqC0I8VjJKPgpxVJIHnQ0k7OY3F6MNbo0XeGiFWMg1h0nBcmlSGYLtD1citY13EI
 WIgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032543; x=1797637343;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=6gZpFZXj39RuQ42947x1vy2nUcAWuuCUpGU+ufNAYGo=;
 b=HLXJA26fDUCTT5LWTsPgTO+pIF2IvDuWSv3z6DqJo/TXZ8Znk4KgVIE4QO8SnpPBTY
 9LuXdiPJuXP8V/t2eS1ewU+pVNV7vIh6hJuglZpGSXH/QIwt68x4aYGmhVW3vU7Avg7q
 g44Yf8OGZAsro1d8WqVFTXLUNbWZjq0PlVFhNoN8qcY0lrd/tE4+JTtLGY5BE4a731mw
 EPHXO74QweiZzURQisbJXUavejr8r1x6Hm/eDYQy+qxlCL/CQe2voMTakdfeYlSXzPes
 PDh71ICYGYj+bZbNbLqfb0pMtGLWEbIJtoihtNjoVL9V+Jrrk6WGDx2kz8Tr3nW96Te0
 x2vg==
X-Gm-Message-State: AB4q+uE8NdGrqDOv9bD9+948Dnl55cahwHLTAYBh0ikYcO0hRQ7VedGD
 SeIV3WWoQWqSTNG+aWynr1Q8HeAlDcPYvG5rsOrHFIsYZHMoPaSilsjdwDV+hFlrhcteUmtBweG
 XvO45
X-Gm-Gg: AZFdTZdUybmXKbj6INRQafbhcEMKxYDZT8YXCwz+UlOuGtWzBG111N2/Ps3Nv0ixEsw
 7L2f3dzD+x6jwe9RtuomUNyRhOqsj5s4u3Nzfy9ucmw6rDZqrtqHV5TW/mHwVcsGnMOWjV8+b8T
 2F3XQ4jzvQVWP8ttcXnTILaP4DOMDtwVeIYnLYC4ZlnNCeVE2K1pKFEGMLrP5CyfgQhJh+9Khfa
 HGJXI0hJWDLkUgsYXA6eCbXRNxCfoEgtv6cfRNtgHjZe12i+G01JTL0CNlTVa/wHav/C8bUvGtY
 t2+7jYDli+CIb7R0Zy58N9ymHKimAlBCGbNYGPFbBxGl9kU/zcW3CuaTxTHOnmKKb7YvPXtN5WJ
 xagB840QRBftK580Tuqf39jgptnVFWux7VmSJPgj+BVJl7rPV9lDzb2sdnN9qQ/mZa5FOuSMjGo
 7REO75D4yX/erBYN86XRLZUNEUxK77Zi9Y2gR4rMwKUuej9PrwyigKa+QoP0B/9nkpMeVVSaCWt
 r5rXv5/Rgi/db2JEhF1uIivrZ032dyHbn+h0Xmsik+fM7ASbl5gTYmgf+RT+KGSuo0G773JiMpJ
 7J5Dtn7xngnNtQ/a61Y5TyNoZQ5zUUzl/++NUycvN3xbJg0PEVERd50AyLiWQaO7LCQ+qjDr
X-Received: by 2002:a17:90b:590e:b0:3b8:90a5:9005 with SMTP id
 98e67ed59e1d1-3b8ba6956b2mr3487927a91.15.1797032542550; 
 Fri, 11 Dec 2026 15:42:22 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.42.20
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:42:22 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 06/51] accel/tcg: Assert non-zero length in
 tlb_flush_range_by_mmuidx*
Date: Sat, 12 Dec 2026 10:41:17 +1100
Message-ID: <20261211234202.2345016-7-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x62a.google.com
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

Next patches will assume non-zero length.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 714e5dbf4e..a874a06994 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -754,6 +754,7 @@ void tlb_flush_range_by_mmuidx(CPUState *cpu, vaddr addr,
     TLBFlushRangeData d;
 
     assert_cpu_is_self_or_stopped(cpu);
+    assert(len != 0);
 
     /* If no page bits are significant, this devolves to tlb_flush. */
     if (bits < TARGET_PAGE_BITS) {
@@ -793,6 +794,8 @@ void tlb_flush_range_by_mmuidx_all_cpus_synced(CPUState *src_cpu,
     TLBFlushRangeData d, *p;
     CPUState *dst_cpu;
 
+    assert(len != 0);
+
     /* If no page bits are significant, this devolves to tlb_flush. */
     if (bits < TARGET_PAGE_BITS) {
         tlb_flush_by_mmuidx_all_cpus_synced(src_cpu, idxmap);
-- 
2.53.0


