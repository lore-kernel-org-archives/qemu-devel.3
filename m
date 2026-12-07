Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F085E606A31F
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=yfgp6+jI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaPGL-0000kQ-89; Sun, 06 Dec 2026 22:19:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tnuha@proton.me>) id 1xaPGB-0000iE-ML
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 22:19:28 -0500
Received: from mail-05.mail-europe.com ([85.9.206.169])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tnuha@proton.me>) id 1xaPGA-0006G9-0H
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 22:19:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1796613553; x=1796872753;
 bh=zfH7i5EADt9TxXhXa9kq6nNmgmCcRPiqgyILZepxLv0=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=yfgp6+jIk5C0hzLpuXwG0ltG9mU36UkT1WoIViiovkeNguwmnAk/d43vLbYTN+7vn
 ysvQXQKoRNTMhRFFaWx2ILxB8zM8k4EzxhmuKOvDCcQeDkPAhpfa5tyFScihZ0Htub
 yXJaz0UDGApTYHHI9F67AZllpXLHV1Z10kmhc/+diBMSEFWdqL804r7DfpT9wrhQod
 KaagAOC8TemTKhxT3Wx0YHueymCqWUEDMWYLaM36dLAM6Z+0vswFMiMkVoPlEbWP5K
 b5m8u7CwTH5tIC8mwqqN1qJ9wZljugPOJZ5gnqnFUDoQKxWtiX73jnb114J9xRlzP8
 TGA22XKvOdFyQ==
Date: Mon, 07 Dec 2026 03:19:10 +0000
To: qemu-devel@nongnu.org
From: ash <tnuha@proton.me>
Cc: Richard Henderson <richard.henderson@linaro.org>, ash <tnuha@proton.me>
Subject: [PATCH 2/2] tcg/optimize: Add transfer functions for SIMD add and sub
Message-ID: <20261206-simd_arith_transfer_functions-v1-2-2d603dfa8678@proton.me>
In-Reply-To: <20261206-simd_arith_transfer_functions-v1-0-2d603dfa8678@proton.me>
References: <20261206-simd_arith_transfer_functions-v1-0-2d603dfa8678@proton.me>
Feedback-ID: 201379673:user:proton
X-Pm-Message-ID: 86294937eae5cf931872d177e35aa2709186d510
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=85.9.206.169; envelope-from=tnuha@proton.me;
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Ashton Hunt <tnuha@proton.me>
---
 tcg/optimize.c | 77 +++++++++++++++++++++++++++++++++++++++++++++++-------=
----
 1 file changed, 63 insertions(+), 14 deletions(-)

diff --git a/tcg/optimize.c b/tcg/optimize.c
index d9621583de..2ed4d7b3e4 100644
--- a/tcg/optimize.c
+++ b/tcg/optimize.c
@@ -29,6 +29,7 @@
 #include "tcg/tcg-op-common.h"
 #include "tcg-internal.h"
 #include "tcg-has.h"
