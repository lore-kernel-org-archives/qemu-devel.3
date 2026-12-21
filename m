Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEEB606A336
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 05:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dvgCP3oZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfVV0-0002yU-3F; Sun, 20 Dec 2026 23:59:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVUN-00029f-5R
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:59:11 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVUL-0003xt-7X
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:59:10 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-38a456f1491so11993239eec.1
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 20:59:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797829147; x=1798433947; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bPbWPdG5YYjDZXQK9CXflzag+mFrvzdp72osSRsB1kU=;
 b=dvgCP3oZM/URyHTdOeBvXmfgdgui1/9RPK4BpOLJg2pXHMaInpOdwQKjE1HMIGh8ff
 Wvq2wYOASkKF/SYbMboshbZUxpvuLwMyVDuY82U7JpEq0zBzk2nI7/E8NugVVfOHL3Np
 zMV4/8PhPPKmkIW7ZKT5DAqIkiKDKJWAO5CM3A8bUAdQpgB1U26eTPxEANYAm2gyKMi5
 9bnA90ZS0uV4BgH64HOPE9ATQznPDPRWQ18MsGi98vFkV+Cu/i6SBaxDqztc8ATyjmTu
 fcJ+iM1BtM3HkWGr5JAsIQ4eRPoHOf6YOyTPlEvaLuxRumXFX+wn7Z7RIXE0tqb7zFs5
 lYag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797829147; x=1798433947;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bPbWPdG5YYjDZXQK9CXflzag+mFrvzdp72osSRsB1kU=;
 b=pP5UlltT0NJaX77KF6xS7p4m8AaYJqaaWlF2L0HhVJlUTiU/51JB6smkWSbMXXzckH
 APSmz+vrFXwqTZDq6AxyMSjL4nO7We74J25yhYQUX74NZ1NGNZJ912FkqRJgp1QtUWja
 Mc4YvSMG5MZKPC9mLSY464Y3ZmWNfPXN0anoBq7kvhEBBvzR0DEy+5+2JaEUp4qtks76
 sRGBRSId7YM1V4Jc4NOE+V7GG/E6EMUTM79LoaYK0SpiKK3g3EkWTu1wWSclETsyeHfJ
 JkVNI81C5X4FwelsqwY6tg2xMgPf3n/ISimgmsblgLk7sVXPH6W3TVJa4CmABy9LiABk
 DMlw==
X-Gm-Message-State: AB4q+uH9bBquwQIFQ98DIZ7wg/BKm6AqFiaK+G0+MqNLAypDdkd70bXR
 IuKRGckcia162H+LtKhC4DGpUaWAU+LrTr3FRUGLvIqjeCP7og8OBbsKANI5hnfsiaA3DPAEKEM
 +DECnsaI=
X-Gm-Gg: AZFdTZc8MfEcaWwEnf5fCdkEcJ2OjLF/mfwjoLw8OaPgEHply/Wdos0i6O6lzWU73zZ
 BgNwY34MPTeATe8GZSkTtC0QaYwMNE8wLfb77GCqKPo72ytFpHdFHrqbdqU31msrpr91XJtGNy/
 9IpYk82Ia6b6yIWhImftGgo7mbfyjKX48i0+ZzDDshlK++hc4vlVCO1h8STKLgvcHtf2O9NWrIA
 HZzCkAFYMreI+DyQGQaboqedrutLsFJ9AVlsHZ6nlu0cJxlN/d3WF1YqQHqAG4k/a82mTryEQlr
 ZXbwDxRHkpRE4tZgdqi0TPeMlroav5GDXBhMC5R9phqfVO+S4EG/luKNLVWgT14o6YcNclPQfP2
 aGBwIuhWpbMmBFn3uyTrdshJ0sgeeE14ZyjojxHIJclj0+sFCwn7mJ0ipGpbCOxyeWY8+iqK8d9
 bE6GcPNXeEzP/FoRj7yACFCQRfrPctKTzMueCN1uxuj+E48uzyFO9cRk5wFOEBYyhXcniLR3s9W
 58AK0q7ni8Wt4ldmyRoTz9bQaRZJSNIvOLKs+6qrXCunWgHTmURUGIUWKWXKp547XfKKNyL1jSP
 y/4b4h70OhqB1pyke9knNfPcJidSadl77TL6J6coNeWfHa15W/iLPUgimd45ys7Hc9j/rjBO
