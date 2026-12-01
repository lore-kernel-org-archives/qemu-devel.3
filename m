Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E86606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=HrS7dRIA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQKB-00010l-IN; Tue, 01 Dec 2026 11:03:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIw-0007Zx-1X
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:06 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIt-0002Iv-Hw
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:05 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f0414c1062so71758435ad.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140922; x=1796745722; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aP8pnmQPxLQsL3Pbv1MKrY1GYZ38vnsWPoa1knTlP/c=;
 b=HrS7dRIArfRo0N+NEMG+GTMfcDDlzLo7FmkaB3d/ZxlsF4u8wzbBwgXmYKqo+QqXVD
 B43OGmXnYMup/XfLvIqeoTiE7aZeHmruKAWQ+dXe9Xho5gxc+gzFmHhtq4TF/zM4XeNG
 PbJzj+o6ERexfoowcyKcJmLUcIft3su/vbod6WsUAfgsChtoX1kJzU3Q+mDjGzRGkFpc
 QyP7VHWgwCQVWRYc0kl9bcXFbWaswpLZf2zy8epoDCG/ocB8V4qhk0BRy0vMmne0Tlrp
 eq4UTctyZ+vfKqQju8f7pcuuTGaUJ/Dtn+MTGFOJlFQJG+UwF8vYbC4y0T7fClkuRnXz
 X36w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140922; x=1796745722;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=aP8pnmQPxLQsL3Pbv1MKrY1GYZ38vnsWPoa1knTlP/c=;
 b=emLUT6fVLdMnJqlRYdP2+ImnRPQ4/QK72PwmGnIQXq1THIzuW8lbrNvBS3b7qx0kp3
 ySGRJW254FuBmdJCL37MYuM8CUIHLq7iPW13KwDPypOq1SfOBVqDjqyotZCBwQU0XJy3
 EvULgfcuUflOOUdi8WzavE+i7VjEPyrNOtGZChPCidjAJRjHTLl+ULMPDW+syFnyek9F
 keXZu1uYRL4c2oe2ivEfOqpyybugwkO/Qsb8c2j5SiHBEOJE47/t9bRUK31uxTgGbzrk
 v8J4kAF6HMjnmWgihdeUGeCigSoODoj6sf/3iyUmbc3sgCDwMDqsRmZElOLFEaNmcuke
 oDyQ==
X-Gm-Message-State: APuU4Z8y2IA3XD9uGbW3wamaXrf14aR9RKOM85UYDmHGEv8PRkEVprJG
 zCuVKDQ0I3GW8v9W1ireYj1PdzVcnxwwDGfOv8hEP5iBnN5THBrHrB1JNT0f+kFrYhzedpG04ci
 kI1xrKTsyc8k1+xDRxDtnMlphhKsAk/MF8OJ7FrUhOsUP58nxf5t5r8MSs8aAVbBo+R47LDZ9NA
 sFNMLxWNz4eEU1N+ItFR3iFCXR/0SXTbVj3cDnaqs=
X-Gm-Gg: AZFdTZef7GX9RvgYKCAwlsU6SEWG/Q5yCIkmXuxtm1cXwAG3vX0dChEdpNOkfYhx7gK
 bol28JD2vle42cdoc2y2DnITTD/r8OxSFkB2D/R8+2hY+6fvDnLFUh6CDZHBTnhsLZBUWZgwFjJ
 M9OZukvKjwbeCkOe2tWQp9jdt9FSyrAJxTCszEJ0b5LqD6NG6B19DUWm2JoBPXeauyvtrsGbsQO
 nA+kYcaTOosfGP5tHXIDcBL9/RCNxZHj4Cgl/yYV1TIJQi4iu+ERYiuuAPbmZgcZLK4w96rGvTu
 AAscVsTDgK80ESc3ijWOT4/AlHy+QovFYsM0vHe0hxwAx7ik92q39dWzBtFnZwM2U/D5DayrPPI
 Ry27GpRNhVul+XU9+sJ8LIwCPCNLCCQkI561uvNkbM4OKi83LNpMSISTJi412whFf00JQdEM+Us
 nS9eDNjX2AdxIAIOY0YVghZaQ3QhrP2GI+Ca+TSjcts0cB3WDrPVFQG5RmErbLIxj6CZHANOhHg
 lvA9ODTOIZhBdCV5CeHI7kItW5obDP7uQf9GR7LABeJ7XSZxS9DCHh3r5yjWPbuLa7AjZBnR6XH
 22tSnQWzLxyC5QTFinytBIhxOSvG6N3krVSdTNqwcLHUecI0l+FdGOD1ESinNS+bWU4kyyF/66b
 EGHgwdiY7tz8Ra0Jg0/okMILcajnH2U/AWrQXkrS1FBn8G+WqrCG0+oFQIE1we9wpANkhnRMKkQ
 nRbSQ7FZLJ8bmyTg==
