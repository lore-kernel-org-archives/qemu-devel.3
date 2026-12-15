Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E12606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KpWVjrNg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdbos-00075O-CK; Tue, 15 Dec 2026 18:20:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdbom-00070T-TC
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:20:24 -0500
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdbok-0000IO-Pr
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:20:24 -0500
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b51871c5c4so17144387b3.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 15:20:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797376821; x=1797981621; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uIcg8+Esg94HFrIBFtcKRx0Jth+fZkGFu9PkRgArtbA=;
 b=KpWVjrNgj7b7DbswXhKyIONm+ZfZRXoMowbgAyhQV/BMNTkmR//BSkY/HAB1eKaZ+l
 iFfVXKL1VRbthaygYLPqTuuW/zzTBdaNrIt6gC1Sc54lkJoTZ3WtHt8TjgVVg6k2Mp2+
 ojMsBV+KZ2FNW33XhsFlcMIT1BxyRf+4YF5E5cr9ZtLNeTN24sKdc5wNRj+4jdq1EWGl
 jnme/vwpaZUurY6CmvzC9VukU36LHV/fa96abYcC34BLrjsTESpDTTenyd+YXbjnG+QT
 MXO9njBh35/9c7Ox4W73jzTw675lZvONVGXPm/eUY5D+PPSdDPY22o0dwcDFcoMvLJCI
 IzrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797376821; x=1797981621;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uIcg8+Esg94HFrIBFtcKRx0Jth+fZkGFu9PkRgArtbA=;
 b=L327zThyAKxwdRcrP0TBh1EhD8KDHq8sIWvipu+SeyUQuWZvNe6aP5l5OqjfirXJ7V
 1flWNXQzxUR1GtIrU/Albql5k0LB5vo0A16sG9rpoFuoCTU/RT3tTL2ODpN+iACqYjDa
 U5sbcdpbS76IMaP6TJOETAqafn+PQQeyNZVyohN0t85/crxOi4k0Y0893q6oww65+AGj
 7kc3lAh2HZQY08dATJbb/cDVCv0cXUmU4RwUU8HYTgacvMNOT5oWEoPurrYCZPRoonp/
 ELr87dVUvOhcYaox0n0rrHZANfFyarvRB+nm46Jeg32TIZq7vKl4j5Dyt9orftAnEHJO
 KXDQ==
X-Gm-Message-State: AB4q+uH2AFjxpDYJUllKDieviI5UWJSyoyh1UkTpOes2oangV5MQgKtu
 H+XKxVn4Gr/sYWvkzc+ZmV/wcoHqKmRgl57QlZgT4erk7T/DNVPz06fg6DHDbpcMqZEp4A==
X-Gm-Gg: AZFdTZfdmD8a3Lk4YzYKDSSZj02HX4kuRQXgNqSVQEvnye0J+BsJbN/o79yOqzbZXq/
 ozuk/I9II3vKG55LckF+azOKBJMBf1ZR2Oco2dlb17gPDD71QY64TmkACPR9MthQWHWcEB56otG
 KJwMGRaJA2zJtuTVTg6IDboXy8xhrNTgiXxX0DzBy1PX9C4eM/rS8a8URcyLep38QcWDIj6F4mV
 najtNWR2JFqnxe8nkqNdBkMOAz0QBBlEXGfAuKYue6F2KeiLyOS5q2VDRfv2gG2pu8dSp08awBS
 ykaoV0SQ4gulMPVqkVyHCXC4C6HLCf/8og7eYkaB8+4ZYGUn221NweJUBWJDsaoPamsXvdUVASi
 ffz7OdoZk3QMU6KjIoo0xqW6kQKH8bs0H+87BNZi4yLQ9OX3HIYt9XpXNMIsGbFV83xQaywBQeO
 1F9m7HVsISCRjCmNTJ2NCsMj+EQUpHaoMxNAzPQOMU6tE1Hn+2NYv+gPWgznbNpmmwWprJSRq84
 UWp/WTplGJUU9hQbz8fsYSmOci61HnJPzNsURXdQQRoEJY/NNmk/g4rAms/nXso8Sh8FD5+hQQc
 yUZMlRbC6Yg0XBThD15a/X86otYNBUXSb1CLLX1kFHgY1h4XQnyDBVTt8hTweLYSQrCaCrY0lCb
 Bzu5TkzJecUV3VeUl2j7SCDNdzdkrjcqaKTAK1KZYxnPqMfHfNCiQTUdZhQKoSVA=
X-Received: by 2002:a05:690c:448c:b0:873:5c7b:c132 with SMTP id
 00721157ae682-8b7bf26c255mr901437b3.26.1797376821201; 
 Tue, 15 Dec 2026 15:20:21 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8462cf4sm16251897b3.26.2026.12.15.15.20.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 15:20:20 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 18:20:07 -0500
Subject: [PATCH v7 11/11] target/alpha: Match the kernel's tininess for
 denormal operands
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-alpha-fpcr-status-s-v7-11-9724d5f78f6c@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5532; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=xlf7OdUd7K0Bbfk+6q2HimFBUNInF395hAZH9clqDrs=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVT8umL7QqfFa4bmO9oJz1i+kmzkb9k9sfa7JOkew+H
 vn9zdbQjo8sDGJcDDPFFFni1iuyzGrbsdTntPQvmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMYqHyOkxaGQWF5emFummFRQ55OWXJJZk5ucV6+UXpOYVpBfopWWmlWRk5BcVpwKN0MtLLTF
 1dXQzMjQwsXS0MHOycDQ1cXZ2MnRyc3R0dnUysjQ3MXC2dDRxtTRn4OIUgLlmbwgjw1WZj6EzSl
 sORkksWmmi0dW/oHuqzZ/LZ9YV9rLMTaqu6GD4Z9fzVHLz3TiJrrxTVtJ2ro7CGQHhi/3vcdcur
 LV3FQrgBgA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::1136;
 envelope-from=mattst88@gmail.com; helo=mail-yw1-x1136.google.com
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
---
 target/alpha/fpu_helper.c        | 26 ++++++++++++++++++++++++++
 tests/tcg/alpha/test-underflow.c | 33 +++++++++++++++++++++++++++++++++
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
2.56.1


