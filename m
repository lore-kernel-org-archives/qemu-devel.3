Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA21606A330
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 18:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Jem+FumK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZBGP-0005c3-Ul; Thu, 03 Dec 2026 13:10:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xZBGM-0005b6-FP
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 13:10:35 -0500
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xZBGK-0003em-Sc
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 13:10:34 -0500
Received: by mail-pj1-x102b.google.com with SMTP id
 98e67ed59e1d1-3b487f44ee0so91858a91.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 10:10:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796321431; x=1796926231; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=gvhNGFxO56Yxss+ih7TTeL0CzIEmM2F50kYBIJKmMUE=;
 b=Jem+FumK4c7DUP5/1WCAyBwJS5+wDLzZT9bw9bdgCsgmuurbfbkvq/97R59aaf9kUm
 rGWxVccZaF8ftZk2bk5LvDul/ZLus3LYIpch65ADwV5NeF/j+0fL3tIBvZwLwEPhnYYt
 t8YieeSNgMPodCTe5UmoO0dV1xH9NQhnymGgcJzF2P1kMAdmZVGjk26Wzzq1TIf0FkfH
 Sz+9WE7wMdTo22O0EtSoJkCTBAimOdzt/2doGVyGtlWo6HYXYpfLQLtf0AAvhY9oWMEK
 EX+EKAXUkIGrXO8jX9V7Wz4sX5dyqZu8Ginhs9Z6cN5zkHvwXa34vmSyF01d2tekBvmJ
 ch7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796321431; x=1796926231;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gvhNGFxO56Yxss+ih7TTeL0CzIEmM2F50kYBIJKmMUE=;
 b=GnEcGYHc2FAuMIIRJ24j4vIEhwxrPVondhAEeHSPVRf4bOI5WIgoTQKEb1ikYM6Xoo
 b0tRnrh9miuJDLuGDAfIvn6Vylu5/+UE4eICLAQYnZVzAIIo6BLmzyx8FjO1+XSs49gy
 ylSVKe1uKffKl2Yp5zOA8T+bG95rO3MX5b/rSk9F3hPTH6UB6x6QYVZWydYoCjXiHfkw
 LIJRGGScDTpzLKPKJMrUCD0sGvtaKagq1hmxIO5JsQeK6QhnKDC6JA1kzlAvtmd0kAg/
 LZiUV35UCqrmRXlJqou9XLzA8YfFMVnHEca1CCmENlQUNSREJ0oA1eFl27sz6IHjuzss
 jzzA==
X-Gm-Message-State: APuU4Z+zHaDBa+GIGlspKAPqXrkosPkBHN77a2JThoig1Vr7lZzgg7G+
 YQWdyj5FZiVRzNzjn/O1HJebwNAwVIya7ztMD5JWVaqheK/6aZzxYV2WlLx0ytcTBM2hD/PPyR7
 PCX2B
X-Gm-Gg: AZFdTZdbGfTVKq8N2ElLOIbab3Dxdp+EWVv0pSuhljUx0F2J2C8SIpoBQIwaYiaGHM1
 xqe58vC016eCmhIRgZpSNa1h8lY7LbC4TmkJY6/HZnOaQpptBRCcw/3EF+RUrjkJJuEZ3H5JNxL
 StXgqJrNOGl59JGE/f+WdEPA82KN91zkNqUfM2/dLGEbkfQP0fHnqvbV1f9T2lHlnBlKs1okD9D
 S/YrLyDRQPpkwo8yJeWp04e2uQLMHfs0Rm0+oGDIMI9KCeH1QBHF4pDuONX371GfYAS4SMJHGBd
 wf5QOgylFvNXOoqf4KbGHgycR2bPZzmJshUVguJe7YOIgwfIFLpJdN1Kul7Ogy9g4uLM5T06+wE
 Lnyu7m2Nlmi7LsFvnUHSdc5INYLswqjgoL0k3o1sg0G7e3QDSV5y/6HY7GefMDBPDo4j+LnuWht
 QWwAF8d9rgZheTJZv9ObD6AcPXviIwvUnVlHDJJHDkCxWEXjHUuyoTlSAhCq1Y/L+XunxrW2Pgn
 BHBQoUsqH9JatDelrdpNp9c8sY2Ur3Xt+W9TTXSnlca/oqHcTgqmm3Yn9zyTPOSpH3LrPALLKwf
 Hdo1BWvpUL63KQ1MohNV+bu1HQSfew8bn06Os2jDhpiaxw7gfpJ35Pg6BY2K
X-Received: by 2002:a17:90a:d446:b0:3b5:cef6:12b5 with SMTP id
 98e67ed59e1d1-3b5cef63313mr2504685a91.66.1796321430909; 
 Thu, 03 Dec 2026 10:10:30 -0800 (PST)
Received: from stoup (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c78641bdsm5516907a91.9.2026.12.03.10.10.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 10:10:30 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org,
	qemu-stable@nongnu.org
Subject: [PATCH] target/arm: Clear elements of vertical element load first
Date: Thu,  3 Dec 2026 10:10:29 -0800
Message-ID: <20261203181029.239590-1-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mirror what we do for horizontal loads and clear the lot first,
filling the active elements afterward.  Fixes the clearing of
the tail inactive elements.

Cc: qemu-stable@nongnu.org
Fixes: 7390e0e9ab8 ("target/arm: Implement SME LD1, ST1")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5053
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/arm/tcg/sme_helper.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/target/arm/tcg/sme_helper.c b/target/arm/tcg/sme_helper.c
index 5fb629362b..9bbd18fa1f 100644
--- a/target/arm/tcg/sme_helper.c
+++ b/target/arm/tcg/sme_helper.c
@@ -577,8 +577,8 @@ void sme_ld1(CPUARMState *env, void *za, uint64_t *vg,
 
     if (!vertical) {
         memset(za, 0, reg_max);
-    } else if (reg_off) {
-        clr_fn(za, 0, reg_off);
+    } else {
+        clr_fn(za, 0, reg_max);
     }
 
     set_helper_retaddr(ra);
@@ -588,8 +588,6 @@ void sme_ld1(CPUARMState *env, void *za, uint64_t *vg,
         do {
             if ((pg >> (reg_off & 63)) & 1) {
                 host_fn(za, reg_off, host + reg_off);
-            } else if (vertical) {
-                clr_fn(za, reg_off, esize);
             }
             reg_off += esize;
         } while (reg_off <= reg_last && (reg_off & 63));
@@ -618,8 +616,6 @@ void sme_ld1(CPUARMState *env, void *za, uint64_t *vg,
             do {
                 if ((pg >> (reg_off & 63)) & 1) {
                     host_fn(za, reg_off, host + reg_off);
-                } else if (vertical) {
-                    clr_fn(za, reg_off, esize);
                 }
                 reg_off += esize;
             } while (reg_off & 63);
-- 
2.53.0