X-Received: by 2002:a17:902:fc86:b0:2f1:2761:b2d4 with SMTP id
 d9443c01a7336-2f12761b541mr127487465ad.1.1796140921947; 
 Tue, 01 Dec 2026 08:02:01 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.01.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:02:01 -0800 (PST)
From: Max Chou <max.chou@sifive.com>
To: qemu-devel@nongnu.org,
	qemu-riscv@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <Alistair.Francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Weiwei Li <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Max Chou <max.chou@sifive.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PATCH v1 17/38] target/riscv: rvv: Implement Zvfqwdota8f instructions
Date: Wed,  2 Dec 2026 00:00:37 +0800
Message-ID: <20261201160100.1911581-18-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x632.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implements the Zvfqwdota8f OCP FP8 dot-product instructions:
- vfqwdota.vv: vs2 is E4M3, vs1 format selected by altfmt (0=E4M3, 1=E5M2)
- vfqwdota.alt.vv: vs2 is E5M2, vs1 format selected by altfmt (0=E4M3, 1=E5M2)

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/helper.h                       |  4 +++
 target/riscv/insn32.decode                  |  4 +++
 target/riscv/tcg/insn_trans/trans_rvv.c.inc | 13 +++++++++
 target/riscv/tcg/vector_helper.c            | 30 ++++++++++++++++++++-
 4 files changed, 50 insertions(+), 1 deletion(-)

diff --git a/target/riscv/helper.h b/target/riscv/helper.h
index a234ad5da22..5dfbe59ea0d 100644
--- a/target/riscv/helper.h
+++ b/target/riscv/helper.h
@@ -1396,6 +1396,10 @@ DEF_HELPER_6(vqwdotas_vv_h, void, ptr, ptr, ptr, ptr, env, i32)
 /* Zvfwdota16bf - BF16 dot product */
 DEF_HELPER_6(vfwdota_vv, void, ptr, ptr, ptr, ptr, env, i32)
 
+/* Zvfqwdota8f - OCP FP8 dot product */
+DEF_HELPER_6(vfqwdota_vv, void, ptr, ptr, ptr, ptr, env, i32)
+DEF_HELPER_6(vfqwdota_alt_vv, void, ptr, ptr, ptr, ptr, env, i32)
+
 /* SiFive Custom int8 Matrix-Multiply */
 DEF_HELPER_5(sf_vqmaccu_4x8x4, void, ptr, ptr, ptr, env, i32)
 DEF_HELPER_5(sf_vqmacc_4x8x4, void, ptr, ptr, ptr, env, i32)
diff --git a/target/riscv/insn32.decode b/target/riscv/insn32.decode
index d800ad99451..def5785f8e2 100644
--- a/target/riscv/insn32.decode
+++ b/target/riscv/insn32.decode
@@ -1104,3 +1104,7 @@ vqwdotas_vv  100111 . ..... ..... 000 ..... 1110111 @r_vm
 
 # *** Zvfwdota16bf BF16 Dot-Product Extension ***
 vfwdota_vv  100100 . ..... ..... 001 ..... 1110111 @r_vm
