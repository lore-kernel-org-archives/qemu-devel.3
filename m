Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0597606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q0jXE9Qa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdbom-0006yl-RW; Tue, 15 Dec 2026 18:20:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdbof-0006tL-4a
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:20:18 -0500
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdboc-0007fK-Jq
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:20:16 -0500
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-8b5e346b658so16198147b3.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 15:20:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797376813; x=1797981613; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=A6Yj1RbFi9zDQ2R6xsABhLwF7yOqLgRaVUFdb7qu1xQ=;
 b=q0jXE9QaHC5eaj2KIIS1iZIi/Qoqqoc2hwasxNfzvPoiVqck2bbrzp+46QqTm6UvrY
 P/txcKRDRiIQ0HGl+c+7/T4gqXctlf2GdI113/V7AFbd41rEQ8tQrYhObTGE1bPbtfUt
 HiqGNL84s7nEgmqDn+2sBTMXP83x4ZdtYLmeHS+Vz1dLKMUeUrS5jfaKYc+L1ImUWSxJ
 gh4VTagd5QdaJhfWqRwIgRkgjf8YnXsPEONpf/9Ybi80PFdnncQSMXHzDWfXNqrnGdW2
 PR5OiWb3eRvwkHgdND5/YXzTtVx01mzLBYUNM0ksWAiWVijbIWVKHWaMhLZZrs15eJq4
 lthQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797376813; x=1797981613;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=A6Yj1RbFi9zDQ2R6xsABhLwF7yOqLgRaVUFdb7qu1xQ=;
 b=bwutD+TGNHbwPAxC+e1uqo7aNIGBC2chuxmDZfaCFV22UUHoKl4uoYBt5XgMo5Br27
 6l9kwRghkRxB6NDIDPKtk1473haiXVWn9dDtkSOQVJ0+oEpdvKiabXhu/yhYHacwVjHV
 bwVArKxqH+VewhoR+yv0rFBq3tvW/0ZNSFaYzMs8CNHsIH9wVzFBMZIk/oH1Q9CWf1oV
 WWc5Q09cQbOftLG01hX9pHYMgsLzA1At5ogii/tvWY1cM4g1zl7+ZfySW/diAr9HDmXd
 ONC//K951uU3+LjLjdtJDroBGZ1nWmZpN3y18lGyGZN2nVZC2G4iEPfr5YE2FfiWVQqT
 I+XA==
X-Gm-Message-State: AB4q+uG8+NXiLpQn4vTSlFoj0WOIjaP+42c7XWxrK5ixVZTWAZ5geRkM
 8mSiYTf5Y8Oyj7BnkxAErUxD6k+DkD17+GPM3EM5FUCfGkO0L+JylRshj4+SFdemUJ7RCw==
X-Gm-Gg: AZFdTZeOc5Xv2JGSwPQUawTSdavN9k0alMKrfWYjFHyVZhbU7XsFgyx1YKroJvS+xpF
 sZM9DOnlKvrXNZPJzRESd1Jeo456f7efTsxwyAG0urcbAZmcsxDXhWvj7OlckdUFs8bG12rvxh1
 eZr89f62HTuQS2kse7B3XrXMQU8UOuVDbV+rkU2kkJR2tLja0rCCU580AeMpxVa2I4sumci1gcW
 nlv+q38UkgTxQfnP2RkQPoHzd5NvaRbFu7iJ7aXHe/Rz5SGf3XpZLebwrZV64xGJ6nc1sA5prpk
 QNmwLf+ZpoKrvYgn7sBB2GRo76oeDigNksxYKa+wyB80W1LdoLL2eBZKa61RKNevsMjqswk8h8J
 +GfT16Dpoc1SnM38xGtHm7q46n6xC/y1dt3UjdOt+40Hh8kFaVAHowKqz+8Z0Nwum1eoYey6KOP
 NulboiYgBdeF+cz3j9YkPGVR03O2jqeu4WyACsdQOUk6uTiEbZJhYMpN94ThhsfJsWk3gGh/A+x
 LKK/P5OAIjIZNQqJ7g1z4HZLxcqh3+B0ySZyFTlOxZskifVUdYm2LE9nUjjyvchrNRqHQyVaaFC
 MLyO+X3tiZQOCjcBYY9fgh9cgz8+ammm/VC7Y4VbnvW4HVrMFQMYIM0UP7x08s03m3j0ga4ZsRk
 CRRTdfaRPA2Or4/prvwXckeJSLhcEE7Fnq+DpoyAaRt6JFkPmVJVzN3FRFY1Zsd9A
