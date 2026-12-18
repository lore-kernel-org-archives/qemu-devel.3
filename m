Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E2B9606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pMdXpB/S
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaVh-0001r0-LS; Fri, 18 Dec 2026 11:08:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaVK-00012s-SS
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:24 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaVH-0002VI-78
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:22 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bc39f8eb98so15487755e9.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610096; x=1798214896; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=lD6NOKWB6N0K6v9Tch+CI3O5vS7UMwa6G6/FTb3i/d0=;
 b=pMdXpB/SVO9+e++su3tpD5mfhHGKsV5lYX8cXurpwzDNKkzDxEPxx43zKgMXA/wOfq
 5MWrWaE0/VePEI2OwbwUD9bPh7OEXobpqj/tW7Xzywtrm/xV2j4QFcVD4Y5rsmdLU3/R
 +NrY7QjBpkXuD1+27StkGs3V/OhevHqNOSuNhMPJpcg8uYqjGRR120LMIS2tRDkeTwsQ
 v1bfE4b3ltTmPj81k3o3TaGF2rMeOO3NWj6HEHeEcvwRgzdr+Z9ydJCqQw5s4Ruzew2E
 hx2JgNtyykOjTAh83taL0z4YHe+Fo5TNZfUEfhVX3Yz+MaUoC/BXjwhACkaT857wNqFn
 B5XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610096; x=1798214896;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=lD6NOKWB6N0K6v9Tch+CI3O5vS7UMwa6G6/FTb3i/d0=;
 b=lON3T8wEaKr5dWcxQ//bYjxc+GcZPPVeuKouz5XhhyTifLCZUjuOE7+MMDEziZfEMM
 wwgd9liHBq2Qyt+CSmcU13732Bmp0fXiNV8bI5s0lUdoU7g5G+HrYvQLs6ljFW2GzafW
 2gPbDaQR6CYa75CeGxf0zkfhMTyyU8dMq8PgF5wVZlBXAe/0pqOt9SqlQtL7VlSpmUxn
 gk8UTjOwdYfWDwij+k6DhlcuBk/HAhBXYqE9uMane9A4jzCZeV7r9NLhFGo1IxyRgOsL
 DOBOnXfdmQR/vDaE7MkI/wX/eEnNsCaYAObFshHc//lBvobmNdYheuozoNY6QhqHfpr+
 WFQg==
X-Gm-Message-State: AB4q+uGUJ0gw/8lqzeq6KSU/fcHrPpVT4KQm7xuR/o/6i6XIHileCseR
 /sRkVUnkhrZaIrD6k9aTvVi4/ZWIXRM+jkWWB6SmOCw5OOFR9j/esDNPDZjK1bLRrKAu0ujdn68
 tRC7hqT8=
X-Gm-Gg: AZFdTZerPAxfvEet4z/9RJJqAxhaAuOHYsZ24W0PPquW7CDqM9GCdVGejSQw4KrviWF
 539G6LFd5Mx+mP9riABdVQPXXiDvj87RdTv+R6fe47P9A4GrgxnBoOPkVrmMvPiF3zCSCNU0OBq
 MrPnsqcv9Py8mVz0UErhSR9fd+ik0CmnhMDmIcM4ON2Em7KeoCQdVBg0Gj6esbRLUoPusa7hmgD
 8I9DddRuywYk7NFbaAiAr5bHBMGRu10iJoxoO03uVspzkwve2FeL/dYiKKHGq3rqQGaZV99OWTO
 Jp9dTaa+WTbL4a0J+d3mLU1qJXWfWRGL7iUVqGlmTcM6E4z8lxwPPsA174Pwi/y+fGNGwz77bxp
 WV0bTkg+wgb77APfBFXUsbJN3e3UOONBg69wKt3Q1fGN6DKBKtkgbMb2O6rRXjHFsOkGOa7P8+T
 c2Ww9HmQP2E8AsqkXS6enumUo3O9JP9yq9drenWBqzmYV9Lu3y0n8ZPF69i+tSvY+M3+ylNbNL7
 gGN13r3Stfm1EJv3vXrt2bBnQ0hOaE3dg59Kg7fTa/rq805EYe0rA9Juiv325Y1z6JIIKqD1UwW
 20SNmaKBk1nIfXfdceNX1MHhsRY2Hds/MnQ6QiC6z6Bi1rFAF51oHQSRd9NNOtQlWklaeJOO+Np
 PFkEFNJJpp+j4NGbXnFbJJxRsZXGBhSmUubGLTlzH32fNNz2wsegBkGc=
X-Received: by 2002:a05:600c:4e93:b0:4bd:972f:d350 with SMTP id
 5b1f17b1804b1-4bd9e0ad2f1mr107622675e9.8.1797610095905; 
 Fri, 18 Dec 2026 08:08:15 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.08.15
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:08:15 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 40/42] hw/intc/arm_gicv3_redist: Fix LPI bounds check in
 gicv3_redist_mov_lpi()
Date: Fri, 18 Dec 2026 16:07:34 +0000
Message-ID: <20261218160736.656188-41-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x32f.google.com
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Zhang <q1969730106@gmail.com>

In gicv3_redist_mov_lpi(), pendt_size is computed as 1ULL << (idbits + 1),
which is the number of INTIDs (bits in the pending table), not bytes.
Checking (irq / 8) >= pendt_size therefore allows INTIDs up to 8x past the
end of the LPI pending table, and there is no lower-bound check against
GICV3_LPI_INTID_START (which also catches negative irq values).

Reject INTIDs below GICV3_LPI_INTID_START or >= pendt_size, matching
gicv3_redist_process_lpi().

Cc: qemu-stable@nongnu.org
Fixes: 961b4912c133 ("hw/intc/arm_gicv3_its: Implement MOVI")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5121
Signed-off-by: Wei Zhang <q1969730106@gmail.com>
Message-id: 20261217163316.393513-1-q1969730106@gmail.com
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv3_redist.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/intc/arm_gicv3_redist.c b/hw/intc/arm_gicv3_redist.c
index 9a572636af5..96cac307627 100644
--- a/hw/intc/arm_gicv3_redist.c
+++ b/hw/intc/arm_gicv3_redist.c
@@ -953,7 +953,7 @@ void gicv3_redist_mov_lpi(GICv3CPUState *src, GICv3CPUState *dest, int irq)
                  idbits);
 
     pendt_size = 1ULL << (idbits + 1);
-    if ((irq / 8) >= pendt_size) {
+    if (irq < GICV3_LPI_INTID_START || (uint32_t)irq >= pendt_size) {
         return;
     }
 
-- 
2.43.0


