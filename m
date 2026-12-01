Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCD8606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 11:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ll0e5Fl7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYM45-0004py-0b; Tue, 01 Dec 2026 06:30:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYM40-0004lq-Ok
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 06:30:25 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYM3p-0000Ni-21
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 06:30:24 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bb61185057so73706265e9.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 03:30:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796124611; x=1796729411; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ky+ErrWV+gcLga0YrEuxawRIGdViYw/6rl4/pOF6lKg=;
 b=Ll0e5Fl7thn7gLV7O+nivaemR/6Fez6ijvfw7774JW+zPrFjLU09ObL4gUai1RuSRy
 pThmWkXFuzU4Tsa5LSZr0nJFZmDICDjMNcnGptYf8NHBJ2AklxdMwUuwV/sD9pG533wh
 uOpvYAS1vGFqse5U6Wp0EdMaTxKiiJ/JdQaAZkIbC+e2oOMI0F2+t6HpogYfvUOG0wc2
 R4J3+7SiYMF+1zkcfW1Vbb3tGxjLpgAsAysRntQYyh4m9PAi+lKp+f2957t7Gy15gQqz
 jzs9y6AV6gsAs6pImL+D1hh71ldaZH+u+Qzt3Q3mX0nOmvw1/l4EgVauxM4A9PdpL5qB
 H3NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796124611; x=1796729411;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ky+ErrWV+gcLga0YrEuxawRIGdViYw/6rl4/pOF6lKg=;
 b=t88whAm9Kx3TqpGYAeLa2waMGG6gyhTlvoplARpkm3VZb9tnvCyxe8jTOXRt4xJi7J
 cKApTnJcpkpfW0q2/NIMimxhV/zVtUEJv2YRS01g3c0ycJv0JWBElZjiq2oginTWdGte
 BDMtPIRV0Ipi/GcaZxHdmc2im7SPrc8xia0z6lzoNB3hMqs5n9XTrXmX0KSYjhGxwox9
 U729K0Pl7kjkavaCykjMzqWGO78KzAxXR/3zC3UGqf3zV35Cz+A0HjTHKNEQe4nxaaR9
 69BsCXWQsWRraCG82etOwAVl7QCvao2R22GwxZauX/S6/BYxpVFKC0abQV/rznSRbmeZ
 y9Zg==
X-Gm-Message-State: APuU4Z/ZkjF+qQj8rO9T17eUWliCFNpDoCR43inZ76R96O3dnO+zAMIG
 m+1fKXX19AATcw8IuCZC8JeV1qZNSnVEsHewoObib/gylPjaTA8TlDYNfPsx7rELzHs=
X-Gm-Gg: AZFdTZfmwCImHAL/SUlRQDQAHBETX8Xyo5rSfT3lxIj0IJYvn337fe5+4GSuT4YBQVY
 IpVQURjR5osTXbOVusXosdycBgD+5/n0ts9e0xMv+riSlF+YHy3odxZaPrc1laWSyeL8PzdQCil
 ex9FzK3AKkU9HbMbUJYG5ZJ7WDPk1WAi2OJ29Bks4vCNh3imNcY2KbB1Pf+VqBLjawgdNuMooHy
 lEsLFec4hVA/eFwN2OD3rLg0EIYNIUHTm46JS7I9xsNvE/xdWnaeapqp0/Z61b5sFKqXfABOQHg
 b1KtRQKYDyXsvdme6Sdxtv5JMyp3otHwu12Qpn4NTcj9VI+N2ZKP1CtygWNMGZIB17uufHXpYGJ
 qN3R7BL1eTf63dxZS3q44RM5DqR/3re9EqhwNS1o5zQWcOIsm6BmEr1ojPZaImyyoFLqDwrUICH
 M6FtllAGrI+44nwVBcSTJZvwVg36biC755Y6+cuIzrbO7ATp4DmMgWAa1eVzLDHZXeFe+mxz8br
 DWBKxEWwnAK6ruode9LnKphsegYGm7RrqNdAo06pVnMfevjIRZrhqONO1hBf86NFzgVaBc9Ih0C
 6WQrCshfO12MPW47eEF+XbdWuieG
