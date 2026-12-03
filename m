Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C4B2606A32F
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 06:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZsBrWKM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYzrL-0002z0-TV; Thu, 03 Dec 2026 00:59:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xYzrK-0002yB-2c
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:59:58 -0500
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xYzrH-0000pH-QC
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:59:57 -0500
Received: by mail-pl1-x636.google.com with SMTP id
 d9443c01a7336-2f0426a65e0so78673495ad.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:59:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796277594; x=1796882394; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R/jp5Hqcj8DyBKVNaH+6iKy0aWy88YxDOgJMHtxvnm8=;
 b=oZsBrWKMUTrF+h3gn+iFDteLMtlVWx/N1Pk986XiWWMUiiGN9IMaN5Db/vdT5SOY0R
 lnsSpxSooFhjbRHbykm44dOHwRjz2sMPiR2zSouimK0i/Xa3fgOGAVLIEcAgejOV2YFB
 +3/bmSyRqCZeCzPwPTYe9TGXpfQ0KFRQX03itj+6L9L0usG58Wjhxs+zTQ75QLKM7hd7
 hlRP53VwzKngGcQaUFAmiAZ2XchUFnIa2TKPGHNMGPJHVZthl1iAXQ8g/Vb+Cn/a6nnr
 RpxWA+eSKGBYCGNjTfrjuPUcwZYfZACUKLRFJgT5ZH38RbYs4Tlf/p3nBKaLMQoFjSeY
 ab6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796277594; x=1796882394;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=R/jp5Hqcj8DyBKVNaH+6iKy0aWy88YxDOgJMHtxvnm8=;
 b=nU4NYoqGVPqFbJORUWoQnueMfSUx+mUkXo31mFwUWDwsDfsSKfb+B5W1x8LurlUdkB
 D+mjD2eM8bJFIupWuwchqklmLCK6SDb2b1pXSLbAwoZjaNrFSnC6G0/U9mAZSrm1nvt6
 mpubz6ZbHx6Qpd4Tb38Crdu5zFyIEs9ja6j7rhghCFllJOImCVtJVe1RffbNA3BPQb+Z
 +xC069s3yDd5Sn+Yt5u5wg+Fjqf5JIapDg+6eO5LTBCQd5F7Jlfx30i+W4/woB/Yj15N
 KnfcKhIM6WT6C4v+bbOhBCcvfEEcTT1+uLYJRqCKYWKkurQVlMoTt+XdElqfQv2Cs2M9
 u5ng==
X-Gm-Message-State: APuU4Z/oHfnFlUA4tZ2jD3Y26HSJkRkDC7U9oEAMeMlB3E5E3CxEXby4
 LU9U8bwCDq1LEJRMELQYGwTgKggucvd1EbvrVOPBfGCmRo+SYjT32J8Z
X-Gm-Gg: AZFdTZdaO8oJ0wbGjbdC9t/r+u9JSUQwFgnwIpHDfhqlfpFG4HDeRlPwYXZ4O/cot7Z
 joCebaDV6hP3Q+rtdglHyK3NXketf20C6KUH4D6dXO/5BhzFHnm+Nh27MV7CW/kZyyZVPXFdFEZ
 o78CyrH3virTOl40pb9Oq2PUslorx+SloJHBqtWYXwo7zHHdsezTKcUbEM8ECx89jEMaz0lMvtn
 lajauvgZqAG+Q3O9rQ9MejEFz5eNMRj2g8eQfLG+3XzYzb+N+QXZ+wtIRZzCJ0Sz+nHj/PeTIxS
 AA2eQdgviZLQlUfqFPjTbK+UlK9yQTXpBnBdwu6k8GfmbxU8fAxDkyHsHWCrWuooR1vQwcDUuyL
 4lh9e5mxlqQQ87GYurPQg3fvmAMPiu9ok4XGQZvHcKnNUd8HYnlO3k8Utbi5xUQZN0gnNC2MIxP
 LXthirZKvPFEyfCZ+4C0nQKpZQaRhUIXZopvkghXq9ISbJix2NR5YQo9FWJsXPG5vVGW6kFJSiX
 fCAlVAGg9k7qIkxp3a6CZCG9ghyzJiqol+YUUX/C7F3Zb8F93PatBXOBkNDn0Dcr2BVxByRmK7F
 /SSKthGlVE1ZvjqEkjR/AghP9/dA
