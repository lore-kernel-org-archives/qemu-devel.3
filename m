Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD1C606A325
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 02:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EMCYoUo6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbU2D-0000lH-40; Wed, 09 Dec 2026 21:37:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbU2B-0000kz-Lg
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 21:37:27 -0500
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbU29-0007tc-OY
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 21:37:27 -0500
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-8b51389f58cso1597357b3.3
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 18:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796870244; x=1797475044; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4XWQ9/qyim2lx4Wtt/KAEqK7hJzNFBb+pVuycIqvQ3U=;
 b=EMCYoUo6nD9m4Iljy1LRdvdM9n9N4NhAY2ZXtYgjscPqPMm1yt96gTr74Fvm0GjHLT
 XPHij8zB12PGvHE9Hr1coB1CPaqbQWqh2rjrPXOV/8NEv4XgFz+UaZyobpA3t1U2sv5E
 DZ45BUlMZ5sdTHwUedByaWjdnEwFWD6oSCHWZNsvQCXg39dMBzOwMjgZEbvC87zL/HAB
 oXtTqsXLzO8NXX+DLVLel7v1jQj+UHxzdTPkXCvk3gW+NB4xY6RGKM5mj2th7KMP0GB1
 CLffvKfL37gbgrar7Ym25XiAaGkeHPrfzo3Kqe15HY5AXLqaFg0lU+xNlXs3WchLVUzC
 68Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796870244; x=1797475044;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4XWQ9/qyim2lx4Wtt/KAEqK7hJzNFBb+pVuycIqvQ3U=;
 b=MRE5o3R6MqD39O+3YMu4DuKUlG6aR3F9jABGQiVG2TiHusudm04PE1e7KqXiAHj8dh
 OjPn23tJ2qmfBlKLYmnSxPRpTVOyaV8Z8us8JhMc4tVlWFE3fuRDXXrRYli3GzmTgfbe
 PYu11Yx3edFuunGBs7sZFjwfzvpmVI+bxbo5sSCigna4spByU/i4kzxo+2Cs6kdMRebt
 WjTl+RVVhJLfJcHWmAe6yLuyOnjX/Xdeb+ZAh7IH1Qm1ZDCT5/5q6M2qS/S/DqXgVe+7
 BnUaZs+ifzwcq4LHjDhxFTwY0KOjE58OUGxfm24cGJsaCp0Q/OrdKjtSOqiYAcWmdw8k
 vzVA==
X-Gm-Message-State: APuU4Z8dkHIU8jkp9larI5OVAVofxSty0CqdKj9w2xTFpa82ZfsqnwQ2
 KYd3xVd6U68vXPK9mQegFlQRZJSQeCgQxYRXjYXCjfTt5S0v3IFE7fN6tr8iiNZ2
X-Gm-Gg: AZFdTZfkBgUeKPid3TmA1aPNTIpXzm6QrRaxRTu3TgMeR1ktzMiQIHLWKkNyRCyelB3
 UCO3Gr65YDhgbYUpVCJX460XqZYjGPHR2dZ3oHqzKVZ6Ozx8ydvazwLlbS0LBcYcvbl/JFsf/Zb
 z6X+532u7VydbztL04fS6eWwIURbzLtlVlULedZ5N5kIFqd21nuty/mZoBnNE6/EdkOK2tcvzph
 YWmXwpOG0dZQR5VMaG2aNsIV7VHvHA0deGrMu5DgbSTEGZ1s4XtkznsDfrGAnWGgMg+q0BdcOeH
 qKaIWE0O3g7tM6lQfgJz1vnhpnKjsc3K8MrW1SF2GM+2Pcc/HLk41K9vor3QNJD9r+PCh1jIzQw
 rt4hzqaj+jwwZLnS8eNymWpdKJaydvzPO8gSqb7O+SOzRtWkljr9nhqG9usn5+jWIUtcubJRsW1
 PssJbhaMCxN7Xp6Ji+NaAosHsgohEWebCyVWbPjUW7bTjzbm6zpJKwnXIf0/laTFRgOuSgCdiZi
 mwoUDHKW2HAwhHj17/U/K88fG1BXyM/nIBSC0Kd6CoteDiHO+ic6kItQvaia6UUMbCL+dK7bndL
 93pefxA1GYYuzuFNdvqPeVtiUQmc53JS0UqieHhidhNYJ2ofL2D+ycEGc5XqzqWzIogD2X1qIR4
 K3RAh42fPKXXOM+W7fiawINnqiT+j9PdfQG/z2Ah5kjEuZDICmq6yQDbr4xL0CRw=