X-Received: by 2002:a05:600c:3b1a:b0:4bb:875b:3d91 with SMTP id
 5b1f17b1804b1-4bb88820bfamr793303955e9.30.1796124610908; 
 Tue, 01 Dec 2026 03:30:10 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853c9170sm1060210405e9.14.2026.12.01.03.30.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 03:30:09 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 30D0D5FE3E;
 Tue, 01 Dec 2026 11:30:06 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Aurelien Jarno <aurelien@aurel32.net>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Helge Deller <deller@gmx.de>,
 Chao Liu <chao.liu@processmission.com>, Weiwei Li <liwei1518@gmail.com>,
 David Hildenbrand <david@kernel.org>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-riscv@nongnu.org, qemu-s390x@nongnu.org,
 Brian Cain <brian.cain@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Ilya Leoshkevich <iii@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Song Gao <17746591750@163.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 qemu-arm@nongnu.org, Stafford Horne <shorne@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Yoshinori Sato <yoshinori.sato@nifty.com>, qemu-ppc@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Bibo Mao <maobibo@loongson.cn>, Xianglai Li <lixianglai@loongson.cn>,
 Laurent Vivier <laurent@vivier.eu>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Nicholas Piggin <npiggin@gmail.com>, Aleksandar Rikalo <arikalo@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Glenn Miles <milesg@linux.ibm.com>
Subject: [PATCH v2 6/6] tests/fp: add fp-test-hard
Date: Tue,  1 Dec 2026 11:30:04 +0000
Message-ID: <20261201113005.394788-7-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201113005.394788-1-alex.bennee@linaro.org>
References: <20261201113005.394788-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x329.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We have had reports of hardfloat failures with various broken
toolchains. To avoid finding this out while running a translated guest
add a new test case to exercise the hardfloat code.

It iterates through a bunch of operations with a mixture of random and
edge case floats and runs the same operation while toggling
force_soft_float. It also ensures the status flags are set so
hardfloat can run. Any difference dump the output and exits with a
failing error code.

This is probably overkill at the moment as the toolchain errors tend
to be with places with libc gets involved with fallback
emulation (e.g. fma) rather than the raw ops themselves. However
testing all the potential hardfloat ops at least gives us a reference
point if enabling hardfloat ops on new host architectures.

AI-used-for: initial prototype, based off fp-test/fp-bench
Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
---
 tests/fp/fp-test-hard.c | 702 ++++++++++++++++++++++++++++++++++++++++
 tests/fp/meson.build    |  30 +-
 2 files changed, 722 insertions(+), 10 deletions(-)
 create mode 100644 tests/fp/fp-test-hard.c

