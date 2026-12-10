Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 684B6606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 03:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gERoG7Zr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbUlo-0006Co-7i; Wed, 09 Dec 2026 22:24:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbUlk-0006CK-Sj
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 22:24:33 -0500
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbUli-0007Su-Ly
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 22:24:32 -0500
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-8b315dd057bso8610377b3.1
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 19:24:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796873069; x=1797477869; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IbjeFa9m6dOAHiROBbLKKhQQBrTVYi56R7Ke/8/iKVY=;
 b=gERoG7ZrIihqf2Vr6L4lMwLSoEQI5ju3erfeFS4ZIWoFaV2G/CNV6bZf5Yea/lQ55Y
 /J1VYGisDdbSIhOZB3Q5TI1kJv+LZX5P5Wf6LVrdHrduOPI/9xqRWKXD9+2u+FO38PLC
 JKVq5KeWfGrmn87z0vf4gp6anZcQAPnw1RWWWxQqRjOawfjgIxRmHWdhvsEEBl9w5Eiu
 H5B56EzPvtqPTJxQxo8HzIkGrtFf1zMArFTV+dnlYLvVlIB2W0lGQ1yqXSnZtzi+BL8B
 r+wAe0kb/M23uB2aKzrj/zhuG9jDXPuQwPB4QGWEEUwffTrGWAsfVOmdt3d7YzQkeYp9
 PmWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796873069; x=1797477869;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IbjeFa9m6dOAHiROBbLKKhQQBrTVYi56R7Ke/8/iKVY=;
 b=2rXJD9evfdlHxePk4dixsE0oM9AST+yCLKF2zaGRylqchwIHj+y6LYaWw8eT5BQk9z
 E1aZ2U6b+jbki6NLxcIRzSegNIZH+CrjrGxOpBGccIOySG1F+hBHpAxFVplwPhWaY3aT
 T4XupweKDJ+/5NOokkWHq0dp9pft54c/yPy+O2tvYYDguJLKgb7r1x484xVSTHLfpxyq
 uvGAhtCjdm/A1gZRikxWGK5t7F9lBhuKFw4MHnBvMnauGY0pvffIRrLO+5s2JTwq83iO
 TL5BZkrmM3QsVSrH6tvYuAh1TuQOUBi95HBuNFJhsBCJm+elhRagpiyABymlq5LXTIqq
 efBw==
X-Gm-Message-State: APuU4Z/tGAi44UXE54q0g53fGvBtKZPIbSLjhf+OmBBfehMtX4e0D7O+
 gfZ7CVyDOholQlBtBwLQKum53Z1cATkFGoujgQnpeuC5W87TQH5EVkBsJGKZBfor
X-Gm-Gg: AZFdTZfTWLYeJzLEn2MDQQehGjwkSLxhFBiNVGb5RVkb7j4ZhS454k0e4qb5Y45KKB2
 h+d4h6i1YM40jfX8JyipYQMhM9CNNuAmjpZkFxBHsqawU577T47sLdSt35DyWUwMcyIkACe/U7A
 TEGYBzAUsmOOnwg7NWGeYAxDF/sHEs81z4AxGnyR0fMilZuLAjFGF5OJ9L0fDVtQDsd1Q8soly0
 O7CEX7yoAkJe9l8sNMKMK8bNHsu8qbYpj9RZqNSeYLjweO/uRIc5wh3x4zK7GBeX1dkeu7Qv+j0
 ZUUqpb3P7p6qSxVaaIdehxr6REkxUzRpMEx5ccfzhKJ32Da6pyH29I9AOBv5vEs8LhujoG1RR2t
 xsjbmczfjhL5kKJ4zJX77fweorLJtfQJls6h+FbBFZsEFyJzGKtRL/bGKS197dirtp5V2zpIy5j
 vQO/m75JQfHQCg8DWsWi34utm+IStQOqLD7y2Bhf2IANBF3jbMa7FoGR/MP82PbkTXcEggpqr5u
 hwF9SzES7bb/LdXlHxP8Rb7rB4rsoQ3RpUR9GEXlP+phrlO1ZkUNyV9ODLbJLlPutPb8d8Xc4x2
 iZQRrhK8khA0PhIFWmB6Ai+mc45i1Mr0WdyfQO2giwgtt3qfKxkeXZrQ2nh8iUZvfNNm/s2QKJi
 TCjhhMGyVbXORceJn13mBTuJG/HdYjOwq0IFrQ79UQw==
