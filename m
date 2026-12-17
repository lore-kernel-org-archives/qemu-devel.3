Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B528C606A334
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=Y6QaW8Bz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeGD5-0004It-4R; Thu, 17 Dec 2026 13:28:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEFA-0005Pk-Vf; Thu, 17 Dec 2026 11:22:27 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEEz-00075r-Ug; Thu, 17 Dec 2026 11:22:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797522943; bh=Ex5uMdds+vnq+dU/5lxeHO42PSnhQYDj0KdEPH/8hjs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Y6QaW8BzVj831Z0Zc9W5LOEDlW/unhQijDqm9wEYbIs1d7z1mE26hEvojLneqaLQ4
 C8WTpeh1wzyB5xo/C5k0KpPybLpdei3ulEi25UUO/rhJhTMpOzt/MtvDewYR242vXJ
 KKOnlaCNx4SImqlE9Lg/tq3NyggZyYzJVEWvgDsQDFzISM44ktIpfT3zGd8zVexbr0
 lHsNC+0H6NUBsExCZW+rPwNZR9LkYU4cmv+8XJY+DVwAiXDovyZLjATVDFQ0/f4313
 Tf+mxb/swnmOojGNDCpQo/ewz0qOow4sGixCNgBU0l1hieUiOZhIjgQ+XtFpIvKA8c
 K5XE30hl5hnEw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 55EBE1F0A7A;
 Thu, 17 Dec 2026 18:55:43 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 4C3AD47BD39;
 Thu, 17 Dec 2026 18:55:43 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 31FECF028C; Thu, 17 Dec 2026 18:55:43 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Matt Turner <mattst88@gmail.com>,
 Helge Deller <deller@gmx.de>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 51/52] target/hppa: Fix base modification of PA 2.0
 prefetches
Date: Thu, 17 Dec 2026 18:55:12 +0300
Message-ID: <20261217155527.2551635-51-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-10.0.17-20261217183944@cover.tls.msk.ru>
References: <qemu-stable-10.0.17-20261217183944@cover.tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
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
(cherry picked from commit 7cc373428841a48611321fecd234b9e950b7edd0)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/target/hppa/translate.c b/target/hppa/translate.c
index b848c23645d..55ff3f75aa0 100644
--- a/target/hppa/translate.c
+++ b/target/hppa/translate.c
@@ -2500,13 +2500,12 @@ static bool trans_getshadowregs(DisasContext *ctx, arg_getshadowregs *a)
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
     ctx->null_cond = cond_make_f();
     return true;
-- 
2.47.3


