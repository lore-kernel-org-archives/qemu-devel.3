Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4EB606A32F
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=wlbIewto
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaPGC-0000hZ-8A; Sun, 06 Dec 2026 22:19:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tnuha@proton.me>) id 1xaPG8-0000gl-NR
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 22:19:24 -0500
Received: from mail-06.mail-europe.com ([85.9.210.45])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tnuha@proton.me>) id 1xaPG6-0005zR-0v
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 22:19:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1796613550; x=1796872750;
 bh=f+U8ZsuGNhNrHxc2+oiAGtIX+h3tulbBQoMrGvOAtUM=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=wlbIewtoqOucNB6tyboMDbCH2kfa4nrEQh1goc/uhpp/mN3ny+oeViR8AmaHolzkW
 JlNoVzCY1+3sI+0rTMS+5xar0W0oYyLypeMXb4M30/JIYF2Wrx7r9OJ5bPMwNaYD90
 OL9YH4CPQ+mWLYyU0pOVDFY833ZZ7YKhGTFNhzamuCOboyiCXvSJby0vN+NB/9CH5V
 kkQzOfV6EPFdbuW9FUkwTeWJD9tnXJjrRXiTTrK/TZ2nyykreOfeUmRwGL4xL+aMUQ
 yR4CLd8nnvOln4rp/KN/uqS+MjHD5xdiG3XJ5eZMAyBgRBMDFiutL3iVQvKlw2xYKI
 kRMT6HAHqcK9Q==
Date: Mon, 07 Dec 2026 03:19:05 +0000
To: qemu-devel@nongnu.org
From: ash <tnuha@proton.me>
Cc: Richard Henderson <richard.henderson@linaro.org>, ash <tnuha@proton.me>
Subject: [PATCH 1/2] tcg/optimize: Use 256b integers in `TempOptInfo`
Message-ID: <20261206-simd_arith_transfer_functions-v1-1-2d603dfa8678@proton.me>
In-Reply-To: <20261206-simd_arith_transfer_functions-v1-0-2d603dfa8678@proton.me>
References: <20261206-simd_arith_transfer_functions-v1-0-2d603dfa8678@proton.me>
Feedback-ID: 201379673:user:proton
X-Pm-Message-ID: d5a226e22233fea1ae2534c8273eb8554b60cf6d
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=85.9.210.45; envelope-from=tnuha@proton.me;
 helo=mail-06.mail-europe.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Ashton Hunt <tnuha@proton.me>
---
 tcg/optimize.c | 75 +++++++++++++++++++++++++++++++++++-------------------=
----
 1 file changed, 45 insertions(+), 30 deletions(-)

diff --git a/tcg/optimize.c b/tcg/optimize.c
index a518707887..d9621583de 100644
--- a/tcg/optimize.c
+++ b/tcg/optimize.c
@@ -38,13 +38,15 @@ typedef struct MemCopyInfo {
     TCGType type;
 } MemCopyInfo;
=20
+typedef unsigned _BitInt(256) BitInfo;
+
 typedef struct TempOptInfo {
     TCGTemp *prev_copy;
     TCGTemp *next_copy;
     QSIMPLEQ_HEAD(, MemCopyInfo) mem_copy;
-    uint64_t z_mask;  /* mask bit is 0 if and only if value bit is 0 */
-    uint64_t o_mask;  /* mask bit is 1 if and only if value bit is 1 */
-    uint64_t s_mask;  /* mask bit is 1 if value bit matches msb */
+    BitInfo z_mask;  /* mask bit is 0 if and only if value bit is 0 */
+    BitInfo o_mask;  /* mask bit is 1 if and only if value bit is 1 */
+    BitInfo s_mask;  /* mask bit is 1 if value bit matches msb */
 } TempOptInfo;
=20
 typedef struct OptContext {
@@ -76,13 +78,13 @@ static inline bool ti_is_const(TempOptInfo *ti)
     return ti->z_mask =3D=3D ti->o_mask;
 }
=20
-static inline uint64_t ti_const_val(TempOptInfo *ti)
+static inline BitInfo ti_const_val(TempOptInfo *ti)
 {
     /* If constant, both z_mask and o_mask contain the value. */
     return ti->z_mask;
 }
=20
-static inline bool ti_is_const_val(TempOptInfo *ti, uint64_t val)
+static inline bool ti_is_const_val(TempOptInfo *ti, BitInfo val)
 {
     return ti_is_const(ti) && ti_const_val(ti) =3D=3D val;
 }
@@ -92,7 +94,7 @@ static inline bool ts_is_const(TCGTemp *ts)
     return ti_is_const(ts_info(ts));
 }
