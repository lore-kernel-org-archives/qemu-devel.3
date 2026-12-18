Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A70B606A683
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bYY2E1vP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaUh-0000rL-7U; Fri, 18 Dec 2026 11:07:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUg-0000r4-0w
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:42 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUe-00077B-8y
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:41 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so16209315e9.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610059; x=1798214859; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=bbGeIcjnvbQRKk8ktvHBLy9viziltX2pNtVoIPX5L7w=;
 b=bYY2E1vPNp0uDzHJ8cmmRGH0BJ7WBN3KB2PXkkYwfX64wwF8/WmgVI3/nD6LaFXlzY
 GP06IbkGIpUqI1MOiT6/rXsO3QZ6A8EncilSa8imolnzVieqtitUE9LfMXlN//X2p9RO
 9QpI0NLltLkmUxCy1BbW/KGVH9S3bf8Mtt8XUQn0nzSZr00VeI22KxIvMUl7UY68k1+A
 5RUwZb2nuMZsK+BJKYcFXGoVy28JUQk9AG2TRpD9arrbr2NdFEqG5wdnM4ajaYFT/eWt
 M81nTk/Zr2FsVA5ViGwTTWBtJpPQxnNsRe0HNwoSoeGdbB90B++AGxe8t+ZUrdoZ3UMS
 2y4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610059; x=1798214859;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=bbGeIcjnvbQRKk8ktvHBLy9viziltX2pNtVoIPX5L7w=;
 b=seqY8to2I0R6j1cps1NJa9KUr2OE4YAk1Q4ZXAB0j9ux7JOiXDlKOJrC1Y42KdFhVv
 qfQs9ghA7fLsbOM65HBWZpWpTH/P2Ic6sOAxGnQH+Ys5NlXYotK3apEQkvN2pBU3ob4b
 t2+tTYLZU6U3o9flPDLVYshbeA4pkktTLjz7Wj4p0KfacOLZG76uALmLuZ2RkveIUs57
 XLa+J8wSIvy/DeQZ4jvFqXZjeyXW8D2bNnM16d8eZtxH7t6OECrbWXTaHiTW7doUHrq1
 NKG3nhP7yXgYGubb1OM3ym3EF4F8gJjKjpxxSAGh9yKqM2P+l4d9GPmVEmlkWwVF5OR8
 ZdBA==
X-Gm-Message-State: AB4q+uEXNFJSJwbbmpGhqRu1IS0VTOgtZFqkyrthhy72oKaZZvAZf8n+
 xHMZ2KR/1L0A5i7lZx86J32BU+MOQYyJrfN9+S2+iKboiP0IryWUpJHMu9M+FUcKskXAPUUGFWX
 wyhzN6rQ=
X-Gm-Gg: AZFdTZckQmk/y0+bQOJkfIyw0k9LQXaJfhcYulvUAXfGJSjIwtF3JqkWNADCRrhY3oG
 M+ZSvknpO5aZc5O3tqivhKXwTtxGgo0ybIg/C+bsTVM/LbfFpIBETikg8AVz7dXy15BuXa1pqR7
 edIqrPLPUb4EiIoJrhZmUL/BqjKyzBYIYEkopj0sYssF/MibXFJ/WpM25CYv87Lc1Rm5CVnpmPk
 xwxrkDRXiDU+Q5W2nkVrcD6ohPqYiucNuG3XYznCn22nF+P38eEpHdNB4/M39SOii2KLIHm1pm6
 fpzDyMClar9wZRnHeuSUuSUi1j5fNKzl5cCcsjpxIpRU9MxM8FuArCVZEQqjtcDqt/CtKxVXs/T
 ITfOsxbJCMqnW5zQHZr7VOGb2gMo6FcPjk5qZ+Rc7NgVy8QW+1YcnSOF6LITENAHT2/zJDdglQh
 JqMp2CRd6T8UPT1LX4WFguGcyXRiRo40OFlg6Z/nC5WLDK48rqCfWU4ycBXxhauwl9C/OpZb9Ko
 3elMzSuSUTg7LXPo+RnjUd7ijKadVSHISDFtKVruYFnaCu6hbU3PN2NFNZGNqIEdiLLS2637Lwi
 Q+Vxwm9clipUUsYPCdUBosxXpdkuzI8wVoNVv261GBjkHeqMQAeq0YN9/KuAS/E+sDfx3jxx6tj
 yc4MSzrF5nwWPlGXoWUg5PdQ+jtiRNPqwRSmwMq0L/oX33cB3fJusMHKz8coS4UFl40bSG1fbCJ
 fq
X-Received: by 2002:a05:600c:a0b:b0:4bb:fb24:c500 with SMTP id
 5b1f17b1804b1-4bd9e0cc4fdmr103137205e9.20.1797610058751; 
 Fri, 18 Dec 2026 08:07:38 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.07.38
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:07:38 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 01/42] target/arm: Clear elements of vertical element load first
Date: Fri, 18 Dec 2026 16:06:55 +0000
Message-ID: <20261218160736.656188-2-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x332.google.com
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

From: Richard Henderson <richard.henderson@linaro.org>

Mirror what we do for horizontal loads and clear the lot first,
filling the active elements afterward.  Fixes the clearing of
the tail inactive elements.

Cc: qemu-stable@nongnu.org
Fixes: 7390e0e9ab8 ("target/arm: Implement SME LD1, ST1")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5053
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-id: 20261203181029.239590-1-richard.henderson@linaro.org
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/sme_helper.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/target/arm/tcg/sme_helper.c b/target/arm/tcg/sme_helper.c
index 5fb629362b9..9bbd18fa1fa 100644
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
2.43.0


