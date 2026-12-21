Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44411606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 04:59:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UKeHMSoB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfVUN-0002Bi-QI; Sun, 20 Dec 2026 23:59:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVUD-0001qf-Ji
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:59:05 -0500
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVUA-00039n-FV
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:59:00 -0500
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-38ab5b0184aso2106333eec.0
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 20:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797829137; x=1798433937; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=f6us+/oFyVA1RNELXs9tJV42msqMB6j5YdL+0Q2RtMI=;
 b=UKeHMSoBTRxCD/dr9PJL2p8kcuQcnQoeGdvW07a+JkSU9+OA32sjDC/hP3rhxvC7U8
 dzqBDSwbYEn8ly+COJQ/Vold4e1IzWUGvfKX/HwtLJyDwnxwN0yBa1FKESX67vuACyLr
 XQT7t8p5TBZMmIUbZHAsZrTn9KoFLCU2Yf7KeMKAMyaFacQiYAAA6W9yBFpV3SESJNHl
 W2a1ynsOdInZDaAyABGrswPYcVTJ71GGEis6eG3KyV32qFIcAZQDnDSUGU1FIyUG7ki9
 SPCfEeK+s8EskmuC/fUDLEywGdywv6L+GhN8YD0rYEsB5V24PMyJjD0X+zz08l5cBydz
 DwUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797829137; x=1798433937;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=f6us+/oFyVA1RNELXs9tJV42msqMB6j5YdL+0Q2RtMI=;
 b=Lyc2FZmi9jmZ1H3HZoO1EkKtzBhIFJ1HFGW4emKbORB0gcIgLV4iEA1Zcwemw01UpP
 wYQXdncpHQ95qhMz3xKgDyMot1xjAdWb1RjiKPFMX5bWdRWyz2LKUpIDRUgV2vWdcxXA
 Ls1GfpmDSTCkVVvecLLnKnyJSOB2YexvTOM1lYdcGfqcN0YUvTCqhJQWvBIQkgLfkmj6
 bfy2fh0gLVJaBYvJhDl0uVpwXWyxBT7j1aUNg9oadgxIOVP+72KV1CkwwPbeU0GfNobY
 wC1Z3KLIT/mUa3KPHpbUwpG5j7YWELC5gd3noK3atuY9BEHwsy9pLuFmz6tMpgbu+qFB
 iebw==
X-Gm-Message-State: AB4q+uEE0P/LezCjlRfE+eEQJSqIKUrJiAXuWLBx7J/hR65TxZ8I91Iu
 UWTo2iQzaxVGU9aBRFBBgndIIKDiVBFo0l1BzYRddaPBA4IFDnCd0C7Gv05eXeBUsWKzs4cHX7N
 gZD6l8cI=
X-Gm-Gg: AZFdTZcYS0lWTr4q6vPMmO+aZijDKpHvs0CUxQEBE6McnYRxQQDjHuePlZnIdrNmsl1
 vq8K/hThaDx0XSqfTQPfwTJ8kTg3vhDNBPCOyG47xAWhxZmeo4ZvZ4CUimMlzLxGJTYS291QCbE
 viqHRYqKUKlunbQddZw7JzFsXUdteUppqg9RlYi7tiQDCp1zD2vPFAvHw6Jp5IBe4A3V1RRw6gT
 riUw8200hxUlW4juD58+nOhK8QRolAMyLDlTGZ+fbv3/+ZG7mFSNjD8VMg2puw9hv94esDiSaQa
 4auJNIXa5j2J1j7NhdDfqteSsdo7COpVPETdD1vahPkocKyWBR5o9K3HVliTXh7DLg2V2Xk1Rsj
 ueNwdJ7+szMlPHBffVpBgCJWl4Qb2v1zrZO0QkVxJz/KXD6BCF5+rtDdTIhXQfWjUcDbdVqRhXq
 iIjarXWO1R2yI7iaddKr7oJBSoK7tG5FVCaSuoksFqiQGjfTNkzUgaCJJ5srSllQnnu7GVi8QTn
 iWuAqXoo332IBnh19VqixkwSNo7FOoVGwSO1bYQxa2j1yGmFskigw6QeIH8IM7VuTWJwlH71U++
 EqzDXTlbD/CeUepi/hn4TvE40PoQhesi58iXSju1B+ZZ286A3qaW4WKPsmcJ7aFWurzh+A36
X-Received: by 2002:a05:7301:1f10:b0:387:6345:48b0 with SMTP id
 5a478bee46e88-38a9a0dbeb0mr8066776eec.31.1797829136812; 
 Sun, 20 Dec 2026 20:58:56 -0800 (PST)
Received: from stoup (61-68-80-90.tpgi.com.au. [61.68.80.90])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a30030bsm22248288eec.9.2026.12.20.20.58.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 20:58:56 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: Matt Turner <mattst88@gmail.com>
Subject: [PULL 12/16] target/alpha: Flush tiny results to zero after rounding
Date: Mon, 21 Dec 2026 15:58:13 +1100
Message-ID: <20261221045817.3069207-13-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221045817.3069207-1-richard.henderson@linaro.org>
References: <20261221045817.3069207-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132f;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132f.google.com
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
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261215-alpha-fpcr-status-s-v7-7-9724d5f78f6c@gmail.com>
---
 target/alpha/cpu.c        |  8 +++----
 target/alpha/fpu_helper.c | 46 +++++++++++++++++++++++++++++++--------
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
2.53.0


