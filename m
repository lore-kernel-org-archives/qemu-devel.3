Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D14606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Ql3n/bKj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQLB-0004TX-78; Tue, 01 Dec 2026 11:04:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJt-0000d8-KA
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:03:07 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJr-0006OC-Jy
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:03:05 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f0481b35c9so70436415ad.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:03:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140982; x=1796745782; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qbXgjGc7WGTc7RAjFE7voVhJrJ7cX3MvSPNO8bYMst4=;
 b=Ql3n/bKjsRfto82SBMPQPK+iqj6uB3wodsVfLIyYvBWm7QhDY00J0X2785fNtSPC78
 4eVVRQ7wgs4IpEF4frGMR16mlZcrCgz7RmlIepWG72X0QOq8wbdsy4ByIQi0zHC19Ivy
 vz/FHN7K8hpxFL4m6fGJII3XX8X672NoxaHnqn0U3jkN7yPKaU6SBwWr9RC7nMj31gSV
 zewCujz8/lboTiX6vNdc5ljabaJaOnOODGXtckv9Ur3d/JVVdKqB/YNg7b5UkUR1PZc6
 X5dCChUwe3F3y6OiX7VKOIqzj2dDDs92rsT2iPiJUygCw4m6Bj08u/V2rKs9s+XrCzkY
 NPMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140982; x=1796745782;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qbXgjGc7WGTc7RAjFE7voVhJrJ7cX3MvSPNO8bYMst4=;
 b=NBrRvzo1IonwstGuwcRM5Vvgx91snboC7FlsGsZp1N+lhcclz/Hdq6zuEc+nNMIsRT
 M4tDs6IM6cralo2u7vgOMzPOaLgBeVu/uOHKGOxgDnxgFwKfhexKG9thDyKmdkJ0VLB2
 7k3bhFJO3MiW2CNlz7dw40QoXJ0a07eWDDe97Q+sRSA9PNTgR6ZBJ7xZbKiA+AIzzv7o
 sQHFGZUiIKsHAXECF+tHLu0RJE4ApMvw7X/9NaDy/Q4heVQJFF/8ZREoTGrADS/qaQe0
 PRl1cKfgKnZjY6QXsZ7pMF9VzE7zLSThwY/VtISCW4f6DC2q5srphKIJ2K+Lcf7SR86Y
 BRPw==
X-Gm-Message-State: APuU4Z/aFghlqraY743MbvlY7zsKknS0MIqvunxwBdt6pM2Qb9vAfCT0
 F7kEVBzpMxZSYbKNp6y7nIOt0OaUH64nnqNwsOAmoJOfJU0vrc2ECyy6A4ZWeNqsEMi8SHVTkp8
 ULUbqxok/zgOfwPECMX8e0R+r+KRWnMJBZj7Tz8IkIWsSh+qPwiJZulXagRyfxEsA3tM5FypxcY
 oouf5pUxO7MTGSdtd/ngnqXWUBeff9ejarfhwa
X-Gm-Gg: AZFdTZdN0ThA7ggGwMoHoUi07Ea/Q1oP99yiOMsMrsRY9g2bVXT2wqX5dENXLv91rjW
 LcvAV0+JoUckhVBHMKSxwskHA5dE869d0y9woHMgH0pvZc6kTvkatnS25yMQlznJA64qd9ztdyh
 0eqR2OwEOz9uMxPqMFykEJtWFf4nHMTaQFUA4sCPRQ6L7twvyZSl6DW/DUyLz6qH7HSratqkUed
 TmFAPV6czmGAeuaaZ9gia69H0Sj15iXMDEtEBoSo2qsQE42TnvN3Lkx948iFvkdRlsGTtZm7boU
 F5uXDD51IKjFRivEMnw73NbvaB/cF9sGx8wx9LBknlrJTmFw7PHZtDfyoy+6R1Y922/Ys0aId9C
 zA1KSlP1Qa8DllZ6GP+JggQpOF3Eos8l0Oi8vjAttwBIUM68B9S9/v0LfsB1WKNiceaxHjVFskC
 SAHq9eqBdIiVsB+xJp7b2jaV2COoJ4EutCHyHccOjJZt6mQqz3BFBfnnUv58KeBleqhqvrOgOqI
 8P4A/opb6nck3seGNzR+4NePWVssyvAben96BhVlvYVOmfgiET9IC2+5FNnJ6JQDyJWVoG7DT+e
 hTUeLlHXlDWOPaJsGg7hovpRbL+/wlR3SzuLYa/oL2v+YCjPGq+9Obz1lmAuNxLWkBes9EdBdjt
 FEQDKwXd5WaGhfi8bgypUNDdq8Jnsm8GAjoZaXzIAYSffWCkgEDPbpeT4DhXpLfPNyMQDC9aqg2
 BpQdazqCATMNjpQ2GWTYe7hWQRrXatKMAGBQg=
