Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 866B5606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 05:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Tgp2EVxJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfVUN-0002BO-Pl; Sun, 20 Dec 2026 23:59:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVUA-0001mN-72
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:59:02 -0500
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVU8-0002vK-5u
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:58:57 -0500
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-38431138772so4527593eec.1
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 20:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797829134; x=1798433934; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sDE/1JsyyqjqVEE5OOEtIDJwrc7Sn4mv1cpVhs/Nj+0=;
 b=Tgp2EVxJNqJG2hluCcoH7fnrDsKs59zd1WZG7dtt5ZCvjHQVaQ5AAqrloGJq/tQID+
 v6fkyEc8Ekgl3BRh21TkUF+XWXov0TJBSpMaCNUhdwdhf3QKSyG4qLgAUxevdatzwBFu
 HGA+wx7Bnp8ON5FY0SgYbwXmDWUjouQfP1OVz4+1vsJffPsNJK8lcgj9FpZStOXbxsfB
 kJv4mztRXigpix99ZMKTxHJ556iqSB/Eyrbk5rLc01xv0CI8+fnIYRUJE2k2gGjc7ZJM
 v7CUrGD6cnwSMycOGt5IdJEbSlAmDu3i928rHWlKBNpuKMJxPyxAED89hfZrQTkIxHQn
 GcNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797829134; x=1798433934;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sDE/1JsyyqjqVEE5OOEtIDJwrc7Sn4mv1cpVhs/Nj+0=;
 b=oMwP4/qR8zuTwSFphKzXrM2/lZM3Ihgxe+RGsdX7PQNcKlNDkuFggbEmnACfTSjTeO
 pP4Jm8BHNSppthjzkMy7LF5wdAE2eEi8nl2T2zIB79w5bOstgkKQzepd5O2CFpaw5glW
 3oFwC8nYhjttNJ5uX/J+KhvZhdWb2Xt3Y50qYyey0a1/xScjVoa3CoPG/7BQ2bRwpzue
 DB/fJABr2shd47ksPyJyGljwVW+D7UShDzh96ae2dpXzW2AzYF5D8yktF7SwCT/tAA0s
 pcSpaHuCrh6vqH7PAV6hQc/HS4I88IHxSudmPZhLo4O0tRp2qDLIYyRGY2OT0XGGpXl4
 i4Aw==
X-Gm-Message-State: AB4q+uHZDMZp2V4CRkdvmiqwMIM1aTzYAXAZG3mJupNuNFYW/5D16Ikw
 6EK0PxJuuXgGW7v/ZjxN2TSKyOSIC+RYpOvv57qaudZzAUROpd/YqhWo+9RgBOAaGie1vLGxhTr
 Etparpz4=
X-Gm-Gg: AZFdTZcMK/E0Mmf2L783ezhHBXuukeK3LgbyUOb+qUdVuYNaLm+JM+zERw8a4HJBoEG
 dWptjbp71lZB2aT3PN1HjtSLIgqpdc4krjMJxLQ1mOgWyUU8hSQIb4YSlRHv5J2DCMz/Pqred0o
 hL2aD2uYCUsCS4UBJiE4PObrb7fE7XvRJe267Xup+sQM6F91pSYJDPo8h4LVJy8w5iHty3y8Qc1
 k7nobxcRRZYcoZjlMGgfqiCOoUFt2xI7/PUPz09Cnz8hAix+ybW29UkE4+xDOfUIzK3UrIfsHqv
 F2Eszh1GtBs8T+BsRk54isA2dA37Jnv1Feho4HD96kwg+FcNcaSj/25GGHsW3qpai4guz9R5crO
 uBr9nXVpmXQV8sZMyuU0m1JvKCRmt2F4wkShYwVZirkRRJHl1CkRYFCLFQSl1NbYEi7xmhQ0vcL
 eA8ns3ZWszvWM2KEVBvKoqtLTDzcYQvfCOTO2VW1xd3vlP3FJmOXIxp5+9Kce1P1bLLxd0UQ5Yn
 GSmjQd4E0oitWdJOFFs1fM7gbWqqckvmXEQH5EtSTBh4kBES+lha6J8g7c6VtLrDUYAh6RVpLIb
 eerZaTccJXKFJj8QxPHI87MQHehmznIoCcVJ+fVD2NdC9D7hix7ek68kyfO18QZPNveOI8HN
X-Received: by 2002:a05:7300:8c15:b0:387:312c:1d5f with SMTP id
 5a478bee46e88-38a9a3ade58mr8659829eec.21.1797829134224; 
 Sun, 20 Dec 2026 20:58:54 -0800 (PST)
