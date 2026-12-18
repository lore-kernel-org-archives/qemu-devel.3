Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D34606A338
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=S9ERSfV0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaUm-0000sL-Ev; Fri, 18 Dec 2026 11:07:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUi-0000rm-2R
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:44 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUf-0007Ob-UQ
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:43 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so16209555e9.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:07:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610060; x=1798214860; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=44dX9XXfJJdheHOTvbMmCccc0u/GklOLwO57h0gMw9o=;
 b=S9ERSfV07smIT3PKSjcIETi8D0TuInrFfdduZeZZHdYLQwLp4V7OEMPYe0D05X2bMg
 pGKywjDx+pKfmp2lKadeYJZ7As9KQTGxXv+Wt1Tab6o2oriR7czbahqf73D89FfUct2k
 PlalYEw90bJcXUIs/0gQZHmjevFkJpHzPcZABKwT0hy6GnqmCqb+80sAUQ6DMmKKkYZA
 OszvbfxXQqgi6pkhFXUGgB3PG4KG8iEFrmdwnWuQK3fpZ+4uMui/MZKDKuPplLFvoU4k
 OXIyjUj9wtWY2/8Sk+EkQP/I70UsT1nkjZ4Hs4b2D9QaFyCk1UHrX1mqnIlbTAkP4Pey
 qCJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610060; x=1798214860;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=44dX9XXfJJdheHOTvbMmCccc0u/GklOLwO57h0gMw9o=;
 b=jAfHEjVddPucBe9Q88yPy+QNvc825zCIKwFOpnSKNyl8Xxw3Nb41j5LfTuJ25jcnjf
 Ugx0/KKMYQ4u0ytqNKVN7AstdIP+nYwSLScbjwsg/mZcS8sWlng/2cO/bzRuAjx++Cqe
 qf1510LmMjutfAZWvLln4x5x4Z64JxlswBbguaQgoJQBe1RB3fln/1VmHc6whCUy6UGA
 wGvPoxqQ31PVsSut/lVh1E5l/G322UKXH9WwMEVAxccEGUXUGP5FM6OkrG5abuYYdDzW
 vCZpSOOhmBBmWMlDwVJSE6GkUVDJDcINQKS/B7e0ADr5Sb2T1MLt5PMmzFnsMInXXW07
 rhBg==
X-Gm-Message-State: AB4q+uHzcOdhR0+FM082PoVttyIXto555tZr+KlPArCitDp0ZF1/Q5hi
 yhZBcCBJvNkZDZnV7efSgDBQ213BOC3AOiD9D13sWwwUwl3IKo6dGgt7r2jQb0xhzl6uJD12TCQ
 LPZ2sqqg=
X-Gm-Gg: AZFdTZeWgKnT6iiSzVbCVpTnFCye/0KkRbCZ+szhMYon7BLntYyPVeTWHbQiXRkSPuN
 l3ktTo+6EGpNacHoMJVSyL7UY5D0/6TFddd0PjdQR193XAL4RIDDTuu4l9/E0pPt67ilOS3DfW6
 naVqtYoAJwAdmcSxOWzCs1D3Z9iEp8XJlRVzBxW7jBomi/56AEuWNjW9TPPD7PrRSbnE0iXNgQq
 njIYbv51EMDcF2mkMRims3eBOKpzM4AscfM7TikEqPRmXe0PR5EEAShj52GmpYy2HC2sFrHWD7n
 ZGmSfjG85hAgiG2oPmsf/YgPptLYfdjnzD1SWRlqGy+IX1NLio75I9PM+wk31o30jsNYKLxV0J3
 GeAn4taL3VpAhXHMxkG8GXHF4HBvD5AOpMMlmncIuAP2+jrORpKwE/TP9cjSUtagVrkuRB+d/lf
 1IKRgkAMySw8uUVlU90cRv6QV4Wh7REVUToIPjzPhV2T5GCNXskQF+HN0GjNMkkf8ynWAl/vlbe
 ebQUcCuHzE4/llI8xWnQyo1iA8gSRAlqSaX1mfBJwvzZRTx3UFTv2NywuVNdXOUMdzsfyN68110
 wrO34gX4xIHVhnWCGcDmes98viFMS8TjAAbWJ3MJLKI3VrV5XH0v1HgMEy+/TiCQM0sH0MingIr
 7YIykN7K9se52VSqILYywJKNV2R39wcTVWNvQpxlCFA7UID1FHr+88vM=
