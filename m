Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D327606A685
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iv0suw66
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaUk-0000s9-QT; Fri, 18 Dec 2026 11:07:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUh-0000rM-Ci
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:43 -0500
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUf-0007HK-4D
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:43 -0500
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so1737455f8f.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:07:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610060; x=1798214860; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=k3FM3jlUoZjmctjzgTtzJwjx9E2lv09e/My9+fFNGg4=;
 b=iv0suw668Kxsy13cDsC1Y5nDo7h/x/0Ucpme8t5IeTd0FpRGI+gzWv9B+vU3MB2GLN
 5OEocqY9deGT/DaNac5JpU+SigswgooX9fO/99b5NwWBkimnsKUB4k1BiBvfIpm5IS4W
 sIAF9g8P/reYt5r5v0EE2bd7Kotj0eww24AUwAGmJF9Qmo1MTD8m03t4C9Sn853rczF8
 xq0KukwVYUNzfGyj4RkvjhCHEQti4ARGk2f2lau8skCFP2E1ftabYaIYXB0CXGln3SVi
 sgTCWGAUDrQ/Qwdl1dMuQXibPaPqhd9ShGaIUdY0E6xD442qLtXWpRYf5AKlkkkdIqFW
 LfGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610060; x=1798214860;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=k3FM3jlUoZjmctjzgTtzJwjx9E2lv09e/My9+fFNGg4=;
 b=yVpPWv2xa9pJTYZD2pU8x2CQoYEGNJpdef2f6RiNoISmnAlwujyBGN9xIoi8VGQ++U
 2xYlisRGHJg8iXUv41aJXNWytX6UETY1nP8pMtisY2MlbAm7VDc73woES5YKRwMdN3Id
 e7E38SX7QsyAcyzrLGD0DglR2xSTljJYn+dEOqDxrMAwRtCsekJvZWy8WawGye7Zn138
 pcmkaCIDO65sZGvW3dC3Bm7r8p4RMkY2dnBKaRXJBxqojjoR+fpFuwjYQcgmUOWcYO5n
 GJinqRuqXM36upYXZNLRbC7aVKTfBQ/61hr7ycMHO3PBqAQV4XyXz7t5gFS+jRwGHdYD
 mhiA==
X-Gm-Message-State: AB4q+uH+kZ08mz7/Ib5wXU+mdhItYn+V+byeESyvweeVBQ5F7yVmnovP
 Wly9ahpySjUQ5jb7Ku7NIh8Gw5lTQ/2QyqbgFCKV/clYllJN8pCKDpy+i7S1m630/ab9hc5yMTo
 E8gzuM+4=
X-Gm-Gg: AZFdTZeTJM9Ms1MceAou0Kt8nn/yQnCGGMmnJtqb4Lu7Hn4uihElttGBwloRrZLbIO6
 CYkDcPr7VcgO+HV1LfIit6EnpSOc2SxFPYnO+HLFx/y+axobKtG9r0O2IhZWJz+nCrtaUs3BpU1
 XsXCWnKUf2Eq+vOD18Bet6ZhyYWvhesF+YcNsPXZcX1UuLU5BcpABJ/Cku2Loijel6hyrpK2UiL
 Bc7UX1HyWWKys2wAv2RTlAo7QMsYA+4VYSd5o3DfLc9J27ijAOY2ziiy179ubaVThN86oJpADkc
 r7LMhrIw59PVIZHEMlzxj5UTTC5k6nMtYgm0FoyOAe4hLTdzkK+dbg4osoiXGGmmQLqekIMxdjk
 O3d2leAsKKjZqtBipayJLxHQ4Ph1QsvvvJOJVBMFSl9fTiaXb11MvGiHutY/YueuHguC5PLlFiD
 NaX4Oo4gI0jA/RPsvY79tk3n+O+K08umRCY0ACw3+MuFQ61ftxzCRG+PVSNuPw6/h6NtdIRu95O
 Jw02knTzsZmF6GXYdalzrNXkWkSCK062uTJEqMECRc/c/0p21RNk0szBOrzP9NE9L4pIVFGa0LJ
 ILiTnb2XxuSmnjIv5Umhn3ySW7p+8M0F4Wnq7bHVh7OByKyr5WwZXqr7Jy7WJdgxwkIEt83Cbst
 A7i6XhhCI2FzqbNIbZGV8gduuJtnG7sybOt2rfyni+eTgeYaVfabcZXI=
X-Received: by 2002:a05:600c:4685:b0:4bb:ac6c:de67 with SMTP id
 5b1f17b1804b1-4bda5f4d353mr49721105e9.14.1797610059605; 
 Fri, 18 Dec 2026 08:07:39 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.07.38
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:07:38 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 02/42] target/arm: Move TLBI RIPAS2{,
 L}E1OS to tlbirange_reginfo[]
Date: Fri, 18 Dec 2026 16:06:56 +0000
Message-ID: <20261218160736.656188-3-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42a.google.com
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

From: Xudong Zhang <boxzxd@gmail.com>

TLBI RIPAS2E1OS and TLBI RIPAS2LE1OS (and their nXS variants) are
range-based TLB invalidation instructions defined by FEAT_TLBIRANGE,
not FEAT_TLBIOS alone. Placing them in tlbios_reginfo[] exposed them
on CPUs implementing FEAT_TLBIOS without FEAT_TLBIRANGE.

Move both definitions from tlbios_reginfo[] into tlbirange_reginfo[].

Cc: qemu-stable@nongnu.org
Fixes: 7113d618505b ("target/arm: Add support for FEAT_TLBIOS")
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
Message-id: 20261204173325.2007500-2-boxzxd@gmail.com
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/tlb-insns.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/target/arm/tcg/tlb-insns.c b/target/arm/tcg/tlb-insns.c
index b24eb57788b..1ebc73d9314 100644
--- a/target/arm/tcg/tlb-insns.c
+++ b/target/arm/tcg/tlb-insns.c
@@ -1106,10 +1106,16 @@ static const ARMCPRegInfo tlbirange_reginfo[] = {
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 2,
       .access = PL2_W, .type = ARM_CP_NO_RAW | ARM_CP_ADD_TLBI_NXS,
       .writefn = tlbi_aa64_ripas2e1_write },
+    { .name = "TLBI_RIPAS2E1OS", .state = ARM_CP_STATE_AA64,
+      .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 3,
+      .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
     { .name = "TLBI_RIPAS2LE1", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 6,
       .access = PL2_W, .type = ARM_CP_NO_RAW | ARM_CP_ADD_TLBI_NXS,
       .writefn = tlbi_aa64_ripas2e1_write },
+    { .name = "TLBI_RIPAS2LE1OS", .state = ARM_CP_STATE_AA64,
+      .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 7,
+      .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
    { .name = "TLBI_RVAE2OS", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 5, .opc2 = 1,
       .access = PL2_W,
@@ -1220,15 +1226,9 @@ static const ARMCPRegInfo tlbios_reginfo[] = {
     { .name = "TLBI_IPAS2E1OS", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 0,
       .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
-    { .name = "TLBI_RIPAS2E1OS", .state = ARM_CP_STATE_AA64,
-      .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 3,
-      .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
     { .name = "TLBI_IPAS2LE1OS", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 4,
       .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
-    { .name = "TLBI_RIPAS2LE1OS", .state = ARM_CP_STATE_AA64,
-      .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 7,
-      .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
     { .name = "TLBI_ALLE3OS", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 6, .crn = 8, .crm = 1, .opc2 = 0,
       .access = PL3_W, .type = ARM_CP_NO_RAW | ARM_CP_ADD_TLBI_NXS,
-- 
2.43.0


