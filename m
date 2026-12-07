Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F2E606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:49:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Su5Whppe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaavK-0000o3-3y; Mon, 07 Dec 2026 10:46:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaauz-0000gS-3x
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:46:21 -0500
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaauw-0000TY-JT
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:46:20 -0500
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-c4d28f75d62so514995166b.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 07:46:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796658376; x=1797263176; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=m66mqBWO07eUE8+UMpvOMNBqALv8sefAg5JNX2qbqSI=;
 b=Su5WhppeNBPKV5879sdyz87mNX4lUsywRSnrvotgP7i2nhdv3wE/S4x5eb1/OYkNIv
 6EAe8aU7CbEXJgVnFu/iiaEaGVIo1wvuuKEF1158EQHk14WCXQAWdlkobymakeD98nlL
 HAt5ZNVo53J/tQnwnXsWOx+BwV+IBDvmTbUdlwmauOWZ/r1lInCi3mAJa6DPFfAurVYm
 VNl0ZTmvVMyNP9gQx4Y6lfuCHeKyhqHJQaUSzwgvYqIisb4krjZb1WV/bhYsDy6Cm/eS
 qvRuJEmpi3tcsqEKM6Y4mC/S9dxpv3vP0g6r9Sp+xtErx1lyDKPmBGXRFi4jOUugSclH
 1zyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796658376; x=1797263176;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=m66mqBWO07eUE8+UMpvOMNBqALv8sefAg5JNX2qbqSI=;
 b=E/OfW0MLqVabS6lcuP1Jl9YMjPmgyZZ1zg4BjP0+GAKg6KGpTSAXczn4nPLbcRl55U
 E8hlzeqms8ZR6xLCp7ZIx7FrKcfII8PzbxH1/PMnLgonXkSc8AqsDb4C0wtKcuAVXWgt
 bow0yaJDMY/FcOBaeRsLVL+g2U1CdQDRADqtW0+UOwAunOXe9L7vNK/aj4/haIeFJamO
 //b5m0Ksh2w5FWviLVp8d6hSRnKiJEamcJPU+RjA+rM8b4ZBIcUUhzfmcdO63ooUPA80
 PNbY0QlViX75NtThUkipONFu0CLLYF6LhUV/lezkG1Lt7/e9hee9laZA9zAQ9dDFiadj
 HL/Q==
X-Gm-Message-State: APuU4Z8qQIS4jgLPjNYovmFDeES4nb77RmK39BIVlk6dldMCaIaqxo9+
 vkBYh6KCFbbR/eyelIXF0D+RXUpNwBiznh8d0v2oAjQoJMKopT05j08ftRaw7/wQMSG/eXWgkDf
 1c1WjgV4=
X-Gm-Gg: AZFdTZe+9PEfOLdlp2V9y+aJN8GNvpVkgy+F1SNDv03LQX+dPWzHm8Q7JLdCxGsh9+3
 zmVXMi+sQqJn+LGiE4ARuTcaQORFlm2+qieH72LmJcU442LZU9M6LbYpEb7xrgi73YyKG0vy8Rp
 fgghzzlq1nRT5qz8+8eypr8XW+J9SrTrklPL16MaovZRtWMUtXcanXiyN/LsJbpSF/jhGjcsF9I
 pRTSVkeG82ueHF4EaSn0ZxjNQ/uphdDs35qWEX8BzE4kVMQbM8gX2QOc5fxmoXu1VuZR0m68fWC
 KGmnT8hHfIkzHhDVwqakNM49f2iBWgULm/jZdTnI6EZaKxF13xsgmb6gOP+HdssIodMuBOs+YZE
 hl3hh7aXiCZgLndyQeV++ewGRpAvmUES77zVflOf1HJp5amrIcOAVf/KXEn9rdAZJr1H7e4jFoi
 2vgia6c/IX9mPJWZKwZSw52YWbYvb8piq/EZZCkkhI0Gam1XJMLBveogeJJvAf+IXB2YQNi7vAm
 mEeY0tb26xktJYmH7qovNNEA6UPaNkdUVd4NrKykOljOdtw9NT1SnPnpo+m0NMqB8kGKNhoSA8Y
 rhat32/j/GkLO+YyvgiV02sBILR2U3XiqEnDGE7jilSeyxb591p1fMG5nNjdRbtfYT9ZeREBZ1U
 KPiR5/1Uo7B0TgQ+59EiLXBdO2xUtspdXfIEbkwqONijy