+
+# *** Zvfqwdota8f OCP FP8 Dot-Product Extension ***
+vfqwdota_vv     100110 . ..... ..... 001 ..... 1110111 @r_vm
+vfqwdota_alt_vv 100111 . ..... ..... 001 ..... 1110111 @r_vm
diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
index f0eb749e48b..fcad57f9dfd 100644
--- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
@@ -4199,3 +4199,16 @@ static bool vext_vfwdota_check(DisasContext *s, arg_rmrr * a)
 }
 
 GEN_ZVDOTA_FP_TRANS(vfwdota_vv, vext_vfwdota_check)
+
+/*
+ * Zvfqwdota8f - OCP FP8 dot-product extension
+ */
+static bool vext_vfqwdota_check(DisasContext *s, arg_rmrr *a)
+{
+    return s->mstatus_fs != EXT_STATUS_DISABLED &&
+           vext_zvdota_base_check(s, a) &&
+           (s->cfg_ptr->ext_zvfqwdota8f && s->sew == MO_8);
+}
+
+GEN_ZVDOTA_FP_TRANS(vfqwdota_vv, vext_vfqwdota_check)
+GEN_ZVDOTA_FP_TRANS(vfqwdota_alt_vv, vext_vfqwdota_check)
diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
index a5b6ad8c7cc..4b16ee9d1d7 100644
--- a/target/riscv/tcg/vector_helper.c
+++ b/target/riscv/tcg/vector_helper.c
@@ -6058,6 +6058,30 @@ static inline float32 op_rvbna_bf16(const bfloat16 *a, const bfloat16 *b,
     return rvbna_dot_bfloat16_bfloat16(a, b, n_prod, status);
 }
 
+#define GEN_RVBNA_FP8(TYPE_VS2)                                          \
+static inline float32 op_rvbna_##TYPE_VS2(const uint8_t *a,              \
+                                          const uint8_t *b,              \
+                                          uint32_t n_prod, bool altfmt,  \
+                                          float_status *status)          \
+{                                                                        \
+    FloatSNaNRule snan_rule = get_snan_rule(status);                     \
+    float32 result;                                                      \
+                                                                         \
+    set_snan_rule(float_snan_never, status);                             \
+    if (altfmt) {                                                        \
+        result = rvbna_dot_float8_##TYPE_VS2##_float8_e5m2(a, b, n_prod, \
+                                                           status);      \
+    } else {                                                             \
+        result = rvbna_dot_float8_##TYPE_VS2##_float8_e4m3(a, b, n_prod, \
+                                                           status);      \
+    }                                                                    \
+    set_snan_rule(snan_rule, status);                                    \
+    return result;                                                       \
+}
+
+GEN_RVBNA_FP8(e4m3)
+GEN_RVBNA_FP8(e5m2)
+
 #define GEN_OP_DOTA_FP(TYPE_VS2, TYPE, HS)                               \
 static void do_dota_##TYPE_VS2(void *vd, void *v0, void *vs1, void *vs2, \
                                uint32_t ci, bool batched,                \
@@ -6117,9 +6141,11 @@ static void do_dota_##TYPE_VS2(void *vd, void *v0, void *vs1, void *vs2, \
 }
 
 GEN_OP_DOTA_FP(bf16, bfloat16, H2)
+GEN_OP_DOTA_FP(e4m3, uint8_t, H1)
+GEN_OP_DOTA_FP(e5m2, uint8_t, H1)
 
 /*
- * Zvfwdota16bf - BF16 dot product
+ * Zvfwdota16bf/Zvfqwdota8f - BF16/OFP8 dot product
  */
 #define GEN_VEXT_ZVDOTA_FP(NAME, OP)                         \
 void HELPER(NAME)(void *vd, void *v0, void *vs1, void *vs2,  \
@@ -6129,3 +6155,5 @@ void HELPER(NAME)(void *vd, void *v0, void *vs1, void *vs2,  \
 }
 
 GEN_VEXT_ZVDOTA_FP(vfwdota_vv, do_dota_bf16)
+GEN_VEXT_ZVDOTA_FP(vfqwdota_vv, do_dota_e4m3)
+GEN_VEXT_ZVDOTA_FP(vfqwdota_alt_vv, do_dota_e5m2)
-- 
2.43.0


