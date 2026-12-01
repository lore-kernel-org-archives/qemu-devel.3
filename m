Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 072EC606A323
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 22:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RYpPVtF2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYWK7-0003A8-64; Tue, 01 Dec 2026 17:27:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJU-0002fP-H5
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:27:06 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJR-0001t5-Bi
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:27:04 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4b467581b98so115076495e9.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 14:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796164016; x=1796768816; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NQnGyS0nAjK/WF4mC31vpNdpDANt+jvUR26Gm4mH0yE=;
 b=RYpPVtF2WNQ+FNIlbYEM2RAY0xzJA6CDynqgOJT5olapgJ+fwbqeEmEwct4AnJbaJy
 a4dQR5s3gJOm0lkeSVwEF7LPiT68BC0UxdsGl/Xc8PymKxOB+gIeqdVNggI2cIDCHR9U
 RImr1DM9cEOqVWvGT2gBYgnwiyFBrPNaQtJm1O4YlBbpFdtjll82Sp3KdyjYJIns5+18
 yAwlV4hKvbvW5T7ila/t997/olpqAcmoheXhoWVDKpXvLk5ohnDoZpZb3yIEpjlN1BfU
 +0Daszpu3fvfrSrlDxaPStSgMnkra9/cw6AXs0RWOugEdgL583+D+KqBT4R2QcoOpGA2
 A87w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164016; x=1796768816;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NQnGyS0nAjK/WF4mC31vpNdpDANt+jvUR26Gm4mH0yE=;
 b=fBccZ/sJnHIBJoYLL4kHcsrn5RPP52HJC14gScfv+ZXU/ufB50gA9EqedoV8oXnPP0
 cfMCP2gTcmlU/FpmRNddJu+WRF4LnH3FE94t11d524Fpn8LN0/r9En5c9eYEdM5rBJCd
 HZegWTcEL3nVt4aglqrAY/SXWsp36Fyg/KXIio7fEmoj4CeTTXJlIMoE2q40D6X64OhW
 i4rax4YCku3cgxgvo4GwmmAD8FN18GnicB+7Y32pgPWoSG6eBE50VzWur2C9uEG9Bo0p
 3FcQqvaT1/QmwVB9Kam0Ja10TmcgXLPkd///9Pb48ZIgSaD3B9sQh4Q9Wptpd/nXVBfx
 /35g==
X-Gm-Message-State: APuU4Z9h8+OnRekCJwhDy2CFlHSThNazJQYOGO/gZczfi1Xau12qoOv/
 QEAA3shMlaJRyiz43hfwDtkXXjLKYfDnR1IhlY0V+JmfAPY6Ruo2EZS9w1JtI2TXVHYJNY6eVpR
 tsp4fEhA=
X-Gm-Gg: AZFdTZcOmQzzkncL57jpmC47kGxeWI+mY25al7fQvHdkwIjlwWlrU129NKuz4pHq9AJ
 kRGJNS17g5QQdDw/saVEqmWkibge8pqRW9azpJx+oKosm5ko+Rw26j8/vXAJUJd70YCG9vc6u4J
 Zc0ASOB1ogUrwcdel+PbqddJbMU9QdavNYj1lZuhD4e4XzD2eF4m1TWcbcMcRBlzW17q44SJyKK
 m28HYRZ41ng1+bUrq67dyStX1pH5lXPkrtocL+Kw+Pi1KuSSAOz/yD08R0UGXxEr0yBRrtArCUW
 3vWQGacXWanMdSs2ekWHRzIL17L6uWiIK8JJmeK8Lh16Dk4efXcGHo33zCHU8gvOl1zYJyZT3Au
 WjCGveRspirQAf7M6gRPdYAOV6YBHRKwRBplbZNBzXWprmTmWA3qDOaVddwzxgcL8V/rZk0JCDc
 92W9B6qMsOpfNidcjjzgRdfDPZTbsQHi15ZiCQguL+9FkucaUYIIie3ptGpsyAObkdgwLdjsHcc
 4L654azigf7Yabantdi//75oYBvweZGR5jmeTqgzk5ACyUzWxeE67/bzzOuMXtGO+f5m7Pdj+Un
 Bi1sAYfB0Znk7vLjgI5tNgLTx226SfhbETcKN7KODwFRWq1HftGQ1Y5LkP0G3G5NpxX9Uf4NiGH
 BR0cocJsuVuSBB3ILVPAAS167xPSnPRm4xf5V/n2qSqoU8fBveitwPGH+LsRWvuHyYA==
