Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89259606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=jHRC5kJv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeFvB-0008NB-QD; Thu, 17 Dec 2026 13:09:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeE36-0002QW-3r; Thu, 17 Dec 2026 11:10:07 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeE2x-0002al-EQ; Thu, 17 Dec 2026 11:09:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797522941; bh=4pPods+w8uN5L+NalJFRwbqCjoyxhRH7YNraKqQ0upo=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=jHRC5kJveKyB1NO/F2UZWo5SBeGlH6F3kM/KjJ8vNGPD90mqng7Z14YO1sbPDx0UL
 Xv6FhDG++2JBcyW2Uy4XcszQh6zONdOz/yPQMoy8One5XBRK1sLJA8jehiNBE3+con
 XCInFLIeQ5RZzP2rGMCYk4qDGn5CHx3/Z1bBh4YMcUX458lK+YHUrw4HR0qzie3DoY
 +3Sp/WaBoG9BSPAj0WC40fMkJ5jLgrIdB/cnYgS8JGf8CkykNVBwKfx3dhdqnk3FRG
 63ENEyDjcgUX2LBgbaCmI6xFiTDLnTLD+5GMkCRHF0FtbM25sTiXijAjqmPK4PLlbL
 qaPmSX09aROXA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id E33381F0A55;
 Thu, 17 Dec 2026 18:55:41 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id DFDBC47BD21;
 Thu, 17 Dec 2026 18:55:41 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id CBB4AF0268; Thu, 17 Dec 2026 18:55:41 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, "Kirill A. Korinsky" <kirill@korins.ky>,
 Helge Deller <deller@gmx.de>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 33/52] target/hppa: Fix tcg_gen_goto_tb assertion
Date: Thu, 17 Dec 2026 18:54:54 +0300
Message-ID: <20261217155527.2551635-33-mjt@tls.msk.ru>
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Kirill A. Korinsky" <kirill@korins.ky>

On hppa a branch may generate three exits from one block, but qemu has
only two slots; the third exit reused slot 0 and badaboom happened.
Try to assign a unique slot to avoid the problem.

Signed-off-by: Kirill A. Korinsky <kirill@korins.ky>
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4835
Signed-off-by: Helge Deller <deller@gmx.de>
(cherry picked from commit bd107c56027e297358af8a12bf1709472f5a77a4)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/target/hppa/translate.c b/target/hppa/translate.c
index 504b29fcca0..b848c23645d 100644
--- a/target/hppa/translate.c
+++ b/target/hppa/translate.c
@@ -85,6 +85,7 @@ typedef struct DisasContext {
     uint32_t tb_flags;
     int mmu_idx;
     int privilege;
+    unsigned goto_tb_idx;
     uint32_t psw_xb;
     bool psw_n_nonzero;
     bool psw_b_next;
@@ -789,7 +790,8 @@ static bool gen_illegal(DisasContext *ctx)
 static bool use_goto_tb(DisasContext *ctx, const DisasIAQE *f,
                         const DisasIAQE *b)
 {
-    return (!iaqe_variable(f) &&
+    return (ctx->goto_tb_idx <= TB_EXIT_IDXMAX &&
+            !iaqe_variable(f) &&
             (b == NULL || !iaqe_variable(b)) &&
             translator_use_goto_tb(&ctx->base, ctx->iaoq_first + f->disp));
 }
@@ -806,11 +808,13 @@ static bool use_nullify_skip(DisasContext *ctx)
                 & TARGET_PAGE_MASK) == 0);
 }
 