X-Received: by 2002:a05:693c:238c:10b0:38a:b255:3ca6 with SMTP id
 5a478bee46e88-38ab25542d6mr2909793eec.10.1797829147128; 
 Sun, 20 Dec 2026 20:59:07 -0800 (PST)
Received: from stoup (61-68-80-90.tpgi.com.au. [61.68.80.90])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a30030bsm22248288eec.9.2026.12.20.20.59.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 20:59:06 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: Matt Turner <mattst88@gmail.com>
Subject: [PULL 16/16] target/alpha: Match the kernel's tininess for denormal
 operands
Date: Mon, 21 Dec 2026 15:58:17 +1100
Message-ID: <20261221045817.3069207-17-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221045817.3069207-1-richard.henderson@linaro.org>
References: <20261221045817.3069207-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1332.google.com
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

Under Linux, an instruction with a denormal operand traps for software
completion unless DNZ is set, and the kernel's FP emulation delivers the
result. It detects tininess after rounding (Linux commit b74843b38da8,
"alpha: determine tininess after rounding in the FP emulation"), so

  0x0.fffffffffffffp-1022 / 0x1.fffffffffffffp-1 in FE_UPWARD = 0x1p-1022

raises underflow there, but not under qemu, which decides tininess from
the delivered result.

In linux-user, detect tininess after rounding when an operand of a
multiply, divide or CVTTS is denormal, and from the delivered result
otherwise. A tiny sum or difference is exact, so add and subtract are
not affected.

Signed-off-by: Matt Turner <mattst88@gmail.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261215-alpha-fpcr-status-s-v7-11-9724d5f78f6c@gmail.com>
---
 target/alpha/fpu_helper.c        | 26 +++++++++++++++++++++++++
 tests/tcg/alpha/test-underflow.c | 33 ++++++++++++++++++++++++++++++++
 2 files changed, 59 insertions(+)

diff --git a/target/alpha/fpu_helper.c b/target/alpha/fpu_helper.c
index 27e4268d08..06f13307be 100644
--- a/target/alpha/fpu_helper.c
+++ b/target/alpha/fpu_helper.c
@@ -83,6 +83,23 @@ static float64 t_result(CPUAlphaState *env, float64 r)
     return r;
 }
 