X-Received: by 2002:a17:902:e542:b0:2ed:12af:13ab with SMTP id
 d9443c01a7336-2f03f2570admr342842675ad.60.1796140981952; 
 Tue, 01 Dec 2026 08:03:01 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.02.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:03:01 -0800 (PST)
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
Subject: [PATCH v1 36/38] target/riscv: rvv: Implement Zvfbdota32f instructions
Date: Wed,  2 Dec 2026 00:00:56 +0800
Message-ID: <20261201160100.1911581-37-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x633.google.com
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

Add support for the Zvfbdota32f FP32 batched dot-product instruction.
The vfbdota.vv instruction performs 8 parallel dot products between
FP32 vectors, accumulating into FP32 elements.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/helper.h                       |  3 ++
 target/riscv/insn32.decode                  |  3 ++
 target/riscv/tcg/insn_trans/trans_rvv.c.inc | 11 +++++
 target/riscv/tcg/vector_helper.c            | 55 +++++++++++++++++++++
 4 files changed, 72 insertions(+)

diff --git a/target/riscv/helper.h b/target/riscv/helper.h
index e0dbf60b3aa..f2688f75e96 100644
--- a/target/riscv/helper.h
+++ b/target/riscv/helper.h
@@ -1413,6 +1413,9 @@ DEF_HELPER_7(vfwbdota_vv, void, ptr, ptr, ptr, ptr, i32, env, i32)
 DEF_HELPER_7(vfqwbdota_vv, void, ptr, ptr, ptr, ptr, i32, env, i32)
 DEF_HELPER_7(vfqwbdota_alt_vv, void, ptr, ptr, ptr, ptr, i32, env, i32)
 
+/* Zvfbdota32f - FP32 batched dot product */
+DEF_HELPER_7(vfbdota_vv, void, ptr, ptr, ptr, ptr, i32, env, i32)
+
 /* SiFive Custom int8 Matrix-Multiply */
 DEF_HELPER_5(sf_vqmaccu_4x8x4, void, ptr, ptr, ptr, env, i32)
 DEF_HELPER_5(sf_vqmacc_4x8x4, void, ptr, ptr, ptr, env, i32)
diff --git a/target/riscv/insn32.decode b/target/riscv/insn32.decode
index 48597915f7b..7fdb7eb54da 100644
--- a/target/riscv/insn32.decode
+++ b/target/riscv/insn32.decode
@@ -1112,6 +1112,9 @@ vfwbdota_vv 101100 . ..... ..... 001 ..... 1110111 @r_vm
 vfqwbdota_vv     101110 . ..... ..... 001 ..... 1110111 @r_vm
 vfqwbdota_alt_vv 101111 . ..... ..... 001 ..... 1110111 @r_vm
 
+# *** Zvfbdota32f FP32 Batched Dot-Product Extension ***
+vfbdota_vv  101011 . ..... ..... 001 ..... 1110111 @r_vm
+
 # *** Zvfqwdota8f OCP FP8 Dot-Product Extension ***
 vfqwdota_vv     100110 . ..... ..... 001 ..... 1110111 @r_vm
 vfqwdota_alt_vv 100111 . ..... ..... 001 ..... 1110111 @r_vm
diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
index 6f8f283fc16..3ff8174186b 100644
--- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
@@ -4327,3 +4327,14 @@ static bool vext_vfqwbdota_check(DisasContext *s, arg_rmrr * a)
 
 GEN_ZVBDOTA_FP_TRANS(vfqwbdota_vv, vext_vfqwbdota_check, MO_32)
 GEN_ZVBDOTA_FP_TRANS(vfqwbdota_alt_vv, vext_vfqwbdota_check, MO_32)
+
+/* Zvfbdota32f - FP32 batched dot-product extension */
+static bool vext_vfbdota_check(DisasContext *s, arg_rmrr * a)
+{
+    int32_t sew = s->sew;
+    return s->mstatus_fs != EXT_STATUS_DISABLED &&
+           vext_zvbdota_base_check(s, a, sew) &&
+           (s->cfg_ptr->ext_zvfbdota32f && sew == MO_32);
+}
+
+GEN_ZVBDOTA_FP_TRANS(vfbdota_vv, vext_vfbdota_check, MO_32)
diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
index 5210fb5d3c0..0a249860348 100644
--- a/target/riscv/tcg/vector_helper.c
+++ b/target/riscv/tcg/vector_helper.c
@@ -6194,3 +6194,58 @@ void HELPER(NAME)(void *vd, void *v0, void *vs1, void *vs2,          \
 GEN_VEXT_ZVBDOTA_FP(vfwbdota_vv, do_dota_bf16)
 GEN_VEXT_ZVBDOTA_FP(vfqwbdota_vv, do_dota_e4m3)
 GEN_VEXT_ZVBDOTA_FP(vfqwbdota_alt_vv, do_dota_e5m2)
+
+/*
+ * Zvfbdota32f - FP32 batched dot product
+ */
+void HELPER(vfbdota_vv)(void *vd, void *v0, void *vs1, void *vs2, uint32_t ci,
+                        CPURISCVState *env, uint32_t desc)
+{
+    uint32_t vm = vext_vm(desc);
+    uint32_t vl = env->vl;
+    uint32_t vta = vext_vta(desc);
+    uint32_t vlenb = riscv_cpu_cfg(env)->vlenb;
+    uint32_t vlmax = vlenb >> MO_32;
+    uint32_t total_elems = vext_zvbdota_total_elems(desc, sizeof(float32));
+    uint32_t n, k;
+    float32 acc, prod, a, b;
+    bool vs1_gathered = false;
+    g_autofree float32 *a_vec = NULL;
+    g_autofree float32 *b_vec = NULL;
+
+    VSTART_CHECK_EARLY_EXIT(env, vl);
+
+    a_vec = g_new0(float32, vlmax);
+    b_vec = g_new0(float32, vlmax);
+
+    FloatExceptionFlags pre_fflag = get_float_exception_flags(&env->fp_status);
+    for (n = 0; n < 8; n++) {
+        if (!vm && !vext_elem_mask(v0, ci + n)) {
+            continue;
+        }
+
+        if (!vs1_gathered) {
+            for (k = 0; k < vl; k++) {
+                b_vec[k] = *((float32 *)vs1 + H4(k));
+            }
+            vs1_gathered = true;
+        }
+        for (k = 0; k < vl; k++) {
+            a_vec[k] = *((float32 *)vs2 + n * vlmax + H4(k));
+        }
+
+        acc = *((float32 *)vd + H4(ci + n));
+        for (k = 0; k < vlmax; k++) {
+            a = a_vec[k];
+            b = b_vec[k];
+            prod = float32_mul(a, b, &env->fp_status);
+            acc = float32_add(acc, prod, &env->fp_status);
+        }
+        *((float32 *)vd + H4(ci + n)) = acc;
+    }
+    riscv_cpu_check_fflags(env, pre_fflag);
+
+    env->vstart = 0;
+
+    vext_set_elems_1s(vd, vta, (ci + 8) * 4, total_elems * 4);
+}
-- 
2.43.0


