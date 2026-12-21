Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56242606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dPOfNrNn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xff3B-0004GM-P2; Mon, 21 Dec 2026 10:11:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iush.wrk@gmail.com>)
 id 1xfa1F-0001Qy-Er
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:49:25 -0500
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <iush.wrk@gmail.com>)
 id 1xfa1D-0007ow-6W
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:49:24 -0500
Received: by mail-dy1-x1335.google.com with SMTP id
 5a478bee46e88-38ab585c86aso1129049eec.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 01:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797846561; x=1798451361; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oEU7APKEiVmEsAT28xSsU9J/ep0j3HzUAL2NRlxXrmc=;
 b=dPOfNrNnxosK96Ah4+SzMDh/8SHKDLgzsLTbY1J8l2tDDEAWhYuhZktL6ve0um1kJq
 ZqgaY5mQ34f+WauZJV1m4EjlmAIxp1jWqUeqsBwNV1rKO7SV5iEITBWScBlmeN54SUsm
 hLNVKN+v2EzWRl9XOrxVu4t9EZKskyGz5uFDuCYSEooti2Nylnqcd0COyGrT3uNHIGJC
 gEGCBVPS7WtD2Jipi17zBwdCqUNirYF+1L8fkNPwbxykApNQzY3SO5ONqR1offYBdCGP
 l59gW2l9eHCzPdp15/ZCZxw4LZTb6OF6LV6hvwDWCUgGvC7fK9VImcpTNNz2I38ZOHnR
 UmYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797846561; x=1798451361;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=oEU7APKEiVmEsAT28xSsU9J/ep0j3HzUAL2NRlxXrmc=;
 b=YBtbdB+dJI5AbOZauUXhOoihl5ZEkc3gDrc2v201IyN53IyYbVRu15F+JQ5VhHCL9a
 JojqJeLebQ/KobAz3+hrRqcVATwZXp6BaBFi+YR+hS74VyPQvIX7MhNSi1jqaB/0cxNI
 Eqli/5wIscmJwgB8K7QGnz2RikaFnNevfNdOOKChaIqP5dG27+TffTLAkZXNJxkOU5ie
 AXmGhHTT6jFYFk+aPGr++jVAC8sQ+2WKhrZ763dYIhPbMcrl9+Aq+hG1CqYpHYegtrdh
 f+rNM/wso8ZNauPpNltETa3ASOVLRpS9+3Qo/rFBcIy+QNbJfFRRqI7XdUWT3yfTYRAQ
 AmCg==
X-Gm-Message-State: AB4q+uGy6wPSan16mfU2exIgFzcU1O3Es+wsxY+dUBg1NopVoI4fM1BQ
 eaTKrOb3jrnyvPmxFa9inZKYrc7X7PG6zLaUcbrqadA+ryaISuK+Rde78sqWJg==
X-Gm-Gg: AZFdTZf6scitRzuBYk84ScdJsj8qMYZ/6fEOpUwPpTgBpQzqFbLYvExmvhQEjKOxRuG
 M3uGO5T//SbvdPPrIsi7PgXVXCUJx13mHZTgLmQ8GjWd82qVknc8Ou2K2k9dpITgMrByOc6oal8
 MKeadyUntSsFoqKCfDRJeOLFlyjTUd7zHSyBn0Yzz7Yy3kc0m+KC0HSPnNVdm95vaP3ECISIOVt
 xeZ+PF6zO49GXGPytHmCsih9iNIoSKePVehoVdS9mHlbs8rE3kNBhidI5d9elaBQzDbcrT/mx0e
 Q8suIaXFEdzIesBydNfK1aEyO7Ryp3MIQaZWBcQ8ATCcq4fFhEGq32OAydc7D1KKsPw2P2Hd7d6
 tUJTBqX/evAZclOuVSm+USxhooSFQ8SbpnHsFkS6I7kzfBwDYCi5sPUXHgWdqPVIYPsA2bfGxWI
 Me3W4lja3u2W2TYcBFSbX5JEoIUZ0kjjas/oibGVlzi89YwZX8x5TrNkNV234EzQdevE9lK0MhA
 D4wVoB1pZA9yFbrCye1uP+UOQWSEypFl40cemMU9oOE7Giv0IgPcxtSt7gDCf3kzzuQ0YdlsIsS
 JE51Cur490QrpQXHfYirgvq20jgnj/XPapwSxnOfApSB9+tZlY1mYnb99WtEdWKf2OUyHDuXiOO
 wlz91xBI4ibmA2+MfLXn5fca8/13KlzQPlQUwu1EeQd6EJ010aq7Q2aN/jFRbtHekpbdx8g==
X-Received: by 2002:a05:7300:50a:b0:379:f7aa:1013 with SMTP id
 5a478bee46e88-38a9a36253dmr9572423eec.15.1797846561588; 
 Mon, 21 Dec 2026 01:49:21 -0800 (PST)
Received: from t14.dsi.edu.net ([14.99.167.142])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a338226sm23279855eec.14.2026.12.21.01.49.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:49:21 -0800 (PST)
From: ahhyoushh <iush.wrk@gmail.com>
To: qemu-devel@nongnu.org
Cc: mark.cave-ayland@ilande.co.uk, atar4qemu@gmail.com, pbonzini@redhat.com,
 marcandre.lureau@redhat.com, berrange@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, alex.bennee@linaro.org,
 ahhyoushh <iush.wrk@gmail.com>
