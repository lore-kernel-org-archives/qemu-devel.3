Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A90F606A32D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 17:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wx7lG5qW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZXAe-0006UX-3J; Fri, 04 Dec 2026 12:34:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZXAA-0006Pf-7R
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 12:33:40 -0500
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZXA7-0003SP-BT
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 12:33:37 -0500
Received: by mail-dl1-x1234.google.com with SMTP id
 a92af1059eb24-1b589050416so1399475c88.0
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 09:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796405614; x=1797010414; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=E5LxKJVTF++jUi4eZ06d+SICOQMD+/Xp3OLAIBShGAA=;
 b=wx7lG5qWUG5d5pK36kRWpPgy/2+jpWR8Km6ORUShn8edK9NPd32Z+LXDWcYztQ4Qh6
 kC4hjN2IsH916HZ6lsckIOlLJ3fvlwf0i3Zrgvq7QcNKxyZd2gYCuvZGBQojfeS8XY7T
 NxnZVQwCUJcBST4ZqJZX5f8Taky1VizQmbK/aKHG/4MGau6/dbScBQZ25wFzBu9EvXCD
 WG+SspkFUQuYgHhp0p7Y7wXaZq+oTZsWbd7Rs1nd4eW/jlk+v9PVUGzLD25qY7esmp1Y
 7qLZQU/gfFivyXnrr8zlNWqa7lgmhIy1zaHE2H4cyp6BlFDxNH3pwS1mvIoVH1nE3j3T
 vDJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796405614; x=1797010414;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=E5LxKJVTF++jUi4eZ06d+SICOQMD+/Xp3OLAIBShGAA=;
 b=RmkpQ1TwWv4hqtGLsDTSub61g7AgozcJCzpQqluWSJFMA9TKuDDAQtK55A1kvkJgOZ
 kruA05l7/EF2vw/11er6IUm5MFyc/OUC9S+Od/HMZX+VLJzOxbOYxdIYsoFB2EoXozqb
 ibnvs/NPltEwJNd2eBpv7kEW/VH+8Z5wFDWGstKuEtnSoVjSmq6ftvxur4Ja70mVUWFW
 ZqXcjSbmtCgPFAODDaLX1gCYg1ltLWEAeVeVEvRSM3lCHtwcrjh8+4YZYhw/cRd+k8wd
 go/CHYa0djSjleaUa24WUrm6e42Upq7ZguBfyc7mr4vdkMcHdMeeWRAuoi9wL03+PmW8
 S/tQ==
X-Gm-Message-State: APuU4Z+7A+AOLc0WdGidYsTwj/gudalOMB3TLa5fqQXLBQupqiWq7Zfg
 zpEkijn24rS6WMibcoWh9pY525QBbsiEM14pihfA48X53LCIkvuJD2qQPZRhK2/6o+iayA==
X-Gm-Gg: AZFdTZdntlCCSQeHqDuc4FvMyQBHtQPScOwQKKYmgkBZU4YzFcwa7QbpNALOJ7kfdBV
 WAeiSDIVvSjfLGKhIYLD4xhtRoq11BHW/1XWP/SqBMXkfK8X+SVI72xq7HSlibCx+dLatQup3Fb
 cA+a86NvnNIH1AnFaAxVcoBFFvrH5P9HtWFz59r5TAnafDTSIgQeiiICKc/8D4zoR7bWMAi/a+C
 otrnDVC2BI92JPoYmsczYeGfSZLfIJD0R1KNs3uNrLjWgOJpFp3hpRKJoPhH4onNJqU3woGkC0P
 Nrex+L0TFmnnnZU86rEVHT0yO+z19LqHp3Aoouhn9Z0OzoC2jCwLZh6MCA5z+9Q/MhMs3+SrZBh
 7m+q/xc+avTAHWtsRCKPydfv75yopB/HFdIflg2La8DxDIdYfA4uSDKn5WTWkk0WQqV2aEZBm6p
 f+83fIu5GKZYbh0GAMiOTG4VvjcmEZQRzIcKKVMgiGbcRo1/vYQI5URqbrG9tDPnQVnn0DfQu10
 CQOUJHSlefweEY4cjPjSRoTOYGymwIyJrjPwe0gAxBJtAbbzwK3D8P5KK3ATaDMb+gRJFkZPwq4
 jJB9sSjppwEAZHSp7KFdf+IzBtQSZ1EuYFA65e6WC3isuE6KRKzavautOADFEQ==
X-Received: by 2002:a05:7022:b152:10b0:1b5:8f84:57c1 with SMTP id
 a92af1059eb24-1b5d70f632bmr2416898c88.21.1796405613418; 
 Fri, 04 Dec 2026 09:33:33 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d63d04e7sm8776562c88.1.2026.12.04.09.33.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:33:33 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Xudong Zhang <boxzxd@gmail.com>
Subject: [PATCH v2 2/2] target/arm: Implement Outer-Shareable Stage-2 IPA TLBI
 instructions
Date: Sat,  5 Dec 2026 01:33:25 +0800
Message-ID: <20261204173325.2007500-3-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204173325.2007500-1-boxzxd@gmail.com>
References: <20261204173325.2007500-1-boxzxd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1234;
 envelope-from=boxzxd@gmail.com; helo=mail-dl1-x1234.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 575a94af3c11 ("target/arm: Move ARMMMUIdx_Stage2 to a real tlb
mmu_idx") wired up the non-shareable and Inner-Shareable Stage-2 IPA
TLBI instructions to invalidate ARMMMUIdx_Stage2 / ARMMMUIdx_Stage2_S,
but left the four Outer-Shareable variants (TLBI IPAS2E1OS,
TLBI IPAS2LE1OS, TLBI RIPAS2E1OS, and TLBI RIPAS2LE1OS, plus their nXS
variants) as ARM_CP_NOP.

Wire them to tlbi_aa64_ipas2e1is_write and tlbi_aa64_ripas2e1is_write
so Stage-2 SoftTLB entries are invalidated across all CPUs.

Fixes: 575a94af3c11 ("target/arm: Move ARMMMUIdx_Stage2 to a real tlb mmu_idx")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5093
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
 target/arm/tcg/tlb-insns.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/target/arm/tcg/tlb-insns.c b/target/arm/tcg/tlb-insns.c
index 1ebc73d931..1291a278d7 100644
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