X-Received: by 2002:a05:600c:4e54:b0:4bc:23ab:9b84 with SMTP id
 5b1f17b1804b1-4bd9e0bbae2mr101273995e9.16.1797610060463; 
 Fri, 18 Dec 2026 08:07:40 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.07.39
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:07:39 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 03/42] target/arm: Implement Outer-Shareable Stage-2 IPA TLBI
 instructions
Date: Fri, 18 Dec 2026 16:06:57 +0000
Message-ID: <20261218160736.656188-4-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x336.google.com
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

From: Xudong Zhang <boxzxd@gmail.com>

Commit 575a94af3c11 ("target/arm: Move ARMMMUIdx_Stage2 to a real tlb
mmu_idx") wired up the non-shareable and Inner-Shareable Stage-2 IPA
TLBI instructions to invalidate ARMMMUIdx_Stage2 / ARMMMUIdx_Stage2_S,
but left the four Outer-Shareable variants (TLBI IPAS2E1OS,
TLBI IPAS2LE1OS, TLBI RIPAS2E1OS, and TLBI RIPAS2LE1OS, plus their nXS
variants) as ARM_CP_NOP.

Wire them to tlbi_aa64_ipas2e1is_write and tlbi_aa64_ripas2e1is_write
so Stage-2 SoftTLB entries are invalidated across all CPUs.

Cc: qemu-stable@nongnu.org
Fixes: 575a94af3c11 ("target/arm: Move ARMMMUIdx_Stage2 to a real tlb mmu_idx")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5093
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
Message-id: 20261204173325.2007500-3-boxzxd@gmail.com
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/tlb-insns.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/target/arm/tcg/tlb-insns.c b/target/arm/tcg/tlb-insns.c
index 1ebc73d9314..1291a278d7b 100644
--- a/target/arm/tcg/tlb-insns.c
+++ b/target/arm/tcg/tlb-insns.c
@@ -1108,14 +1108,16 @@ static const ARMCPRegInfo tlbirange_reginfo[] = {
       .writefn = tlbi_aa64_ripas2e1_write },
     { .name = "TLBI_RIPAS2E1OS", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 3,
-      .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
+      .access = PL2_W, .type = ARM_CP_NO_RAW | ARM_CP_ADD_TLBI_NXS,
+      .writefn = tlbi_aa64_ripas2e1is_write },
     { .name = "TLBI_RIPAS2LE1", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 6,
       .access = PL2_W, .type = ARM_CP_NO_RAW | ARM_CP_ADD_TLBI_NXS,
       .writefn = tlbi_aa64_ripas2e1_write },
     { .name = "TLBI_RIPAS2LE1OS", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 7,
-      .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
+      .access = PL2_W, .type = ARM_CP_NO_RAW | ARM_CP_ADD_TLBI_NXS,
+      .writefn = tlbi_aa64_ripas2e1is_write },
    { .name = "TLBI_RVAE2OS", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 5, .opc2 = 1,
       .access = PL2_W,
@@ -1225,10 +1227,12 @@ static const ARMCPRegInfo tlbios_reginfo[] = {
       .writefn = tlbi_aa64_alle1is_write },
     { .name = "TLBI_IPAS2E1OS", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 0,
-      .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
+      .access = PL2_W, .type = ARM_CP_NO_RAW | ARM_CP_ADD_TLBI_NXS,
+      .writefn = tlbi_aa64_ipas2e1is_write },
     { .name = "TLBI_IPAS2LE1OS", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 4,
-      .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
+      .access = PL2_W, .type = ARM_CP_NO_RAW | ARM_CP_ADD_TLBI_NXS,
+      .writefn = tlbi_aa64_ipas2e1is_write },
     { .name = "TLBI_ALLE3OS", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 6, .crn = 8, .crm = 1, .opc2 = 0,
       .access = PL3_W, .type = ARM_CP_NO_RAW | ARM_CP_ADD_TLBI_NXS,
-- 
2.43.0