X-Received: by 2002:a17:907:1a8a:b0:c55:5c9d:ffa5 with SMTP id
 a640c23a62f3a-c555c9e00fdmr277428666b.23.1796658376148; 
 Mon, 07 Dec 2026 07:46:16 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5573342b0dsm2352066b.47.2026.12.07.07.46.15
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 07:46:15 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v3 07/10] target/arm: translate-a64: set BTYPE on conditional
 branches
Date: Mon,  7 Dec 2026 16:46:04 +0100
Message-ID: <20261207154607.18329-8-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::62e;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ej1-x62e.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Not sure if this design is the right way of doing it though.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/helper-a64-defs.h |  1 +
 target/arm/tcg/helper-a64.c      | 16 ++++++++
 target/arm/tcg/translate-a64.c   | 69 +++++++++++++++++++++++++++++---
 3 files changed, 81 insertions(+), 5 deletions(-)

diff --git a/target/arm/tcg/helper-a64-defs.h b/target/arm/tcg/helper-a64-defs.h
index c3e793927f..cadc508ea3 100644
--- a/target/arm/tcg/helper-a64-defs.h
+++ b/target/arm/tcg/helper-a64-defs.h
@@ -133,6 +133,7 @@ DEF_HELPER_FLAGS_3(guarded_page_check, TCG_CALL_NO_WG, void, env, i32, i32)
 DEF_HELPER_FLAGS_2(guarded_page_br, TCG_CALL_NO_RWG, void, env, vaddr)
 DEF_HELPER_FLAGS_3(guarded_page_b, TCG_CALL_NO_RWG, void, env, vaddr, i32)
 DEF_HELPER_FLAGS_3(guarded_page_bl, TCG_CALL_NO_RWG, void, env, vaddr, i32)
+DEF_HELPER_FLAGS_3(guarded_page_cond, TCG_CALL_NO_RWG, void, env, vaddr, i32)
 
 DEF_HELPER_FLAGS_5(gvec_fdiv_h, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, fpst, i32)
 DEF_HELPER_FLAGS_5(gvec_fdiv_s, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, fpst, i32)
diff --git a/target/arm/tcg/helper-a64.c b/target/arm/tcg/helper-a64.c
index 2d60f6efee..862db1015c 100644
--- a/target/arm/tcg/helper-a64.c
+++ b/target/arm/tcg/helper-a64.c
@@ -1827,3 +1827,19 @@ void HELPER(guarded_page_bl)(CPUARMState *env, vaddr pc, uint32_t small_disp)
         env->btype = 6;
     }
 }
+
+void HELPER(guarded_page_cond)(CPUARMState *env, vaddr pc, uint32_t small_disp)
+{
+    bool is_gp = is_guarded_page(env, pc, GETPC());
+
+    if (is_gp) {
+        if (small_disp) {
+            /* Small displacement */
+            env->btype = 0;
+        } else {
+            env->btype = 5;
+        }
+    } else {
+        env->btype = 7;
+    }
+}
diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index 9fdc9d4dc5..bed377a6c5 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -23,6 +23,7 @@
 #include "helper-sme.h"
 #include "helper-sve.h"
 #include "helper-fp8.h"
+#include "tcg/tcg-op-common.h"
 #include "translate.h"
 #include "translate-a64.h"
 #include "tcg/tcg-op.h"
@@ -592,6 +593,55 @@ static bool gen_direct_branch(DisasContext *s, int64_t diff)
     return gen_indirect_branch(s);
 }
 
