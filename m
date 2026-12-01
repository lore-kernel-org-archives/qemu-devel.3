Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D451606A325
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=cy8OWeDv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQKV-00020X-3s; Tue, 01 Dec 2026 11:03:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJS-00089U-8O
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:39 -0500
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJL-00048z-CD
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:34 -0500
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f0213202fdso61721435ad.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140948; x=1796745748; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+nNuOi1iIyadbHamp8lFbydqhj/sU0Uovmqqsy8nhqQ=;
 b=cy8OWeDv08SYKDBLkReMTvcnD7TzoKszdd3HoVXjahDJ4mtYUttC7Up6S4V9cmVrdo
 dZBecuNJYAHF6bo0DOs12X0FnFo7VPoqzPe2z0AwFiiWHOcew9JspkQPj7slxj+q57th
 eHJwzDQ0bCOr1StFWDPvQvCB1HjETwT6ep3xUqY0D/2lsNmzDuO+9CjhFSOybWCactds
 QLPcTBw8y1Pa+O52Ubcpg4bkbXV/12H8ks6QsmhH0rvBp08zNQFLpC+AZH1WuiHusaZu
 QSSvSkRdn1B6JxeagWX+CefVURjlMos/1Wm7QYoo2raome9fmxfT976gDfsc1Y9UK4zB
 E76Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140948; x=1796745748;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+nNuOi1iIyadbHamp8lFbydqhj/sU0Uovmqqsy8nhqQ=;
 b=GWY5JcdT9c0kQLwq9Zn2P+OcFDrWOkp2bVO+N/Szkg09PLT3s3yQLrp8wy6736fN+y
 iljX22PajX14QvDmMVTGrCUAoU8iWFms/y/8FzTuiLXSTPe0jMz4rikjFcA8l0d9JkVy
 N4BHu2q2uChIBpTKUAeABlCJ42YgY6bf/Vxo2I/GuC70rMIuRy87g+iS5VYzwcOIFP7A
 M1Inxx+WvveQfjJB7q0gaC5qiu3z1j5FdMFe6TnPf9VA1UjajQjMagIL0GH5FbCf4Zjd
 G0IsP2J7106uKI+NiXzCqgiAkMyOiy/XpsQeLYW0H3vkpmcJz3PwGx7NwingY12s0LCz
 S14A==
X-Gm-Message-State: APuU4Z/kRmTe0Ci24lAybL3G/x/BEjVpd8aDeG6XIm1RLrBV9an2e2Lk
 +2gkK0NEFfF2ZL6yj9EZD1Lqc6ae0Dmu5jAq6Ey4ZsUt+l9Fzoy54FFJqRAQj5PEcQOze14Fr+m
 y8AxFq5W+BUQO+t3abw9fy+6Rx/BOOKYLudkJBottatpT4qd24nAOdZ9c8O5/72wMBYQIdvpryy
 PafpzwWbME7eAInb1xdaogwAOI+qAQsnnpZqZqbNk=
