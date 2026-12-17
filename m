Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2488606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kZXqo4C9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe8I3-0001E9-Nb; Thu, 17 Dec 2026 05:00:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xe8I1-0001Dt-O7
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 05:00:45 -0500
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xe8Hv-0004aW-TB
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 05:00:42 -0500
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so411279f8f.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797501636; x=1798106436; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=couv2GzJrY/LcnUhG/87qGBO60LA2R5YLKFd1BYm0oY=;
 b=kZXqo4C96r0q+Ra2wVeoo/rXRv4Hfq1vEsY1Hjnu2WU5eAkJBXgUimkyBkTEyPlm4U
 CUkh3th5QyyjPaLfx/cQrSOz/OZk0DRUQGfcDmwhmIw6DqSLHoyxwSvwONGXc6aC9xQh
 9jvrkhxknSN7AfsrDB0B8JhsS3OIuM2uNThRSpJRDqbVoiDDAwMC+arNvPyklSXNlpa/
 QkNIhjuKnksSkykubPLB4KhD1GIGJuDZCpa0i4v6ERdaSlGDDUTOxsYMBlPxmZGACK1p
 9EB+Wn/Auc99N7u+zLSZgtuvViOa0a4LZIGojeyN4vyC52LHumJNIWTYFg9bV+xgyfc3
 w+dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797501636; x=1798106436;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=couv2GzJrY/LcnUhG/87qGBO60LA2R5YLKFd1BYm0oY=;
 b=1o0sNHWDk1wE+D0vAbGZTO/AnoifBLWwZTZac1yMzflcNAMEwGWvu5HYDcBUjQcoqX
 D3si67cIbIuya00LLc6gFHEXy+JJUcMtSFG9+lYp5yKnXCW/oWgpZwpqO6M0gbcuJpoD
 0LRyGfkjaGBrk54Yp3IvcMwWzFJBBV3kTpeAR0drt3O7ZcFMjqvVcbKd5AMPKucWI8Mw
 6wRQ700vZyBalBpi8VqufnF8DA1daFU/dNqP/UClpGoUpfgdlCPtomYevzWmIdcRGUCd
 62r74sbeMrsvJW1RD99flpdx/fH8nXbqVJ19uMa+D5qI5pEf5v3oEAG3Q2uB0MmA3GRM
 4btA==
X-Gm-Message-State: AB4q+uGNE4ydEOmDIGuVauiMSmIK78/IgU7bfKRX6QR3cVuBoxdQ2G9f
 VNm5FyIS8batmfHzOTrEtyQIyrQ9H0X+cRLE2w3L2K9sbX2LxIkI4pKJRSrAbBZ8iAZ+5t5noxF
 8j54YG5U=
X-Gm-Gg: AZFdTZetsF7gcrapu9SRwqRgyrkR1APuy5d+uWwmdggUEMZyLQUwvGfDVczd3tYluJz
 GK8gr7hHWFyTU2fUuIFYJT8zg3fFMzd+YYcKiwyNFg1+URK+4okhGrFgOaiA8LqT7AOkSl3H4Ks
 YxZXuU6vQdh5SSunZ1KCxtsLJym5Pt62xr/621X2UO7wMQfZDpkmDDeUgBjLog354GoZVLzxL0y
 7JJlb9/WQfBCgWZkjEnmggXfOYlsKWm9l2CGLlQ9Msdt3y9nF03n0yOhHI5sHNqcSsApvR+npHj
 yDD+ciq4mrIqWMcrqtNNv/vCpHqNNewvWSB7pHTZl8ngaVagMXZYGU1oOUU0ylzkCMkc5ZN84Ti
 qC698TSno2cbXUKY1fLvmV499IMjLjbRk2h7NkFMjS6i+8iJRQaky/h1X9FEsht+bSvYEztqAIv
 9Rtyut6LC9ef+AObKRas5SAxczpBtsVQssSDD70oYK/zoGpMcrZS9sUwOFmkgtBLVTzgWJ23Cf/
 OVqVoTXW/9SB438E3oHaV+ZWmxYZoitMf+iIw5O+VfbkSbwhu3Gkyjv1QQwPLLfzuY0udjrsrTi
 yvmEdOVD7zzSoPraJhxMX6FMXucAfrSsq2b4ebHC+o0eVAZTqhQ2aWZmUkbdOrq9vvn/Ils8JRS
 +LKI8n9z9aXIdU9fMlujsBZH4qunawMXZ8yWXRcFNAuOTYeFX0gazMPcOXvXESckrPKdEXLeBgV
 +4peyaN0vFIjwfsMy6qU4xu002z5mA9iETGyObeDXADCBN7lG+QZg=
X-Received: by 2002:a05:6000:607:b0:4a5:b0ea:3f5c with SMTP id
 ffacd0b85a97d-4ec1b30f013mr2529587f8f.2.1797501635600; 
 Thu, 17 Dec 2026 02:00:35 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c327e6asm11908417f8f.35.2026.12.17.02.00.34
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 17 Dec 2026 02:00:35 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH] target/arm: cpregs-gcs: fix GCSPR_EL3 definition
Date: Thu, 17 Dec 2026 11:00:32 +0100
Message-ID: <20261217100032.51736-1-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wr1-x42d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Instead of targeting the EL3 copy of GSPR_ELx, GCSPR_EL3
targeted the EL2 copy.

This doesn't work when the EL3 monitor uses GCS, resulting
in corruption of the EL2 state.

Fixes: d8bf176 ("target/arm: Add GCS cpregs")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5172
Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/cpregs-gcs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/target/arm/cpregs-gcs.c b/target/arm/cpregs-gcs.c
index 9c9ae9cd71..ccf7c7c9dc 100644
--- a/target/arm/cpregs-gcs.c
+++ b/target/arm/cpregs-gcs.c
@@ -121,7 +121,7 @@ static const ARMCPRegInfo gcs_reginfo[] = {
       .opc0 = 3, .opc1 = 6, .crn = 2, .crm = 5, .opc2 = 1,
       .access = PL3_RW, .fgt = FGT_GCSPR_EL3,
       .writefn = gcspr_write,
-      .fieldoffset = offsetof(CPUARMState, cp15.gcspr_el[2]) },
+      .fieldoffset = offsetof(CPUARMState, cp15.gcspr_el[3]) },
 
     { .name = "GCSPUSHM", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 3, .crn = 7, .crm = 7, .opc2 = 0,
-- 
2.54.0 (Apple Git-157)


