Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23167606A6A1
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:28:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbu6Y-0003YY-RG; Fri, 11 Dec 2026 01:27:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zakinko@snowrabbit.org>)
 id 1xbu6X-0003YO-1O
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 01:27:41 -0500
Received: from bambi.snowrabbit.org ([182.48.54.220])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zakinko@snowrabbit.org>) id 1xbu6U-0004hX-Bz
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 01:27:40 -0500
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
 id 680CFC92FE; Fri, 11 Dec 2026 15:27:33 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, zakinko@snowrabbit.org
Subject: [PATCH] target/alpha: Check FEN for FTOIT and FTOIS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-Id: <20261211062733.680CFC92FE@bambi.snowrabbit.org>
Date: Fri, 11 Dec 2026 15:27:33 +0900 (JST)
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

FTOIT and FTOIS read a floating-point register, and with FEN clear any
floating-point instruction raises a floating disabled fault (Alpha
Architecture Reference Manual, 4th ed., 4.7.2).  These two were the
only ones left without REQUIRE_FEN, as ITOFT and ITOFS already have it.

On an OS that loads the FPU state lazily, a process whose first
floating-point instruction is FTOIT read the register of the last
process that used the FPU.

Fixes: 9d14a0428012 ("target/alpha: Honor the FEN bit")
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
This goes on top of "target/alpha: Report the FEN fault at the
faulting instruction", which I sent on 9 December; without that one
the FEN fault would skip the FTOIT itself.

On NetBSD/alpha 11.1 under clipper with one CPU, one process kept
0x5a5a5a5a12345678 in f1 and spun, while fresh processes ran FTOIT
or FTOIS on f1 as their first floating-point instruction.  With only
the earlier patch, 48 of 50 FTOIT and 50 of 50 FTOIS runs saw a
non-zero value, the FTOIT ones the other process's pattern.  With
this patch as well, all 100 read zero.

 target/alpha/translate.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/target/alpha/translate.c b/target/alpha/translate.c
index 6b014ebf8e..605f9a2b79 100644
--- a/target/alpha/translate.c
+++ b/target/alpha/translate.c
@@ -2434,6 +2434,7 @@ static DisasJumpType translate_one(DisasContext *ctx, uint32_t insn)
             /* FTOIT */
             REQUIRE_AMASK(FIX);
             REQUIRE_REG_31(rb);
+            REQUIRE_FEN;
             va = load_fpr(ctx, ra);
             tcg_gen_mov_i64(vc, va);
             break;
@@ -2441,6 +2442,7 @@ static DisasJumpType translate_one(DisasContext *ctx, uint32_t insn)
             /* FTOIS */
             REQUIRE_AMASK(FIX);
             REQUIRE_REG_31(rb);
+            REQUIRE_FEN;
             t32 = tcg_temp_new_i32();
             va = load_fpr(ctx, ra);
             gen_helper_s_to_memory(t32, va);

