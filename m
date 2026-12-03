Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6DCF606A6BA
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=m7s1vYr7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4jp-00045s-U8; Thu, 03 Dec 2026 06:12:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iv-0003cE-A4
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:39 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iq-00082s-Qi
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:36 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4a35ac4475dso100056495e9.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296291; x=1796901091; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4QZ65M7b8T1ZyZxz7mDtk9+Jx/03nTJ5yD0BhQNpVY8=;
 b=m7s1vYr7WYoM+x3CI53XaZAw4roFHJwWHOyMRSM281FCBWeJZsIA8/dEM5BEeAqW6Y
 nrnUzFP/+JFpe2P9YHZ7mVT4ERr8Qk6CbCnDOCebMOmBD1/BCFx0qH0NOB2Cbijt67V5
 4uSzMwqz+9Ze1mFJ+98elc++N+QG2lbRbFzCyhRjI4OeGGLOEmOrXu4PeNDC2Pljva2i
 tfxVGp8z01eK/cvS7tOvTxPfm/wjoYjxhP4hZpSuTHoScx9+QW7QQ98aQz4M5fU95nlP
 mjNTGrFe+15InNGc7RAfKz3yo+8bLoXbi1C3awjVL9F4tVITgMqKnEt8wiTayUuPrZc8
 0WHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296291; x=1796901091;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4QZ65M7b8T1ZyZxz7mDtk9+Jx/03nTJ5yD0BhQNpVY8=;
 b=pK7erN+XbhpTAlZjTpXcJsRfLJf70tBoTx4xaeIPqpM6yAzNO6lTmDPW5lWxZPXDc1
 Yjz+hinoc/8ZpdXm3rnJ2+vAkDm8ZT1II7wmsIqfv4VCPfTpzZ6WUVzITgqAK/H5qSkO
 UkSK/cwJyv7EUsu4KRk7sb0jh5io8B8ZGAEGZ7P0cUy1skX+JOQPuM62LO04llCXbN6d
 Ov2+YQXQ5ALVogTyubkWO31qizvv4qMiprkAuDPexfKPwMUQqtDJVb6XueNQHbE+2M8o
 yqE0N020851/R93cPEXbU2H4Z2xp8mhboSyFOjigNUB+swf3dazwciGTQtQtLGoYz3pO
 h6ag==
X-Forwarded-Encrypted: i=1;
 AL+hErEdK+ubZYGfUY/UNIXCOyUZ+pSyW21Y7LaHKNGXQWW2lZ5/dG7LWmc765p++cBRPD1uBYTPe5vgnxRk@nongnu.org
X-Gm-Message-State: APuU4Z9q4zFhlWrSb0ecImchTwki6H97dR6Skfedyls5bd2UuN0Vc9yQ
 10K9C2X65B1LiR/2HAW34epGT+inGTB//EKXimzt6oFk+Lbe2QNdLrzBUSI6DU9pUn4=
X-Gm-Gg: AZFdTZeGCSiQLfwgr2M5hsxQFp1SVaNZq9azAPtndW0DcZX8AvBDbStwooWiZLvkOhK
 /QnlM6GvMzblOJl7+9TfVfLUWT3omtKioDEk609PpbmXWzyMa9TesdxvgCDCQMovNKmBZ7zptXV
 IRAzBK0RIMGsPSO1cEHrfuwvfI5ISKHQ7MPUnNhRmYFM1ckpptaHMj9wcndaCqoULLzcqlC2Sh5
 0vNDYNQUiMOTLHhhEOUdEzxI56+yDRQ7vaQ70BtQdJakU0sGOcXvWwe9jlj5k2nk1+AWxHSraCy
 q8weA39KrHriSMeuNtqMJDUUPHqAapGCh1vT9wIP1DgJ7IWoovLV9ZExjJJ2AuQ9kyLq8lRxQ1F
 GR95m4TiiI+ImH1C7XE+GJPgFm4wOcw9IQswUoMcpr5auCNMISaj2XlQ8ECw8woF9HFsaYapIYt
 FGrnUAC/Rv+gD1KBoCqrmk1hNpS7chYC7XNq3PvkVIpQTVd+AOti1lbY7jYD6rtEYhgjzYkU7Rd
 apHa0Yh6x8nRr60kR+4p3cWo3JruxaecLhx0oDvFXsY4Xikr1XW/Jj9QHOw6ZPMjIJAuJuNwNOt
 p/MsNWt0asU9kz9atDKOg2mzjX8srrRMzwRuYfisWnWNGCXjT56R+GXDjngXw/ECoUpUFF26fBQ
 t+Qs9+DrsBB2zODZK766whSea3y6SeclHkg==
