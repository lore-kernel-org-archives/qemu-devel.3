Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E55606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMuHocVq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdboj-0006vz-DT; Tue, 15 Dec 2026 18:20:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdbod-0006rl-Ho
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:20:15 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdbob-0007TS-8j
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:20:15 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-67c24619b19so1327774d50.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 15:20:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797376812; x=1797981612; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ii8a47MgZaTR9kn0wTctl6UVS0o4xYGarmyyFPYoLHw=;
 b=wMuHocVqv4gRmlKPYu3utyBwt7bCdR9SDd0kep1Wa7dsHzfPFRgaJ0uQBCj4zA31l1
 Vsd4li5gHgMqPo9pyc5+D1rpAgzEFm4j656B5t0m8PIyRb11c2rsEI8lhDTGnfCT5I/8
 7E2qHfYaAkmlnknL6rQcRWWssMwvih7/QBQIftq8iuAnshrpzsGxgfpkpwMRiTkFoFN7
 1Js8cZnimDYD17HBJ1Tc72jJurI1D9IMmC3ufblArZBzuHcdPYdmq4MKBiHlh+ntKD7N
 RPq4I0Av3+WlCdepRNbLk1A6vs1Y1VxmBzFtUJce8+iZeN0y5iNEEt0aWB328j45arCa
 PYRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797376812; x=1797981612;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ii8a47MgZaTR9kn0wTctl6UVS0o4xYGarmyyFPYoLHw=;
 b=1qpT7TYMuM4U73NBO9OyAAHdAFrvJ852P4VJK4E/d1O1YBvhu9VPNnyYWkTGGX8oce
 DzOmjxpjXk2iPQSijEFHzjWiAdGmjBze8VYxAYcbm7mDGkv/3q9AsMf3AmY5tcloJ7fT
 Voq97mz6IqEGGAaJ4JYwBtZI52cEPMD1m33CTDvX9hc7MLwqYdEk7WK67rLDBKofgC7t
 4sEt16YJjJTGQTz3XVWv1dTjfGm+6WDpnha6um7I+HMBWAWif9NwJ7csoElbArNFkDp8
 QBxLmBs+38Tst+QKGOaebuXERh8df1ddt8+bOehyKYslClZnX3RQJZBgygbhuzL4ys/7
 RatA==
X-Gm-Message-State: AB4q+uFDEZDP8z+tzO3zhvt0w0lzG/WS7wEs4oM7RGWhBcYfXgaWKLun
 bTqAFtjgs6zQH4gflM6Kbx89BzyA7XXXK91zHyqOCD9HmMAVLl26WmA+viiLfZtXOBEhBQ==
X-Gm-Gg: AZFdTZdHVNgeL/dF/wQ+cmLC9IcwqUEVCTaATuFyl+D2JqCwFZ6xs6o6XL5LspNc1hT
 hcVKfNlQdeUkB1DqBhiJLAeRRY2WVDrOfEmwE4Sd1KdqfK/0GjeeD/Af9dQZBs3aKcIqqTwOvF7
 nE6BdELZOfDa/0xLDUHH9Pj3pArF75oSNuH3plvzD2zlxjZXrnZR44XGFJJXsFanv/AtJNKW03y
 xQcGlm2BL6Pwu8LnuKCeuTkcnqtW5OJJ3E6HVyHvIufUEFG5bzz92NZE0u9lNlZYnu+GjTrZNGw
 S4Niy2G5iGa5HwsoPrQrJi0hb7gSktqaghSoDtrZoQNvcngHAI1x3qFTRNuLHVZVx2WlmNG4Lkh
 FAXP1BFsH4fnbnBIVa0GO8GyNv2HduMZGFZHSJloe5Ef1k6pnLuM7CgI8JkOCWOUrZhCuRDk9f8
 i036cvLUa3qH8ExmAQHV4XLn8rqyRR6qU+lKpznNYZU3im8NP0dN9mW88/7j3Kt9bVGpcpU9X2D
 OmmShnjrUQ5a7C+aDpGrLMgDF7ydSpNB8SZ3uEywg1i63BdLBcuTKetBU8MFUE9wRZYIKyGGjxl
 z/Qw3oRl66aaVYtlW56OOvLPXq8IYVY0KJNOCDX5vLVaCxeUgSHuBfbvWHu9DLUrLCIflMQCeK8
 7p04DFzKc4WunWMlrC/iNE4W87l1yx8IsYndFUIJjR6K/+WMPnTAZU3B+UydpfAo=
X-Received: by 2002:a05:690e:807:10b0:67d:ae91:a650 with SMTP id
 956f58d0204a3-680a445c0b6mr226440d50.35.1797376812000; 
 Tue, 15 Dec 2026 15:20:12 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-680953a9f93sm1283300d50.16.2026.12.15.15.20.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 15:20:07 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 18:20:02 -0500
Subject: [PATCH v7 06/11] target/alpha: Do not leak softfloat flags from
 the VAX helpers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-alpha-fpcr-status-s-v7-6-9724d5f78f6c@gmail.com>
References: <20261215-alpha-fpcr-status-s-v7-0-9724d5f78f6c@gmail.com>
In-Reply-To: <20261215-alpha-fpcr-status-s-v7-0-9724d5f78f6c@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, 
 Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=7295; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=ih3ZNVbbmtzCkpfTJibrMQUdZzZqL4lyzo9KQ8vh6bU=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVT8vu2xo+a47J05i58vfe2c9lE9IqTjpxkS19kVaov
 MuW4+1rOj6yMIhxMcwUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDxygeIqfHoJFZXFyaWqSbVlDkkJdfkliSmZ9XrJdfkJpXkF6gl5aZVpKRkV9UnAo0Qi8vtcT
 U1dHNyNDAxNLRwszJwtHUxNnZydDJzdHR2dXJyNLcxMDZ0tHE1dKcgYtTAOYahXmMDK8fWy5slf
 pwaWd+gFfQhq8aIt9qc1/YRp3ck/X9iuSdeB9Ghgn3np/5upbzfP3rlntx0yZcDSn+5Gmy9ND9S
 NUvG/auYeQHAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=mattst88@gmail.com; helo=mail-yx1-xb134.google.com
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

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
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


