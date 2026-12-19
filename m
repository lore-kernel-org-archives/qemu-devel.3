Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9CF1606A334
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 04:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rispop.dev header.i=@rispop.dev header.a=rsa-sha256 header.s=protonmail header.b=KyCtToDx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xemIc-0005UO-II; Fri, 18 Dec 2026 23:44:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rishab@rispop.dev>) id 1xemIa-0005T9-VQ
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 23:44:00 -0500
Received: from mail-244108.protonmail.ch ([109.224.244.108])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rishab@rispop.dev>) id 1xemIZ-0002JC-5s
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 23:44:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rispop.dev;
 s=protonmail; t=1797655429; x=1797914629;
 bh=VQ0Q60vfLcE6OoMavKnGDX/vsLrXW3cOzTWi8oarBvc=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=KyCtToDxK4JFAxL/W0qlKx8cmS8a/9NFrdizgcNN1Zz6tyP5ZOqSr6my9G39ouXDe
 JF4yowiDFtXARcW+MIKDyST8Dqg9JctFCzTrY1yzDuUFyWbVMVfkXObhb3f9KRmC52
 6gUhFNqy//Mv1mJKQ30lqDWwTw4MutshlXvvA4LTXJ6dW9Wl3jxlq3GHMRFc31KYU4
 MsxDnzVaCMA3fUbmLFbkYVmcuuBE7m+y5vqsam4wncW/T1bmB+hdha75PyaTXVe9gQ
 dGfHjcPzAHVnjTnnTLzR8ElkgaR2tX6OegCd+e5VVUrDWNrq19v3Z1xbG/HivtcTzc
 4OXp7/jHB1Sig==
X-Pm-Submission-Id: 4jrsNf0M6Dz1DFF9
From: Rishab Pradeep <rishab@rispop.dev>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 wxchen0913@gmail.com, Rishab Pradeep <rishab@rispop.dev>,
 Tarun Patanjali <tarun.patanjali@utexas.edu>,
 Christopher Elwood <christopher.elwood2024@gmail.com>
Subject: [PATCH v2 2/2] target/riscv: apply pointer masking to Zcmp push/pop
Date: Fri, 18 Dec 2026 22:43:36 -0600
Message-ID: <20261219044336.30784-3-rishab@rispop.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219044336.30784-1-rishab@rispop.dev>
References: <20261219044336.30784-1-rishab@rispop.dev>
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
 target/riscv/tcg/insn_trans/trans_rvzce.c.inc | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/target/riscv/tcg/insn_trans/trans_rvzce.c.inc b/target/riscv/tcg/insn_trans/trans_rvzce.c.inc
index 71b4ca5473..b57b7b88ec 100644
--- a/target/riscv/tcg/insn_trans/trans_rvzce.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvzce.c.inc
@@ -189,6 +189,7 @@ static bool gen_pop(DisasContext *ctx, arg_cmpp *a, bool ret, bool ret_val)
     for (i = X_Sn + 11; i >= 0; i--) {
         if (reg_bitmap & (1 << i)) {
             TCGv dest = dest_gpr(ctx, i);
+            gen_pm_adjust_addr(ctx, addr, addr);
             tcg_gen_qemu_ld_tl(dest, addr, ctx->mem_idx, memop);
             gen_set_gpr(ctx, i, dest);
             tcg_gen_subi_tl(addr, addr, reg_size);
@@ -243,6 +244,7 @@ static bool trans_cm_push(DisasContext *ctx, arg_cm_push *a)
     for (i = X_Sn + 11; i >= 0; i--) {
         if (reg_bitmap & (1 << i)) {
             TCGv val = get_gpr(ctx, i, EXT_NONE);
+            gen_pm_adjust_addr(ctx, addr, addr);
             tcg_gen_qemu_st_tl(val, addr, ctx->mem_idx, memop);
             tcg_gen_subi_tl(addr, addr, reg_size);
         }
-- 
2.56.1