X-Received: by 2002:a17:903:110e:b0:2ed:4b23:c417 with SMTP id
 d9443c01a7336-2f0ea4b33a9mr240825955ad.11.1796277594418; 
 Wed, 02 Dec 2026 21:59:54 -0800 (PST)
Received: from [127.0.1.1] ([183.6.125.102]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f0d537a522sm142086775ad.47.2026.12.02.21.59.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:59:54 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Date: Thu, 03 Dec 2026 13:59:18 +0800
Subject: [PATCH 2/3] target/riscv: Use GVEC for vmadd.vv and vnmsub.vv
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-optim-rvv_gvec-v1-2-062bda6c3495@gmail.com>
References: <20261203-optim-rvv_gvec-v1-0-062bda6c3495@gmail.com>
In-Reply-To: <20261203-optim-rvv_gvec-v1-0-062bda6c3495@gmail.com>
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Tao Tang <tangtao1634@phytium.com.cn>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 WX Chen <wxchen0913@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796277580; l=7510;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=89IFzg0KESmnhsixBCzf1LFOgWGwm2D+uK7HLX6+PK8=;
 b=UxT2sslj79j6OEjRtoLF7JUE2aTc2Xi/Yl19MVetmkp/h2DUGQmCGBIJ2S1S88eNGmWlvvJF4
 gP1M9tEICToD9qTEvohbB4LjHz65lUGRUrwDgwQOMVLUNRye/PpaZWz
X-Developer-Key: i=wxchen0913@gmail.com; a=ed25519;
 pk=FX63IRxmtz1BCNzHxOOWDPTo8L/D0YUxlIKc1WKi7wo=
Received-SPF: pass client-ip=2607:f8b0:4864:20::636;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x636.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add GVEC inline expansion and helpers for vmadd.vv and vnmsub.vv.

Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
 target/riscv/helper.h                       |   8 ++
 target/riscv/tcg/insn_trans/trans_rvv.c.inc | 115 +++++++++++++++++++++++++++-
 target/riscv/tcg/vector_helper.c            |  10 +++
 3 files changed, 131 insertions(+), 2 deletions(-)

diff --git a/target/riscv/helper.h b/target/riscv/helper.h
index 1cffcad580c2b92e9d643792b9dd2492d9a8f534..dea63603842ba7d2847ac47f6887634bdd90619f 100644
--- a/target/riscv/helper.h
+++ b/target/riscv/helper.h
@@ -605,10 +605,18 @@ DEF_HELPER_6(vmadd_vv_b, void, ptr, ptr, ptr, ptr, env, i32)
 DEF_HELPER_6(vmadd_vv_h, void, ptr, ptr, ptr, ptr, env, i32)
 DEF_HELPER_6(vmadd_vv_w, void, ptr, ptr, ptr, ptr, env, i32)
 DEF_HELPER_6(vmadd_vv_d, void, ptr, ptr, ptr, ptr, env, i32)
+DEF_HELPER_FLAGS_4(vec_vmadd8, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
+DEF_HELPER_FLAGS_4(vec_vmadd16, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
+DEF_HELPER_FLAGS_4(vec_vmadd32, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
+DEF_HELPER_FLAGS_4(vec_vmadd64, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
 DEF_HELPER_6(vnmsub_vv_b, void, ptr, ptr, ptr, ptr, env, i32)
 DEF_HELPER_6(vnmsub_vv_h, void, ptr, ptr, ptr, ptr, env, i32)
 DEF_HELPER_6(vnmsub_vv_w, void, ptr, ptr, ptr, ptr, env, i32)
 DEF_HELPER_6(vnmsub_vv_d, void, ptr, ptr, ptr, ptr, env, i32)
+DEF_HELPER_FLAGS_4(vec_vnmsub8, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
+DEF_HELPER_FLAGS_4(vec_vnmsub16, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
+DEF_HELPER_FLAGS_4(vec_vnmsub32, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
+DEF_HELPER_FLAGS_4(vec_vnmsub64, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
 DEF_HELPER_6(vmacc_vx_b, void, ptr, ptr, tl, ptr, env, i32)
 DEF_HELPER_6(vmacc_vx_h, void, ptr, ptr, tl, ptr, env, i32)
 DEF_HELPER_6(vmacc_vx_w, void, ptr, ptr, tl, ptr, env, i32)
diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
index 7e1295f33e7d4b7a2ff26cbf428f6b5d9eb682ff..5a4906b83d6d700e9f5f4f1cd6644705e5f6a081 100644
--- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
@@ -2127,13 +2127,124 @@ GEN_OPIVX_WIDEN_TRANS(vwmulsu_vx, opivx_widen_check)
 /* Vector Single-Width Integer Multiply-Add Instructions */
 GEN_OPIVV_TRANS(vmacc_vv, opivv_check)
 GEN_OPIVV_TRANS(vnmsac_vv, opivv_check)
-GEN_OPIVV_TRANS(vmadd_vv, opivv_check)
-GEN_OPIVV_TRANS(vnmsub_vv, opivv_check)
 GEN_OPIVX_TRANS(vmacc_vx, opivx_check)
 GEN_OPIVX_TRANS(vnmsac_vx, opivx_check)
 GEN_OPIVX_TRANS(vmadd_vx, opivx_check)
 GEN_OPIVX_TRANS(vnmsub_vx, opivx_check)
 
+static void gen_vmadd_vec(unsigned vece, TCGv_vec d, TCGv_vec a, TCGv_vec b)
+{
+    tcg_gen_mul_vec(vece, b, b, d);
+    tcg_gen_add_vec(vece, d, a, b);
+}
+
+static void gen_vmadd_i32(TCGv_i32 d, TCGv_i32 a, TCGv_i32 b)
+{
+    tcg_gen_mul_i32(b, b, d);
+    tcg_gen_add_i32(d, a, b);
+}
+
+static void gen_vmadd_i64(TCGv_i64 d, TCGv_i64 a, TCGv_i64 b)
+{
+    tcg_gen_mul_i64(b, b, d);
+    tcg_gen_add_i64(d, a, b);
+}
+
+static void gen_vnmsub_vec(unsigned vece, TCGv_vec d, TCGv_vec a, TCGv_vec b)
+{
+    tcg_gen_mul_vec(vece, b, b, d);
+    tcg_gen_sub_vec(vece, d, a, b);
+}
+
+static void gen_vnmsub_i32(TCGv_i32 d, TCGv_i32 a, TCGv_i32 b)
+{
+    tcg_gen_mul_i32(b, b, d);
+    tcg_gen_sub_i32(d, a, b);
+}
+
+static void gen_vnmsub_i64(TCGv_i64 d, TCGv_i64 a, TCGv_i64 b)
+{
+    tcg_gen_mul_i64(b, b, d);
+    tcg_gen_sub_i64(d, a, b);
+}
+
+static void tcg_gen_gvec_vmadd_vv(unsigned vece, uint32_t dofs,
+                                  uint32_t aofs, uint32_t bofs,
+                                  uint32_t oprsz, uint32_t maxsz)
+{
+    static const TCGOpcode vecop_list[] = {
+        INDEX_op_mul_vec, INDEX_op_add_vec, 0
+    };
+    static const GVecGen3 vmadd_op[4] = {
+        { .fniv = gen_vmadd_vec,
+          .fno = gen_helper_vec_vmadd8,
+          .load_dest = true,
+          .opt_opc = vecop_list,
+          .vece = MO_8 },
+        { .fniv = gen_vmadd_vec,
+          .fno = gen_helper_vec_vmadd16,
+          .load_dest = true,
+          .opt_opc = vecop_list,
+          .vece = MO_16 },
+        { .fni4 = gen_vmadd_i32,
+          .fniv = gen_vmadd_vec,
+          .fno = gen_helper_vec_vmadd32,
+          .load_dest = true,
+          .opt_opc = vecop_list,
+          .vece = MO_32 },
+        { .fni8 = gen_vmadd_i64,
+          .fniv = gen_vmadd_vec,
+          .fno = gen_helper_vec_vmadd64,
+          .load_dest = true,
+          .prefer_i64 = true,
+          .opt_opc = vecop_list,
+          .vece = MO_64 },
+    };
+
+    tcg_debug_assert(vece <= MO_64);
+    tcg_gen_gvec_3(dofs, aofs, bofs, oprsz, maxsz, &vmadd_op[vece]);
+}
+
+static void tcg_gen_gvec_vnmsub_vv(unsigned vece, uint32_t dofs,
+                                   uint32_t aofs, uint32_t bofs,
+                                   uint32_t oprsz, uint32_t maxsz)
+{
+    static const TCGOpcode vecop_list[] = {
+        INDEX_op_mul_vec, INDEX_op_sub_vec, 0
+    };
+    static const GVecGen3 vnmsub_op[4] = {
+        { .fniv = gen_vnmsub_vec,
+          .fno = gen_helper_vec_vnmsub8,
+          .load_dest = true,
+          .opt_opc = vecop_list,
+          .vece = MO_8 },
+        { .fniv = gen_vnmsub_vec,
+          .fno = gen_helper_vec_vnmsub16,
+          .load_dest = true,
+          .opt_opc = vecop_list,
+          .vece = MO_16 },
+        { .fni4 = gen_vnmsub_i32,
+          .fniv = gen_vnmsub_vec,
+          .fno = gen_helper_vec_vnmsub32,
+          .load_dest = true,
+          .opt_opc = vecop_list,
+          .vece = MO_32 },
+        { .fni8 = gen_vnmsub_i64,
+          .fniv = gen_vnmsub_vec,
+          .fno = gen_helper_vec_vnmsub64,
+          .load_dest = true,
+          .prefer_i64 = true,
+          .opt_opc = vecop_list,
+          .vece = MO_64 },
+    };
+
+    tcg_debug_assert(vece <= MO_64);
+    tcg_gen_gvec_3(dofs, aofs, bofs, oprsz, maxsz, &vnmsub_op[vece]);
+}
+
+GEN_OPIVV_GVEC_TRANS(vmadd_vv, vmadd_vv)
+GEN_OPIVV_GVEC_TRANS(vnmsub_vv, vnmsub_vv)
+
 /* Vector Widening Integer Multiply-Add Instructions */
 GEN_OPIVV_WIDEN_TRANS(vwmaccu_vv, opivv_overwrite_widen_check)
 GEN_OPIVV_WIDEN_TRANS(vwmacc_vv, opivv_overwrite_widen_check)
diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
index 79908fae0b42e6e47578f98214b860bffd80d6a7..bfef44a70534bca8a8087bf4fbcea721198b79b0 100644
--- a/target/riscv/tcg/vector_helper.c
+++ b/target/riscv/tcg/vector_helper.c
@@ -2062,6 +2062,16 @@ GEN_VEXT_VV(vnmsub_vv_h, 2)
 GEN_VEXT_VV(vnmsub_vv_w, 4)
 GEN_VEXT_VV(vnmsub_vv_d, 8)
 
+GEN_VEC_OPIVV3(vec_vmadd8, uint8_t, uint32_t, DO_MADD)
+GEN_VEC_OPIVV3(vec_vmadd16, uint16_t, uint32_t, DO_MADD)
+GEN_VEC_OPIVV3(vec_vmadd32, uint32_t, uint32_t, DO_MADD)
+GEN_VEC_OPIVV3(vec_vmadd64, uint64_t, uint64_t, DO_MADD)
+
+GEN_VEC_OPIVV3(vec_vnmsub8, uint8_t, uint32_t, DO_NMSUB)
+GEN_VEC_OPIVV3(vec_vnmsub16, uint16_t, uint32_t, DO_NMSUB)
+GEN_VEC_OPIVV3(vec_vnmsub32, uint32_t, uint32_t, DO_NMSUB)
+GEN_VEC_OPIVV3(vec_vnmsub64, uint64_t, uint64_t, DO_NMSUB)
+
 #define OPIVX3(NAME, TD, T1, T2, TX1, TX2, HD, HS2, OP)             \
 static void do_##NAME(void *vd, target_long s1, void *vs2, int i)   \
 {                                                                   \

-- 
2.48.1