X-Received: by 2002:a05:690c:e153:b0:8b5:1232:645 with SMTP id
 00721157ae682-8b7bb10b872mr2849347b3.31.1797376813370; 
 Tue, 15 Dec 2026 15:20:13 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8430aaasm16055067b3.9.2026.12.15.15.20.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 15:20:12 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 18:20:03 -0500
Subject: [PATCH v7 07/11] target/alpha: Flush tiny results to zero after
 rounding
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-alpha-fpcr-status-s-v7-7-9724d5f78f6c@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6920; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=+LSi5mXf/0t9mX5r5smbBf2wIykNUOUAG5Lxxw5qsMw=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVT8u+Lz2bvutI0BKVvllzpyVEps5sStP537Ct4G9g/
 FWBCLP+jo8sDGJcDDPFFFni1iuyzGrbsdTntPQvmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMYqHyOkxaGQWF5emFummFRQ55OWXJJZk5ucV6+UXpOYVpBfopWWmlWRk5BcVpwKN0MtLLTF
 1dXQzMjQwsXS0MHOycDQ1cXZ2MnRyc3R0dnUysjQ3MXC2dDRxtTRn4OIUgLnG2YLhf+XJS0XuZU
 x2r05c562Z/5nZlPOnIevLqQfbz/P8ElU+O5GR4XLMfM66JzdvP3lV6nxXeMvbP68kN6e22q8U6
 f8gacrwjgkA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::112a;
 envelope-from=mattst88@gmail.com; helo=mail-yw1-x112a.google.com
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

With underflow disabled (no /U), or with FPCR.UNDZ and UNFD set, Alpha
replaces a tiny result with +0. qemu does this with softfloat's
flush-to-zero, which decides before rounding and raises no exceptions.
On an ES47 (EV7), in round-to-nearest:

  mult 0x4p-1024 * 0x1.fffffffffffffp-1
    hardware: 0x4p-1024, inexact          qemu: 0
  mult 0x4p-1024 * 0x1p-2
    hardware: 0, underflow and inexact    qemu: 0, no exceptions
  mult -0x4p-1024 * 0x1p-2
    hardware: +0, underflow and inexact   qemu: -0, no exceptions

The first result rounds up to the smallest normal, which the hardware
delivers. The other two are exact denormals, which the hardware
flushes with underflow and inexact.

