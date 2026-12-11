Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C791606A325
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:45:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nbtOvFsl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAGg-0004c6-Oe; Fri, 11 Dec 2026 18:43:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGR-0004Oc-Tp
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:03 -0500
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGQ-0007zy-5R
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:59 -0500
Received: by mail-pj1-x1032.google.com with SMTP id
 98e67ed59e1d1-3b487f44ee0so851942a91.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:42:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032575; x=1797637375; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=HqwDuOAoJXWd/p2yGZUc8yvdTczzG/ub4ygyZy3UkQ8=;
 b=nbtOvFslat6+dxDslF6Y2oPERPqLLgbWv62YLL9myGareAYfRH68U17rqMCdfvmNn/
 Ise6i5TfYWFkQUEmiaWUKXAt32Rf9CV9naqHWlx1l/u3iK7ddYoUco+RETPuniMltgYq
 3Z2lGCXFIWTeU/kDXkAjmYKiRKPIXv2RINh6XyxtHlNrUbSSYFZ/BVM5CinJ18mjt1mM
 aXLy5X0q6mGFUH0WgMrG6LgPydsmfWpXQ6A4aaXfZG5dfHwhZ1tWMB3SxIXYC0V7IW76
 giIMUa9qZOeuF+0DL2K6nDN5Hv65JilFc+p3sjsMKgTXQmJ21N2MZ7jETT+2tend6keC
 cGoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032575; x=1797637375;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=HqwDuOAoJXWd/p2yGZUc8yvdTczzG/ub4ygyZy3UkQ8=;
 b=CxfGKIn5QDxJ43cujJuoOVVkt43yMZEJfTwtTjYglRYLOlgJF8+ZmJgcHWSjLJrM54
 yAiMPMYxVORDk0I9fY1WDJLH9RHl4jujacL+2HjvqPTSe0iUHX2a8VDOBM5QlA0B58bh
 hv22l467IlJ+irufvOti3mOVn5VW4LlnYwn211tcMDbPvLoeyzzbHMHhkGGcHde5XVNH
 PdRHnr3gSPWzmNSpDnho1pvkIpV/sCoB3clL5WXrCXzMExDIpA8YdMXex+861mRLX97u
 OONdgRBGU4xBGIzAGClP9qLgfYK0gzPSilSZQdJq50zIp0TBrzHKj92r3T10Xv9cp4xc
 ofig==
X-Gm-Message-State: AB4q+uFDAe9YcdaaXYOTSWjjDWXNIxQjZLJqQb9Jh28iNzkf6gch49ry
 ccaDc5KPV9zhOy6P0fd2f2yWAWkavmrurT1+u3ic/AHfvwc669SgkbUdl3b8GMOB6eFdhd1PCav
 V5Yq6
X-Gm-Gg: AZFdTZf8HpEqpUFA2umdzsIQDMxgheR4LfHHTPd/zhCphXppA0vrkfc+zzr159bWmsU
 eoVQcu94cjaDfXCF8D54xLNJi99rOqhtopfyjkDiGyP0AVNMxiXdfxPIAZ5mQkNbQGxO8HSZgEa
 6ifydzA6EDD6AC3iWIpe0wXdHl1izpsLp5ss961ORIMKA8iY7pgywjq2t1VO8BGwJyKnG5/NVEz
 9p+Vvpuy237E9hkyWq77ZlK9MRFFyN2CFG+6y7OBW7v1a67qhRqXHtrtJKohkOaIk3qG8Rpxa6x
 Fuyktucu8+qSB2IbGmBtLOwUyEKTpy4exd9HsBOAD2mY1GfXjG2n+j4Qo3YHcxqBLhc16PYkoCv
 Lz28bHDGDpxnDd92V8BK2RBAoUmVGujl5TkK5zqH14ec9qqL/yEAxPFAsiW0HvyHkRJfL9Ihwiu
 8z8WA/yvTxeezlv4/9qM+94hVB1eC5SUt5Si7JUIqZBbbHsrfJFwuJjTPM929ehyQLI8ew3hUG9
 9gLv5unfsM1DJ9c0gU6Mc0U1jdcEqBiQp+tEHWo8h0KV68GLxkvzWqVRW1FHzZ548ef1YXkxR2m
 5rEpGOH8uL5D4FuhXl5tEojnq7VXVWixdvRAKKC8+ippIID5HOdXtiRPAz3tdEwpKXCO7ych
X-Received: by 2002:a17:90b:2f04:b0:3b8:95c9:c467 with SMTP id
 98e67ed59e1d1-3b8ba825b91mr3806244a91.42.1797032574840; 
 Fri, 11 Dec 2026 15:42:54 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.42.53
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:42:54 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 21/51] accel/tcg: Check original prot bits for read in
 atomic_mmu_lookup
Date: Sat, 12 Dec 2026 10:41:32 +1100
Message-ID: <20261211234202.2345016-22-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1032;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1032.google.com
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

In the mist before CPUTLBEntryFull existed, we had to be
clever to detect write-only pages.  Now we can directly
test the saved prot bits, which is clearer.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 3f7b78f93e..c9dfcadbb0 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1818,14 +1818,13 @@ static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
             flags &= ~TLB_INVALID_MASK;
         }
     }
+    full = &cpu->neg.tlb.d[mmu_idx].fulltlb[index];
 
     /*
      * Let the guest notice RMW on a write-only page.
      * We have just verified that the page is writable.
-     * Subpage lookups may have left TLB_INVALID_MASK set,
-     * but addr_read will only be -1 if PAGE_READ was unset.
      */
-    if (unlikely(tlbe->addr_read == -1)) {
+    if (unlikely(!(full->prot & PAGE_READ))) {
         tlb_fill_align(cpu, addr, MMU_DATA_LOAD, mmu_idx,
                        0, size, false, retaddr);
         /*
-- 
2.53.0