X-Gm-Gg: AZFdTZcZQgaAuQYB+1b5Ij5W31b8RVjEj1xsev1VSijB9qfCMiXO3GWKT89KdcRfauU
 NP5iiUns73LH0IzZaRXpQQiyMGd2XwHnt+4lVl+j6FLbfkIHvw8aiQ7jtRd54JDGFt0rSxI++k8
 z5THh0dieNn8N59jb084n+rsZs/AteoPo3uE5ZCD8Rbzu0kLDkNBWlcQheJ2pqPigMpsTJUbmlO
 0a7ML1oTYFn13shme5CVGNUOvpoOPMx53WUiCYtzQKOXxVL6BmVOOBOrdZcowgd804UMUKi9mmw
 7HOb0MwdMPBXk8POky1R+Z31LYPLGqI01r8zCOLf+AZuxyFvUstsQohTnZeyTFXZpSUh6UpUDl9
 7uckPMhKlaS4NHk8vTNhWsswEGm6tXwcnitPZjwpNO1mVDy16Vufn88KxLYUvcKIRIBr7ut6WyQ
 rQUgU6UkYhsALsTkSH4PMxTAeWr6aZT2Rbk/ltQkB0mtNk8C+KeO/4zru7OqOmJWPE5XgYtTA8K
 aAVedmIbA3F/bftJKlb+HYdePnCjtSVuHSZe8o0Pb+s2IGEsjV1eQ76JhtEmPOOZZwBM3Bv52RU
 y1ZPvsQBegXy1dilVah6EtM8nuQiBTA/jlffJ+w/iYBfTBh0jgiHvdnJVMi59XY7MCxMmahb/ew
 8k4e/qZRjLd3/v4z9o3hAfHBuh65/QcT7tDcPzUGV5LQP7Ubv86oTYDnbET1eqM9YlmX84eyPEL
 BWgJ0ABneboj8P/A==
X-Received: by 2002:a17:902:ea0c:b0:2ed:107a:4f5d with SMTP id
 d9443c01a7336-2f03ef5a0a9mr430482795ad.1.1796140948275; 
 Tue, 01 Dec 2026 08:02:28 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.02.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:02:27 -0800 (PST)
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
Subject: [PATCH v1 25/38] target/riscv: rvv: Implement Zvqwbdota16i
 instructions
Date: Wed,  2 Dec 2026 00:00:45 +0800
Message-ID: <20261201160100.1911581-26-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x62a.google.com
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
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extend the vqwbdotau.vv and vqwbdotas.vv instructions to support
both 8-bit (Zvqwbdota8i) and 16-bit (Zvqwbdota16i) batched
dot-product operations.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/helper.h                       | 4 +++-
 target/riscv/insn32.decode                  | 2 +-
 target/riscv/tcg/insn_trans/trans_rvv.c.inc | 7 ++++---
 target/riscv/tcg/vector_helper.c            | 4 +++-
 4 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/target/riscv/helper.h b/target/riscv/helper.h
index 81f9db1a801..8493b140059 100644
--- a/target/riscv/helper.h
+++ b/target/riscv/helper.h
@@ -1400,9 +1400,11 @@ DEF_HELPER_6(vfwdota_vv, void, ptr, ptr, ptr, ptr, env, i32)
 DEF_HELPER_6(vfqwdota_vv, void, ptr, ptr, ptr, ptr, env, i32)
 DEF_HELPER_6(vfqwdota_alt_vv, void, ptr, ptr, ptr, ptr, env, i32)
 
-/* Zvqwbdota8i - 8-bit integer batched dot product */
+/* Zvqwbdota8i/Zvqwbdota16i - 8/16-bit integer batched dot product */
 DEF_HELPER_7(vqwbdotau_vv_b, void, ptr, ptr, ptr, ptr, i32, env, i32)
 DEF_HELPER_7(vqwbdotas_vv_b, void, ptr, ptr, ptr, ptr, i32, env, i32)
+DEF_HELPER_7(vqwbdotau_vv_h, void, ptr, ptr, ptr, ptr, i32, env, i32)
+DEF_HELPER_7(vqwbdotas_vv_h, void, ptr, ptr, ptr, ptr, i32, env, i32)
 
 /* SiFive Custom int8 Matrix-Multiply */
 DEF_HELPER_5(sf_vqmaccu_4x8x4, void, ptr, ptr, ptr, env, i32)
diff --git a/target/riscv/insn32.decode b/target/riscv/insn32.decode
index bf325229100..8a06547a570 100644
--- a/target/riscv/insn32.decode
+++ b/target/riscv/insn32.decode
@@ -1109,6 +1109,6 @@ vfwdota_vv  100100 . ..... ..... 001 ..... 1110111 @r_vm
 vfqwdota_vv     100110 . ..... ..... 001 ..... 1110111 @r_vm
 vfqwdota_alt_vv 100111 . ..... ..... 001 ..... 1110111 @r_vm
 
