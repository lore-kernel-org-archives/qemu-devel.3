Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 781F2606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:37:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LdymnaEP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdKHm-0007KC-J8; Mon, 14 Dec 2026 23:37:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdKHk-0007JQ-AU
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 23:37:08 -0500
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdKHi-0003nq-Cd
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 23:37:07 -0500
Received: by mail-yw1-x1134.google.com with SMTP id
 00721157ae682-8b4d26094beso3455897b3.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 20:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797309425; x=1797914225; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tVI3miwiuF88o55yuapB8P1D0ZVIyOpC3wEXVlSY0Cg=;
 b=LdymnaEP7QbLNQfizAMQTzSL+gkYtLCWH8OzbJT/YnT8fyl9OLgx/+eq2BNBgKOAws
 GE+hcJBBms22v6LCsZTF4xrUDffzZVm7fO8NuTOiJnrRcrThkKHvfH1KW1CIg9URZPtn
 uR1bllKwdrxEVpdGmI7Hdj7cVvMzyjuQ76nycbbgJis2e4M9TxzSQyy26e9Fl49GC9H9
 e++Z5M153bTQ+v272MPPvgxUynIktgEaNP3Rx8P6m8e7fkMXl+a9p/nhFpRwu7nCt3mY
 K6NqU/yy+hFblsAIJ61Z+FiGV2LfuKQCie/OgObQq+/pKDGoA4ESxRfGCfW+z7aO4CaV
 0m+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797309425; x=1797914225;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tVI3miwiuF88o55yuapB8P1D0ZVIyOpC3wEXVlSY0Cg=;
 b=ILIPnZHKPFCD2MW7FjNS1NWtqH7z2GzS/AoFKasi9XRsaCUaBoSaR4KmUxsmmiCnVQ
 WFKcVYbK+bK45RYqEGi7J3tDVqZz9u8i+CDIgSGpptYdC1zrl78KpdBbcORaSV5K8O4y
 xsZDuat/EMqNpYoYnbwGW31R/v9sY4HdSqcptW/hSdS1stCxjsz5RLACw2XRnpF0mTqv
 Bwjz7UZC05oEqNAKAF8AaAcHYvIIv51v3rsHVbMx0ps3++OjjSHx7W+HofACXGIS6p94
 d/Ww9nU/Ly+vE+WAUkMH9weZLvXDuqMyrPikCSVelBBA7WfrVXj1FTI2MWQR6oBxGf/q
 3aPA==
X-Gm-Message-State: AB4q+uFwLAp2A6RmtxUwwGALJl4grMP9+U5q1KzVNguGQgdkns7bn0q8
 GImMBQX8/446LkBTFc1Qde7fKYFzwc0bBwHvAaiRzMjjJqNlrBamAwb8pUWHMpsZZXU=
X-Gm-Gg: AZFdTZc7QHjbv8aD8NWr7I6CluwVuQrx+uA8ToMpdizXsoQT1USA+oSZ+apk4i6Absg
 ym4NIua4bJDhZi2HTq26YbLgiNTmt5MAqJIPNUlTiJNiBqfP1B4v1pr97qlRH37wWi7Ugr+5/fn
 zW1fHJUCQSj1qZGRFFBUAEf3tK3yu8r74MGP2euLu10h4Fg7BKaIwj2Ndz7US7o5b3E0lvCz+4H
 rbUNaWP2X4ezk4jPb0FMbBm3Eg73WECFZNWc2TE0ApqDC0rlg00VfW4+LKmuVgHplqUqJtJVdi7
 hZyhkMirhLB81gWf1fPA4U7q1bH2cu3q3ML1MlyuNlvgPYuATqnxGcfrdrQsQvlafnulo0PTRJR
 kk5sxO4FFNMriMB55AZDm5DlvW5KbbySrfy0emcAupJtZGFqS2sLpTIw8pSFo/xRARSWAs3JNZx
 KsMga+QpXphU4g+dyVL4RHPAaQ14nNehPZiVgSY08ux8cEC2OmmaGO2xeZIv5NMU5VN+V9JJOEl
 3llAsSA1J86mYkfHtJ7f7lETD4A5e69XXOFwRWo/XpSD8uTVqaxJraLKiOOyJJ+OJYtGCoJBoG/
 UaEjtHx/zTZXaDNcKIzkZYyqfgUKnLAjVEkL8jQEn80pR9KgAzw1aMHaVmWPUVYWXQcRfBWTxLv
 ckKoqrGcdmP9YwLPycT1UOwUq4SOacEQ9DjG+lbLcgowrDMUgBbAcx6x6P7hVPqU=
X-Received: by 2002:a05:690c:a204:10b0:8b3:3854:c294 with SMTP id
 00721157ae682-8b7a550289amr3222197b3.46.1797309425071; 
 Mon, 14 Dec 2026 20:37:05 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a835653dsm3792027b3.2.2026.12.14.20.37.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 20:37:03 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 23:36:50 -0500
Subject: [PATCH v6 7/9] target/alpha: Flush tiny results to zero after rounding
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-alpha-fpcr-status-s-v6-7-01a5c85b22b9@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6875; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=yzYOK3VQYhz18zkqCWOShZ86j17alj4pL5DUutPHpVg=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVDt/9Xe+oacU1P3iT79z5dY+uJxl8c1afErCxefefX
 4/aJqns7/jIwiDGxTBTTJElbr0iy6y2HUt9Tkv/gpnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DIEMHaN4iJweg0ZmcXFpapFuWkGRQ15+SWJJZn5esV5+QWpeQXqBXlpmWklGRn5RcSrQCL281BJ
 TV0c3I0MDE0tHCzMnC0dTE2dnJ0MnN0dHZ1cnI0tzEwNnS0cTV0tzBi5OAZhrjnMy/C/cfOuj4e
 17AcEc89Z27k5dpKYRusDX+OOsR/c//FnK2VLFyNB9dJey7Yegjzfmrky/v7Ppz73jAusimD//Z
 pj3MNiN5xkvAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::1134;
 envelope-from=mattst88@gmail.com; helo=mail-yw1-x1134.google.com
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
after rounding"). softfloat keeps the sign of a flushed
result and raises only float_flag_output_denormal_flushed, so for the S
and T format results that can be tiny, replace a flushed result with +0
and raise underflow and inexact.

On Linux, the kernel's software completion of an operation with a
denormal operand ignores UNDZ and flushes only if the program set
IEEE_MAP_UMZ. As with tininess, linux-user does not model that.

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