=20
-static inline bool ts_is_const_val(TCGTemp *ts, uint64_t val)
+static inline bool ts_is_const_val(TCGTemp *ts, BitInfo val)
 {
     return ti_is_const_val(ts_info(ts), val);
 }
@@ -102,12 +104,12 @@ static inline bool arg_is_const(TCGArg arg)
     return ts_is_const(arg_temp(arg));
 }
=20
-static inline uint64_t arg_const_val(TCGArg arg)
+static inline BitInfo arg_const_val(TCGArg arg)
 {
     return ti_const_val(arg_info(arg));
 }
=20
-static inline bool arg_is_const_val(TCGArg arg, uint64_t val)
+static inline bool arg_is_const_val(TCGArg arg, BitInfo val)
 {
     return ts_is_const_val(arg_temp(arg), val);
 }
@@ -320,7 +322,7 @@ static TCGTemp *find_mem_copy_for(OptContext *ctx, TCGT=
ype type, intptr_t s)
     return NULL;
 }
=20
-static TCGArg arg_new_constant(OptContext *ctx, uint64_t val)
+static TCGArg arg_new_constant(OptContext *ctx, BitInfo val)
 {
     TCGType type =3D ctx->type;
     TCGTemp *ts;
@@ -418,14 +420,14 @@ static bool tcg_opt_gen_mov(OptContext *ctx, TCGOp *o=
p, TCGArg dst, TCGArg src)
 }
=20
 static bool tcg_opt_gen_movi(OptContext *ctx, TCGOp *op,
-                             TCGArg dst, uint64_t val)
+                             TCGArg dst, BitInfo val)
 {
     /* Convert movi to mov with constant temp. */
     return tcg_opt_gen_mov(ctx, op, dst, arg_new_constant(ctx, val));
 }
=20
-static uint64_t do_constant_folding_2(TCGOpcode op, TCGType type,
-                                      uint64_t x, uint64_t y)
+static BitInfo do_constant_folding_2(TCGOpcode op, TCGType type,
+                                     BitInfo x, BitInfo y)
 {
     uint64_t l64, h64;
=20
@@ -626,12 +628,25 @@ static uint64_t do_constant_folding_2(TCGOpcode op, T=
CGType type,
     }
 }
