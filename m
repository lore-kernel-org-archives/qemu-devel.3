Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C2E0606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cvWcbsN1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAFu-0004Es-QT; Fri, 11 Dec 2026 18:42:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAFq-0004BP-B0
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:22 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAFl-0005Ta-Ow
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:20 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f037bc348dso12057415ad.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032533; x=1797637333; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=WyNxVkY66lb8sfrWyE7dna22lcDKkaNCqy22sTuRvlA=;
 b=cvWcbsN17XhkHXAxYmwXXoAMVyaY4Qllx2j/aF5D95TYYdazaprxScQPoz4d2YnnZv
 ZuCRzsgtbC3Sx1HjhwH23enMBiKKHDk/D586Uwhc1/Nf6VTEIfyW1Gh8AZ2Y8RStoSPg
 YEZFz205ltAmI5SSp3E0OXC/vcghfeunYiAWAfyiCPNAvMIuXdnMfO+VNu7sUvoFIKaR
 gmiILBFgrGfIbziP4UyhfL+16LyoFsvayMCiC4j217gf9475kNfOdRFkT1ZYlOK4yv5d
 Khz2O90t2tkCCj2tNJQBChQ/+ZQcWYPBDOs5aaBPoPumjKnikKiTwRImzm6ePywrU35G
 Cy9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032533; x=1797637333;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=WyNxVkY66lb8sfrWyE7dna22lcDKkaNCqy22sTuRvlA=;
 b=fDExT50Zaj2dDf2FBDgRB16L6YPcnKzYrHXDm4vFyHd7hO8/kou2PSe7CzThXzKFFw
 iBzncg18LnUvEo8ECLKaB7COPM5ECMztpIKAQFVX6lKx0KS5ZMS3VJw7cEK6wJF4EwNn
 qjhGNAL+Vleyb44gHgNjEn2/IvkUaUlFiMRehfHgmb9fwQYYE25TtmrwWC7w1YUxvdJ2
 fGAocmM0x+uoYqObWrlY3jFn/nUC2hNJiO9gtc/JzB2c+dfAj4U6nydfioUl/B/F/t2O
 B6FzPj/+hEVzdE1zWP3pu8ijg1hw1DSU7L3LifhydQ2UJFewlsT6Ti3GsRDzKJmY29QF
 1BdA==
X-Gm-Message-State: AB4q+uF+sF8AYKoIm+tvNPrOOwtZKBCdXu107d+csPmUdFaf4ImlXBiW
 NeLpbGViwSGo5ddbSch3Yv6lY4LyTBq6TqLB6MRvnRNMs0a6OXs5ZzFn7b8huXBJHEdg2DIDWyk
 PA+oY
X-Gm-Gg: AZFdTZd6dEoa7Xl4LZHi++Kp3M0YgA6H/1dBHmUzAj6STEQkO9/LpURxOj1JnWGPL0E
 BeQiyxqccYHlXEmm0y7Zxw9JBXY3YzCAKzXFks+itJTbzq4XiWpUeY0EjdGpm5y0klNe4p1CVhg
 nviHTcMdupd6wny/bvvDeT/gme3D24QjpKVWp6u8lhrAUkx9ZE00LZvX6y5sWDsJLSEaFVgveu8
 lGLZ9vsWN4JqHNadF02ULQz6WRVjIf7gyXxN0RlJYwaNUBQpWbfFEsqo3LGlNvhY7xKZX0vbXcz
 nsbwKT9QICg1G1mkP3OBCwCem/B1r6DnfiDDBHDw84pq8WeDrPfqeYo1m0jaVvdB92zSP3cEptN
 ZKpWZj8BSJUM5rMK+BLQiErdmoapQM8Tu5FhG5yDihFDD4a2S9MTAjOLQgoiEzx02gIRTwHsZ5M
 Bp6LT0skH93wxCeef8oX48oSoafJaHyG5O2/ws5WaLem3lF6WP3rjf+QWnFPwPUqSQbiV2R/xFb
 wz9Ztew1JCugFeBPi11h/ZdZF/ceYhVFvxC8KWP4AlRBfPW1DgWQQEy8R1JCXhzNZNPHRiTHQmA
 J3ck+uh4sBp9ocddUNYdi3ThyMxyEB9nWjffSTeeiMDT7g/KFGwjPBnYcwps7FMM2i9QgJKz
X-Received: by 2002:a17:90b:3d87:b0:3b5:776f:b4e8 with SMTP id
 98e67ed59e1d1-3b8e06fd3c0mr126169a91.65.1797032532557; 
 Fri, 11 Dec 2026 15:42:12 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.42.10
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:42:11 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 02/51] accel/tcg: Split out tlbfast_flush_locked
Date: Sat, 12 Dec 2026 10:41:13 +1100
Message-ID: <20261211234202.2345016-3-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x62c.google.com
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

We will have a need to flush only the "fast" portion
of the tlb, allowing re-fill from the "full" portion.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index d79eae58df..b56b3f1728 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -255,13 +255,18 @@ static void tlb_mmu_resize_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast,
     }
 }
 
-static void tlb_mmu_flush_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast)
+static void tlbfast_flush_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast)
 {
     desc->n_used_entries = 0;
+    memset(fast->table, -1, sizeof_tlb(fast));
+}
+
+static void tlb_mmu_flush_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast)
+{
+    tlbfast_flush_locked(desc, fast);
     desc->large_page_addr = -1;
     desc->large_page_mask = -1;
     desc->vindex = 0;
-    memset(fast->table, -1, sizeof_tlb(fast));
     memset(desc->vtable, -1, sizeof(desc->vtable));
 }
 
-- 
2.53.0


