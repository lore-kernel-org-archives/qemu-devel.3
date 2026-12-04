Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3350D606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 20:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rispop.dev header.i=@rispop.dev header.a=rsa-sha256 header.s=protonmail header.b=sZWv+E9z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZZjV-000777-57; Fri, 04 Dec 2026 15:18:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rishab@rispop.dev>) id 1xZZjA-00074n-KQ
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 15:17:58 -0500
Received: from mail-244108.protonmail.ch ([109.224.244.108])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rishab@rispop.dev>) id 1xZZj7-0003f1-7M
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 15:17:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rispop.dev;
 s=protonmail; t=1796415463; x=1796674663;
 bh=ozJKjCvED0A1Y1xQ259HBri9/ZLaFFBJLNk58e3xlWU=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=sZWv+E9zcV0Ocd3dqJvthSqmIYSre01rC/rfGiBQZPLPHC8bAY/BC01keFRDYjEaD
 jQ9jLpbiIn5k5txuPilKjCE02iI0tcSHnor2enWYaJQPERD+qF2EcKC/JT1bzXcamL
 47w5EwIATYBZJcLv+eESiaGqQ57H0pNl/v9kdavMuLZbjW1mTexAXryxDBT/aHKyoa
 8DhfHj3/Pv/y4tCw/RvlflT0YZ62A+N9efHzknDTOAJsPqRADfn9Ptrn9D5HEe6eOW
 OD7LJ3Ixk6K+zH+4OOkyC2Yone3Tmz9bu34KV0dipOv+5fP3gIfYdgGHUOStl93SLE
 z0AES1NsxssNg==
X-Pm-Submission-Id: 4jh2q61mx9z1DDXP
From: Rishab Pradeep <rishab@rispop.dev>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Rishab Pradeep <rishab@rispop.dev>,
 Tarun Patanjali <tarun.patanjali@utexas.edu>,
 Christopher Elwood <christopher.elwood2024@gmail.com>
Subject: [PATCH 1/2] target/riscv: apply pointer masking to flh/fsh
Date: Fri,  4 Dec 2026 14:17:31 -0600
Message-ID: <20261204201732.254081-2-rishab@rispop.dev>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261204201732.254081-1-rishab@rispop.dev>
References: <20261204201732.254081-1-rishab@rispop.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=109.224.244.108; envelope-from=rishab@rispop.dev;
 helo=mail-244108.protonmail.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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

trans_flh() and trans_fsh() used the base register directly as the
effective address, without get_address(), so with pointer masking
enabled a tagged pointer was used unmasked and raised an access
fault.

Use get_address(), as flw/fsw and fld/fsd do, so the mask is applied
to every explicit memory access.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4967
Co-developed-by: Tarun Patanjali <tarun.patanjali@utexas.edu>
Signed-off-by: Tarun Patanjali <tarun.patanjali@utexas.edu>
Co-developed-by: Christopher Elwood <christopher.elwood2024@gmail.com>
Signed-off-by: Christopher Elwood <christopher.elwood2024@gmail.com>
Signed-off-by: Rishab Pradeep <rishab@rispop.dev>
---
 target/riscv/tcg/insn_trans/trans_rvzfh.c.inc | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/target/riscv/tcg/insn_trans/trans_rvzfh.c.inc b/target/riscv/tcg/insn_trans/trans_rvzfh.c.inc
index 4af717ce54..229299ad2b 100644
--- a/target/riscv/tcg/insn_trans/trans_rvzfh.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvzfh.c.inc
@@ -54,12 +54,7 @@ static bool trans_flh(DisasContext *ctx, arg_flh *a)
         memop |= MO_ALIGN;
     }
     decode_save_opc(ctx, 0);
-    t0 = get_gpr(ctx, a->rs1, EXT_NONE);
-    if (a->imm) {
-        TCGv temp = tcg_temp_new();
-        tcg_gen_addi_tl(temp, t0, a->imm);
-        t0 = temp;
-    }
+    t0 = get_address(ctx, a->rs1, a->imm);
 
     dest = cpu_fpr[a->rd];
     tcg_gen_qemu_ld_i64(dest, t0, ctx->mem_idx, memop);
@@ -82,12 +77,7 @@ static bool trans_fsh(DisasContext *ctx, arg_fsh *a)
         memop |= MO_ALIGN;
     }
     decode_save_opc(ctx, 0);
-    t0 = get_gpr(ctx, a->rs1, EXT_NONE);
-    if (a->imm) {
-        TCGv temp = tcg_temp_new();
-        tcg_gen_addi_tl(temp, t0, a->imm);
-        t0 = temp;
-    }
+    t0 = get_address(ctx, a->rs1, a->imm);
 
     tcg_gen_qemu_st_i64(cpu_fpr[a->rs2], t0, ctx->mem_idx, memop);
 
-- 
2.56.0