Received: from stoup (61-68-80-90.tpgi.com.au. [61.68.80.90])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a30030bsm22248288eec.9.2026.12.20.20.58.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 20:58:53 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: Matt Turner <mattst88@gmail.com>
Subject: [PULL 11/16] target/alpha: Do not leak softfloat flags from the VAX
 helpers
Date: Mon, 21 Dec 2026 15:58:12 +1100
Message-ID: <20261221045817.3069207-12-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221045817.3069207-1-richard.henderson@linaro.org>
References: <20261221045817.3069207-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1333;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1333.google.com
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

From: Matt Turner <mattst88@gmail.com>

The VAX helpers use the same float_status as the IEEE helpers but never
look at the exception flags or clear them. The IEEE helpers do not clear
the flags before an operation either: they rely on the previous IEEE
helper having done so. Whatever a VAX instruction raises is therefore
reported by the next IEEE instruction as if it had raised it, e.g. a
MULG that underflows makes a following exact ADDT set FPCR UNF.

Clear the flags at the end of each VAX helper.

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
Signed-off-by: Matt Turner <mattst88@gmail.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261215-alpha-fpcr-status-s-v7-6-9724d5f78f6c@gmail.com>
---
 target/alpha/vax_helper.c | 60 ++++++++++++++++++++-------------------
 1 file changed, 31 insertions(+), 29 deletions(-)

diff --git a/target/alpha/vax_helper.c b/target/alpha/vax_helper.c
index 01c1253849..8bac61fd1d 100644
--- a/target/alpha/vax_helper.c
+++ b/target/alpha/vax_helper.c
@@ -24,6 +24,17 @@
 
 #define FP_STATUS (env->fp_status)
 
+/*
+ * The VAX instructions share fp_status with the IEEE ones but do not
+ * report exceptions. Discard the flags they raise, so that the next IEEE
+ * instruction does not see them.
+ */
+static uint64_t vax_result(CPUAlphaState *env, uint64_t r)
+{
+    set_float_exception_flags(0, &FP_STATUS);
+    return r;
+}
+
 
 /* F floating (VAX) */
 static uint64_t float32_to_f(float32 fa)
@@ -113,7 +124,7 @@ uint64_t HELPER(addf)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = f_to_float32(env, GETPC(), a);
     fb = f_to_float32(env, GETPC(), b);
     fr = float32_add(fa, fb, &FP_STATUS);
-    return float32_to_f(fr);
+    return vax_result(env, float32_to_f(fr));
 }
 
 uint64_t HELPER(subf)(CPUAlphaState *env, uint64_t a, uint64_t b)
@@ -123,7 +134,7 @@ uint64_t HELPER(subf)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = f_to_float32(env, GETPC(), a);
     fb = f_to_float32(env, GETPC(), b);
     fr = float32_sub(fa, fb, &FP_STATUS);
-    return float32_to_f(fr);
+    return vax_result(env, float32_to_f(fr));
 }
 
 uint64_t HELPER(mulf)(CPUAlphaState *env, uint64_t a, uint64_t b)
@@ -133,7 +144,7 @@ uint64_t HELPER(mulf)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = f_to_float32(env, GETPC(), a);
     fb = f_to_float32(env, GETPC(), b);
     fr = float32_mul(fa, fb, &FP_STATUS);
-    return float32_to_f(fr);
+    return vax_result(env, float32_to_f(fr));
 }
 
 uint64_t HELPER(divf)(CPUAlphaState *env, uint64_t a, uint64_t b)
@@ -143,7 +154,7 @@ uint64_t HELPER(divf)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = f_to_float32(env, GETPC(), a);
     fb = f_to_float32(env, GETPC(), b);
     fr = float32_div(fa, fb, &FP_STATUS);
-    return float32_to_f(fr);
+    return vax_result(env, float32_to_f(fr));
 }
 
 uint64_t HELPER(sqrtf)(CPUAlphaState *env, uint64_t t)
@@ -152,7 +163,7 @@ uint64_t HELPER(sqrtf)(CPUAlphaState *env, uint64_t t)
 
     ft = f_to_float32(env, GETPC(), t);
     fr = float32_sqrt(ft, &FP_STATUS);
-    return float32_to_f(fr);
+    return vax_result(env, float32_to_f(fr));
 }
 
 
@@ -240,7 +251,7 @@ uint64_t HELPER(addg)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = g_to_float64(env, GETPC(), a);
     fb = g_to_float64(env, GETPC(), b);
     fr = float64_add(fa, fb, &FP_STATUS);
-    return float64_to_g(fr);
+    return vax_result(env, float64_to_g(fr));
 }
 
 uint64_t HELPER(subg)(CPUAlphaState *env, uint64_t a, uint64_t b)
@@ -250,7 +261,7 @@ uint64_t HELPER(subg)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = g_to_float64(env, GETPC(), a);
     fb = g_to_float64(env, GETPC(), b);
     fr = float64_sub(fa, fb, &FP_STATUS);
