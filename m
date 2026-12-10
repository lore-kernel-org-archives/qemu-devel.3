Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 053C1606A32D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 20:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Du132Frk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbks0-0001aT-Tl; Thu, 10 Dec 2026 15:36:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xbkrx-0001Zq-Gg
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 15:36:01 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xbkrv-0005Ac-Rt
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 15:36:01 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B81AD414D8;
 Thu, 10 Dec 2026 20:35:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2D531F0092B;
 Thu, 10 Dec 2026 20:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796934951;
 bh=FZxtjSA2o4j3lMEmtBU/3pAxbkckrKkPjXDyNiL30N8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Du132FrkBM3WhZOoHbTRAFBt1AmPUOgltSIUdXEETK/v+iXCD5DQ22IDmwGnqfygo
 cavsHVNGvu6sS4S3xhMp0tXTHqsyTcZ4svxY0O9g/Px7qju9p1U2F9HjXCDoyO7bLJ
 CpAFa905/+eU/hYZli5sWvP6ikAFHgfcuVI0n6eT3/OtXRkt9j88GxuhLJb8Cl3r7C
 ZJeH70z+D1BfuteG44IjomoVjDD3Rm9tEVBsC3RZXDZ2BrVUkVKyBsN2VG8TiEZeyt
 b9i3+JbyBbVK5G9ostAU0gvAbvOhMvvL9eimDxzfdEMizlfbSseh+j3BxlXv1oWsfk
 QZL0XDphburTA==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Matt Turner <mattst88@gmail.com>, Helge Deller <deller@gmx.de>,
 Richard Henderson <richard.henderson@linaro.org>
Subject: [PULL for 11.2 1/2] target/hppa: Fix base modification of PA 2.0
 prefetches
Date: Thu, 10 Dec 2026 21:35:46 +0100
Message-ID: <20261210203547.10393-2-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210203547.10393-1-deller@kernel.org>
References: <20261210203547.10393-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.234.252.31; envelope-from=deller@kernel.org;
 helo=sea.source.kernel.org
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matt Turner <mattst88@gmail.com>

A PA 2.0 load to %r0 is a prefetch, but its base modification still
occurs.  trans_nop_addrx adds the unscaled index register to the base,
which is right only for the unscaled indexed form: ldw,mb 8(%r3),%r0
left %r3 alone, and ldwx,s,m with an index of 3 added 3 rather than 12.
Form the offset in trans_nop_addrx as a load does.  Its other users,
fdc, fic and pdc, have neither a displacement nor a scale, so they are
unchanged.

Fixes: b5caa17cdaf1 ("target/hppa: Implement pa2.0 data prefetch instructions")
Cc: qemu-stable@nongnu.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 target/hppa/translate.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/target/hppa/translate.c b/target/hppa/translate.c
index 70bc7deabd..905eda68ea 100644
--- a/target/hppa/translate.c
+++ b/target/hppa/translate.c
@@ -2573,13 +2573,12 @@ static bool trans_getshadowregs(DisasContext *ctx, arg_getshadowregs *a)
 static bool trans_nop_addrx(DisasContext *ctx, arg_ldst *a)
 {
     if (a->m) {
-        TCGv_i64 dest = dest_gpr(ctx, a->b);
-        TCGv_i64 src1 = load_gpr(ctx, a->b);
-        TCGv_i64 src2 = load_gpr(ctx, a->x);
+        TCGv_i64 addr, ofs;
 
         /* The only thing we need to do is the base register modification.  */
-        tcg_gen_add_i64(dest, src1, src2);
-        save_gpr(ctx, a->b, dest);
+        form_gva(ctx, &addr, &ofs, a->b, a->x, a->scale ? a->size : 0,
+                 a->disp, a->sp, a->m, MMU_DISABLED(ctx));
+        save_gpr(ctx, a->b, ofs);
     }
     ctx->null_cond = cond_make_f(ctx);
     return true;
-- 
2.54.0


