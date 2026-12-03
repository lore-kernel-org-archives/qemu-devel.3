Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A895606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 06:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kH/tpurq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYzrR-00030m-1N; Thu, 03 Dec 2026 01:00:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xYzrP-0002zu-4t
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 01:00:03 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xYzrM-0001i9-1e
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 01:00:02 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f07a960666so109505055ad.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796277599; x=1796882399; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sPZzKUtyVz0JbZ6IPev+gIEKK7nnV/HM4DQYyycRym0=;
 b=kH/tpurqUBIT1KZ6WwdTavVfhXtpyExf8t8CuhQ2sggVrqVK86hkQjLz4tYaueYaYz
 qOl1BXCOSgdc6Dru0sja/U3/fDr8KcRA5c41ONwxAAgOuQQERe+R79f2Rk1Cfb+gQbNm
 I9u2CCD7V7SL+JA+6mjMa6Uq1FL23qcX+2oZvpjqlRh0+ugHFo+crT15GkKGaVgQotGJ
 JNQVYRG2+TVX5e5U58sPb+QIp8Ee4pCvzkov092j01Ll4YRqQMtEQFP3oat/S/HDKiyL
 XZoMPtpB+UbLiiGl/m9g68rC5nNPWh+gjK9N5xyGKkeoPmmZrbIhOE0yxH9YpkZvOSfV
 H4fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796277599; x=1796882399;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sPZzKUtyVz0JbZ6IPev+gIEKK7nnV/HM4DQYyycRym0=;
 b=UoF5CS6EQ+AVRBArMLcqKD+K1OdKzawVOOksy25+2qQOhNbLPaOiZF2RNHRWGK5ABk
 8UkI0AghUx8IdkVzhNYvwR8YJcpnZyXVIg5CeKXTO3UR6JsOqwZr/QgCy4KrrBgD8k2D
 expqNYw1Ipr0zGjXRwaIBXEBkZebn7lVjIejcDGsQ5nuP7yn0OXMsOMbjPVhsPGriRT8
 4UFOo/wdIoQ61VNfLqRIMwIelrwrH5zu2zZA/W3EncOzGbCaUvY6J6id7rPmEkr+X/1d
 /x4Q2ftBZ3Oqw+ja/L41wF899DoSuDHAvcbNrVrXnq1PKV4dZJ8NjrArIuVLaEnFtivQ
 kCBg==
X-Gm-Message-State: APuU4Z/1bx2zcsj0PWMuYlcjPuVKIOZDsOqmXeU5/xQAK2H8nyc5mB6j
 wyjNvpHVDRWcKcdv3i0hsILu9XekbfGS+/ZehSgcgJ3FOKL/ezBxA3tH
X-Gm-Gg: AZFdTZeDxCgMbHIjWbraO5tSt6IPIfLSBgvdHIguOaYsXYC1vdP2kHVc3DaY4KtXkdG
 dbXqDsXekqobM/aTvMriYIILYyD0vk6ZH193gCUciuUIrtQPN0r4L1EY+wZ2wfQjB3X+asBnNzT
 jeaG4ZzmwWY2Kl164Ffp7nYuCkGPVK1llJVuyJAw+5g2dM4z6RPdgINeWoYfDAU+Bv1RYvPO4Nl
 FasjCNNHolI29YJ7uG+YYBziNStci/H/HDNdyxNT401ZFcpmwABuOr6WWFyNSLEBxpbdw1aFley
 PKsKd9gKJYa9xyNs2C+8YJB3KMZg+9/iamMKHB8aZGjKCoshkzYMQHloUFc4fmB39tqGB3cxA8B
 rQjPJKIVQd+cKa0L1K0Jh/msWAnbQP4wR0E05BQPxTymme2oYxBdQ4zs4u12CqYFKtbImbfPYeE
 ylMpKzBTIM5H5BRZfHzfEy0Rut2wyoQREDhWSkHRdUoO1mTHrT+yA3+rW5zTF/HwyEV+RrSi/AM
 lWLbSzh6cx7WlHLqvjMicng8QsZ0XDQmf9dzrPk/eomtdPOZJa0MdfdRDEkS8elWRe12s7+jwVQ
 PwYOmV5KVBOtZlSlNvr1mFBy8077
