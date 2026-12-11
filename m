Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F60606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ldsLbyhS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAGQ-0004Nq-3d; Fri, 11 Dec 2026 18:42:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAG7-0004KB-1k
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:40 -0500
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAG5-0006YF-9l
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:38 -0500
Received: by mail-pj1-x1032.google.com with SMTP id
 98e67ed59e1d1-3b413997581so805278a91.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032556; x=1797637356; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=LggYDWki2Ja32xYrjPYBJ964RZ6hIJR/WbFsfFuW4vw=;
 b=ldsLbyhSCaneVzLgZ9KVDqLguCW2zjPbaxnTi7EHAyIwYy7fRptJV7p21+q4hs9kCA
 /pQ1L/lFefxRJWic4sq+dfuAAJp6C4joE7YuLky1MgRrgjlWcQXPtSQ+OW13xz9/yTfg
 mbfJRejcGAZDUazT3JpMTDW9M506xaICDqsekpaGfJYLdzIiCfR7e9CIEA/2IC7aOTmB
 wDi+/zXCrgmdu/Malc/gFoctSJWlKBPYOn6scvDahP29PDCls/B6gaXl2yabFgXyY7OS
 0lvodYFoUSGaJUsr0vx4rcTqi+JfQgnkWxh9imLv/SlqWbmwm+txbrXBa2syNWVtpoK8
 wn4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032556; x=1797637356;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=LggYDWki2Ja32xYrjPYBJ964RZ6hIJR/WbFsfFuW4vw=;
 b=TncnsB3ul+TiPdRt8PYigP9tiZON1NVOkjPCbqRREGc/bMOfbMAIjeI1uGDIE5g0nG
 DHcdoffcMODBGqzW/KQ2k8selj32h0xcZvm0K0NR9Pj/9WKV9MHXli36pfVpTUx0h0W3
 QAbxTWx9ZMYp3+wZIsn2gqvhJ7Zbabw30rQeLQv1STkTX/6Xo3xABGWdzz7feBAG6CFS
 JbCYEccGR+idE71nuRXbk/tFvuiqS0xQfVh/vD/vVmn/C1uET9HQClgRwB9vMGggr8is
 EMmujq2rrRSnFXVCu99SfB2wnj/IpDkptt4LF7WblWBFpUchctq7KTPGixg1T2Kzc96D
 ZWlA==
X-Gm-Message-State: AB4q+uEsX95H/k/pbu2c/k6WnfCyw0Q2fINbB3Ed4mGatCnSdnrZFcyG
 dvKxaJ1Ou++Mx6033nFKo87P/2as817Enlrwfg6qx0IWPA1MAu+a4JLeVeuK78GpAGxHoC9xoec
 yV//2
X-Gm-Gg: AZFdTZdaVjewszxny27IuPw7reEXjNEUx4WPrEto14D6HamFQQ+oVDzSRQuogb6nFAw
 H9EIDeEeCLS6AqefQbNl1+ZyaPYEqk84AXiVUaX89zPz+m/mOAUNsTLH7QmWsRrOJHhFHa/AWOz
 09uI01EM464NVLAtkKEaRlUVl2Bn3mDWL64+lGG2qd1KweoBlDUm8eCMBXjsuvdZhYEKc0M6OVE
 3FbvI4EDolJeRH6eoXp5hvlFexX+soOdfqnJ02+Tfa4X/TbhQAfw4TkDhe0kYEPVXILXyW+vewb
 rVM3TtNd7hRNEjJrmQCam76k88Q+aN6cmTmTTObCVOSmthIjglLyia/HfuTXBj7KgseyRWxbClg
 XMZcRLS+DdrmqahDkGIdx/V2VJMpOzHDqcxEbwCQJkn55f7jA8Z0fOQ6aKcHK5sgZdjF7VDJ5Pt
 6WQJyYNI9OF9bTrHTUqg295AZ0TIoBhQsOUyxe0+Qmp4+/Lc2F4QMjaeAhPjlYW7tumelWqj0lL
 F0lhVKS58XquTj0z6elwXjz/t1ayc8WI6QBl2tt4hbeAHSTVRpZJwg8JZLE1h9S//yrLKAzN4gf
 +NIUayMxIYcZhqxiYCDWvTeWM5MYMgSL+Z5M7TQPlrUM/GNRFPczdZO+uOxtjwmZeWaXmsIz
X-Received: by 2002:a17:90b:254b:b0:3b4:c9f8:abce with SMTP id
 98e67ed59e1d1-3b8e06be074mr125371a91.35.1797032555625; 
 Fri, 11 Dec 2026 15:42:35 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.42.33
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:42:34 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 12/51] accel/tcg: Remove IntervalTree entries in
 tlb_flush_range_locked
Date: Sat, 12 Dec 2026 10:41:23 +1100
Message-ID: <20261211234202.2345016-13-richard.henderson@linaro.org>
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

Flush a masked range of pages from the IntervalTree cache.
When the mask is not used there is a redundant comparison,
but that is better than duplicating code at this point.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index e7a3f2066b..6caa28158e 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -282,6 +282,13 @@ static CPUTLBEntryTree *tlbtree_lookup_range(CPUTLBDesc *desc, vaddr s, vaddr l)
     return i ? container_of(i, CPUTLBEntryTree, itree) : NULL;
 }
 
+static CPUTLBEntryTree *tlbtree_lookup_range_next(CPUTLBEntryTree *prev,
+                                                  vaddr s, vaddr l)
+{
+    IntervalTreeNode *i = interval_tree_iter_next(&prev->itree, s, l);
+    return i ? container_of(i, CPUTLBEntryTree, itree) : NULL;
+}
+
 static CPUTLBEntryTree *tlbtree_lookup_addr(CPUTLBDesc *desc, vaddr addr)
 {
     return tlbtree_lookup_range(desc, addr, addr);
@@ -690,6 +697,8 @@ static bool tlb_flush_range_locked(CPUState *cpu, int midx,
     CPUTLBDesc *d = &cpu->neg.tlb.d[midx];
     CPUTLBDescFast *f = cpu_tlb_fast(cpu, midx);
     vaddr mask = MAKE_64BIT_MASK(0, bits);
+    CPUTLBEntryTree *node;
+    vaddr addr_mask, last_mask, last_imask;
 
     /*
      * If @bits is smaller than the tlb size, there may be multiple entries
@@ -722,6 +731,22 @@ static bool tlb_flush_range_locked(CPUState *cpu, int midx,
         vaddr page = addr + i;
         tlb_flush_vtlb_page_mask_locked(cpu, midx, page, mask);
     }
+
+    addr_mask = addr & mask;
+    last_mask = addr_mask + len - 1;
+    last_imask = last_mask | ~mask;
+    node = tlbtree_lookup_range(d, addr_mask, last_imask);
+    while (node) {
+        CPUTLBEntryTree *next =
+            tlbtree_lookup_range_next(node, addr_mask, last_imask);
+        vaddr page_mask = node->itree.start & mask;
+
+        if (page_mask >= addr_mask && page_mask < last_mask) {
+            interval_tree_remove(&node->itree, &d->iroot);
+            g_free(node);
+        }
+        node = next;
+    }
     return false;
 }
 
-- 
2.53.0