-# *** Zvqwbdota8i 8-bit Integer Batched Dot-Product Extension ***
+# *** Zvqwbdota8i/Zvqwbdota16i Integer Batched Dot-Product Extension ***
 vqwbdotau_vv  101110 . ..... ..... 000 ..... 1110111 @r_vm
 vqwbdotas_vv  101111 . ..... ..... 000 ..... 1110111 @r_vm
diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
index 6e1fc5fde4b..7d5bb1a1139 100644
--- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
@@ -4252,7 +4252,7 @@ static bool zvbdota_trans(DisasContext *s, arg_rmrr *a, int32_t vd_eew,
 static bool trans_##NAME(DisasContext *s, arg_rmrr *a)       \
 {                                                            \
     static gen_helper_zvbdota * const fns[2] = {             \
-        gen_helper_##NAME##_b, NULL,                         \
+        gen_helper_##NAME##_b, gen_helper_##NAME##_h,        \
     };                                                       \
     if (CHECK(s, a)) {                                       \
         return zvbdota_trans(s, a, s->sew + 2, fns[s->sew]); \
@@ -4280,13 +4280,14 @@ static bool vext_zvbdota_base_check(DisasContext *s, arg_rmrr * a,
            vext_check_input_eew(s, a->rs1, s->sew, rs2, s->sew, a->vm);
 }
 
-/* Zvqwbdota8i: 8-bit integer batched dot-product extension */
+/* Zvqwbdota8i/Zvqwbdota16i - 8/16-bit integer batched dot-product extension */
 static bool vext_vqwbdota_check(DisasContext *s, arg_rmrr *a)
 {
     int32_t sew = s->sew;
     int32_t vd_eew = sew + 2;
     return vext_zvbdota_base_check(s, a, vd_eew) &&
-           (s->cfg_ptr->ext_zvqwbdota8i && sew == MO_8);
+           ((s->cfg_ptr->ext_zvqwbdota8i && sew == MO_8) ||
+            (s->cfg_ptr->ext_zvqwbdota16i && s->sew == MO_16));
 }
 
 GEN_ZVBDOTA_INT_TRANS(vqwbdotau_vv, vext_vqwbdota_check)
diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
index 0c876377b50..3dc9d2feba1 100644
--- a/target/riscv/tcg/vector_helper.c
+++ b/target/riscv/tcg/vector_helper.c
@@ -6056,7 +6056,7 @@ GEN_VEXT_ZVDOTA_INT(vqwdotau_vv_h, do_dotau_h)
 GEN_VEXT_ZVDOTA_INT(vqwdotas_vv_h, do_dotas_h)
 
 /*
- * Zvqwbdota8i - 8-bit integer batched dot product
+ * Zvqwbdota8i/Zvqwbdota16i - 8/16-bit integer batched dot product
  */
 #define GEN_VEXT_ZVBDOTA_INT(NAME, OP)                               \
 void HELPER(NAME)(void *vd, void *v0, void *vs1, void *vs2,          \
@@ -6067,6 +6067,8 @@ void HELPER(NAME)(void *vd, void *v0, void *vs1, void *vs2,          \
 
 GEN_VEXT_ZVBDOTA_INT(vqwbdotau_vv_b, do_dotau_b)
 GEN_VEXT_ZVBDOTA_INT(vqwbdotas_vv_b, do_dotas_b)
+GEN_VEXT_ZVBDOTA_INT(vqwbdotau_vv_h, do_dotau_h)
+GEN_VEXT_ZVBDOTA_INT(vqwbdotas_vv_h, do_dotas_h)
 
 static inline float32 op_rvbna_bf16(const bfloat16 *a, const bfloat16 *b,
                                     uint32_t n_prod, bool altfmt,
-- 
2.43.0