X-Received: by 2002:a05:690c:7001:b0:8b5:658b:3b4b with SMTP id
 00721157ae682-8b735ad74d8mr25832397b3.43.1796873069565; 
 Wed, 09 Dec 2026 19:24:29 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7366dec83sm19065877b3.36.2026.12.09.19.24.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 19:24:28 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 09 Dec 2026 22:24:21 -0500
Subject: [PATCH v5 4/5] target/alpha: Flush tiny results to zero after rounding
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-alpha-fpcr-status-s-v5-4-84a97754bfa1@gmail.com>
References: <20261209-alpha-fpcr-status-s-v5-0-84a97754bfa1@gmail.com>
In-Reply-To: <20261209-alpha-fpcr-status-s-v5-0-84a97754bfa1@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6042; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=3opscOQo9ejWhxqSdB6bqTFOYj4VvnIrVgByjGdf7nE=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKlpBPtJ3mZBd3dszk3efEqDk85S9bHeguiN+7MejnZN
 fJW5hbTjo8sDGJcDDPFFFni1iuyzGrbsdTntPQvmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMYqHyOkxaGQWF5emFummFRQ55OWXJJZk5ucV6+UXpOYVpBfopWWmlWRk5BcVpwKN0MtLLTF
 1dXQzMjQwsXS0MHOycDQ1cXZ2MnRyc3R0dnUysjQ3MXC2dDRxtTRn4OIUgLmm1ILhJyNzR/zr1q
 1rl05vs+mommHmle+oxVL765H8a23TmfbZ/xkZjpjpc2qvbTz+vcfAYs6OBZVhT3awLNX39u7Sm
 jd9Z3UDOwA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::112c;
 envelope-from=mattst88@gmail.com; helo=mail-yw1-x112c.google.com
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

Record the flush decision in env instead of in softfloat, and apply it
in the S and T format result helpers after rounding.

A denormal operand goes to the kernel's software completion, which
ignores UNDZ and flushes only if the program set IEEE_MAP_UMZ and the
result underflowed:

  mult/sud with UNDZ 0x2p-1024 * 0x1p-1
    hardware: 0x1p-1024, no exceptions    qemu: 0
  mult/sud with IEEE_MAP_UMZ 0x2p-1024 * 0x1.0000000000001p-1
    hardware: 0, underflow and inexact    qemu: 0, no exceptions

linux-user computes these results in the helper, so follow the kernel
there.

softfloat's float_ftz_after_rounding, which the TODO suggested, keeps
the sign, raises nothing for an exact denormal and flushes the result of
a denormal operand where the kernel does not, so drop the TODO. The VAX
helpers share fp_status and no longer inherit the flush setting of the
last IEEE insn.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 target/alpha/cpu.c        |  7 -------
 target/alpha/cpu.h        |  2 ++
 target/alpha/fpu_helper.c | 32 ++++++++++++++++++++++----------
 3 files changed, 24 insertions(+), 17 deletions(-)

diff --git a/target/alpha/cpu.c b/target/alpha/cpu.c
index fd099c8e70..25f2687695 100644
--- a/target/alpha/cpu.c
+++ b/target/alpha/cpu.c
@@ -220,13 +220,6 @@ static void alpha_cpu_initfn(Object *obj)
     set_float_2nan_prop_rule(float_2nan_prop_x87, &env->fp_status);
     /* Default NaN: sign bit clear, msb frac bit set */
     set_float_default_nan_pattern(0b01000000, &env->fp_status);
