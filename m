Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48FC1606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:37:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WHwWMv3j
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdKHk-0007JR-Eg; Mon, 14 Dec 2026 23:37:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdKHi-0007J4-GQ
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 23:37:06 -0500
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdKHg-0003T9-G2
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 23:37:06 -0500
Received: by mail-yw1-x1135.google.com with SMTP id
 00721157ae682-8b4efdc8c20so2509487b3.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 20:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797309423; x=1797914223; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c8jwCrOwmgnE2zBV4TrNbSTbLgLiXPCM8zGeafAvMS0=;
 b=WHwWMv3jptFrm+SPKey/0clpGjHX5RpM/HcTjRdEv/Od3dsRGfwepB//rVAluelLfH
 +DgO6rGETf5CjbQF24uKAKlo/JGLcLKHoZAbEwTEcEWMo70n+zRBc//f2h2/8MtHkdyl
 MbReHtKefkrpffHNUV4/Rf9R+ZC1sgNSIMe0kSVb7wTnvb8T51ytA2TvytvyMnWxWkfX
 m5cqjVIrxeMh0bhX4oSvHjAakwdDgjMrYnTFC6KT4WGSD1ThrNYvXnR56tJLt/r7249K
 H8GM2XiM83T+OCP/oxRZ8KYqG8wKjudHrCnfUQD285/QfNkyHpgFUxnENbfUCoW+uFvD
 Y8/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797309423; x=1797914223;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=c8jwCrOwmgnE2zBV4TrNbSTbLgLiXPCM8zGeafAvMS0=;
 b=YX0auTqoxBDglQKODdghpYZyV0qfneMx3TqUKzf7VD78XSEATLbJFVsbj3/uPgTPDN
 3KjwxT5UpJoQYSJXkV2EoK19YlvZ2qPOvBzcgSL/j6mSnI8yELPNgosW2mOCHVCF0+Wm
 tb6Jw0xrqLOTGbPtnxnfJ1CYemTUxPNy87rz1i6HSqgQREPa4mPUYoXk5DQ3z4fkqmSy
 P9V0wf3onAMCK+x4JQiPJZ5zrF98kKSHxi1Y+5GDxZo1xrTSowZ3xF1ssIyybaJiM20L
 mpUQEXMQ52BMMFyEyUMs17Gk8r4gJjQZc/n2bVw6ZSxPmMK5HOsUMh9pr6yaMwMiHSFR
 O9+w==
X-Gm-Message-State: AB4q+uHQ2nsDeuXZtLJ3Xj3XIkCweLQLKvLw5Vp6Bmfzy7Uv5SwlPlNl
 Iotfv/s8QVkg7WODAO1+Tw8A8gbGZyJRp47FWX1QjWuGbxmUOW4tsZOBSmbGpLW1Pd4=
X-Gm-Gg: AZFdTZfX98UuUbmguCOMPUYKIFL67FIqjaCv2IIIr4Z2GknufMSojrOSrImWsVivarP
 A/UMKsAwkSWKM8jqUaxc32oMJaXo88BEWahog3rsDwMxwEoRuKmFBF5RUxS3KU67cn87gZ1+6sv
 mpSItYZgy7ugI7TyDuwkzjwxUpMna2TNCm1Wa+NHYFWwf1FtgZxjnopuGiyt3JG7NAWYHuWANRM
 LPrZ7YxFC7GYHGop0kIR6L+IAx9JKwFxQoKnLQBVMNeELNE9LFVgEWzNG1Y7XaJwdbenUwOMAIF
 NUkT6yD0j+DyOOpbSMvFku56JVWKJ4qHetP+poOA8fK3/b3pDFmx8dXCAh6kYdt59SK+CQj9ldM
 5IsgmHe6zYn/U4M28GxL7bPbnK5pmY2iL8gstDVJo4KGAXv+dBTEcmORuYAvLd0ceJK6JWK4pV9
 CAV4JwePeOcpazTGg4H/1qNSNeC1nNgSKo0j3sCIPv9/pwWY/5DglkH/XlJ2j0TwoeXpBO0Hopt
 7O/kVEyxCZXqLYsiqQJ7YrCHhwFKSLRMZHnIW515n9uu8626zkh3YvvdNbswemwzucWGqAx+m6D
 t9ZZx8kIo+zfhvfCyHh79zAD40TSUY9dm4XUwAsK4cclph0vKlU1pl9nIbWfvtpL2KMKt2ntBm7
 I3NiesH2fDIIH3hpGmZzVevBJ8s+MGOeUiw1b9qaxOxI1muliSkMBMLHHz1Hnvc0hQNVtF7RqOV
 ibrBVyRpB1
X-Received: by 2002:a05:690c:e3c3:b0:8b5:6873:52c5 with SMTP id
 00721157ae682-8b7774c1b45mr49503207b3.5.1797309423031; 
 Mon, 14 Dec 2026 20:37:03 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a846316esm3783547b3.30.2026.12.14.20.37.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 20:37:01 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 23:36:49 -0500
Subject: [PATCH v6 6/9] target/alpha: Do not leak softfloat flags from the
 VAX helpers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-alpha-fpcr-status-s-v6-6-01a5c85b22b9@gmail.com>
References: <20261214-alpha-fpcr-status-s-v6-0-01a5c85b22b9@gmail.com>
In-Reply-To: <20261214-alpha-fpcr-status-s-v6-0-01a5c85b22b9@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Matt Turner <mattst88@gmail.com>, Aurelien Jarno <aurelien@aurel32.net>, 
 Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=7232; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=CF2rDIvWEixVyMfNkicc27EN6DHABG36hy/T36jlsLo=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVDt89XcB3WS7nyjRXeTm5cJ2vTHmSqzVPXaw+naGWf
 XRS9tWXHR9ZGMS4GGaKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChYxQPkdNj0MgsLi5NLdJNKyhyyMsvSSzJzM8r1ssvSM0rSC/QS8tMK8nIyC8qTgUaoZeXWmL
 q6uhmZGhgYuloYeZk4Whq4uzsZOjk5ujo7OpkZGluYuBs6WjiamnOwMUpAHPNz++MDC2/QmfqGt
 3XrfaRt9+iV1VVvfnNNsPytax1jr/yT9vVXmBkmBqbOieZd0OHHN+0IoW9DJlrNizduaT7k8Zkx
 Q+C5pHvWAA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::1135;
 envelope-from=mattst88@gmail.com; helo=mail-yw1-x1135.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The VAX helpers use the same float_status as the IEEE helpers but never
look at the exception flags or clear them. The IEEE helpers do not clear
the flags before an operation either: they rely on the previous IEEE
helper having done so. Whatever a VAX instruction raises is therefore
reported by the next IEEE instruction as if it had raised it, e.g. a
MULG that underflows makes a following exact ADDT set FPCR UNF.

Clear the flags at the end of each VAX helper.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 target/alpha/vax_helper.c | 60 ++++++++++++++++++++++++-----------------------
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
2.56.1


