Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3280606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 05:11:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb9x0-0002vu-AS; Wed, 09 Dec 2026 00:10:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zakinko@snowrabbit.org>)
 id 1xb9wy-0002vb-Bl
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 00:10:44 -0500
Received: from bambi.snowrabbit.org ([182.48.54.220])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zakinko@snowrabbit.org>) id 1xb9wu-0006w8-Kx
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 00:10:44 -0500
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
 id E97B4C92FC; Wed,  9 Dec 2026 14:10:38 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, zakinko@snowrabbit.org
Subject: [PATCH] target/alpha: Report the FEN fault at the faulting instruction
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-Id: <20261209051038.E97B4C92FC@bambi.snowrabbit.org>
Date: Wed,  9 Dec 2026 14:10:38 +0900 (JST)
Received-SPF: pass client-ip=182.48.54.220;
 envelope-from=zakinko@snowrabbit.org; helo=bambi.snowrabbit.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A floating-point disabled trap is a fault, and the PC saved for it must
be that of the instruction that caused it, so that the instruction is
executed again once the OS has enabled the FPU (Alpha Architecture
Reference Manual, 4th ed., 19.4.2).  raise_fen used gen_excp(), which
saves the address of the next instruction, as is right for OPCDEC.

NetBSD loads the FPU state lazily on a FEN fault, so the first
floating-point instruction after a context switch was skipped.  Under
-smp 4, sshd now and then failed to start, rejecting LoginGraceTime in
sshd_config as an invalid time value, and FP results in user programs
were wrong.

Fixes: 9d14a0428012 ("target/alpha: Honor the FEN bit")
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
I tested this on NetBSD/alpha 11.1 under clipper with -smp 4, on
current master (1774f22). Six copies of a small static program that
loads a pattern into f0-f30, spins, and stores them back saw 455
mismatches without the patch, every one in f0, and none with it.
Four parallel awk loops summing a series gave the right result in
every run with the patch; without it one awk never finished.

 target/alpha/translate.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/target/alpha/translate.c b/target/alpha/translate.c
index 6f18b8d..6b014eb 100644
--- a/target/alpha/translate.c
+++ b/target/alpha/translate.c
@@ -2824,7 +2824,13 @@ static DisasJumpType translate_one(DisasContext *ctx, uint32_t insn)
         ret = gen_invalid(ctx);
         break;
     raise_fen:
-        ret = gen_excp(ctx, EXCP_FEN, 0);
+        /*
+         * FEN is a fault: the saved PC is that of the faulting insn,
+         * so that it is re-executed once the OS has enabled the FPU.
+         */
+        gen_pc_disp(ctx, cpu_pc, -4);
+        gen_excp_1(EXCP_FEN, 0);
+        ret = DISAS_NORETURN;
         break;
     }
 