X-Received: by 2002:a17:902:eccf:b0:2e9:77c0:c7ab with SMTP id
 d9443c01a7336-2f03f1277f8mr449732545ad.29.1796277598624; 
 Wed, 02 Dec 2026 21:59:58 -0800 (PST)
Received: from [127.0.1.1] ([183.6.125.102]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f0d537a522sm142086775ad.47.2026.12.02.21.59.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:59:58 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Date: Thu, 03 Dec 2026 13:59:19 +0800
Subject: [PATCH 3/3] target/riscv: Use GVEC for vmacc.vv and vnmsac.vv
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-optim-rvv_gvec-v1-3-062bda6c3495@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796277580; l=7380;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=NGcyHUBbKlqRScE515YkAJ5PaSH/kqy8VxJrzQtHf/8=;
 b=ulYO0kIavZ0djg/l/dZkO/+o1+bMv23yTWUIxlU/II2CmT9SXY4WQjSf48zKBF9zyVkSCU0vS
 fhoDAU3l3OHBAnfY3R2XQPCE75PZDvs7B0gYLswuseJh/WFdN6ScQvx
X-Developer-Key: i=wxchen0913@gmail.com; a=ed25519;
 pk=FX63IRxmtz1BCNzHxOOWDPTo8L/D0YUxlIKc1WKi7wo=
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x629.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add GVEC inline expansion and helpers for vmacc.vv and vnmsac.vv.

Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
 target/riscv/helper.h                       |   8 ++
 target/riscv/tcg/insn_trans/trans_rvv.c.inc | 115 +++++++++++++++++++++++++++-
 target/riscv/tcg/vector_helper.c            |  10 +++
 3 files changed, 131 insertions(+), 2 deletions(-)

diff --git a/target/riscv/helper.h b/target/riscv/helper.h
index dea63603842ba7d2847ac47f6887634bdd90619f..83849618854520d60b16fe00b8b2b465e6aee814 100644
--- a/target/riscv/helper.h
+++ b/target/riscv/helper.h
@@ -597,10 +597,18 @@ DEF_HELPER_6(vmacc_vv_b, void, ptr, ptr, ptr, ptr, env, i32)
 DEF_HELPER_6(vmacc_vv_h, void, ptr, ptr, ptr, ptr, env, i32)
 DEF_HELPER_6(vmacc_vv_w, void, ptr, ptr, ptr, ptr, env, i32)
 DEF_HELPER_6(vmacc_vv_d, void, ptr, ptr, ptr, ptr, env, i32)
+DEF_HELPER_FLAGS_4(vec_vmacc8, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
+DEF_HELPER_FLAGS_4(vec_vmacc16, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
+DEF_HELPER_FLAGS_4(vec_vmacc32, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
+DEF_HELPER_FLAGS_4(vec_vmacc64, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
 DEF_HELPER_6(vnmsac_vv_b, void, ptr, ptr, ptr, ptr, env, i32)
 DEF_HELPER_6(vnmsac_vv_h, void, ptr, ptr, ptr, ptr, env, i32)
 DEF_HELPER_6(vnmsac_vv_w, void, ptr, ptr, ptr, ptr, env, i32)
 DEF_HELPER_6(vnmsac_vv_d, void, ptr, ptr, ptr, ptr, env, i32)
+DEF_HELPER_FLAGS_4(vec_vnmsac8, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
+DEF_HELPER_FLAGS_4(vec_vnmsac16, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
+DEF_HELPER_FLAGS_4(vec_vnmsac32, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
+DEF_HELPER_FLAGS_4(vec_vnmsac64, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
 DEF_HELPER_6(vmadd_vv_b, void, ptr, ptr, ptr, ptr, env, i32)
 DEF_HELPER_6(vmadd_vv_h, void, ptr, ptr, ptr, ptr, env, i32)
 DEF_HELPER_6(vmadd_vv_w, void, ptr, ptr, ptr, ptr, env, i32)
diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
index 5a4906b83d6d700e9f5f4f1cd6644705e5f6a081..afddccb8907665a01a98fd9b6e290d0cf0fc9f08 100644
--- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
@@ -2125,13 +2125,124 @@ GEN_OPIVX_WIDEN_TRANS(vwmulu_vx, opivx_widen_check)
 GEN_OPIVX_WIDEN_TRANS(vwmulsu_vx, opivx_widen_check)
 
 /* Vector Single-Width Integer Multiply-Add Instructions */
-GEN_OPIVV_TRANS(vmacc_vv, opivv_check)
-GEN_OPIVV_TRANS(vnmsac_vv, opivv_check)
 GEN_OPIVX_TRANS(vmacc_vx, opivx_check)
 GEN_OPIVX_TRANS(vnmsac_vx, opivx_check)
 GEN_OPIVX_TRANS(vmadd_vx, opivx_check)
 GEN_OPIVX_TRANS(vnmsub_vx, opivx_check)
 
+static void gen_vmacc_vec(unsigned vece, TCGv_vec d, TCGv_vec a, TCGv_vec b)
+{
+    tcg_gen_mul_vec(vece, a, a, b);
+    tcg_gen_add_vec(vece, d, d, a);
+}
+
+static void gen_vmacc_i32(TCGv_i32 d, TCGv_i32 a, TCGv_i32 b)
+{
+    tcg_gen_mul_i32(a, a, b);
+    tcg_gen_add_i32(d, d, a);
+}
+
+static void gen_vmacc_i64(TCGv_i64 d, TCGv_i64 a, TCGv_i64 b)
+{
+    tcg_gen_mul_i64(a, a, b);
+    tcg_gen_add_i64(d, d, a);
+}
+
+static void gen_vnmsac_vec(unsigned vece, TCGv_vec d, TCGv_vec a, TCGv_vec b)
+{
+    tcg_gen_mul_vec(vece, a, a, b);
+    tcg_gen_sub_vec(vece, d, d, a);
+}
+
+static void gen_vnmsac_i32(TCGv_i32 d, TCGv_i32 a, TCGv_i32 b)
+{
+    tcg_gen_mul_i32(a, a, b);
+    tcg_gen_sub_i32(d, d, a);
+}
+
+static void gen_vnmsac_i64(TCGv_i64 d, TCGv_i64 a, TCGv_i64 b)
+{
+    tcg_gen_mul_i64(a, a, b);
+    tcg_gen_sub_i64(d, d, a);
+}
+
+static void tcg_gen_gvec_vmacc_vv(unsigned vece, uint32_t dofs,
+                                  uint32_t aofs, uint32_t bofs,
+                                  uint32_t oprsz, uint32_t maxsz)
+{
+    static const TCGOpcode vecop_list[] = {
+        INDEX_op_mul_vec, INDEX_op_add_vec, 0
+    };
+    static const GVecGen3 vmacc_op[4] = {
+        { .fniv = gen_vmacc_vec,
+          .fno = gen_helper_vec_vmacc8,
+          .load_dest = true,
+          .opt_opc = vecop_list,
+          .vece = MO_8 },
+        { .fniv = gen_vmacc_vec,
+          .fno = gen_helper_vec_vmacc16,
+          .load_dest = true,
+          .opt_opc = vecop_list,
+          .vece = MO_16 },
+        { .fni4 = gen_vmacc_i32,
+          .fniv = gen_vmacc_vec,
+          .fno = gen_helper_vec_vmacc32,
+          .load_dest = true,
+          .opt_opc = vecop_list,
+          .vece = MO_32 },
+        { .fni8 = gen_vmacc_i64,
+          .fniv = gen_vmacc_vec,
+          .fno = gen_helper_vec_vmacc64,
+          .load_dest = true,
+          .prefer_i64 = true,
+          .opt_opc = vecop_list,
+          .vece = MO_64 },
+    };
+
+    tcg_debug_assert(vece <= MO_64);
+    tcg_gen_gvec_3(dofs, aofs, bofs, oprsz, maxsz, &vmacc_op[vece]);
+}
+
+static void tcg_gen_gvec_vnmsac_vv(unsigned vece, uint32_t dofs,
+                                   uint32_t aofs, uint32_t bofs,
+                                   uint32_t oprsz, uint32_t maxsz)
+{
+    static const TCGOpcode vecop_list[] = {
+        INDEX_op_mul_vec, INDEX_op_sub_vec, 0
+    };
+    static const GVecGen3 vnmsac_op[4] = {
+        { .fniv = gen_vnmsac_vec,
+          .fno = gen_helper_vec_vnmsac8,
+          .load_dest = true,
+          .opt_opc = vecop_list,
+          .vece = MO_8 },
+        { .fniv = gen_vnmsac_vec,
+          .fno = gen_helper_vec_vnmsac16,
+          .load_dest = true,
+          .opt_opc = vecop_list,
+          .vece = MO_16 },
+        { .fni4 = gen_vnmsac_i32,
+          .fniv = gen_vnmsac_vec,
+          .fno = gen_helper_vec_vnmsac32,
+          .load_dest = true,
+          .opt_opc = vecop_list,
+          .vece = MO_32 },
+        { .fni8 = gen_vnmsac_i64,
+          .fniv = gen_vnmsac_vec,
+          .fno = gen_helper_vec_vnmsac64,
+          .load_dest = true,
+          .prefer_i64 = true,
+          .opt_opc = vecop_list,
+          .vece = MO_64 },
+    };
+
+    tcg_debug_assert(vece <= MO_64);
+    tcg_gen_gvec_3(dofs, aofs, bofs, oprsz, maxsz, &vnmsac_op[vece]);
+}
+
+GEN_OPIVV_GVEC_TRANS(vmacc_vv, vmacc_vv)
+GEN_OPIVV_GVEC_TRANS(vnmsac_vv, vnmsac_vv)
+
 static void gen_vmadd_vec(unsigned vece, TCGv_vec d, TCGv_vec a, TCGv_vec b)
 {
     tcg_gen_mul_vec(vece, b, b, d);
diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
index bfef44a70534bca8a8087bf4fbcea721198b79b0..8897b63c5044cb48822d8bf342cadca09acf4134 100644
--- a/target/riscv/tcg/vector_helper.c
+++ b/target/riscv/tcg/vector_helper.c
@@ -2062,6 +2062,16 @@ GEN_VEXT_VV(vnmsub_vv_h, 2)
 GEN_VEXT_VV(vnmsub_vv_w, 4)
 GEN_VEXT_VV(vnmsub_vv_d, 8)
 
+GEN_VEC_OPIVV3(vec_vmacc8, uint8_t, uint32_t, DO_MACC)
+GEN_VEC_OPIVV3(vec_vmacc16, uint16_t, uint32_t, DO_MACC)
+GEN_VEC_OPIVV3(vec_vmacc32, uint32_t, uint32_t, DO_MACC)
+GEN_VEC_OPIVV3(vec_vmacc64, uint64_t, uint64_t, DO_MACC)
+
+GEN_VEC_OPIVV3(vec_vnmsac8, uint8_t, uint32_t, DO_NMSAC)
+GEN_VEC_OPIVV3(vec_vnmsac16, uint16_t, uint32_t, DO_NMSAC)
+GEN_VEC_OPIVV3(vec_vnmsac32, uint32_t, uint32_t, DO_NMSAC)
+GEN_VEC_OPIVV3(vec_vnmsac64, uint64_t, uint64_t, DO_NMSAC)
+
 GEN_VEC_OPIVV3(vec_vmadd8, uint8_t, uint32_t, DO_MADD)
 GEN_VEC_OPIVV3(vec_vmadd16, uint16_t, uint32_t, DO_MADD)
 GEN_VEC_OPIVV3(vec_vmadd32, uint32_t, uint32_t, DO_MADD)

-- 
2.48.1