Flush after rounding instead. With tininess after formatting, a result
that rounds up to the smallest normal is kept. This resolves the TODO
from commit 28f13bccbe ("fpu: allow flushing of output denormals to be
after rounding"). softfloat keeps the sign of a flushed result and
raises only float_flag_output_denormal_flushed, so for the S and T
format results that can be tiny, replace a flushed result with +0 and
raise underflow and inexact.

On Linux, the kernel's software completion of an operation with a
denormal operand ignores UNDZ and flushes only if the program set
IEEE_MAP_UMZ. linux-user does not model that.

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 target/alpha/cpu.c        |  8 +++-----
 target/alpha/fpu_helper.c | 46 +++++++++++++++++++++++++++++++++++++---------
 2 files changed, 40 insertions(+), 14 deletions(-)

diff --git a/target/alpha/cpu.c b/target/alpha/cpu.c
index df985412de..05ac9cb9bf 100644
--- a/target/alpha/cpu.c
+++ b/target/alpha/cpu.c
@@ -224,12 +224,10 @@ static void alpha_cpu_initfn(Object *obj)
     set_float_detect_tininess(float_tininess_after_formatting,
                               &env->fp_status);
     /*
-     * TODO: this is incorrect. The Alpha Architecture Handbook version 4
-     * section 4.7.7.11 says that we flush to zero for underflow cases, so
-     * this should be float_ftz_after_rounding to match the
-     * tininess_after_rounding (which is specified in section 4.7.5).
+     * Flush after rounding, so a result that rounds up to the smallest
+     * normal is kept. s_result() and t_result() make a flushed result +0.
      */
-    set_float_ftz_detection(float_ftz_before_rounding, &env->fp_status);
+    set_float_ftz_detection(float_ftz_after_rounding, &env->fp_status);
 #if defined(CONFIG_USER_ONLY)
     env->flags = ENV_FLAG_PS_USER | ENV_FLAG_FEN;
     cpu_alpha_store_fpcr(env, (uint64_t)(FPCR_INVD | FPCR_DZED | FPCR_OVFD
diff --git a/target/alpha/fpu_helper.c b/target/alpha/fpu_helper.c
index 2616a9a569..27e4268d08 100644
--- a/target/alpha/fpu_helper.c
+++ b/target/alpha/fpu_helper.c
@@ -50,11 +50,39 @@ static uint32_t soft_to_fpcr_exc(CPUAlphaState *env)
         ret |= CONVERT_BIT(exc, float_flag_overflow, FPCR_OVF);
         ret |= CONVERT_BIT(exc, float_flag_underflow, FPCR_UNF);
         ret |= CONVERT_BIT(exc, float_flag_inexact, FPCR_INE);
+        /* Flushing a tiny result raises underflow and inexact. */
+        if (exc & float_flag_output_denormal_flushed) {
+            ret |= FPCR_UNF | FPCR_INE;
+        }
     }
 
     return ret;
 }
 
+/*
+ * Set the exceptions of an S or T format result that may be tiny.
+ * A tiny result flushed to zero is +0, whatever the sign of the result.
+ */
+static float32 s_result(CPUAlphaState *env, float32 r)
+{
+    if (get_float_exception_flags(&FP_STATUS)
+        & float_flag_output_denormal_flushed) {
+        r = float32_zero;
+    }
+    env->error_code = soft_to_fpcr_exc(env);
+    return r;
+}
+
+static float64 t_result(CPUAlphaState *env, float64 r)
+{
+    if (get_float_exception_flags(&FP_STATUS)
+        & float_flag_output_denormal_flushed) {
+        r = float64_zero;
+    }
+    env->error_code = soft_to_fpcr_exc(env);
+    return r;
+}
+
 static void fp_exc_raise1(CPUAlphaState *env, uintptr_t retaddr,
                           uint32_t exc, uint32_t regno, uint32_t hw_exc)
 {
@@ -233,7 +261,7 @@ uint64_t HELPER(adds)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = s_to_float32(a);
     fb = s_to_float32(b);
     fr = float32_add(fa, fb, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = s_result(env, fr);
 
     return float32_to_s(fr);
 }
@@ -245,7 +273,7 @@ uint64_t HELPER(subs)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = s_to_float32(a);
     fb = s_to_float32(b);
     fr = float32_sub(fa, fb, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = s_result(env, fr);
 
     return float32_to_s(fr);
 }
@@ -257,7 +285,7 @@ uint64_t HELPER(muls)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = s_to_float32(a);
     fb = s_to_float32(b);
     fr = float32_mul(fa, fb, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = s_result(env, fr);
 
     return float32_to_s(fr);
 }
@@ -269,7 +297,7 @@ uint64_t HELPER(divs)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = s_to_float32(a);
     fb = s_to_float32(b);
     fr = float32_div(fa, fb, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = s_result(env, fr);
 
     return float32_to_s(fr);
 }
@@ -310,7 +338,7 @@ uint64_t HELPER(addt)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = t_to_float64(a);
     fb = t_to_float64(b);
     fr = float64_add(fa, fb, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = t_result(env, fr);
 
     return float64_to_t(fr);
 }
@@ -322,7 +350,7 @@ uint64_t HELPER(subt)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = t_to_float64(a);
     fb = t_to_float64(b);
     fr = float64_sub(fa, fb, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = t_result(env, fr);
 
     return float64_to_t(fr);
 }
@@ -334,7 +362,7 @@ uint64_t HELPER(mult)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = t_to_float64(a);
     fb = t_to_float64(b);
     fr = float64_mul(fa, fb, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = t_result(env, fr);
 
     return float64_to_t(fr);
 }
@@ -346,7 +374,7 @@ uint64_t HELPER(divt)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = t_to_float64(a);
     fb = t_to_float64(b);
     fr = float64_div(fa, fb, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = t_result(env, fr);
 
     return float64_to_t(fr);
 }
@@ -435,7 +463,7 @@ uint64_t HELPER(cvtts)(CPUAlphaState *env, uint64_t a)
 
     fa = t_to_float64(a);
     fr = float64_to_float32(fa, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = s_result(env, fr);
 
     return float32_to_s(fr);
 }

-- 
2.56.1