diff --git a/tests/fp/fp-test-hard.c b/tests/fp/fp-test-hard.c
new file mode 100644
index 00000000000..f863f00554b
--- /dev/null
+++ b/tests/fp/fp-test-hard.c
@@ -0,0 +1,702 @@
+/*
+ * fp-test-hard.c - test QEMU's hardfloat against softfloat implementation
+ *
+ * Copyright (C) 2026, Linaro, Ltd.
+ *
+ * License: GNU GPL, version 2 or later.
+ *   See the COPYING file in the top-level directory.
+ */
+#ifndef HW_POISON_H
+#error Must define HW_POISON_H to work around TARGET_* poisoning
+#endif
+
+#include "qemu/osdep.h"
+#include <float.h>
+#include "fpu/softfloat.h"
+
+#define NUM_OP_ITERATIONS     50000
+#define NUM_CONV_ITERATIONS   20000
+
+static unsigned int total_tests;
+
+typedef union {
+    float32 s;
+    float f;
+    uint32_t u;
+} ufloat32;
+
+typedef union {
+    float64 s;
+    double d;
+    uint64_t u;
+} ufloat64;
+
+static uint64_t prng_state = 0x123456789abcdef0ULL;
+
+static inline uint64_t prng_next(void)
+{
+    /* 64-bit xorshift */
+    uint64_t x = prng_state;
+    x ^= x << 13;
+    x ^= x >> 7;
+    x ^= x << 17;
+    prng_state = x;
+    return x;
+}
+
+static inline float32 prng_normal_f32(void)
+{
+    ufloat32 u;
+    do {
+        u.u = (uint32_t)prng_next();
+    } while (!float32_is_zero_or_normal(u.s));
+    return u.s;
+}
+
+static inline float64 prng_normal_f64(void)
+{
+    ufloat64 u;
+    do {
+        u.u = prng_next();
+    } while (!float64_is_zero_or_normal(u.s));
+    return u.s;
+}
+
+/* Static edge test inputs */
+static const float32 f32_edge_inputs[] = {
+    0x00000000, /* +0.0 */
+    0x80000000, /* -0.0 */
+    0x3f800000, /*  1.0 */
+    0xbf800000, /* -1.0 */
+    0x40000000, /*  2.0 */
+    0xc0000000, /* -2.0 */
+    0x3f000000, /*  0.5 */
+    0xbf000000, /* -0.5 */
+    0x40400000, /*  3.0 */
+    0x41200000, /* 10.0 */
+    0x42c80000, /* 100.0 */
+    0x00800000, /* FLT_MIN */
+    0x01000000, /* 2 * FLT_MIN */
+    0x7f7fffff, /* FLT_MAX */
+    0xff7fffff, /* -FLT_MAX */
+    0x7f7ffffe, /* nextafterf(FLT_MAX, 0) */
+    0x7effffff, /* FLT_MAX / 2 */
+    0x3eaaaaab, /* 1.0 / 3.0 */
+};
+
+static const float64 f64_edge_inputs[] = {
+    0x0000000000000000ULL, /* +0.0 */
+    0x8000000000000000ULL, /* -0.0 */
+    0x3ff0000000000000ULL, /*  1.0 */
+    0xbff0000000000000ULL, /* -1.0 */
+    0x4000000000000000ULL, /*  2.0 */
+    0xc000000000000000ULL, /* -2.0 */
+    0x3fe0000000000000ULL, /*  0.5 */
+    0xbfe0000000000000ULL, /* -0.5 */
+    0x4008000000000000ULL, /*  3.0 */
+    0x4024000000000000ULL, /* 10.0 */
+    0x4059000000000000ULL, /* 100.0 */
+    0x0010000000000000ULL, /* DBL_MIN */
+    0x0020000000000000ULL, /* 2 * DBL_MIN */
+    0x7fefffffffffffffULL, /* DBL_MAX */
+    0xffefffffffffffffULL, /* -DBL_MAX */
+    0x7feffffffffffffeULL, /* nextafter(DBL_MAX, 0) */
+    0x7fdfffffffffffffULL, /* DBL_MAX / 2 */
+    0x3fd5555555555555ULL, /* 1.0 / 3.0 */
+};
+
+/* Integer test inputs */
+static const int64_t int_edge_inputs[] = {
+    0, 1, -1, 2, -2, 3, -3, 10, -10, 100, -100,
+    INT16_MIN, INT16_MAX,
+    INT32_MIN, INT32_MAX,
+    INT64_MIN, INT64_MAX,
+    (1LL << 24) - 1, (1LL << 24), (1LL << 24) + 1,
+    (1LL << 53) - 1, (1LL << 53), (1LL << 53) + 1,
+};
+
+static const uint64_t uint_edge_inputs[] = {
+    0, 1, 2, 3, 10, 100,
+    UINT16_MAX,
+    UINT32_MAX,
+    UINT64_MAX,
+    (1ULL << 24) - 1, (1ULL << 24), (1ULL << 24) + 1,
+    (1ULL << 53) - 1, (1ULL << 53), (1ULL << 53) + 1,
+};
+
+/* Mix edge inputs with pseudo-random normal inputs */
+static inline float32 get_mixed_f32(void)
+{
+    /* 25% chance of returning an edge input */
+    if ((prng_next() & 3) == 0) {
+        size_t idx = prng_next() % ARRAY_SIZE(f32_edge_inputs);
+        return f32_edge_inputs[idx];
+    }
+    return prng_normal_f32();
+}
+
+static inline float64 get_mixed_f64(void)
+{
+    if ((prng_next() & 3) == 0) {
+        size_t idx = prng_next() % ARRAY_SIZE(f64_edge_inputs);
+        return f64_edge_inputs[idx];
+    }
+    return prng_normal_f64();
+}
+
+static inline int64_t get_mixed_int(void)
+{
+    if ((prng_next() & 3) == 0) {
+        size_t idx = prng_next() % ARRAY_SIZE(int_edge_inputs);
+        return int_edge_inputs[idx];
+    }
+    return (int64_t)prng_next();
+}
+
+static inline uint64_t get_mixed_uint(void)
+{
+    if ((prng_next() & 3) == 0) {
+        size_t idx = prng_next() % ARRAY_SIZE(uint_edge_inputs);
+        return uint_edge_inputs[idx];
+    }
+    return prng_next();
+}
+
+static inline void init_status(float_status *s)
+{
+    memset(s, 0, sizeof(*s));
+    /*
+     * can_use_fpu requires inexact flag to be already set and rounding mode
+     * to be float_round_nearest_even.
+     */
+    s->float_exception_flags = float_flag_inexact;
+    set_float_rounding_mode(float_round_nearest_even, s);
+    set_float_2nan_prop_rule(float_2nan_prop_s_ab, s);
+    set_float_3nan_prop_rule(float_3nan_prop_s_cab, s);
+    set_float_default_nan_pattern(0b01000000, s);
+    set_float_infzeronan_rule(float_infzeronan_dnan_if_qnan, s);
+}
+
+static G_NORETURN void report_fail_f32(const char *op_name,
+                                      float32 soft_res, uint8_t soft_flags,
+                                      float32 hard_res, uint8_t hard_flags,
+                                      const char *inputs_str)
+{
+    fprintf(stderr, "FAIL: %s\n", op_name);
+    fprintf(stderr, "  inputs: %s\n", inputs_str);
+    fprintf(stderr, "  soft: res=0x%08" PRIx32 " (flags=0x%02x)\n",
+            soft_res, soft_flags);
+    fprintf(stderr, "  hard: res=0x%08" PRIx32 " (flags=0x%02x)\n",
+            hard_res, hard_flags);
+    exit(EXIT_FAILURE);
+}
+
+static G_NORETURN void report_fail_f64(const char *op_name,
+                                      float64 soft_res, uint8_t soft_flags,
+                                      float64 hard_res, uint8_t hard_flags,
+                                      const char *inputs_str)
+{
+    fprintf(stderr, "FAIL: %s\n", op_name);
+    fprintf(stderr, "  inputs: %s\n", inputs_str);
+    fprintf(stderr, "  soft: res=0x%016" PRIx64 " (flags=0x%02x)\n",
+            soft_res, soft_flags);
+    fprintf(stderr, "  hard: res=0x%016" PRIx64 " (flags=0x%02x)\n",
+            hard_res, hard_flags);
+    exit(EXIT_FAILURE);
+}
+
+static inline void check_f32(const char *op_name,
+                             float32 soft_res, uint8_t soft_flags,
+                             float32 hard_res, uint8_t hard_flags,
+                             const char *inputs_str)
+{
+    total_tests++;
+    if (unlikely(soft_res != hard_res || soft_flags != hard_flags)) {
+        report_fail_f32(op_name, soft_res, soft_flags,
+                        hard_res, hard_flags, inputs_str);
+    }
+}
+
+static inline void check_f64(const char *op_name,
+                             float64 soft_res, uint8_t soft_flags,
+                             float64 hard_res, uint8_t hard_flags,
+                             const char *inputs_str)
+{
+    total_tests++;
+    if (unlikely(soft_res != hard_res || soft_flags != hard_flags)) {
+        report_fail_f64(op_name, soft_res, soft_flags,
+                        hard_res, hard_flags, inputs_str);
+    }
+}
+
+static void test_f32_op2(const char *op_name,
+                         float32 (*op)(float32, float32, float_status *),
+                         float32 a, float32 b)
+{
+    float_status status_soft, status_hard;
+    float32 res_soft, res_hard;
+    char inp[128];
+
+    init_status(&status_soft);
+    init_status(&status_hard);
+
+    force_soft_float = true;
+    res_soft = op(a, b, &status_soft);
+
+    force_soft_float = false;
+    res_hard = op(a, b, &status_hard);
+
+    snprintf(inp, sizeof(inp), "a=0x%08" PRIx32 ", b=0x%08" PRIx32, a, b);
+    check_f32(op_name, res_soft, status_soft.float_exception_flags,
+              res_hard, status_hard.float_exception_flags, inp);
+}
+
+static void test_f64_op2(const char *op_name,
+                         float64 (*op)(float64, float64, float_status *),
+                         float64 a, float64 b)
+{
+    float_status status_soft, status_hard;
+    float64 res_soft, res_hard;
+    char inp[128];
+
+    init_status(&status_soft);
+    init_status(&status_hard);
+
+    force_soft_float = true;
+    res_soft = op(a, b, &status_soft);
+
+    force_soft_float = false;
+    res_hard = op(a, b, &status_hard);
+
+    snprintf(inp, sizeof(inp), "a=0x%016" PRIx64 ", b=0x%016" PRIx64, a, b);
+    check_f64(op_name, res_soft, status_soft.float_exception_flags,
+              res_hard, status_hard.float_exception_flags, inp);
+}
+
+static void test_f32_muladd_case(float32 a, float32 b, float32 c, int flags)
+{
+    float_status status_soft, status_hard;
+    float32 res_soft, res_hard;
+    char inp[160];
+
+    init_status(&status_soft);
+    init_status(&status_hard);
+
+    force_soft_float = true;
+    res_soft = float32_muladd(a, b, c, flags, &status_soft);
+
+    force_soft_float = false;
+    res_hard = float32_muladd(a, b, c, flags, &status_hard);
+
+    snprintf(inp, sizeof(inp),
+             "a=0x%08" PRIx32 ", b=0x%08" PRIx32 ", c=0x%08" PRIx32
+             ", flags=0x%x", a, b, c, flags);
+    check_f32("f32_muladd", res_soft, status_soft.float_exception_flags,
+              res_hard, status_hard.float_exception_flags, inp);
+}
+
+static void test_f64_muladd_case(float64 a, float64 b, float64 c, int flags)
+{
+    float_status status_soft, status_hard;
+    float64 res_soft, res_hard;
+    char inp[180];
+
+    init_status(&status_soft);
+    init_status(&status_hard);
+
+    force_soft_float = true;
+    res_soft = float64_muladd(a, b, c, flags, &status_soft);
+
+    force_soft_float = false;
+    res_hard = float64_muladd(a, b, c, flags, &status_hard);
+
+    snprintf(inp, sizeof(inp),
+             "a=0x%016" PRIx64 ", b=0x%016" PRIx64 ", c=0x%016" PRIx64
+             ", flags=0x%x", a, b, c, flags);
+    check_f64("f64_muladd", res_soft, status_soft.float_exception_flags,
+              res_hard, status_hard.float_exception_flags, inp);
+}
+
+static void test_f32_sqrt_case(float32 a)
+{
+    float_status status_soft, status_hard;
+    float32 res_soft, res_hard;
+    char inp[64];
+
+    init_status(&status_soft);
+    init_status(&status_hard);
+
+    force_soft_float = true;
+    res_soft = float32_sqrt(a, &status_soft);
+
+    force_soft_float = false;
+    res_hard = float32_sqrt(a, &status_hard);
+
+    snprintf(inp, sizeof(inp), "a=0x%08" PRIx32, a);
+    check_f32("f32_sqrt", res_soft, status_soft.float_exception_flags,
+              res_hard, status_hard.float_exception_flags, inp);
+}
+
+static void test_f64_sqrt_case(float64 a)
+{
+    float_status status_soft, status_hard;
+    float64 res_soft, res_hard;
+    char inp[64];
+
+    init_status(&status_soft);
+    init_status(&status_hard);
+
+    force_soft_float = true;
+    res_soft = float64_sqrt(a, &status_soft);
+
+    force_soft_float = false;
+    res_hard = float64_sqrt(a, &status_hard);
+
+    snprintf(inp, sizeof(inp), "a=0x%016" PRIx64, a);
+    check_f64("f64_sqrt", res_soft, status_soft.float_exception_flags,
+              res_hard, status_hard.float_exception_flags, inp);
+}
+
+/* Binary FP operations runners */
+static void run_f32_binary(const char *name,
+                           float32 (*op)(float32, float32, float_status *))
+{
+    size_t n_edge = ARRAY_SIZE(f32_edge_inputs);
+    size_t i, j;
+
+    for (i = 0; i < n_edge; i++) {
+        for (j = 0; j < n_edge; j++) {
+            test_f32_op2(name, op, f32_edge_inputs[i],
+                         f32_edge_inputs[j]);
+        }
+    }
+
+    for (i = 0; i < NUM_OP_ITERATIONS; i++) {
+        float32 a = get_mixed_f32();
+        float32 b = get_mixed_f32();
+        test_f32_op2(name, op, a, b);
+    }
+}
+
+static void run_f64_binary(const char *name,
+                           float64 (*op)(float64, float64, float_status *))
+{
+    size_t n_edge = ARRAY_SIZE(f64_edge_inputs);
+    size_t i, j;
+
+    for (i = 0; i < n_edge; i++) {
+        for (j = 0; j < n_edge; j++) {
+            test_f64_op2(name, op, f64_edge_inputs[i],
+                         f64_edge_inputs[j]);
+        }
+    }
+
+    for (i = 0; i < NUM_OP_ITERATIONS; i++) {
+        float64 a = get_mixed_f64();
+        float64 b = get_mixed_f64();
+        test_f64_op2(name, op, a, b);
+    }
+}
+
+static void test_f32_add(void)
+{
+    run_f32_binary("f32_add", float32_add);
+}
+
+static void test_f32_sub(void)
+{
+    run_f32_binary("f32_sub", float32_sub);
+}
+
+static void test_f32_mul(void)
+{
+    run_f32_binary("f32_mul", float32_mul);
+}
+
+static void test_f32_div(void)
+{
+    run_f32_binary("f32_div", float32_div);
+}
+
+static void test_f64_add(void)
+{
+    run_f64_binary("f64_add", float64_add);
+}
+
+static void test_f64_sub(void)
+{
+    run_f64_binary("f64_sub", float64_sub);
+}
+
+static void test_f64_mul(void)
+{
+    run_f64_binary("f64_mul", float64_mul);
+}
+
+static void test_f64_div(void)
+{
+    run_f64_binary("f64_div", float64_div);
+}
+
+static void test_f32_muladd(void)
+{
+    static const int muladd_flags[] = {
+        0,
+        float_muladd_negate_c,
+        float_muladd_negate_product,
+        float_muladd_negate_result,
+        float_muladd_negate_c | float_muladd_negate_product,
+    };
+    size_t nf = ARRAY_SIZE(muladd_flags);
+    size_t k;
+
+    /* Test bug 5023 vector: FLT_MAX * 2.0f - FLT_MAX */
+    float32 flt_max = 0x7f7fffff;
+    float32 two = 0x40000000;
+    float32 neg_flt_max = 0xff7fffff;
+
+    for (k = 0; k < nf; k++) {
+        int flags = muladd_flags[k];
+        test_f32_muladd_case(flt_max, two, neg_flt_max, flags);
+        test_f32_muladd_case(neg_flt_max, two, flt_max, flags);
+        test_f32_muladd_case(flt_max, 0x00000000, flt_max, flags);
+        test_f32_muladd_case(0x00000000, flt_max, flt_max, flags);
+    }
+
+    for (unsigned int i = 0; i < NUM_OP_ITERATIONS; i++) {
+        float32 a = get_mixed_f32();
+        float32 b = get_mixed_f32();
+        float32 c = get_mixed_f32();
+        int flags = muladd_flags[i % nf];
+        test_f32_muladd_case(a, b, c, flags);
+    }
+}
+
+static void test_f64_muladd(void)
+{
+    static const int muladd_flags[] = {
+        0,
+        float_muladd_negate_c,
+        float_muladd_negate_product,
+        float_muladd_negate_result,
+        float_muladd_negate_c | float_muladd_negate_product,
+    };
+    size_t nf = ARRAY_SIZE(muladd_flags);
+    size_t k;
+
+    /* DBL_MAX * 2.0 - DBL_MAX */
+    float64 dbl_max = 0x7fefffffffffffffULL;
+    float64 two = 0x4000000000000000ULL;
+    float64 neg_dbl_max = 0xffefffffffffffffULL;
+
+    for (k = 0; k < nf; k++) {
+        int flags = muladd_flags[k];
+        test_f64_muladd_case(dbl_max, two, neg_dbl_max, flags);
+        test_f64_muladd_case(neg_dbl_max, two, dbl_max, flags);
+        test_f64_muladd_case(dbl_max, 0ULL, dbl_max, flags);
+        test_f64_muladd_case(0ULL, dbl_max, dbl_max, flags);
+    }
+
+    for (unsigned int i = 0; i < NUM_OP_ITERATIONS; i++) {
+        float64 a = get_mixed_f64();
+        float64 b = get_mixed_f64();
+        float64 c = get_mixed_f64();
+        int flags = muladd_flags[i % nf];
+        test_f64_muladd_case(a, b, c, flags);
+    }
+}
+
+static void test_f32_sqrt(void)
+{
+    size_t i;
+
+    for (i = 0; i < ARRAY_SIZE(f32_edge_inputs); i++) {
+        float32 val = f32_edge_inputs[i];
+        if (!float32_is_neg(val)) {
+            test_f32_sqrt_case(val);
+        }
+    }
+
+    for (i = 0; i < NUM_OP_ITERATIONS; i++) {
+        float32 a = get_mixed_f32() & 0x7fffffff; /* positive only */
+        test_f32_sqrt_case(a);
+    }
+}
+
+static void test_f64_sqrt(void)
+{
+    size_t i;
+
+    for (i = 0; i < ARRAY_SIZE(f64_edge_inputs); i++) {
+        float64 val = f64_edge_inputs[i];
+        if (!float64_is_neg(val)) {
+            test_f64_sqrt_case(val);
+        }
+    }
+
+    for (i = 0; i < NUM_OP_ITERATIONS; i++) {
+        float64 a = get_mixed_f64() & 0x7fffffffffffffffULL;
+        test_f64_sqrt_case(a);
+    }
+}
+
+#define GEN_INT_TO_FLOAT(name, in_t, out_t, func, check_fn, is_uint, fmt)     \
+static void test_##name(void)                                                 \
+{                                                                             \
+    float_status status_soft, status_hard;                                    \
+    out_t res_soft, res_hard;                                                 \
+    char inp[64];                                                             \
+    size_t i;                                                                 \
+                                                                              \
+    if (is_uint) {                                                            \
+        for (i = 0; i < ARRAY_SIZE(uint_edge_inputs); i++) {                   \
+            in_t a = (in_t)uint_edge_inputs[i];                               \
+            init_status(&status_soft);                                        \
+            init_status(&status_hard);                                        \
+            force_soft_float = true;                                          \
+            res_soft = func(a, &status_soft);                                 \
+            force_soft_float = false;                                         \
+            res_hard = func(a, &status_hard);                                 \
+            snprintf(inp, sizeof(inp), "a=" fmt, a);                          \
+            check_fn(#name, res_soft, status_soft.float_exception_flags,      \
+                     res_hard, status_hard.float_exception_flags, inp);       \
+        }                                                                     \
+    } else {                                                                  \
+        for (i = 0; i < ARRAY_SIZE(int_edge_inputs); i++) {                    \
+            in_t a = (in_t)int_edge_inputs[i];                                \
+            init_status(&status_soft);                                        \
+            init_status(&status_hard);                                        \
+            force_soft_float = true;                                          \
+            res_soft = func(a, &status_soft);                                 \
+            force_soft_float = false;                                         \
+            res_hard = func(a, &status_hard);                                 \
+            snprintf(inp, sizeof(inp), "a=" fmt, a);                          \
+            check_fn(#name, res_soft, status_soft.float_exception_flags,      \
+                     res_hard, status_hard.float_exception_flags, inp);       \
+        }                                                                     \
+    }                                                                         \
+                                                                              \
+    for (i = 0; i < NUM_CONV_ITERATIONS; i++) {                               \
+        in_t a = is_uint ? (in_t)get_mixed_uint() : (in_t)get_mixed_int();   \
+        init_status(&status_soft);                                            \
+        init_status(&status_hard);                                            \
+        force_soft_float = true;                                              \
+        res_soft = func(a, &status_soft);                                     \
+        force_soft_float = false;                                             \
+        res_hard = func(a, &status_hard);                                     \
+        snprintf(inp, sizeof(inp), "a=" fmt, a);                              \
+        check_fn(#name, res_soft, status_soft.float_exception_flags,          \
+                 res_hard, status_hard.float_exception_flags, inp);           \
+    }                                                                         \
+}
+
+GEN_INT_TO_FLOAT(i32_to_f32, int32_t, float32, int32_to_float32, \
+                 check_f32, false, "%" PRId32)
+GEN_INT_TO_FLOAT(i64_to_f32, int64_t, float32, int64_to_float32, \
+                 check_f32, false, "%" PRId64)
+GEN_INT_TO_FLOAT(ui32_to_f32, uint32_t, float32, uint32_to_float32, \
+                 check_f32, true, "%" PRIu32)
+GEN_INT_TO_FLOAT(ui64_to_f32, uint64_t, float32, uint64_to_float32, \
+                 check_f32, true, "%" PRIu64)
+GEN_INT_TO_FLOAT(i16_to_f32, int16_t, float32, int16_to_float32, \
+                 check_f32, false, "%" PRId16)
+GEN_INT_TO_FLOAT(ui16_to_f32, uint16_t, float32, uint16_to_float32, \
+                 check_f32, true, "%" PRIu16)
+
+GEN_INT_TO_FLOAT(i32_to_f64, int32_t, float64, int32_to_float64, \
+                 check_f64, false, "%" PRId32)
+GEN_INT_TO_FLOAT(i64_to_f64, int64_t, float64, int64_to_float64, \
+                 check_f64, false, "%" PRId64)
+GEN_INT_TO_FLOAT(ui32_to_f64, uint32_t, float64, uint32_to_float64, \
+                 check_f64, true, "%" PRIu32)
+GEN_INT_TO_FLOAT(ui64_to_f64, uint64_t, float64, uint64_to_float64, \
+                 check_f64, true, "%" PRIu64)
+GEN_INT_TO_FLOAT(i16_to_f64, int16_t, float64, int16_to_float64, \
+                 check_f64, false, "%" PRId16)
+GEN_INT_TO_FLOAT(ui16_to_f64, uint16_t, float64, uint16_to_float64, \
+                 check_f64, true, "%" PRIu16)
+
+#undef GEN_INT_TO_FLOAT
+
+typedef struct {
+    const char *name;
+    void (*func)(void);
+} OpTest;
+
+static const OpTest op_tests[] = {
+    { "f32_add", test_f32_add },
+    { "f32_sub", test_f32_sub },
+    { "f32_mul", test_f32_mul },
+    { "f32_div", test_f32_div },
+    { "f64_add", test_f64_add },
+    { "f64_sub", test_f64_sub },
+    { "f64_mul", test_f64_mul },
+    { "f64_div", test_f64_div },
+    { "f32_muladd", test_f32_muladd },
+    { "f64_muladd", test_f64_muladd },
+    { "f32_sqrt", test_f32_sqrt },
+    { "f64_sqrt", test_f64_sqrt },
+    { "i32_to_f32", test_i32_to_f32 },
+    { "i64_to_f32", test_i64_to_f32 },
+    { "ui32_to_f32", test_ui32_to_f32 },
+    { "ui64_to_f32", test_ui64_to_f32 },
+    { "i16_to_f32", test_i16_to_f32 },
+    { "ui16_to_f32", test_ui16_to_f32 },
+    { "i32_to_f64", test_i32_to_f64 },
+    { "i64_to_f64", test_i64_to_f64 },
+    { "ui32_to_f64", test_ui32_to_f64 },
+    { "ui64_to_f64", test_ui64_to_f64 },
+    { "i16_to_f64", test_i16_to_f64 },
+    { "ui16_to_f64", test_ui16_to_f64 },
+};
+
+static void usage(const char *prog)
+{
+    fprintf(stderr, "Usage: %s [operation ...]\n"
+            "Supported operations:\n", prog);
+    for (size_t i = 0; i < ARRAY_SIZE(op_tests); i++) {
+        fprintf(stderr, "  %s\n", op_tests[i].name);
+    }
+}
+
+int main(int argc, char *argv[])
+{
+    bool initial_force_soft = force_soft_float;
+
+    if (argc > 1 && strcmp(argv[1], "-h") == 0) {
+        usage(argv[0]);
+        return EXIT_SUCCESS;
+    }
+
+    if (initial_force_soft) {
+        printf("NOTE: softfloat_init() detected broken host FPU;\n"
+               "hardfloat was globally disabled by default.\n");
+    }
+
+    /* If specific ops were requested on CLI */
+    int n_requested = argc - 1;
+
+    for (size_t i = 0; i < ARRAY_SIZE(op_tests); i++) {
+        if (n_requested > 0) {
+            bool found = false;
+            for (int a = 1; a < argc; a++) {
+                if (strcmp(argv[a], op_tests[i].name) == 0) {
+                    found = true;
+                    break;
+                }
+            }
+            if (!found) {
+                continue;
+            }
+        }
+
+        printf(">> Testing %s...\n", op_tests[i].name);
+        op_tests[i].func();
+    }
+
+    /* Restore initial state */
+    force_soft_float = initial_force_soft;
+
+    printf("In %u tests, no errors found.\n", total_tests);
+    return EXIT_SUCCESS;
+}
diff --git a/tests/fp/meson.build b/tests/fp/meson.build
index 9059a247521..4e444154f78 100644
--- a/tests/fp/meson.build
+++ b/tests/fp/meson.build
@@ -1,6 +1,26 @@
 if 'CONFIG_TCG' not in config_all_accel
   subdir_done()
 endif
