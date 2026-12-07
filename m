Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36259606A680
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gkePsTeG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaavE-0000ll-Hc; Mon, 07 Dec 2026 10:46:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaaux-0000fF-U8
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:46:20 -0500
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaauv-0000RV-3o
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:46:19 -0500
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-c50aaad19fbso423585866b.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 07:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796658375; x=1797263175; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zbGnCAwpAJrwPw2StU139afuro43zAZuAQh/TtoMEiM=;
 b=gkePsTeG3u2FbwSzX3+eXPn0RyBVUoIKlq0FtJkcztGGEXsq+59Qv6aHfIBF0t05rx
 SHQkPIkZp5P5M5BcqLHjZcXUty1/opakpwM2WgsCK81dekJNUvvElXn2W7dpFoKSiooY
 iZzIrv04E3IX1uEg8sKt/HKIxxt8eklegqrDLhGFoUa4dlRYZFNR2oGwrPdPrLPCQng2
 h651F6N9OrSX8cZ8fVGOTBRGOdi1ZyFQdq6xSK26RDNFXvfTCK4a+hazlEABZuBQcIdn
 lee41oYte9QZ4pmn3EgJDgktDRJkX/xw1K3vBkKpbgyLyzkiGlxobcdYXTKmF5u5VoPZ
 QRpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796658375; x=1797263175;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zbGnCAwpAJrwPw2StU139afuro43zAZuAQh/TtoMEiM=;
 b=V3BFqLvGv+/XZc1W68gM98u2IDyBq18wUMx8L9uyNkUItVBNXYN1157S15bXkiWXNx
 s/bLh3OaT6n5bjzuZ63KKeBjEf19w7mvZwetEa1Z9VcZxuyK3/wlabit0twABWZmiIHq
 CKMVEeUABWFNBbQ/l1taDq0Ml0Vkpa4Pn966dwsHogBtoceLmARwOiRdJ8cUuayil9dF
 gKE7r4C4QNmzh0yqj3vx27kFzOoooAjoso+xLDOL+IRRDtiRBdx90SxYLsrwYJYEu2iL
 yVnCcRV5m0J/wMoMA4R/7mmqGlkZNs4ltG2fa3eV3+b/5xbTUoBr3HvB+zqULB2juj8R
 Pfhg==
X-Gm-Message-State: APuU4Z/vQpTv3TKTlRUdXVwGo+e0nYkL06ljFykk+WykgJ/7SheYBqoY
 RiHNU6HDUtqEOOa9D/rjQh03HQDNcKF0zsCYhGdXMp4qR0LmRt7jM4JniNzdpx+s1MKAzE6ejpY
 K8AZNyTI=
X-Gm-Gg: AZFdTZcK63f9skEb1ttzabd4ftYYaa0d7SzYvdfqXCYpqmCnqT8O70bBInag8MNuDU4
 Kqu875aXIT2TdugDw9b69vtWHyi3DYeSgWuVJeN3GL4exwaXGhni68CbVZ97RobmYzVKLvQC+aL
 +c1H4kfAMiPiPUZtmhqJJ3ZSMwN0TpA7c/mCKGXv6Pvih9n4obtUzKO2/yc2Dae1ub7AVbfamVk
 c7jpqX1+q4hMLbCKFI4F4JAXqp3zY2EfTjhth4w2ZK0TScMj6uUI2SyiLnCfIsQdsihaPrlslIU
 wYQyxGiCojlDC7m5FLoNo6R9hJqneYl0oWyP+AAGbaNnVmETKcbwkJcrhOTC94XONjacC4Ih0+4
 hD0i/j+hYT7WWk5xOJKATHUn3iuTBrzsolvC99g6em57mEIgzL/nq2dfoueAZb9bjqeNd/nMWxB
 K1NNNzf+J47a5rkBtq2ob6dZWn8lhZWEq6jBsuTmqrCmGC0S+/41uHDJzmoMaE5OrfCT6QnOVDy
 zTwjTixSPLoVHh4c3PQFx7xExTE22INtAtZl6m94Khidgnx+l1c7XMkmTYXrjpxsp1qCGGafTt3
 Cz5JoaDYkO2i7CLxTl0iAeBUkgpEMY/xPyDcyll7MqUH1on20FakbdgTtQCv4YdsincA9CMq962
 ZBfWhVO/qsHuqhSaxUXgsgBLBAc5Q5kCga0kqPD5LH+om
X-Received: by 2002:a17:906:c2d3:b0:c52:6fa0:5f01 with SMTP id
 a640c23a62f3a-c526fa06062mr492216366b.18.1796658375306; 
 Mon, 07 Dec 2026 07:46:15 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5573342b0dsm2352066b.47.2026.12.07.07.46.14
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 07:46:14 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v3 06/10] target/arm: translate-a64: set BTYPE for b/bl
Date: Mon,  7 Dec 2026 16:46:03 +0100
Message-ID: <20261207154607.18329-7-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::629;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ej1-x629.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FEAT_BTIE has BTI on PC-rel branches, add support.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/helper-a64-defs.h |  2 ++
 target/arm/tcg/helper-a64.c      | 31 +++++++++++++++++++++++++
 target/arm/tcg/translate-a64.c   | 40 ++++++++++++++++++++++++++++++--
 3 files changed, 71 insertions(+), 2 deletions(-)