+static void set_btype_for_cond_taken(DisasContext *s, int64_t diff)
+{
+    if (dc_isar_feature(aa64_btie, s)) {
+        uint32_t small_disp = false;
+        if (diff >= -32768 && diff < 32768) {
+            small_disp = true;
+        }
+        TCGv_i64 pc = tcg_temp_new_i64();
+        gen_pc_plus_diff(s, pc, 0);
+        gen_helper_guarded_page_cond(tcg_env, pc,
+            tcg_constant_i32(small_disp));
+        s->btype_set = true;
+        s->tbflags_invalid = true;
+    } else {
+        /* no BTIE: btype = 0 */
+    }
+}
+
+static void set_btype_for_cond_rt(DisasContext *s,
+    const DisasCompare64 *c, int64_t diff)
+{
+    TCGv_i64 btype_var = tcg_temp_new_i64();
+    TCGv_i32 btype_var32 = tcg_temp_new_i32();
+
+    if (dc_isar_feature(aa64_btie, s)) {
+        uint32_t small_disp = false;
+        if (diff >= -32768 && diff < 32768) {
+            small_disp = true;
+        }
+        TCGv_i64 pc = tcg_temp_new_i64();
+        gen_pc_plus_diff(s, pc, 0);
+        gen_helper_guarded_page_cond(tcg_env, pc,
+            tcg_constant_i32(small_disp));
+        s->btype_set = true;
+        s->tbflags_invalid = true;
+    } else {
+        /* no BTIE: btype = 0 */
+        return;
+    }
+
+    tcg_gen_ld_i32(btype_var32, tcg_env, offsetof(CPUARMState, btype));
+    tcg_gen_ext_i32_i64(btype_var, btype_var32);
+    tcg_gen_movcond_i64(c->cond, btype_var, c->v1, c->v2,
+        btype_var, tcg_constant_i64(0));
+    tcg_gen_trunc_tl_i32(btype_var32, btype_var);
+    tcg_gen_st_i32(btype_var32, tcg_env,
+                   offsetof(CPUARMState, btype));
+}
+
 static bool gen_cbranch(DisasContext *s, const DisasCompare64 *c,
                         int64_t taken_diff)
 {
@@ -599,6 +649,11 @@ static bool gen_cbranch(DisasContext *s, const DisasCompare64 *c,
     bool may_goto_t = use_goto_tb(s, s->pc_curr + taken_diff);
     bool may_goto_f = use_goto_tb(s, s->pc_curr + not_taken_diff);
 
+    /* in the BTIE case, BTYPE varies on whether the branch is taken */
+    if (dc_isar_feature(aa64_btie, s)) {
+        s->tbflags_invalid = true;
+    }
+
     /*
      * If there is a choice, place a real goto_tb path first.
      * If neither path can use goto_tb, convert to an indirect branch.
@@ -607,6 +662,7 @@ static bool gen_cbranch(DisasContext *s, const DisasCompare64 *c,
         DisasLabel l = gen_disas_label(s);
 
         tcg_gen_brcond_i64(c->cond, c->v1, c->v2, l.label);
+        reset_btype(s);
         gen_goto_tb_int(s, 0, not_taken_diff);
 
         set_disas_label(s, l);
@@ -616,18 +672,25 @@ static bool gen_cbranch(DisasContext *s, const DisasCompare64 *c,
             return true;
         }
         gen_a64_update_pc(s, taken_diff);
+        set_btype_for_cond_taken(s, taken_diff);
     } else if (may_goto_t) {
         DisasLabel l = gen_disas_label(s);
 
         tcg_gen_brcond_i64(tcg_invert_cond(c->cond), c->v1, c->v2, l.label);
+        set_btype_for_cond_taken(s, taken_diff);
         gen_goto_tb_int(s, 1, taken_diff);
 
         set_disas_label(s, l);
         gen_a64_update_pc(s, not_taken_diff);
+        reset_btype(s);
     } else {
         TCGv_i64 pc_t = tcg_temp_new_i64();
         TCGv_i64 pc_f = tcg_temp_new_i64();
 
+        if (dc_isar_feature(aa64_btie, s)) {
+            set_btype_for_cond_rt(s, c, taken_diff);
+        }
+
         gen_pc_plus_diff(s, pc_t, taken_diff);
         gen_pc_plus_diff(s, pc_f, not_taken_diff);
         tcg_gen_movcond_i64(c->cond, cpu_pc, c->v1, c->v2, pc_t, pc_f);
@@ -1850,7 +1913,6 @@ static bool trans_CBZ(DisasContext *s, arg_cbz *a)
         .v2 = tcg_constant_i64(0),
     };
 
-    reset_btype(s);
     return gen_cbranch(s, &c, a->imm);
 }
 
@@ -1862,7 +1924,6 @@ static bool trans_TBZ(DisasContext *s, arg_tbz *a)
         .v2 = tcg_constant_i64(1ULL << a->bitpos),
     };
 
-    reset_btype(s);
     return gen_cbranch(s, &c, a->imm);
 }
 
@@ -1872,7 +1933,7 @@ static bool trans_B_cond(DisasContext *s, arg_B_cond *a)
     if (a->c && !dc_isar_feature(aa64_hbc, s)) {
         return false;
     }
-    reset_btype(s);
+
     if (a->cond < 0x0e) {
         /* genuinely conditional branches */
         DisasCompare64 c;
@@ -1915,7 +1976,6 @@ static bool trans_CB_cond(DisasContext *s, arg_CB_cond *a)
         c.v1 = tm;
     }
 
-    reset_btype(s);
     return gen_cbranch(s, &c, a->imm);
 }
 
@@ -1951,7 +2011,6 @@ static bool trans_CB_cond_imm(DisasContext *s, arg_CB_cond_imm *a)
     }
     c.v2 = tcg_constant_i64(a->imm6);
 
-    reset_btype(s);
     return gen_cbranch(s, &c, a->imm9);
 }
 
-- 
2.54.0 (Apple Git-157)