X-Received: by 2002:a05:600c:8b11:b0:4a2:a9:ed5a with SMTP id
 5b1f17b1804b1-4bb88826835mr768298605e9.8.1796164015657; 
 Tue, 01 Dec 2026 14:26:55 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f1b2sm67977856f8f.25.2026.12.01.14.26.52
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 01 Dec 2026 14:26:54 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 08/11] target/arm: translate-a64: set BTYPE on conditional
 branches
Date: Tue,  1 Dec 2026 23:25:40 +0100
Message-ID: <20261201222543.49402-9-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
References: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x332.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Not sure if this design is the right way of doing it though.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/translate-a64.c | 63 +++++++++++++++++++++++++++++++---
 1 file changed, 58 insertions(+), 5 deletions(-)

diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index c883fbf1b0..bcc32dbe0e 100644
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
@@ -598,6 +599,49 @@ static bool gen_direct_branch(DisasContext *s, int64_t diff)
     return gen_indirect_branch(s);
 }
 
+static void set_btype_for_cond_taken(DisasContext *s, int64_t diff)
+{
+    if (dc_isar_feature(aa64_btie, s)) {
+        if (s->bti && diff >= -32768 && diff < 32768) {
+            /* small displacement: btype = 0 */
+        } else if (s->bti) {
+            set_btype(s, 5);
+        } else {
+            set_btype(s, 7);
+        }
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
+    uint32_t btype_val = 0;
+
+    if (dc_isar_feature(aa64_btie, s)) {
+        if (s->bti && diff >= -32768 && diff < 32768) {
+            /* small displacement: btype = 0 */
+        } else if (s->bti) {
+            btype_val = 5;
+        } else {
+            btype_val = 7;
+        }
+    } else {
+        /* no BTIE: btype = 0 */
+    }
+
+    tcg_constant_i32(btype_val);
+    tcg_constant_i32(0);
+    tcg_gen_movcond_i64(c->cond, btype_var, c->v1, c->v2,
+        tcg_constant_i64(btype_val), tcg_constant_i64(0));
+    tcg_gen_trunc_tl_i32(btype_var32, btype_var);
+    tcg_gen_st_i32(btype_var32, tcg_env,
+                   offsetof(CPUARMState, btype));
+}
+
 static bool gen_cbranch(DisasContext *s, const DisasCompare64 *c,
                         int64_t taken_diff)
 {
@@ -605,6 +649,11 @@ static bool gen_cbranch(DisasContext *s, const DisasCompare64 *c,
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
@@ -613,6 +662,7 @@ static bool gen_cbranch(DisasContext *s, const DisasCompare64 *c,
         DisasLabel l = gen_disas_label(s);
 
         tcg_gen_brcond_i64(c->cond, c->v1, c->v2, l.label);
+        reset_btype(s);
         gen_goto_tb_int(s, 0, not_taken_diff);
 
         set_disas_label(s, l);
@@ -622,18 +672,25 @@ static bool gen_cbranch(DisasContext *s, const DisasCompare64 *c,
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
@@ -1850,7 +1907,6 @@ static bool trans_CBZ(DisasContext *s, arg_cbz *a)
         .v2 = tcg_constant_i64(0),
     };
 
-    reset_btype(s);
     return gen_cbranch(s, &c, a->imm);
 }
 
@@ -1862,7 +1918,6 @@ static bool trans_TBZ(DisasContext *s, arg_tbz *a)
         .v2 = tcg_constant_i64(1ULL << a->bitpos),
     };
 
-    reset_btype(s);
     return gen_cbranch(s, &c, a->imm);
 }
 
@@ -1872,7 +1927,7 @@ static bool trans_B_cond(DisasContext *s, arg_B_cond *a)
     if (a->c && !dc_isar_feature(aa64_hbc, s)) {
         return false;
     }
-    reset_btype(s);
+
     if (a->cond < 0x0e) {
         /* genuinely conditional branches */
         DisasCompare64 c;
@@ -1915,7 +1970,6 @@ static bool trans_CB_cond(DisasContext *s, arg_CB_cond *a)
         c.v1 = tm;
     }
 
-    reset_btype(s);
     return gen_cbranch(s, &c, a->imm);
 }
 
@@ -1951,7 +2005,6 @@ static bool trans_CB_cond_imm(DisasContext *s, arg_CB_cond_imm *a)
     }
     c.v2 = tcg_constant_i64(a->imm6);
 
-    reset_btype(s);
     return gen_cbranch(s, &c, a->imm9);
 }
 
-- 
2.54.0 (Apple Git-157)