-static void gen_goto_tb(DisasContext *ctx, int which,
+static void gen_goto_tb(DisasContext *ctx,
                         const DisasIAQE *f, const DisasIAQE *b)
 {
     install_iaq_entries(ctx, f, b);
     if (use_goto_tb(ctx, f, b)) {
+        unsigned which = ctx->goto_tb_idx++;
+
         tcg_gen_goto_tb(which);
         tcg_gen_exit_tb(ctx->base.tb, which);
     } else {
@@ -1888,7 +1892,7 @@ static bool do_dbranch(DisasContext *ctx, int64_t disp,
             if (use_nullify_skip(ctx)) {
                 nullify_set(ctx, 0);
                 store_psw_xb(ctx, 0);
-                gen_goto_tb(ctx, 0, &ctx->iaq_j, NULL);
+                gen_goto_tb(ctx, &ctx->iaq_j, NULL);
                 ctx->base.is_jmp = DISAS_NORETURN;
                 return true;
             }
@@ -1903,17 +1907,17 @@ static bool do_dbranch(DisasContext *ctx, int64_t disp,
         if (is_n && use_nullify_skip(ctx)) {
             nullify_set(ctx, 0);
             store_psw_xb(ctx, 0);
-            gen_goto_tb(ctx, 0, &ctx->iaq_j, NULL);
+            gen_goto_tb(ctx, &ctx->iaq_j, NULL);
         } else {
             nullify_set(ctx, is_n);
             store_psw_xb(ctx, PSW_B);
-            gen_goto_tb(ctx, 0, &ctx->iaq_b, &ctx->iaq_j);
+            gen_goto_tb(ctx, &ctx->iaq_b, &ctx->iaq_j);
         }
         nullify_end(ctx);
 
         nullify_set(ctx, 0);
         store_psw_xb(ctx, 0);
-        gen_goto_tb(ctx, 1, &ctx->iaq_b, NULL);
+        gen_goto_tb(ctx, &ctx->iaq_b, NULL);
         ctx->base.is_jmp = DISAS_NORETURN;
     }
     return true;
@@ -1945,7 +1949,7 @@ static bool do_cbranch(DisasContext *ctx, int64_t disp, bool is_n,
         nullify_set(ctx, 0);
         store_psw_xb(ctx, 0);
         next = iaqe_incr(&ctx->iaq_b, 4);
-        gen_goto_tb(ctx, 0, &next, NULL);
+        gen_goto_tb(ctx, &next, NULL);
     } else {
         if (!n && ctx->null_lab) {
             gen_set_label(ctx->null_lab);
@@ -1953,7 +1957,7 @@ static bool do_cbranch(DisasContext *ctx, int64_t disp, bool is_n,
         }
         nullify_set(ctx, n);
         store_psw_xb(ctx, 0);
-        gen_goto_tb(ctx, 0, &ctx->iaq_b, NULL);
+        gen_goto_tb(ctx, &ctx->iaq_b, NULL);
     }
 
     gen_set_label(taken);
@@ -1965,11 +1969,11 @@ static bool do_cbranch(DisasContext *ctx, int64_t disp, bool is_n,
     if (n && use_nullify_skip(ctx)) {
         nullify_set(ctx, 0);
         store_psw_xb(ctx, 0);
-        gen_goto_tb(ctx, 1, &next, NULL);
+        gen_goto_tb(ctx, &next, NULL);
     } else {
         nullify_set(ctx, n);
         store_psw_xb(ctx, PSW_B);
-        gen_goto_tb(ctx, 1, &ctx->iaq_b, &next);
+        gen_goto_tb(ctx, &ctx->iaq_b, &next);
     }
 
     /* Not taken: the branch itself was nullified.  */
@@ -4818,7 +4822,7 @@ static void hppa_tr_tb_stop(DisasContextBase *dcbase, CPUState *cs)
             && (ctx->null_cond.c == TCG_COND_NEVER
                 || ctx->null_cond.c == TCG_COND_ALWAYS)) {
             nullify_set(ctx, ctx->null_cond.c == TCG_COND_ALWAYS);
-            gen_goto_tb(ctx, 0, f, b);
+            gen_goto_tb(ctx, f, b);
             break;
         }
         /* FALLTHRU */
-- 
2.47.3


