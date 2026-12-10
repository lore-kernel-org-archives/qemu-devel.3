Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70746606A327
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 02:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E++R5Ubn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbU2G-0000lx-9D; Wed, 09 Dec 2026 21:37:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbU2D-0000lW-UN
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 21:37:29 -0500
Received: from mail-yx1-xb12e.google.com ([2607:f8b0:4864:20::b12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbU2C-00080O-1B
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 21:37:29 -0500
Received: by mail-yx1-xb12e.google.com with SMTP id
 956f58d0204a3-67df3b1ca06so233522d50.2
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 18:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796870247; x=1797475047; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ylQakuS2sVTsHyp9HWW2JZhQcUTpuAZCF76WQtx1D/M=;
 b=E++R5UbnO2DiExl91/1o5UuAWCNYqrqtVm8kq7/fSWFnIrrslbHSp2+pKbYCs4eYta
 3WYCfTxyDiFxvBzNc6yxroY2v5L0BOGdMeSF7PHFiMjcvMlZrfpNfQlC0ISpGZXDPMpJ
 LZ8JUAuGXQRXzzDefg1O4vq/+tEOOA10IIxWJjcBOyGex5PhC105h9uqnRIsmMXSE2WX
 OMQ3n9PU94kfyeB2a5tGNHxchJFICi+ZGUdmnwfPkokEomxMwqsvaNbKon3gRaawTlvF
 iLfDK6XOpP9VjBmTc1ta8zZAqA/1ikOW3203ybIZnvVB1716C/j4YYjr+ZWBGVj8EONH
 v35g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796870247; x=1797475047;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ylQakuS2sVTsHyp9HWW2JZhQcUTpuAZCF76WQtx1D/M=;
 b=sG5WqLafH6KrLYntQPuP2Oy0yX1/ISpl3mcU/RIhu65XgnqawN2UJ8nj6jGhClJN5l
 vIfLRx5b7S/O16sl9chkABHoijOB30FHu2E1s3ipePjeeAeuAzIa1BI2PLMSVSZ/Yrkc
 isHvTOuaT5KUAO4nKBEOjxu7/5fbR39W+2TsppPki2zkkEYO0k9Wv5vLC3hNZhrtcleV
 yNmG+urCzYrqjDig6+7xyhW3Zr9gx5CoMXpu7HzwLatk88/TPHLvBfQtWsCoo7cakivq
 Qi0yshLkCUnJMWHl5yxvu8/AnJZ1Z44/EZLG+SVDkRcisBGEw35lwY7MAlJtaRszLqNg
 V7Fw==
X-Gm-Message-State: APuU4Z/fic7BlpWNa3I5lnGnqk0y4xD39uAZi8aFPSMb9YKkuOAihWBm
 Mgv4/303yfDY1pQ+cUG3AUJ/2WpJY/nhZBYfvRZzlVsnuQsOynlpNiOb
X-Gm-Gg: AZFdTZeN+xkj/UWBvhklv4Wo25rJAEePe2WHXo8tIzLgh9itiKukoOfjl8xTZzqay8l
 hzSIZrUg+6TPKp+ZxuHUoqiGw7YWM7VDfemP/UJd77GvsvlBBuazgu0Ie1ItsAZFOvuRO2IOqP5
 PYQJR9U+shEb7pd68Pi+H1p/sIKJBwOPEjj1Uj5+OwmzVPOg1o2K3od9mHEYp/iEIzSh8a2fdkY
 xbiF/VTpTJ+4kpK9VC7fvPOSUXkAoFTNUm9SGvRgLjNzu0aZqxBA9/9iab+AvewCVCWYNQog2gs
 RMoaVFtECUJE6znX/gSGbhtWYSRYst+o+5POIpBJtDFh1vyDZouZNYDBIpwwR2NhlDVkKvk/bXk
 Lbo0gcjSqIb6mcsg/MCPG/sRgUp7JgcU+USl0pJRG/+zcGzCGcBXSY8b3MIqMsSODImmMipPP8B
 D6DY2AJGZDZ0MXcCBJcuvfzOGKBcfHPDyxPb7BVtIKIq73cSvoH03OcXi00cJNFOnm0x76rRpqF
 mD/h09pQin8BEu3YgW9SwRvgkCjQQjqol+wYYntIleYHtLIxCxaWBO5Kqo81ZbBcwBW7CuWeYXn
 DaU4SfHQCqR8Q6N+WoROcp/sM+0jE7xchka6tuMRnlb8a1p5WvlJLeUIkyKWhkShgGYZ91K83bQ
 Kog75bYNBbhRVY2B7KKdH5Uj+i6kP2hCdPmxvUrpAPQ==
X-Received: by 2002:a05:690e:1349:b0:67b:e219:e149 with SMTP id
 956f58d0204a3-6802db471d7mr2370961d50.73.1796870246633; 
 Wed, 09 Dec 2026 18:37:26 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-6802cac6b2fsm2258336d50.5.2026.12.09.18.37.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 18:37:25 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 09 Dec 2026 21:37:19 -0500
Subject: [PATCH 3/3] target/alpha: Flush tiny results to zero after
 rounding
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-alpha-fpcr-status-s-v1-3-c5ad1d876ad8@gmail.com>
References: <20261209-alpha-fpcr-status-s-v1-0-c5ad1d876ad8@gmail.com>
In-Reply-To: <20261209-alpha-fpcr-status-s-v1-0-c5ad1d876ad8@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5816; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=SlMNzPxQmPscNRb4uUa/AOrP5mVAOejRoc8yJfc/1D0=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKlBGK42bvU7iWnOipt/fTrJVMKN2fMvcDHOqGxKv4Rc
 /5PW3y24yMLgxgXw0wxRZa49Yoss9p2LPU5Lf0LZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 BDJ0jOIhcnoMGpnFxaWpRbppBUUOefkliSWZ+XnFevkFqXkF6QV6aZlpJRkZ+UXFqUAj9PJSS0x
 dHd2MDA1MLB0tzJwsHE1NnJ2dDJ3cHB2dXZ2MLM1NDJwtHU1cLc0ZuDgFYK5ZspCR4frED58nnL
 9y8NPPkzdf7i94L7xO5LiLiUT47xUzC54yPb3JyHDPJKzowL9c17QV+0vOXNmadF066+3V3K6LW
 yf3fBUr4WUFAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12e;
 envelope-from=mattst88@gmail.com; helo=mail-yx1-xb12e.google.com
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
replaces a tiny result with +0.  qemu does this with softfloat's
flush-to-zero, which decides before rounding and raises no exceptions.
On an ES47 (EV7), in round-to-nearest:

  mult 0x4p-1024 * 0x1.fffffffffffffp-1
    hardware: 0x4p-1024, inexact          qemu: 0
  mult 0x4p-1024 * 0x1p-2
    hardware: 0, underflow and inexact    qemu: 0, no exceptions
  mult -0x4p-1024 * 0x1p-2
    hardware: +0, underflow and inexact   qemu: -0, no exceptions

The first result rounds up to the smallest normal, which the hardware
delivers.  The other two are exact denormals, which the hardware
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
a denormal operand where the kernel does not, so drop the TODO.  The VAX
helpers share fp_status and no longer inherit the flush setting of the
last IEEE insn.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 target/alpha/cpu.c        |  7 -------
 target/alpha/cpu.h        |  2 ++
 target/alpha/fpu_helper.c | 33 +++++++++++++++++++++++++--------
 3 files changed, 27 insertions(+), 15 deletions(-)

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
index 5b2280c609..abaab20371 100644
--- a/target/alpha/cpu.h
+++ b/target/alpha/cpu.h
@@ -213,6 +213,8 @@ typedef struct CPUArchState {
     float_status fp_status;
     uint8_t fpcr_dyn_round;
     uint8_t fpcr_flush_to_zero;
+    /* Flush tiny results of the current insn to zero: no /U, or UNDZ.  */
+    uint8_t insn_flush_to_zero;
 
     /* Mask of PALmode, Processor State et al.  Most of this gets copied
        into the TranslatorBlock flags and controls code generation.  */
diff --git a/target/alpha/fpu_helper.c b/target/alpha/fpu_helper.c
index ba46a6e85e..2ff2d54ce1 100644
--- a/target/alpha/fpu_helper.c
+++ b/target/alpha/fpu_helper.c
@@ -32,7 +32,7 @@ void HELPER(setroundmode)(CPUAlphaState *env, uint32_t val)
 
 void HELPER(setflushzero)(CPUAlphaState *env, uint32_t val)
 {
-    set_flush_to_zero(val, &FP_STATUS);
+    env->insn_flush_to_zero = val;
 }
 
 #define CONVERT_BIT(X, SRC, DST) \
@@ -56,31 +56,48 @@ static uint32_t soft_to_fpcr_exc(CPUAlphaState *env)
 }
 
 /*
- * Alpha raises underflow only if the delivered result is tiny.  A denormal
- * operand traps to the kernel's software completion instead, which detects
- * tininess after rounding as softfloat does.
+ * Alpha decides underflow from the result rounded to the destination
+ * format, so a result that rounds up to the smallest normal is not tiny.
+ * When flushing, a tiny result raises underflow and inexact, even if it
+ * is an exact denormal, and is replaced with +0.  A denormal operand
+ * traps to the kernel's software completion instead, which detects
+ * tininess after rounding as softfloat does and flushes only if the
+ * program set IEEE_MAP_UMZ.
  */
-static void fp_result_exc(CPUAlphaState *env, bool normal)
+static bool fp_result_exc(CPUAlphaState *env, bool normal, bool denormal)
 {
     bool denorm = get_float_exception_flags(&FP_STATUS)
                   & float_flag_input_denormal_used;
     uint32_t ret = soft_to_fpcr_exc(env);
+    bool flush = false;
 
-    if (normal && !denorm) {
+    if (denorm) {
+#ifdef CONFIG_USER_ONLY
+        flush = (env->swcr & SWCR_MAP_UMZ) && (ret & FPCR_UNF);
+#endif
+    } else if (normal) {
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