-    /*
-     * TODO: this is incorrect. The Alpha Architecture Handbook version 4
-     * section 4.7.7.11 says that we flush to zero for underflow cases, so
-     * this should be float_ftz_after_rounding to match the
-     * tininess_after_rounding (which is specified in section 4.7.5).
-     */
-    set_float_ftz_detection(float_ftz_before_rounding, &env->fp_status);
 #if defined(CONFIG_USER_ONLY)
     env->flags = ENV_FLAG_PS_USER | ENV_FLAG_FEN;
     cpu_alpha_store_fpcr(env, (uint64_t)(FPCR_INVD | FPCR_DZED | FPCR_OVFD
diff --git a/target/alpha/cpu.h b/target/alpha/cpu.h
index 5b2280c609..ef28267ca8 100644
--- a/target/alpha/cpu.h
+++ b/target/alpha/cpu.h
@@ -213,6 +213,8 @@ typedef struct CPUArchState {
     float_status fp_status;
     uint8_t fpcr_dyn_round;
     uint8_t fpcr_flush_to_zero;
+    /* Flush tiny results of the current insn to zero, set by setflushzero. */
+    uint8_t insn_flush_to_zero;
 
     /* Mask of PALmode, Processor State et al.  Most of this gets copied
        into the TranslatorBlock flags and controls code generation.  */
diff --git a/target/alpha/fpu_helper.c b/target/alpha/fpu_helper.c
index 814dff2b53..360acb2733 100644
--- a/target/alpha/fpu_helper.c
+++ b/target/alpha/fpu_helper.c
@@ -32,7 +32,7 @@ void HELPER(setroundmode)(CPUAlphaState *env, uint32_t val)
 
 void HELPER(setflushzero)(CPUAlphaState *env, uint32_t val)
 {
-    set_flush_to_zero(val, &FP_STATUS);
+    env->insn_flush_to_zero = val;
 }
 
 #define CONVERT_BIT(X, SRC, DST) \
@@ -56,39 +56,51 @@ static uint32_t soft_to_fpcr_exc(CPUAlphaState *env)
 }
 
 /*
- * Alpha raises underflow only if the delivered result is tiny. In user
- * mode, a denormal operand means the result is the one the kernel's
- * software completion would compute, and that detects tininess after
- * rounding as softfloat does.
+ * Alpha decides underflow from the result rounded to the destination
+ * format, so a result that rounds up to the smallest normal is not tiny.
+ * When flushing, a tiny result raises underflow and inexact, even if it
+ * is an exact denormal, and is replaced with +0. In user mode, a denormal
+ * operand means the result is the one the kernel's software completion
+ * would compute, and that detects tininess after rounding as softfloat
+ * does and flushes only if the program set IEEE_MAP_UMZ.
  */
-static void fp_result_exc(CPUAlphaState *env, bool normal)
+static bool fp_result_exc(CPUAlphaState *env, bool normal, bool denormal)
 {
     uint32_t ret;
+    bool flush = false;
 
 #ifdef CONFIG_USER_ONLY
     if (get_float_exception_flags(&FP_STATUS)
         & float_flag_input_denormal_used) {
         /* The kernel's software completion computes this result. */
-        env->error_code = soft_to_fpcr_exc(env);
-        return;
+        ret = env->error_code = soft_to_fpcr_exc(env);
+        return (env->swcr & SWCR_MAP_UMZ) && (ret & FPCR_UNF);
     }
 #endif
     ret = soft_to_fpcr_exc(env);
     if (normal) {
         ret &= ~FPCR_UNF;
+    } else if (env->insn_flush_to_zero && (denormal || (ret & FPCR_UNF))) {
+        ret |= FPCR_UNF | FPCR_INE;
+        flush = true;
     }
     env->error_code = ret;
+    return flush;
 }
 
 static float32 s_result(CPUAlphaState *env, float32 r)
 {
-    fp_result_exc(env, float32_is_normal(r));
+    if (fp_result_exc(env, float32_is_normal(r), float32_is_denormal(r))) {
+        return float32_zero;
+    }
     return r;
 }
 
 static float64 t_result(CPUAlphaState *env, float64 r)
 {
-    fp_result_exc(env, float64_is_normal(r));
+    if (fp_result_exc(env, float64_is_normal(r), float64_is_denormal(r))) {
+        return float64_zero;
+    }
     return r;
 }
 

-- 
2.56.1