+/*
+ * Under Linux, a denormal operand traps for software completion unless
+ * DNZ is set, and the kernel's emulation detects tininess after rounding.
+ * A tiny sum or difference is exact, so add and subtract need not set it.
+ */
+static void set_operand_tininess(CPUAlphaState *env, bool denormal)
+{
+#ifdef CONFIG_USER_ONLY
+    FloatTininess t = float_tininess_after_formatting;
+
+    if (unlikely(denormal) && !get_flush_inputs_to_zero(&FP_STATUS)) {
+        t = float_tininess_after_rounding;
+    }
+    set_float_detect_tininess(t, &FP_STATUS);
+#endif
+}
+
 static void fp_exc_raise1(CPUAlphaState *env, uintptr_t retaddr,
                           uint32_t exc, uint32_t regno, uint32_t hw_exc)
 {
@@ -284,6 +301,8 @@ uint64_t HELPER(muls)(CPUAlphaState *env, uint64_t a, uint64_t b)
 
     fa = s_to_float32(a);
     fb = s_to_float32(b);
+    set_operand_tininess(env, float32_is_denormal(fa) ||
+                              float32_is_denormal(fb));
     fr = float32_mul(fa, fb, &FP_STATUS);
     fr = s_result(env, fr);
 
@@ -296,6 +315,8 @@ uint64_t HELPER(divs)(CPUAlphaState *env, uint64_t a, uint64_t b)
 
     fa = s_to_float32(a);
     fb = s_to_float32(b);
+    set_operand_tininess(env, float32_is_denormal(fa) ||
+                              float32_is_denormal(fb));
     fr = float32_div(fa, fb, &FP_STATUS);
     fr = s_result(env, fr);
 
@@ -361,6 +382,8 @@ uint64_t HELPER(mult)(CPUAlphaState *env, uint64_t a, uint64_t b)
 
     fa = t_to_float64(a);
     fb = t_to_float64(b);
+    set_operand_tininess(env, float64_is_denormal(fa) ||
+                              float64_is_denormal(fb));
     fr = float64_mul(fa, fb, &FP_STATUS);
     fr = t_result(env, fr);
 
@@ -373,6 +396,8 @@ uint64_t HELPER(divt)(CPUAlphaState *env, uint64_t a, uint64_t b)
 
     fa = t_to_float64(a);
     fb = t_to_float64(b);
+    set_operand_tininess(env, float64_is_denormal(fa) ||
+                              float64_is_denormal(fb));
     fr = float64_div(fa, fb, &FP_STATUS);
     fr = t_result(env, fr);
 
@@ -462,6 +487,7 @@ uint64_t HELPER(cvtts)(CPUAlphaState *env, uint64_t a)
     float32 fr;
 
     fa = t_to_float64(a);
+    set_operand_tininess(env, float64_is_denormal(fa));
     fr = float64_to_float32(fa, &FP_STATUS);
     fr = s_result(env, fr);
 
diff --git a/tests/tcg/alpha/test-underflow.c b/tests/tcg/alpha/test-underflow.c
index a65f615117..df96ba5efd 100644
--- a/tests/tcg/alpha/test-underflow.c
+++ b/tests/tcg/alpha/test-underflow.c
@@ -60,10 +60,19 @@ static uint64_t name(uint64_t a, uint64_t b)                            \
 
 OP(mult, "mult")
 OP(divt_d, "divt/d")
+OP(divt_sud, "divt/sud")
 OP(mulg, "mulg")
 OP(addt, "addt")
 OP(addt_sui, "addt/sui")
 
+static uint64_t cvtts_sud(uint64_t a)
+{
+    double r;
+
+    asm volatile("cvtts/sud %1,%0\n\ttrapb" : "=&f"(r) : "f"(from_bits(a)));
+    return to_bits(r);
+}
+
 static void check(const char *name, uint64_t r, uint64_t want_r,
                   uint64_t want_exc)
 {
@@ -87,6 +96,30 @@ int main(void)
     r = divt_d(D_MIN, 0x3ff0000000000001ULL);
     check("divt/d up", r, D_MIN, FPCR_INE);
 
+    /*
+     * A denormal operand traps to the kernel, which detects tininess
+     * after rounding. The quotient is delivered as the smallest normal
+     * but is tiny with an unbounded exponent.
+     */
+    set_fpcr(FPCR_DYN_PLUS);
+    r = divt_sud(0x000fffffffffffffULL, 0x3fefffffffffffffULL);
+    check("divt/sud denormal up", r, D_MIN, FPCR_UNF | FPCR_INE);
+
+    /* Normal operands go back to the hardware's tininess. */
+    set_fpcr(FPCR_DYN_PLUS);
+    r = divt_sud(D_MIN, 0x3ff0000000000001ULL);
+    check("divt/sud up", r, D_MIN, FPCR_INE);
+
+    /*
+     * A conversion after a divide with a denormal operand uses the
+     * hardware's tininess too. It rounds up to FLT_MIN.
+     */
+    set_fpcr(FPCR_DYN_PLUS);
+    divt_sud(0x000fffffffffffffULL, 0x3fefffffffffffffULL);
+    set_fpcr(FPCR_DYN_PLUS);
+    r = cvtts_sud(0x380fffffc0080000ULL);
+    check("cvtts/sud up", r, 0x3810000000000000ULL, FPCR_INE);
+
     /* Rounds to the smallest normal, which is delivered, not flushed. */
     set_fpcr(FPCR_DYN_NORMAL);
     r = mult(D_MIN, 0x3fefffffffffffffULL);
-- 
2.53.0