diff --git a/target/arm/tcg/helper-a64-defs.h b/target/arm/tcg/helper-a64-defs.h
index a64bb67d00..c3e793927f 100644
--- a/target/arm/tcg/helper-a64-defs.h
+++ b/target/arm/tcg/helper-a64-defs.h
@@ -131,6 +131,8 @@ DEF_HELPER_4(cpyfe, void, env, i32, i32, i32)
 
 DEF_HELPER_FLAGS_3(guarded_page_check, TCG_CALL_NO_WG, void, env, i32, i32)
 DEF_HELPER_FLAGS_2(guarded_page_br, TCG_CALL_NO_RWG, void, env, vaddr)
+DEF_HELPER_FLAGS_3(guarded_page_b, TCG_CALL_NO_RWG, void, env, vaddr, i32)
+DEF_HELPER_FLAGS_3(guarded_page_bl, TCG_CALL_NO_RWG, void, env, vaddr, i32)
 
 DEF_HELPER_FLAGS_5(gvec_fdiv_h, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, fpst, i32)
 DEF_HELPER_FLAGS_5(gvec_fdiv_s, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, fpst, i32)
diff --git a/target/arm/tcg/helper-a64.c b/target/arm/tcg/helper-a64.c
index 7e96f25033..2d60f6efee 100644
--- a/target/arm/tcg/helper-a64.c
+++ b/target/arm/tcg/helper-a64.c
@@ -1796,3 +1796,34 @@ void HELPER(guarded_page_br)(CPUARMState *env, vaddr pc)
      */
     env->btype = is_guarded_page(env, pc, GETPC()) ? 3 : 1;
 }
+
+/* These are only reached when FEAT_BTIE is enabled */
+void HELPER(guarded_page_b)(CPUARMState *env, vaddr pc, uint32_t small_disp)
+{
+    bool is_egp = is_enhanced_guarded_page(env, pc, GETPC());
+
+    if (is_egp) {
+        env->btype = 0;
+    } else if (small_disp) {
+        /* Small displacement */
+        env->btype = 0;
+    } else {
+        env->btype = 5;
+    }
+}
+
+void HELPER(guarded_page_bl)(CPUARMState *env, vaddr pc, uint32_t small_disp)
+{
+    bool is_egp = is_enhanced_guarded_page(env, pc, GETPC());
+
+    if (is_egp) {
+        if (small_disp) {
+            /* Small displacement */
+            env->btype = 0;
+        } else {
+            env->btype = 6;
+        }
+    } else {
+        env->btype = 6;
+    }
+}
diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index ac1066ea00..9fdc9d4dc5 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -1777,6 +1777,42 @@ static inline void gen_check_sp_alignment(DisasContext *s)
      */
 }
 
+static void set_btype_for_b(DisasContext *s, int64_t diff)
+{
+    if (dc_isar_feature(aa64_btie, s)) {
+        uint32_t small_disp = false;
+        if (diff >= -32768 && diff < 32768) {
+            small_disp = true;
+        }
+        TCGv_i64 pc = tcg_temp_new_i64();
+        gen_pc_plus_diff(s, pc, 0);
+        gen_helper_guarded_page_b(tcg_env, pc,
+            tcg_constant_i32(small_disp));
+        s->btype_set = true;
+        s->tbflags_invalid = true;
+    } else {
+        /* no BTIE: btype = 0 */
+    }
+}
+
+static void set_btype_for_bl(DisasContext *s, int64_t diff)
+{
+    if (dc_isar_feature(aa64_btie, s)) {
+        uint32_t small_disp = false;
+        if (diff >= -32768 && diff < 32768) {
+            small_disp = true;
+        }
+        TCGv_i64 pc = tcg_temp_new_i64();
+        gen_pc_plus_diff(s, pc, 0);
+        gen_helper_guarded_page_bl(tcg_env, pc,
+            tcg_constant_i32(small_disp));
+        s->btype_set = true;
+        s->tbflags_invalid = true;
+    } else {
+        /* no BTIE: btype = 0 */
+    }
+}
+
 /*
  * The instruction disassembly implemented here matches
  * the instruction encoding classifications in chapter C4
@@ -1787,7 +1823,7 @@ static inline void gen_check_sp_alignment(DisasContext *s)
 
 static bool trans_B(DisasContext *s, arg_i *a)
 {
-    reset_btype(s);
+    set_btype_for_b(s, a->imm);
     return gen_direct_branch(s, a->imm);
 }
 
@@ -1801,7 +1837,7 @@ static bool trans_BL(DisasContext *s, arg_i *a)
     }
     tcg_gen_mov_i64(cpu_reg(s, 30), link);
 
-    reset_btype(s);
+    set_btype_for_bl(s, a->imm);
     return gen_direct_branch(s, a->imm);
 }
 
-- 
2.54.0 (Apple Git-157)