X-Received: by 2002:a05:690c:ec9:b0:8b3:4b09:f4ef with SMTP id
 00721157ae682-8b7358e7f7dmr19440217b3.13.1796870244383; 
 Wed, 09 Dec 2026 18:37:24 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7366ae766sm18651527b3.24.2026.12.09.18.37.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 18:37:22 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 09 Dec 2026 21:37:18 -0500
Subject: [PATCH 2/3] target/alpha: Determine tininess from the delivered result
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-alpha-fpcr-status-s-v1-2-c5ad1d876ad8@gmail.com>
References: <20261209-alpha-fpcr-status-s-v1-0-c5ad1d876ad8@gmail.com>
In-Reply-To: <20261209-alpha-fpcr-status-s-v1-0-c5ad1d876ad8@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5593; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=EG5hjZGxp1/dlam6kiE8YxGicdw5KjSQOPXY0rUJ2IE=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKlBGLMnKR3s11dpFCoEavVL5PrYRK1plXgpfEk6XuvD
 HcuXmXU8ZGFQYyLYaaYIkvcekWWWW07lvqclv4FM4eVCWSItEgDAxCwMPDlJuaVGukY6ZlqG+oZ
 Ahk6RvEQOT0Gjczi4tLUIt20giKHvPySxJLM/LxivfyC1LyC9AK9tMy0koyM/KLiVKARenmpJaa
 ujm5GhgYmlo4WZk4WjqYmzs5Ohk5ujo7Ork5GluYmBs6WjiauluYMXJwCMNdcZ2Zk6LeqOp36wG
 LrU2c2jbVFHJ8t3mqGN307tP7Uhf4FLu+8kxgZ5h3XPqkhdHHSeS89ZmOnZ/l+B4POJZwKZ8/Ks
 16jv+YnCwA=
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

Alpha raises underflow only if the result it delivers is tiny.
softfloat implements IEEE 754 tininess after rounding, which rounds as
if the exponent range were unbounded.  The two disagree about a result
that rounds up to the smallest normal:

  0x4p-1024 / 0x1.0000000000001p+0 in FE_UPWARD = 0x4p-1024

The binade below DBL_MIN has a finer spacing than the denormals, so
with an unbounded exponent the quotient rounds to a value below
DBL_MIN and softfloat raises underflow.  Alpha does not.  glibc marks
math/test-float32x-float64-div as XFAIL on Alpha because of this
(glibc commit a32db99a38), and under qemu that test unexpectedly
passes.

Drop underflow when the delivered result is normal.  Only the S and T
format add, sub, mul, div and cvtts helpers can underflow, so only
they get the check.

A denormal operand is different.  Unless DNZ is set it traps for
software completion, and the kernel's math-emu computes the result.
Since Linux commit b74843b38da8 ("alpha: determine tininess after
rounding in the FP emulation") math-emu detects tininess after
rounding, as softfloat does, so it raises underflow here:

  0x3.ffffffffffffcp-1024 / 0x1.fffffffffffffp-1 in FE_UPWARD
    = 0x4p-1024, underflow

linux-user computes these results in the helper instead of trapping,
so keep softfloat's underflow when a denormal operand was used.  In
system mode a denormal operand traps before the helper runs, or is
flushed to zero if DNZ is set.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 target/alpha/fpu_helper.c | 47 ++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 38 insertions(+), 9 deletions(-)

diff --git a/target/alpha/fpu_helper.c b/target/alpha/fpu_helper.c
index 7ca3e18a4f..ba46a6e85e 100644
--- a/target/alpha/fpu_helper.c
+++ b/target/alpha/fpu_helper.c
@@ -55,6 +55,35 @@ static uint32_t soft_to_fpcr_exc(CPUAlphaState *env)
     return ret;
 }
 