=20
-static uint64_t do_constant_folding(TCGOpcode op, TCGType type,
-                                    uint64_t x, uint64_t y)
+static BitInfo do_constant_folding(TCGOpcode op, TCGType type,
+                                   BitInfo x, BitInfo y)
 {
-    uint64_t res =3D do_constant_folding_2(op, type, x, y);
-    if (type =3D=3D TCG_TYPE_I32) {
-        res =3D (int32_t)res;
+    BitInfo res =3D do_constant_folding_2(op, type, x, y);
+    switch (type) {
+    case TCG_TYPE_I32:
+        res =3D (unsigned _BitInt(32))res;
+        break;
+    case TCG_TYPE_V64:
+    case TCG_TYPE_I64:
+        res =3D (unsigned _BitInt(64))res;
+        break;
+    case TCG_TYPE_V128:
+    case TCG_TYPE_I128:
+        res =3D (unsigned _BitInt(128))res;
+        break;
+    case TCG_TYPE_V256:
+        res =3D (unsigned _BitInt(256))res;
+        break;
     }
     return res;
 }
@@ -737,8 +752,8 @@ static int do_constant_folding_cond(TCGType type, TCGAr=
g x,
                                     TCGArg y, TCGCond c)
 {
     if (arg_is_const(x) && arg_is_const(y)) {
-        uint64_t xv =3D arg_const_val(x);
-        uint64_t yv =3D arg_const_val(y);
+        BitInfo xv =3D arg_const_val(x);
+        BitInfo yv =3D arg_const_val(y);
=20
         switch (type) {
         case TCG_TYPE_I32:
@@ -926,7 +941,7 @@ static bool finish_folding(OptContext *ctx, TCGOp *op)
 static bool fold_const1(OptContext *ctx, TCGOp *op)
 {
     if (arg_is_const(op->args[1])) {
-        uint64_t t =3D arg_const_val(op->args[1]);
+        BitInfo t =3D arg_const_val(op->args[1]);
=20
         t =3D do_constant_folding(op->opc, ctx->type, t, 0);
         return tcg_opt_gen_movi(ctx, op, op->args[0], t);
@@ -937,8 +952,8 @@ static bool fold_const1(OptContext *ctx, TCGOp *op)
 static bool fold_const2(OptContext *ctx, TCGOp *op)
 {
     if (arg_is_const(op->args[1]) && arg_is_const(op->args[2])) {
-        uint64_t t1 =3D arg_const_val(op->args[1]);
-        uint64_t t2 =3D arg_const_val(op->args[2]);
+        BitInfo t1 =3D arg_const_val(op->args[1]);
+        BitInfo t2 =3D arg_const_val(op->args[2]);
=20
         t1 =3D do_constant_folding(op->opc, ctx->type, t1, t2);
         return tcg_opt_gen_movi(ctx, op, op->args[0], t1);
@@ -1090,7 +1105,7 @@ static bool fold_to_not(OptContext *ctx, TCGOp *op, i=
nt idx)
 }
=20
 /* If the binary operation has first argument @i, fold to @i. */
-static bool fold_ix_to_i(OptContext *ctx, TCGOp *op, uint64_t i)
+static bool fold_ix_to_i(OptContext *ctx, TCGOp *op, BitInfo i)
 {
     if (arg_is_const_val(op->args[1], i)) {
         return tcg_opt_gen_movi(ctx, op, op->args[0], i);
@@ -1099,7 +1114,7 @@ static bool fold_ix_to_i(OptContext *ctx, TCGOp *op, =
uint64_t i)
 }
=20
 /* If the binary operation has first argument @i, fold to NOT. */
-static bool fold_ix_to_not(OptContext *ctx, TCGOp *op, uint64_t i)
+static bool fold_ix_to_not(OptContext *ctx, TCGOp *op, BitInfo i)
 {
     if (arg_is_const_val(op->args[1], i)) {
         return fold_to_not(ctx, op, 2);
@@ -1108,7 +1123,7 @@ static bool fold_ix_to_not(OptContext *ctx, TCGOp *op=
, uint64_t i)
 }
=20
 /* If the binary operation has second argument @i, fold to @i. */
-static bool fold_xi_to_i(OptContext *ctx, TCGOp *op, uint64_t i)
+static bool fold_xi_to_i(OptContext *ctx, TCGOp *op, BitInfo i)
 {
     if (arg_is_const_val(op->args[2], i)) {
         return tcg_opt_gen_movi(ctx, op, op->args[0], i);
@@ -1117,7 +1132,7 @@ static bool fold_xi_to_i(OptContext *ctx, TCGOp *op, =
uint64_t i)
 }
=20
 /* If the binary operation has second argument @i, fold to identity. */
-static bool fold_xi_to_x(OptContext *ctx, TCGOp *op, uint64_t i)
+static bool fold_xi_to_x(OptContext *ctx, TCGOp *op, BitInfo i)
 {
     if (arg_is_const_val(op->args[2], i)) {
         return tcg_opt_gen_mov(ctx, op, op->args[0], op->args[1]);
@@ -1126,7 +1141,7 @@ static bool fold_xi_to_x(OptContext *ctx, TCGOp *op, =
uint64_t i)
 }
=20
 /* If the binary operation has second argument @i, fold to NOT. */
-static bool fold_xi_to_not(OptContext *ctx, TCGOp *op, uint64_t i)
+static bool fold_xi_to_not(OptContext *ctx, TCGOp *op, BitInfo i)
 {
     if (arg_is_const_val(op->args[2], i)) {
         return fold_to_not(ctx, op, 1);
@@ -1135,7 +1150,7 @@ static bool fold_xi_to_not(OptContext *ctx, TCGOp *op=
, uint64_t i)
 }
=20
 /* If the binary operation has both arguments equal, fold to @i. */
-static bool fold_xx_to_i(OptContext *ctx, TCGOp *op, uint64_t i)
+static bool fold_xx_to_i(OptContext *ctx, TCGOp *op, BitInfo i)
 {
     if (args_are_copies(op->args[1], op->args[2])) {
         return tcg_opt_gen_movi(ctx, op, op->args[0], i);
@@ -1289,7 +1304,7 @@ static bool fold_addcio(OptContext *ctx, TCGOp *op)
     /* Propagate the known carry-in into a constant, if possible. */
     max =3D ctx->type =3D=3D TCG_TYPE_I32 ? UINT32_MAX : UINT64_MAX;
     if (ti_is_const(t2)) {
-        uint64_t v =3D ti_const_val(t2) & max;
+        BitInfo v =3D ti_const_val(t2) & max;
         if (v < max) {
             op->args[2] =3D arg_new_constant(ctx, v + 1);
             goto do_addco;
@@ -1298,7 +1313,7 @@ static bool fold_addcio(OptContext *ctx, TCGOp *op)
         carry_out =3D 1;
     }
     if (ti_is_const(t1)) {
-        uint64_t v =3D ti_const_val(t1) & max;
+        BitInfo v =3D ti_const_val(t1) & max;
         if (v < max) {
             op->args[1] =3D arg_new_constant(ctx, v + 1);
             goto do_addco;

--=20
2.56.1