Subject: [PATCH 1/2] target/sparc: Fix directed rounding in FNADD and FNHADD
Date: Mon, 21 Dec 2026 15:18:15 +0530
Message-ID: <20261221094816.2005534-2-iush.wrk@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221094816.2005534-1-iush.wrk@gmail.com>
References: <20261221094816.2005534-1-iush.wrk@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1335;
 envelope-from=iush.wrk@gmail.com; helo=mail-dy1-x1335.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 21 Dec 2026 10:11:31 -0500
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FNADD negates the result after addition and rounding. FNHADD
exhibits the same behaviour following a change to SoftFloat's
float_muladd_negate_result semantics.

Negate both operands before addition in FNADD, preserving NaN
propagation. For FNHADD, negate the product and addend before
the final rounding step.

This follows section 8.5.2, Table 8-3 of the Oracle SPARC
Architecture 2015 specification:
https://www.oracle.com/technetwork/server-storage/sun-sparc-enterprise/documentation/sparc-architecture-2015-2868130.pdf#page=412

The issue was discovered when i was testing SPARC instruction in Rizin:
https://github.com/rizinorg/rizin/pull/7507

Fixes: 3d50b7287e3c ("target/sparc: Implement FHADD, FHSUB, FNHADD, FNADD, FNMUL")
Fixes: abbeb42c1762 ("fpu: Process float_muladd_negate_result after rounding")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5232

Signed-off-by: ahhyoushh <iush.wrk@gmail.com>
---
 target/sparc/fop_helper.c | 28 ++++++++++++++++++----------
 target/sparc/translate.c  |  6 +++---
 2 files changed, 21 insertions(+), 13 deletions(-)

diff --git a/target/sparc/fop_helper.c b/target/sparc/fop_helper.c
index 90aa93f2..f2e54da0 100644
--- a/target/sparc/fop_helper.c
+++ b/target/sparc/fop_helper.c
@@ -360,15 +360,19 @@ float64 HELPER(fmaddd)(CPUSPARCState *env, float64 s1,
 
 float32 HELPER(fnadds)(CPUSPARCState *env, float32 src1, float32 src2)
 {
-    float32 ret = float32_add(src1, src2, &env->fp_status);
+    float32 ret;
 
     /*
-     * NaN inputs or result do not get a sign change.
-     * Nor, apparently, does zero: on hardware, -(x + -x) yields +0.
+     * Negate both operands before addition so rounding uses the final
+     * result sign. Preserve NaN operands for normal propagation.
+     * Exact cancellation produces +0, except when rounding toward
+     * negative infinity.
      */
-    if (!float32_is_any_nan(ret) && !float32_is_zero(ret)) {
-        ret = float32_chs(ret);
+    if (!float32_is_any_nan(src1) && !float32_is_any_nan(src2)) {
+        src1 = float32_chs(src1);
+        src2 = float32_chs(src2);
     }
+    ret = float32_add(src1, src2, &env->fp_status);
     check_ieee_exceptions(env, GETPC());
     return ret;
 }
@@ -387,15 +391,19 @@ float32 HELPER(fnmuls)(CPUSPARCState *env, float32 src1, float32 src2)
 
 float64 HELPER(fnaddd)(CPUSPARCState *env, float64 src1, float64 src2)
 {
-    float64 ret = float64_add(src1, src2, &env->fp_status);
+    float64 ret;
 
     /*
-     * NaN inputs or result do not get a sign change.
-     * Nor, apparently, does zero: on hardware, -(x + -x) yields +0.
+     * Negate both operands before addition so rounding uses the final
+     * result sign. Preserve NaN operands for normal propagation.
+     * Exact cancellation produces +0, except when rounding toward
+     * negative infinity.
      */
-    if (!float64_is_any_nan(ret) && !float64_is_zero(ret)) {
-        ret = float64_chs(ret);
+    if (!float64_is_any_nan(src1) && !float64_is_any_nan(src2)) {
+        src1 = float64_chs(src1);
+        src2 = float64_chs(src2);
     }
+    ret = float64_add(src1, src2, &env->fp_status);
     check_ieee_exceptions(env, GETPC());
     return ret;
 }
diff --git a/target/sparc/translate.c b/target/sparc/translate.c
index 416625c6..a5ac8822 100644
--- a/target/sparc/translate.c
+++ b/target/sparc/translate.c
@@ -1460,12 +1460,12 @@ static void gen_op_fhsubd(TCGv_i64 d, TCGv_i64 s1, TCGv_i64 s2)
     gen_helper_fmaddd(d, tcg_env, fone, s1, s2, mone, op);
 }
 
-/* Use muladd to compute -((1 * src1) + src2 / 2) with one rounding. */
+/* Use muladd to compute -((1 * src1) + src2) / 2 with one rounding. */
 static void gen_op_fnhadds(TCGv_i32 d, TCGv_i32 s1, TCGv_i32 s2)
 {
     TCGv_i32 fone = tcg_constant_i32(float32_one);
     TCGv_i32 mone = tcg_constant_i32(-1);
-    TCGv_i32 op = tcg_constant_i32(float_muladd_negate_result);
+    TCGv_i32 op = tcg_constant_i32(float_muladd_negate_product | float_muladd_negate_c);
     gen_helper_fmadds(d, tcg_env, fone, s1, s2, mone, op);
 }
 
@@ -1473,7 +1473,7 @@ static void gen_op_fnhaddd(TCGv_i64 d, TCGv_i64 s1, TCGv_i64 s2)
 {
     TCGv_i64 fone = tcg_constant_i64(float64_one);
     TCGv_i32 mone = tcg_constant_i32(-1);
-    TCGv_i32 op = tcg_constant_i32(float_muladd_negate_result);
+    TCGv_i32 op = tcg_constant_i32(float_muladd_negate_product | float_muladd_negate_c);
     gen_helper_fmaddd(d, tcg_env, fone, s1, s2, mone, op);
 }
 
-- 
2.56.1