+#include "tcg/tcg.h"
=20
=20
 typedef struct MemCopyInfo {
@@ -426,12 +427,60 @@ static bool tcg_opt_gen_movi(OptContext *ctx, TCGOp *=
op,
     return tcg_opt_gen_mov(ctx, op, dst, arg_new_constant(ctx, val));
 }
=20
-static BitInfo do_constant_folding_2(TCGOpcode op, TCGType type,
+static inline BitInfo lane_math(BitInfo lane_mask, unsigned shift_factor,
+                                TCGOp *op)
+{
+    bool is_add;
+    BitInfo lhs, rhs;
+
+    is_add =3D op->opc =3D=3D INDEX_op_add_vec;
+
+    lhs =3D (arg_info(op->args[1])->z_mask & lane_mask) >> shift_factor;
+    rhs =3D (arg_info(op->args[2])->z_mask & lane_mask) >> shift_factor;
+
+    return is_add ? rhs + lhs : rhs - lhs;
+}
+
+static BitInfo fold_arith_vec(OptContext *ctx, TCGOp *op)
+{
+    unsigned lane_width, vec_width;
+    BitInfo lane_mask, lane_res, t;
+
+    lane_width =3D 8 << TCGOP_VECE(op);
+    lane_mask =3D (1 << lane_width) - 1;
+    switch (ctx->type) {
+    case TCG_TYPE_V64:
+        vec_width =3D 64;
+        break;
+    case TCG_TYPE_V128:
+        vec_width =3D 128;
+        break;
+    case TCG_TYPE_V256:
+        vec_width =3D 256;
+        break;
+    default:
+        g_assert_not_reached();
+    }
+
+    t =3D 0;
+    for (unsigned lane_no =3D 0; lane_no < vec_width / lane_width; lane_no=
++) {
+        lane_res =3D lane_math(lane_mask, lane_no * lane_width, op);
+        t &=3D ~(lane_mask << (lane_no * lane_width));
+        t |=3D (lane_res) << (lane_no * lane_width);
+    }
+    return t;
+}
+
+static BitInfo do_constant_folding_2(TCGOp *op, OptContext *ctx,
                                      BitInfo x, BitInfo y)
 {
     uint64_t l64, h64;
+    TCGType type =3D ctx->type;
=20
-    switch (op) {
+    switch (op->opc) {
+    case INDEX_op_sub_vec:
+    case INDEX_op_add_vec:
+        return fold_arith_vec(ctx, op);
     case INDEX_op_add:
         return x + y;
=20
@@ -628,11 +677,11 @@ static BitInfo do_constant_folding_2(TCGOpcode op, TC=
GType type,
     }
 }
=20
-static BitInfo do_constant_folding(TCGOpcode op, TCGType type,
+static BitInfo do_constant_folding(TCGOp *op, OptContext *ctx,
                                    BitInfo x, BitInfo y)
 {
-    BitInfo res =3D do_constant_folding_2(op, type, x, y);
-    switch (type) {
+    BitInfo res =3D do_constant_folding_2(op, ctx, x, y);
+    switch (ctx->type) {
     case TCG_TYPE_I32:
         res =3D (unsigned _BitInt(32))res;
         break;
@@ -943,7 +992,7 @@ static bool fold_const1(OptContext *ctx, TCGOp *op)
     if (arg_is_const(op->args[1])) {
         BitInfo t =3D arg_const_val(op->args[1]);
=20
-        t =3D do_constant_folding(op->opc, ctx->type, t, 0);
+        t =3D do_constant_folding(op, ctx, t, 0);
         return tcg_opt_gen_movi(ctx, op, op->args[0], t);
     }
     return false;
@@ -955,7 +1004,7 @@ static bool fold_const2(OptContext *ctx, TCGOp *op)
         BitInfo t1 =3D arg_const_val(op->args[1]);
         BitInfo t2 =3D arg_const_val(op->args[2]);
=20
-        t1 =3D do_constant_folding(op->opc, ctx->type, t1, t2);
+        t1 =3D do_constant_folding(op, ctx, t1, t2);
         return tcg_opt_gen_movi(ctx, op, op->args[0], t1);
     }
     return false;
@@ -1559,12 +1608,12 @@ static bool fold_bswap(OptContext *ctx, TCGOp *op)
=20
     if (ti_is_const(t1)) {
         return tcg_opt_gen_movi(ctx, op, op->args[0],
-                                do_constant_folding(op->opc, ctx->type,
+                                do_constant_folding(op, ctx,
                                                     ti_const_val(t1), flag=
s));
     }
=20
-    z_mask =3D do_constant_folding(op->opc, ctx->type, t1->z_mask, flags);
-    o_mask =3D do_constant_folding(op->opc, ctx->type, t1->o_mask, flags);
+    z_mask =3D do_constant_folding(op, ctx, t1->z_mask, flags);
+    o_mask =3D do_constant_folding(op, ctx, t1->o_mask, flags);
=20
     if (flags & TCG_BSWAP_OS) {
         /* s_mask set */
@@ -1655,7 +1704,7 @@ static bool fold_count_zeros(OptContext *ctx, TCGOp *=
op)
         uint64_t t =3D ti_const_val(t1);
=20
         if (t !=3D 0) {
-            t =3D do_constant_folding(op->opc, ctx->type, t, 0);
+            t =3D do_constant_folding(op, ctx, t, 0);
             return tcg_opt_gen_movi(ctx, op, op->args[0], t);
         }
         return tcg_opt_gen_mov(ctx, op, op->args[0], op->args[2]);
@@ -2776,8 +2825,8 @@ static bool fold_shift(OptContext *ctx, TCGOp *op)
     if (ti_is_const(t2)) {
         int sh =3D ti_const_val(t2);
=20
-        z_mask =3D do_constant_folding(op->opc, ctx->type, z_mask, sh);
-        o_mask =3D do_constant_folding(op->opc, ctx->type, o_mask, sh);
+        z_mask =3D do_constant_folding(op, ctx, z_mask, sh);
+        o_mask =3D do_constant_folding(op, ctx, o_mask, sh);
=20
         switch (op->opc) {
         case INDEX_op_shr:
@@ -2793,7 +2842,7 @@ static bool fold_shift(OptContext *ctx, TCGOp *op)
=20
         case INDEX_op_sar:
         case INDEX_op_shl:
-            s_mask =3D do_constant_folding(op->opc, ctx->type, s_mask, sh)=
;
+            s_mask =3D do_constant_folding(op, ctx, s_mask, sh);
             return fold_masks_zos(ctx, op, z_mask, o_mask, s_mask);
=20
         default:

--=20
2.56.1