+
+fpcflags = [
+  # work around TARGET_* poisoning
+  '-DHW_POISON_H',
+  # define a target to match testfloat's implementation-defined choices, such as
+  # whether to raise the invalid flag when dealing with NaNs in muladd.
+  '-DTARGET_ARM',
+  # FIXME: uiZ may be used uninitialized in this function
+  '-Wno-uninitialized',
+]
+
+fptesthard = executable(
+  'fp-test-hard',
+  ['fp-test-hard.c', '../../fpu/softfloat.c'],
+  dependencies: [qemuutil],
+  c_args: fpcflags,
+)
+test('fp-test-hard', fptesthard,
+     suite: ['softfloat', 'softfloat-hard'])
+
 # There are namespace pollution issues on Windows, due to osdep.h
 # bringing in Windows headers that define a FLOAT128 type.
 if host_os == 'windows'
@@ -44,16 +64,6 @@ libtestfloat_proj = subproject('berkeley-testfloat-3', required: true,
 libtestfloat = libtestfloat_proj.get_variable('libtestfloat_dep')
 libslowfloat = libtestfloat_proj.get_variable('libslowfloat_dep')
 
-fpcflags = [
-  # work around TARGET_* poisoning
-  '-DHW_POISON_H',
-  # define a target to match testfloat's implementation-defined choices, such as
-  # whether to raise the invalid flag when dealing with NaNs in muladd.
-  '-DTARGET_ARM',
-  # FIXME: uiZ may be used uninitialized in this function
-  '-Wno-uninitialized',
-]
-
 fptest = executable(
   'fp-test',
   ['fp-test.c', '../../fpu/softfloat.c'],
-- 
2.47.3


