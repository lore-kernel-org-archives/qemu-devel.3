Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A55606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 20:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rispop.dev header.i=@rispop.dev header.a=rsa-sha256 header.s=protonmail header.b=vQHcl0Aj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZZjR-00076a-NT; Fri, 04 Dec 2026 15:18:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rishab@rispop.dev>)
 id 1xZZjB-00074q-32; Fri, 04 Dec 2026 15:17:58 -0500
Received: from mail-05.mail-europe.com ([85.9.206.169])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rishab@rispop.dev>)
 id 1xZZj8-0004HZ-FA; Fri, 04 Dec 2026 15:17:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rispop.dev;
 s=protonmail; t=1796415465; x=1796674665;
 bh=1X4RhMUESqm9zFopb8WGmxrN1N5peG5hjzxw0T7ix9I=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=vQHcl0AjjyZgkoys4+Gebs5JvR8o2yXDq3t4HDKI3mH3/kskl70PJTdk1u/FHwc6M
 XhdkNZmC+geq+QryYLhgFdi85/tWHS6lh4sA8LkhtRB/DVMfDuHZQEftw9A2JiK5K+
 rfarCRaAvbDvZNdoUREYZhuld9hnCRM5MCRdL7kUUg4nmOfdkw2XgdpDti3yq2K6du
 qCV/Ig+261fqqkQJ+Pq56ercNTXCBL4FPRfIStfLt0WBF8XEIE2/wz80WwmanMj1/o
 E/Jifoqn26r/nwgeYHuhCQMUnhu6bhkm4MRQLfDVh4nMdeKlHNdUn2XG+wbIe/4zQS
 itQQ5s1CSFu1A==
X-Pm-Submission-Id: 4jh2q950QDz1DDLh
From: Rishab Pradeep <rishab@rispop.dev>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Rishab Pradeep <rishab@rispop.dev>,
 Tarun Patanjali <tarun.patanjali@utexas.edu>,
 Christopher Elwood <christopher.elwood2024@gmail.com>
Subject: [PATCH 2/2] target/riscv: apply pointer masking to Zcmp push/pop
Date: Fri,  4 Dec 2026 14:17:32 -0600
Message-ID: <20261204201732.254081-3-rishab@rispop.dev>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261204201732.254081-1-rishab@rispop.dev>
References: <20261204201732.254081-1-rishab@rispop.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=85.9.206.169; envelope-from=rishab@rispop.dev;
 helo=mail-05.mail-europe.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

gen_pop() and trans_cm_push() used the sp-derived address directly
for each stack access, so with pointer masking enabled a tagged sp
raised an access fault. This affects cm.push, cm.pop, cm.popret and
cm.popretz.

Apply gen_pm_adjust_addr() to each access address. sp itself keeps
its tag, and the cm.popret jump target is unchanged, as it is an
instruction fetch rather than an explicit memory access.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4967
Co-developed-by: Tarun Patanjali <tarun.patanjali@utexas.edu>
Signed-off-by: Tarun Patanjali <tarun.patanjali@utexas.edu>
Co-developed-by: Christopher Elwood <christopher.elwood2024@gmail.com>
Signed-off-by: Christopher Elwood <christopher.elwood2024@gmail.com>
Signed-off-by: Rishab Pradeep <rishab@rispop.dev>
---
 target/riscv/tcg/insn_trans/trans_rvzce.c.inc | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/target/riscv/tcg/insn_trans/trans_rvzce.c.inc b/target/riscv/tcg/insn_trans/trans_rvzce.c.inc
index 71b4ca5473..2c3680b678 100644
--- a/target/riscv/tcg/insn_trans/trans_rvzce.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvzce.c.inc
@@ -181,6 +181,7 @@ static bool gen_pop(DisasContext *ctx, arg_cmpp *a, bool ret, bool ret_val)
                              a->spimm;
     TCGv sp = dest_gpr(ctx, xSP);
     TCGv addr = tcg_temp_new();
+    TCGv maddr = tcg_temp_new();
     int i;
 
     tcg_gen_addi_tl(addr, sp, stack_adj - reg_size);
@@ -189,7 +190,8 @@ static bool gen_pop(DisasContext *ctx, arg_cmpp *a, bool ret, bool ret_val)
     for (i = X_Sn + 11; i >= 0; i--) {
         if (reg_bitmap & (1 << i)) {
             TCGv dest = dest_gpr(ctx, i);
-            tcg_gen_qemu_ld_tl(dest, addr, ctx->mem_idx, memop);
+            gen_pm_adjust_addr(ctx, maddr, addr);
+            tcg_gen_qemu_ld_tl(dest, maddr, ctx->mem_idx, memop);
             gen_set_gpr(ctx, i, dest);
             tcg_gen_subi_tl(addr, addr, reg_size);
         }
@@ -235,6 +237,7 @@ static bool trans_cm_push(DisasContext *ctx, arg_cm_push *a)
                              a->spimm;
     TCGv sp = dest_gpr(ctx, xSP);
     TCGv addr = tcg_temp_new();
+    TCGv maddr = tcg_temp_new();
     int i;
 
     tcg_gen_subi_tl(addr, sp, reg_size);
@@ -243,7 +246,8 @@ static bool trans_cm_push(DisasContext *ctx, arg_cm_push *a)
     for (i = X_Sn + 11; i >= 0; i--) {
         if (reg_bitmap & (1 << i)) {
             TCGv val = get_gpr(ctx, i, EXT_NONE);
-            tcg_gen_qemu_st_tl(val, addr, ctx->mem_idx, memop);
+            gen_pm_adjust_addr(ctx, maddr, addr);
+            tcg_gen_qemu_st_tl(val, maddr, ctx->mem_idx, memop);
             tcg_gen_subi_tl(addr, addr, reg_size);
         }
     }
-- 
2.56.0


