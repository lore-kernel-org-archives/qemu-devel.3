Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE5F606A336
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 04:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rispop.dev header.i=@rispop.dev header.a=rsa-sha256 header.s=protonmail header.b=VgVNKDjY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xemIe-0005Uo-VD; Fri, 18 Dec 2026 23:44:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rishab@rispop.dev>) id 1xemId-0005UX-H2
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 23:44:03 -0500
Received: from mail-06.mail-europe.com ([85.9.210.45])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rishab@rispop.dev>) id 1xemIb-0002Xe-TY
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 23:44:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rispop.dev;
 s=protonmail; t=1797655429; x=1797914629;
 bh=WMOUcoJu5Y1B//8o05tY9r6KKPmtWx2SL+8SeXfemG8=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=VgVNKDjYybYTUyIyk1DXCSDogxPwUqmgrgDiwNkcUz9nBzlSAmzhQKSDroBQoqO5F
 2EhhRZzJijqU/aAIB51SQ2ZNqAbA7pFj0kF9Oj5VAzHaOovtAhsfps8mwDW+WX5iu0
 nnf8hUa1dKd7t9r45bdIQw89mvFIkNJ3MX5movCEypKLeCc5oZarPxNyoofjOUG7W5
 uGOMe5PGBO/+nCXoPCG/WkXpCRNFJwpk2Mk1+0WpGgwdC5FbggVlOGDeNI/YEKKnI5
 s2bm+cI93keTPSG83NFlhDhWtTlAxBkjjoah3VzJRrvkASlmBOXAsqBIKuTfq6N7Kb
 AEnMV2sWli6WA==
X-Pm-Submission-Id: 4jrsNb06dSz1DFF2
From: Rishab Pradeep <rishab@rispop.dev>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 wxchen0913@gmail.com, Rishab Pradeep <rishab@rispop.dev>,
 Tarun Patanjali <tarun.patanjali@utexas.edu>,
 Christopher Elwood <christopher.elwood2024@gmail.com>
Subject: [PATCH v2 1/2] target/riscv: apply pointer masking to flh/fsh
Date: Fri, 18 Dec 2026 22:43:35 -0600
Message-ID: <20261219044336.30784-2-rishab@rispop.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219044336.30784-1-rishab@rispop.dev>
References: <20261219044336.30784-1-rishab@rispop.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=85.9.210.45; envelope-from=rishab@rispop.dev;
 helo=mail-06.mail-europe.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
2.56.1


