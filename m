Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BF5606A332
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mT2w9J/1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4kX-0006zc-7x; Thu, 03 Dec 2026 06:13:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jF-0003th-7s
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:57 -0500
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jD-0000Iz-79
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:56 -0500
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so12675365f8f.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296313; x=1796901113; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PWk3YSPaYNZJuYrirll1pGdNOe7TSsP7Zup9mmh01OY=;
 b=mT2w9J/1rCwnRhGu4OmF+4S1Kt5gsWU6DZD6cWIM+5qP6fiCD/q/MrBESEfxBs2UrV
 E9vq9Dp3xc3NyVEcaSUU59pu1eg6Eu/DXLAKbe3ZJboyzorcwc8cAktmyrZi1A5A+3Qa
 GY9WL2uaSpbuLJqt22tb0JoX5IvksbmICFpUxa27CXZ+IajL5+bF8T1P0WvqLOFjvt3l
 WiYhtlI1KTHHEC4BYeGOW+LvpeBNmTMLA6BrkuNKWF4idAzrFYZ+pQbDUp6rT2DTU7kt
 aEZqEHrk/bevO7I/65AsWSuvIfp5d5bK+1+s/PdqHZGes2EI0ScAcvKk7astrgGEoyMJ
 cIxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296313; x=1796901113;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PWk3YSPaYNZJuYrirll1pGdNOe7TSsP7Zup9mmh01OY=;
 b=DfpD82cIwtiN9ZnfNVoVZF1U6/u00kE8ne4KN6ah7tTxuqsP69+bv2XiGlhpWa2do8
 s+LIGpM6Iu9Xz5Wh9tn/0GrZjN7ykw+imDJEHGgHu/xXPIow5A7ZJ3YUUTPsnDtreMUR
 xyXmCYH/cNPro3fVntAluoMvVX/8rXfT6ot/WKMmXeSmzjViIvxUDeirLEgbc7focpuN
 BEexaWkBtrNMpPmyPc17Cpc19r3hcaiGHVMNjZpZk4lYJeU3gwdgIp1ndFS0YrdpSCig
 5OfGP9K86DNz2RKpWyBZUqh5EhsfIWIuNyEJMN1yef5Bp1g/MnrqnFkpmfCjLZhMAyr1
 5CVg==
X-Forwarded-Encrypted: i=1;
 AL+hErE4VOwWBEpfrq24opDg/XIm1vfWEz9dwtq5XwmDeJmd8r+PCMPsMi5QYsm22qYX7xPoA4DTJ+U9/2nC@nongnu.org
X-Gm-Message-State: APuU4Z9al4DgM/IrnZm2GrNht59GYIQUYARKPBrBIS9ib9Swy5o8E2/5
 HRddMbJODJ0XUUjhtQGjV1KF+ADbnFetRK7FncTmcuqIdGfC3gVEgilhv9JYD2Z4uqo=
X-Gm-Gg: AZFdTZf4qOHTjVO6LUeLnW75x7t9VicKbyDuTg47daESIgdvOZEai7fcvhKTRooFIp2
 g+m+7DVAme89kneYik21PiEQIJKp4PMrCifKm/XiO9UUZP1k8mHGACoAC40wf9ZceptHEk9jVSe
 eAf1wr7wfTPIeFouXWsYeAF8fHL9dy1AVV+xe+qT0/LFcrKaD0D8AcX+DO6lj4LHqFcM/HWMJeK
 zBCUnsvBZDvZcQjZ1NT/ZgR2C5J1YPy7A73MsP9j7RZ6HtwxXXXAiyT8HsxefHkrk2Q8ZJ17d3e
 Wyi2yzzbEKgou9sYiiVGMBrGNCT3e/E3uD26+UjzIrqVdd+XIdFUsUd7ID5cijpOfdM1eAE14ac
 XQtXlvohajpeNS3YKsJRvBI2gr0W/1rFNFrljO4TvjI4GfJOeDnPJGQjEPb+9WZHYmkXdJbd3vw
 HZDniRv6O+0gVTVo+Na40EA6uTESJ1nFKas5CLRWHvtCH9268axDrTmF9HnR2UuZbzXCdKp7VDt
 oU6dwPGrr/RDK1QseOepb4YCRalXbZeKdNO0vmBzvu4Qu2wYG8LmMKmd3/ZHynUiwvh4W8fCE1E
 diT2UxIXENF1qwVk/y0rhrBdCPRy3cfQ4ReIqyMeBjsDolRU7ROXBjTRKUTd3S4TsTk0z9iu2Lf
 3jW1oVRoXSEvTPAgmd9xzpgG+02SeZeCT7YR1vJZ9gkL74PCnuun5x/g=
