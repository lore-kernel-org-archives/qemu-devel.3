Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E84C606A325
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 03:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gpWWOApg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbUll-0006CL-Kg; Wed, 09 Dec 2026 22:24:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbUlh-0006B2-MI
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 22:24:29 -0500
Received: from mail-yw1-x1133.google.com ([2607:f8b0:4864:20::1133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbUlf-0007Dt-Mu
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 22:24:29 -0500
Received: by mail-yw1-x1133.google.com with SMTP id
 00721157ae682-8b4d543b6b6so1138937b3.3
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 19:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796873066; x=1797477866; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GYoKtImBXE56mKsRUa2NfT6PJ5XqGIL68gmh7rWX6Jo=;
 b=gpWWOApgvSAm76AIR121wbocTxgq5rXQto5RMExArMPlVvANcHWYsRNeXsLOfgbbaA
 SRg6KPCWeyXo2p+Qlsq2NKrcpt0GtIo/zsTlUPVb7EhfO0IkKjhmeTjXLWdnLCISR/bg
 0sO/XEOi+kWOWXWVeUHFHfnZZ2KfZxWvChw4LR1LxashgKIlakGJhecC56CNzY6nLjcX
 2pfuc+ntR1R9I4cFIK1xY4eVSi/UhGqpaFlsCm5C/NIvOtjMhxCqz5UxQcjJzN9ZevOx
 xMIKeWspvA4RYtiZcRb7YgJdEbo2eMEGAq4+O78Rx0o2n8YL2UQModGxqhzLR0u0pho3
 Jcig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796873066; x=1797477866;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GYoKtImBXE56mKsRUa2NfT6PJ5XqGIL68gmh7rWX6Jo=;
 b=gYX1yDmOmTxnwNNZIXxxDN5P1C3aKfqGGMR45qZz/vaw2X+mitfAJ5zihCrMIlhg3X
 Er7KFKLbFJrW1JfJMakm6lnIQZULJJB/Zqdqftn9j7hRORQA6gSTXsqzeX7QuE6r6hvA
 5t+/a5ew04POOuiUkoUOqjIcqcp/SVlY0HeOh4c6wWnOP/k0absc7dgIj9UNU0oK+awb
 Pvxgohquj0W+qfNnmXrnlqS0iE4O9PVzLcx3ayjn23fBUVecwC45iY/+i5IZwgnx56Qy
 yh0HcarYTTwGPnyiffLBMclFiyO0zstt87pS7m/Od+0GcS2RvpjWc3+FapN7bn3hbb+u
 OFxw==
X-Gm-Message-State: APuU4Z/qCF58+xGVN9K/s1YGc32SjqKsIYYdawc/nv8duAlIppQx/C77
 7kQXNSqAolV73HoEVKLpNyYc93Lu/LJlS0q/f3AXnG9ajt08GCe3ERT19BGrbIbu
X-Gm-Gg: AZFdTZfvAiUOcjntOKuhotnvwPfyXWmlE/WGsWGfwOmfx6ALFHZip4Rb6H84Pmi0ZT+
 OM7wxa2X5B12U282dS3SNpqe7dWEGaf/sagGAd996XcXWc95C8X+aIBZsOiBxjIjzyC3YcEKq6R
 PulQQHcuwcRJWJTcnxxdeouR0iStyAnKrdGCjvOp+TnyZw+v/7HDGLjev0SmgielYySlYcLx/mb
 q3EnMgvkZfeR/isuQsbHbGCv73Ldo3lsqzzVRhDcr2UV4MsGCmPCx+SoPGTVRS1irDeI9JkfGyF
 5VIGOxQCz8+WnR4vs8tDocnCLE8B0qQcybUq8mocdgydPNhuC3nGxYgpAb34gcR7JxL3L7kSdpV
 cgA98Wd/lM1yYfuurVxA9D9/qS8j/wQ98k0jTnGp/cyobaFTXHpw2QJ2P6shUzXnlZPov0Y63Zz
 AOMGnk4mFY8gUsfUOA7ZrQ7wulH1szV4jiVtVpV+7fRypS4DVWbvroGnfbdCcNBTQJPFThfeMkP
 Eu/xs7tzdvl9tw0O3BBPH1f51r2bySm87lTtedSV+7nz6WmNfhkXwjHpe1HD+ZUZP1cRu6thjq0
 CSKE/ty0uWewCf6g5vFuDjYXRcRleOSshRHtXyXRTz6SCDXsVAfWSo3GzYKOKShEceUNVJGyZ2U
 vnquZ50vPA9bkEXWnFz5cVXUdkHkFO1c6chjms8N+mA==
X-Received: by 2002:a05:690c:34c9:b0:8b3:adf8:c2d9 with SMTP id
 00721157ae682-8b735b34775mr20450557b3.79.1796873066626; 
 Wed, 09 Dec 2026 19:24:26 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7366dec83sm19065397b3.36.2026.12.09.19.24.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 19:24:25 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 09 Dec 2026 22:24:20 -0500
Subject: [PATCH v5 3/5] target/alpha: Determine tininess from the delivered
 result
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-alpha-fpcr-status-s-v5-3-84a97754bfa1@gmail.com>
References: <20261209-alpha-fpcr-status-s-v5-0-84a97754bfa1@gmail.com>
In-Reply-To: <20261209-alpha-fpcr-status-s-v5-0-84a97754bfa1@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5798; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=rzR7owNnqkwUkstFp/usWzpqVkb4RBNGJymzGqMLh34=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKlpBOZvBK2vZPkSEzyOKW7+ckn1nvpPXO3Nd4Nn2j79
 ev9Wbx1HR9ZGMS4GGaKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChYxQPkdNj0MgsLi5NLdJNKyhyyMsvSSzJzM8r1ssvSM0rSC/QS8tMK8nIyC8qTgUaoZeXWmL
 q6uhmZGhgYuloYeZk4Whq4uzsZOjk5ujo7OpkZGluYuBs6WjiamnOwMUpAHMN026G/7nXG1apnj
 e9kr9yedVMgYLEYv8zvGrFSZ5hk6y+X/4UcZ7hN+u12Lbg08d2mbQaL5g44aTs17jtLP7BK69L6
 1rc1vHNYQEA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::1133;
 envelope-from=mattst88@gmail.com; helo=mail-yw1-x1133.google.com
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
if the exponent range were unbounded. The two disagree about a result
that rounds up to the smallest normal:

  0x4p-1024 / 0x1.0000000000001p+0 in FE_UPWARD = 0x4p-1024

The binade below DBL_MIN has a finer spacing than the denormals, so
with an unbounded exponent the quotient rounds to a value below
DBL_MIN and softfloat raises underflow. Alpha does not. glibc marks
math/test-float32x-float64-div as XFAIL on Alpha because of this
(glibc commit a32db99a38), and under qemu that test unexpectedly
passes.

Drop underflow when the delivered result is normal. Only the S and T
format add, sub, mul, div and cvtts helpers can underflow, so only
they get the check.

A denormal operand is different. Unless DNZ is set it traps for
software completion, and the kernel's math-emu computes the result.
Since Linux commit b74843b38da8 ("alpha: determine tininess after
rounding in the FP emulation") math-emu detects tininess after
rounding, as softfloat does, so it raises underflow here:

  0x3.ffffffffffffcp-1024 / 0x1.fffffffffffffp-1 in FE_UPWARD
    = 0x4p-1024, underflow

linux-user computes these results in the helper instead of trapping,
so keep softfloat's underflow when a denormal operand was used. In
system mode a denormal operand traps before the helper runs, or is
flushed to zero if DNZ is set.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 target/alpha/fpu_helper.c | 55 +++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 46 insertions(+), 9 deletions(-)

diff --git a/target/alpha/fpu_helper.c b/target/alpha/fpu_helper.c
index 2616a9a569..814dff2b53 100644
--- a/target/alpha/fpu_helper.c
+++ b/target/alpha/fpu_helper.c
@@ -55,6 +55,43 @@ static uint32_t soft_to_fpcr_exc(CPUAlphaState *env)
     return ret;
 }
 
+/*
+ * Alpha raises underflow only if the delivered result is tiny. In user
+ * mode, a denormal operand means the result is the one the kernel's
+ * software completion would compute, and that detects tininess after
+ * rounding as softfloat does.
+ */
+static void fp_result_exc(CPUAlphaState *env, bool normal)
+{
+    uint32_t ret;
+
+#ifdef CONFIG_USER_ONLY
+    if (get_float_exception_flags(&FP_STATUS)
+        & float_flag_input_denormal_used) {
+        /* The kernel's software completion computes this result. */
+        env->error_code = soft_to_fpcr_exc(env);
+        return;
+    }
+#endif
+    ret = soft_to_fpcr_exc(env);
+    if (normal) {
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
@@ -233,7 +270,7 @@ uint64_t HELPER(adds)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = s_to_float32(a);
     fb = s_to_float32(b);
     fr = float32_add(fa, fb, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = s_result(env, fr);
 
     return float32_to_s(fr);
 }
@@ -245,7 +282,7 @@ uint64_t HELPER(subs)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = s_to_float32(a);
     fb = s_to_float32(b);
     fr = float32_sub(fa, fb, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = s_result(env, fr);
 
     return float32_to_s(fr);
 }
@@ -257,7 +294,7 @@ uint64_t HELPER(muls)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = s_to_float32(a);
     fb = s_to_float32(b);
     fr = float32_mul(fa, fb, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = s_result(env, fr);
 
     return float32_to_s(fr);
 }
@@ -269,7 +306,7 @@ uint64_t HELPER(divs)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = s_to_float32(a);
     fb = s_to_float32(b);
     fr = float32_div(fa, fb, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = s_result(env, fr);
 
     return float32_to_s(fr);
 }
@@ -310,7 +347,7 @@ uint64_t HELPER(addt)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = t_to_float64(a);
     fb = t_to_float64(b);
     fr = float64_add(fa, fb, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = t_result(env, fr);
 
     return float64_to_t(fr);
 }
@@ -322,7 +359,7 @@ uint64_t HELPER(subt)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = t_to_float64(a);
     fb = t_to_float64(b);
     fr = float64_sub(fa, fb, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = t_result(env, fr);
 
     return float64_to_t(fr);
 }
@@ -334,7 +371,7 @@ uint64_t HELPER(mult)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = t_to_float64(a);
     fb = t_to_float64(b);
     fr = float64_mul(fa, fb, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = t_result(env, fr);
 
     return float64_to_t(fr);
 }
@@ -346,7 +383,7 @@ uint64_t HELPER(divt)(CPUAlphaState *env, uint64_t a, uint64_t b)
     fa = t_to_float64(a);
     fb = t_to_float64(b);
     fr = float64_div(fa, fb, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = t_result(env, fr);
 
     return float64_to_t(fr);
 }
@@ -435,7 +472,7 @@ uint64_t HELPER(cvtts)(CPUAlphaState *env, uint64_t a)
 
     fa = t_to_float64(a);
     fr = float64_to_float32(fa, &FP_STATUS);
-    env->error_code = soft_to_fpcr_exc(env);
+    fr = s_result(env, fr);
 
     return float32_to_s(fr);
 }

-- 
2.56.1