-    return float64_to_g(fr);
+    return vax_result(env, float64_to_g(fr));
 }
 
 uint64_t HELPER(mulg)(CPUAlphaState *env, uint64_t a, uint64_t b)
@@ -260,7 +271,7 @@ uint64_t HELPER(mulg)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = g_to_float64(env, GETPC(), a);
     fb = g_to_float64(env, GETPC(), b);
     fr = float64_mul(fa, fb, &FP_STATUS);
-    return float64_to_g(fr);
+    return vax_result(env, float64_to_g(fr));
 }
 
 uint64_t HELPER(divg)(CPUAlphaState *env, uint64_t a, uint64_t b)
@@ -270,7 +281,7 @@ uint64_t HELPER(divg)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = g_to_float64(env, GETPC(), a);
     fb = g_to_float64(env, GETPC(), b);
     fr = float64_div(fa, fb, &FP_STATUS);
-    return float64_to_g(fr);
+    return vax_result(env, float64_to_g(fr));
 }
 
 uint64_t HELPER(sqrtg)(CPUAlphaState *env, uint64_t a)
@@ -279,7 +290,7 @@ uint64_t HELPER(sqrtg)(CPUAlphaState *env, uint64_t a)
 
     fa = g_to_float64(env, GETPC(), a);
     fr = float64_sqrt(fa, &FP_STATUS);
-    return float64_to_g(fr);
+    return vax_result(env, float64_to_g(fr));
 }
 
 uint64_t HELPER(cmpgeq)(CPUAlphaState *env, uint64_t a, uint64_t b)
@@ -289,11 +300,8 @@ uint64_t HELPER(cmpgeq)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = g_to_float64(env, GETPC(), a);
     fb = g_to_float64(env, GETPC(), b);
 
-    if (float64_eq_quiet(fa, fb, &FP_STATUS)) {
-        return 0x4000000000000000ULL;
-    } else {
-        return 0;
-    }
+    return vax_result(env, float64_eq_quiet(fa, fb, &FP_STATUS)
+                           ? 0x4000000000000000ULL : 0);
 }
 
 uint64_t HELPER(cmpgle)(CPUAlphaState *env, uint64_t a, uint64_t b)
@@ -303,11 +311,8 @@ uint64_t HELPER(cmpgle)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = g_to_float64(env, GETPC(), a);
     fb = g_to_float64(env, GETPC(), b);
 
-    if (float64_le(fa, fb, &FP_STATUS)) {
-        return 0x4000000000000000ULL;
-    } else {
-        return 0;
-    }
+    return vax_result(env, float64_le(fa, fb, &FP_STATUS)
+                           ? 0x4000000000000000ULL : 0);
 }
 
 uint64_t HELPER(cmpglt)(CPUAlphaState *env, uint64_t a, uint64_t b)
@@ -317,17 +322,14 @@ uint64_t HELPER(cmpglt)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = g_to_float64(env, GETPC(), a);
     fb = g_to_float64(env, GETPC(), b);
 
-    if (float64_lt(fa, fb, &FP_STATUS)) {
-        return 0x4000000000000000ULL;
-    } else {
-        return 0;
-    }
+    return vax_result(env, float64_lt(fa, fb, &FP_STATUS)
+                           ? 0x4000000000000000ULL : 0);
 }
 
 uint64_t HELPER(cvtqf)(CPUAlphaState *env, uint64_t a)
 {
     float32 fr = int64_to_float32(a, &FP_STATUS);
-    return float32_to_f(fr);
+    return vax_result(env, float32_to_f(fr));
 }
 
 uint64_t HELPER(cvtgf)(CPUAlphaState *env, uint64_t a)
@@ -337,18 +339,18 @@ uint64_t HELPER(cvtgf)(CPUAlphaState *env, uint64_t a)
 
     fa = g_to_float64(env, GETPC(), a);
     fr = float64_to_float32(fa, &FP_STATUS);
-    return float32_to_f(fr);
+    return vax_result(env, float32_to_f(fr));
 }
 
 uint64_t HELPER(cvtgq)(CPUAlphaState *env, uint64_t a)
 {
     float64 fa = g_to_float64(env, GETPC(), a);
-    return float64_to_int64_round_to_zero(fa, &FP_STATUS);
+    return vax_result(env, float64_to_int64_round_to_zero(fa, &FP_STATUS));
 }
 
 uint64_t HELPER(cvtqg)(CPUAlphaState *env, uint64_t a)
 {
     float64 fr;
     fr = int64_to_float64(a, &FP_STATUS);
-    return float64_to_g(fr);
+    return vax_result(env, float64_to_g(fr));
 }
-- 
2.53.0