X-Received: by 2002:a5d:584f:0:b0:4b9:8ac3:f5fa with SMTP id
 ffacd0b85a97d-4b98ac3f6d5mr52825075f8f.48.1796296313608; 
 Thu, 03 Dec 2026 03:11:53 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:53 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 33/77] target/arm: GICv5 cpuif: Implement GIC VDnnn insns
Date: Thu,  3 Dec 2026 11:10:34 +0000
Message-ID: <20261203111118.1380524-34-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x431.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GIC cpu interface has a set of GIC VDnnn insns which behave
exactly like the GIC CDnnn ones except that they always operate
on the virtual interrupt domain. (EL2 can use these to examine
and update the state of the interrupts of its guest.)

Now we've updated the writefns to handle the virtual interrupt
domain by looking at the opc1 field, we can implement these
using the existing writefns.

Note that there is no VD insn for CDIA, CDNMIA or CDEOI.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 48 ++++++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 2fc854c02a1..277755fd4a1 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -1453,6 +1453,54 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .fgt = FGT_GICRCDNMIA,
         .readfn = gicr_cdia_read,
     },
+    {   .name = "GIC_VDDIS", .state = ARM_CP_STATE_AA64,
+        .opc0 = 1, .opc1 = 4, .crn = 12, .crm = 1, .opc2 = 0,
+        .access = PL2_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .accessfn = access_gicv5_ich_reg,
+        .writefn = gic_cddis_write,
+    },
+    {   .name = "GIC_VDEN", .state = ARM_CP_STATE_AA64,
+        .opc0 = 1, .opc1 = 4, .crn = 12, .crm = 1, .opc2 = 1,
+        .access = PL2_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .accessfn = access_gicv5_ich_reg,
+        .writefn = gic_cden_write,
+    },
+    {   .name = "GIC_VDPRI", .state = ARM_CP_STATE_AA64,
+        .opc0 = 1, .opc1 = 4, .crn = 12, .crm = 1, .opc2 = 2,
+        .access = PL2_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .accessfn = access_gicv5_ich_reg,
+        .writefn = gic_cdpri_write,
+    },
+    {   .name = "GIC_VDAFF", .state = ARM_CP_STATE_AA64,
+        .opc0 = 1, .opc1 = 4, .crn = 12, .crm = 1, .opc2 = 3,
+        .access = PL2_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .accessfn = access_gicv5_ich_reg,
+        .writefn = gic_cdaff_write,
+    },
+    {   .name = "GIC_VDPEND", .state = ARM_CP_STATE_AA64,
+        .opc0 = 1, .opc1 = 4, .crn = 12, .crm = 1, .opc2 = 4,
+        .access = PL2_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .accessfn = access_gicv5_ich_reg,
+        .writefn = gic_cdpend_write,
+    },
+    {   .name = "GIC_VDRCFG", .state = ARM_CP_STATE_AA64,
+        .opc0 = 1, .opc1 = 4, .crn = 12, .crm = 1, .opc2 = 5,
+        .access = PL2_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .accessfn = access_gicv5_ich_reg,
+        .writefn = gic_cdrcfg_write,
+    },
+    {   .name = "GIC_VDDI", .state = ARM_CP_STATE_AA64,
+        .opc0 = 1, .opc1 = 4, .crn = 12, .crm = 2, .opc2 = 0,
+        .access = PL2_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .accessfn = access_gicv5_ich_reg,
+        .writefn = gic_cddi_write,
+    },
+    {   .name = "GIC_VDHM", .state = ARM_CP_STATE_AA64,
+        .opc0 = 1, .opc1 = 4, .crn = 12, .crm = 2, .opc2 = 1,
+        .access = PL2_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .accessfn = access_gicv5_ich_reg,
+        .writefn = gic_cdhm_write,
+    },
     {   .name = "ICC_IDR0_EL1", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 0, .crn = 12, .crm = 10, .opc2 = 2,
         .access = PL1_R, .type = ARM_CP_CONST | ARM_CP_NO_RAW,
-- 
2.43.0


