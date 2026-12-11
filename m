Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DCA606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GlRhtJY0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAHg-0006Lv-A3; Fri, 11 Dec 2026 18:44:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGS-0004Oi-51
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:03 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGQ-00087R-CM
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:59 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8e0aee413c2so652431b3a.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032577; x=1797637377; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=t4oI4MfZXnV+fSyUUCYppKJNWpDmASu3kDvvc5oiyLs=;
 b=GlRhtJY0pfYZ45F4H1PvrGgIR/5k6b2ADEc12XanVBPTXogMa19e2om+P/uDcaPxei
 Oysnu88HoZNUO6Cdv2M3WawwtfMaD+Y3W5XRMOj2yksvkF+NkDV6UGpgv9umNlghTQ8E
 X7BNd0LVeydYO14JsOzYb/ItPytAjzBOQJr0ZQVhnUXC6MJJ7vMNcbV5dvgtumyz0mu3
 v7x2g5Bcj5m/pKThup610DqpqpdYPyQMuamSiaO6hQwkMJrnddt2JewtHcRU20v5Q17l
 EckGfGhFpmjAQYuxGmXqsuEcRy+xua+uvHSNqSqGp3Ona5g+PgtPepgTBjzhh7GA24tS
 q0Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032577; x=1797637377;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=t4oI4MfZXnV+fSyUUCYppKJNWpDmASu3kDvvc5oiyLs=;
 b=B2rUQ/yzvX1iAlridwbKyqMpH9xcOJxQJb6YEyzewTPWCyyv6wK3TVrTZPETAM2hlW
 PtHHrxtKTll6p4n1p4YL+H1bjHC6xHXzFrfNWapbSy+bN/AFBVFZwY7OVq60v1Ip173N
 W/QI0wWq+v57XODF1pqYtAwUSRkPhUyo5rSCCUOKOvjaI52Eb7z94RN9Muw5QJTTCrYo
 ze2UNZ+QCXAwUMGZ1ftlQX54hTtYOBc+4Fd6dmoFp3uv3T/ARyTNnLfXOOLbPZITFp2n
 RfAV8iH/iafAVe15WsOfmsbAA9mzMctTUsUKuuTFKslMZoUp0WOwic6ZawJarEnFHz5m
 niHw==
X-Gm-Message-State: AB4q+uFrvR0YPdVib4bUMpHP/5ubWr6WhF7ZH0AFW/+0bfECcjQFX03o
 DAdTIwtTX5xLDx2AUgYTajowtsnPji7NPpNiw4aO8WZKuBBniO4NWgB1iRTdzOkmiVR+x6VnwoT
 dWD95
X-Gm-Gg: AZFdTZfskGbQDUX/veCqDzREfZNz4f5S3qlIUIL07vIx3LFUTjFc8KihyXmezuXPZPb
 OatoS/TT9Iy+VQ0IoouowIa6w+sULAl3UhtVP0XCI6RUPxH5QsWob8MVpn3hmq+tyarOtX0oyII
 +ZD88WS106mdAUaue1tm0iOHScI5+tjBACJZOLZF56/8r1bJq0k0naDt/pE/+HVGP8ftvWC26rd
 XJ5lfAJmIESMTSLYvVvCeRO4O2BB1qfrGULDzkxfeqcA8u2JVvDzCe0ULdC0QPF7cMxa4Zn7zom
 e5uKsSCD4qa2w6/0WgumfUHEwIJzQfurRN9DfDzW29DsJquKPWcvjGKQuBM+uZH7xJ1360cCAEb
 E9ZclaYvQ1gUxTN1jmw3IDjw2eroF3hZqEF3+4nB2RSslPlU0uB9OndR3u0eP7ajdhcZy9ziHGQ
 bdiNQYNDDzeXtjhidmRrOVAK4YgrC1qXsFPY5rhAM3DX8tWV64zoiyOmZMXa2ktgfcuuSonALja
 ELkxP17nZMpU5A7YGC1w/xtZTnYwLO3Y1dCRJ/1da7I6XB+9zwnWQTRTNpYvk3+wlpWx5zOfaBe
 FClQlixjY0vqSd7WlDo/s4E7e7fmlh7RL+HinxI4i4VfgnRgOxOQ3mrBfJPAO5obv2nIN5qp
X-Received: by 2002:a17:90b:2f10:b0:3b3:c45e:c715 with SMTP id
 98e67ed59e1d1-3b8e06efd8amr130891a91.50.1797032576810; 
 Fri, 11 Dec 2026 15:42:56 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.42.55
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:42:56 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 22/51] accel/tcg: Preserve tlb flags in tlb_set_compare
Date: Sat, 12 Dec 2026 10:41:33 +1100
Message-ID: <20261211234202.2345016-23-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x432.google.com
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

Before, if !enable, we squashed the entire address comparator to -1.
This works because TLB_INVALID_MASK is set.  It seemed natural, because
the tlb is cleared with memset of 0xff.

With this patch, we retain all of the other TLB_* bits even when
the page is not enabled.  This works because TLB_INVALID_MASK is set.
This will be used in a subsequent patch; the addr_read comparator
contains the flags for pages that are executable but not readable.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index c9dfcadbb0..c08706accd 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -992,15 +992,13 @@ static inline void tlb_set_compare(CPUTLBEntryFull *full, CPUTLBEntry *ent,
                                    vaddr address, int flags,
                                    MMUAccessType access_type, bool enable)
 {
-    if (enable) {
-        address |= flags & TLB_FLAGS_MASK;
-        flags &= TLB_SLOW_FLAGS_MASK;
-        if (flags) {
-            address |= TLB_FORCE_SLOW;
-        }
-    } else {
-        address = -1;
-        flags = 0;
+    if (!enable) {
+        address = TLB_INVALID_MASK;
+    }
+    address |= flags & TLB_FLAGS_MASK;
+    flags &= TLB_SLOW_FLAGS_MASK;
+    if (flags) {
+        address |= TLB_FORCE_SLOW;
     }
     ent->addr_idx[access_type] = address;
     full->slow_flags[access_type] = flags;
-- 
2.53.0