+/*
+ * Alpha raises underflow only if the delivered result is tiny.  A denormal
+ * operand traps to the kernel's software completion instead, which detects
+ * tininess after rounding as softfloat does.
+ */
+static void fp_result_exc(CPUAlphaState *env, bool normal)
+{
+    bool denorm = get_float_exception_flags(&FP_STATUS)
+                  & float_flag_input_denormal_used;
+    uint32_t ret = soft_to_fpcr_exc(env);
+
+    if (normal && !denorm) {
+        ret &= ~FPCR_UNF;
+    }
+    env->error_code = ret;
+}
+
+static float32 s_result(CPUAlphaState *env, float32 r)
+{
+    fp_result_exc(env, float32_is_normal(r));
+    return r;
+}
+
+static float64 t_result(CPUAlphaState *env, float64 r)
+{
+    fp_result_exc(env, float64_is_normal(r));
+    return r;
+}
+
 static void fp_exc_raise1(CPUAlphaState *env, uintptr_t retaddr,
                           uint32_t exc, uint32_t regno, uint32_t hw_exc)
 {
@@ -222,7 +251,7 @@ uint64_t HELPER(adds)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = s_to_float32(a);
     fb = s_to_float32(b);
     fr = float32_add(fa, fb, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = s_result(env, fr);
 
     return float32_to_s(fr);
 }
@@ -234,7 +263,7 @@ uint64_t HELPER(subs)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = s_to_float32(a);
     fb = s_to_float32(b);
     fr = float32_sub(fa, fb, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = s_result(env, fr);
 
     return float32_to_s(fr);
 }
@@ -246,7 +275,7 @@ uint64_t HELPER(muls)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = s_to_float32(a);
     fb = s_to_float32(b);
     fr = float32_mul(fa, fb, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = s_result(env, fr);
 
     return float32_to_s(fr);
 }
@@ -258,7 +287,7 @@ uint64_t HELPER(divs)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = s_to_float32(a);
     fb = s_to_float32(b);
     fr = float32_div(fa, fb, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = s_result(env, fr);
 
     return float32_to_s(fr);
 }
@@ -299,7 +328,7 @@ uint64_t HELPER(addt)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = t_to_float64(a);
     fb = t_to_float64(b);
     fr = float64_add(fa, fb, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = t_result(env, fr);
 
     return float64_to_t(fr);
 }
@@ -311,7 +340,7 @@ uint64_t HELPER(subt)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = t_to_float64(a);
     fb = t_to_float64(b);
     fr = float64_sub(fa, fb, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = t_result(env, fr);
 
     return float64_to_t(fr);
 }
@@ -323,7 +352,7 @@ uint64_t HELPER(mult)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = t_to_float64(a);
     fb = t_to_float64(b);
     fr = float64_mul(fa, fb, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = t_result(env, fr);
 
     return float64_to_t(fr);
 }
@@ -335,7 +364,7 @@ uint64_t HELPER(divt)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = t_to_float64(a);
     fb = t_to_float64(b);
     fr = float64_div(fa, fb, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = t_result(env, fr);
 
     return float64_to_t(fr);
 }
@@ -424,7 +453,7 @@ uint64_t HELPER(cvtts)(CPUAlphaState *env, uint64_t a)
 
     fa = t_to_float64(a);
     fr = float64_to_float32(fa, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = s_result(env, fr);
 
     return float32_to_s(fr);
 }

-- 
2.56.1