X-Received: by 2002:a05:600c:530f:b0:4ba:6d8:dfad with SMTP id
 5b1f17b1804b1-4bb88811eecmr804364025e9.14.1796296291163; 
 Thu, 03 Dec 2026 03:11:31 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:30 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 11/77] target/arm: GICv5 cpuif: Mark GIC insns for
 fine-grained traps
Date: Thu,  3 Dec 2026 11:10:12 +0000
Message-ID: <20261203111118.1380524-12-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x329.google.com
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

Annotate the GICv5 system insn cpreg structs with the
fine-grained trap information. This covers all the bits
in ICH_HFGITR_EL2.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index b636a8fa6b9..76c7e9f86e8 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -800,56 +800,67 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
     {   .name = "GIC_CDDIS", .state = ARM_CP_STATE_AA64,
         .opc0 = 1, .opc1 = 0, .crn = 12, .crm = 1, .opc2 = 0,
         .access = PL1_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_GICCDDIS,
         .writefn = gic_cddis_write,
     },
     {   .name = "GIC_CDEN", .state = ARM_CP_STATE_AA64,
         .opc0 = 1, .opc1 = 0, .crn = 12, .crm = 1, .opc2 = 1,
         .access = PL1_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_GICCDEN,
         .writefn = gic_cden_write,
     },
     {   .name = "GIC_CDPRI", .state = ARM_CP_STATE_AA64,
         .opc0 = 1, .opc1 = 0, .crn = 12, .crm = 1, .opc2 = 2,
         .access = PL1_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_GICCDPRI,
         .writefn = gic_cdpri_write,
     },
     {   .name = "GIC_CDAFF", .state = ARM_CP_STATE_AA64,
         .opc0 = 1, .opc1 = 0, .crn = 12, .crm = 1, .opc2 = 3,
         .access = PL1_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_GICCDAFF,
         .writefn = gic_cdaff_write,
     },
     {   .name = "GIC_CDPEND", .state = ARM_CP_STATE_AA64,
         .opc0 = 1, .opc1 = 0, .crn = 12, .crm = 1, .opc2 = 4,
         .access = PL1_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_GICCDPEND,
         .writefn = gic_cdpend_write,
     },
     {   .name = "GIC_CDRCFG", .state = ARM_CP_STATE_AA64,
         .opc0 = 1, .opc1 = 0, .crn = 12, .crm = 1, .opc2 = 5,
         .access = PL1_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_GICCDRCFG,
         .writefn = gic_cdrcfg_write,
     },
     {   .name = "GIC_CDEOI", .state = ARM_CP_STATE_AA64,
         .opc0 = 1, .opc1 = 0, .crn = 12, .crm = 1, .opc2 = 7,
         .access = PL1_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_GICCDEOI,
         .writefn = gic_cdeoi_write,
     },
     {   .name = "GIC_CDDI", .state = ARM_CP_STATE_AA64,
         .opc0 = 1, .opc1 = 0, .crn = 12, .crm = 2, .opc2 = 0,
         .access = PL1_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_GICCDDI,
         .writefn = gic_cddi_write,
     },
     {   .name = "GIC_CDHM", .state = ARM_CP_STATE_AA64,
         .opc0 = 1, .opc1 = 0, .crn = 12, .crm = 2, .opc2 = 1,
         .access = PL1_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_GICCDHM,
         .writefn = gic_cdhm_write,
     },
     {   .name = "GICR_CDIA", .state = ARM_CP_STATE_AA64,
         .opc0 = 1, .opc1 = 0, .crn = 12, .crm = 3, .opc2 = 0,
         .access = PL1_R, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_GICRCDIA,
         .readfn = gicr_cdia_read,
     },
     {   .name = "GICR_CDNMIA", .state = ARM_CP_STATE_AA64,
         .opc0 = 1, .opc1 = 0, .crn = 12, .crm = 3, .opc2 = 1,
         .access = PL1_R, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_GICRCDNMIA,
         .readfn = gicr_cdia_read,
     },
     {   .name = "ICC_IDR0_EL1", .state = ARM_CP_STATE_AA64,
-- 
2.43.0


