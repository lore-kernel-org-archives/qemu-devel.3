Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E76B606A332
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 05:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KMzHLQuf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfVUN-0002A2-EN; Sun, 20 Dec 2026 23:59:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVUF-0001sJ-8H
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:59:05 -0500
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVUD-0003MV-Bk
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:59:02 -0500
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-38a456f1491so11993030eec.1
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 20:59:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797829140; x=1798433940; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lvDnKR3IQDdiQ9N5vvSNIjBNO1oBiIRPz2xEY2vH2WQ=;
 b=KMzHLQufD9VmfN8r0ONq9mSh+PpdS2eGkEhqSW4s6x+lqvoxEigun6HtteCzvCJKcQ
 dfgYUWdruqlGJeyYM0IFBJeNMZG/44znlzCc7fqqfW+bWNa3TVnW1VQaufE2k/yOk+4f
 je+NY1Yd7wTg1LkvCdrbBLq3jIr5w3eKdefBm6imQ2vgOudxxtlcwy1XF+SY71BqUzGc
 ExNwQOJl7/WRFbuvxVW4tiyXP/D3oReB8TvgrvXEjw74i77Zh9eSyLmvHvDJRJIRdsWB
 sndYggui5PDrKO1IOBdE5OvvLJMNY6UTxHL7putbM8wBVOzr+y5evXeQ3qHzKUs5hufa
 K9ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797829140; x=1798433940;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=lvDnKR3IQDdiQ9N5vvSNIjBNO1oBiIRPz2xEY2vH2WQ=;
 b=RGWqgE6xwy8Tn/HAHHaPG1qB8L9eLxr3ylprkesiVxO4+WIJG1cOmKE94ZAzWsvud0
 6/VVWzmb7h0dcovcOQPUlVjwDLkegGfzU8VW84/f/+1savcf30+TCv+qdiTzE4LbHW1P
 jocPrIBG4wBQGK1HVofHFz9SxBEwECPq2gVWx0UsZhmnD4bSJtzWiVHmfZX+LumC560m
 rN0Y8Z+ilJ3WX1SEMqxP0zEy28hu/SPD8ibN5QmqWFr3Lwvn2qXu4PLoAFMBsKWnE+6q
 f1KMCfyQpj1gK1RMhK/T5Hr4Ij8sDGe6tFhVyZ6LKniSdFQ+ooNfR9whtAYgphUZ6eH1
 rsAw==
X-Gm-Message-State: AB4q+uHbcqB4zopToX+9mi0OMuToDHPUod1ZXVJWpG+Xtqp1PCftX0c6
 B/OHcOUrxV/f7SeRHbhdxjq8ftjAF/DwR/uct9h/rPmekHqLm1lNeqCIgB2CaRkRo2YPfk7Tk+o
 xRv0MsN0=
X-Gm-Gg: AZFdTZd0/vwFxObGYqU3JBh6icF3DnOC7ySgnyNCVPF/UNAIHukbWo0J6TSWFrqx8o5
 8tYq5vOwHqwhEMWCZJNPl9tL5ezW1G23T2/lyQSUTiy0V69yVr4/4Uel/suZLtXC5p1/J/rKYmr
 RwndnxxJX3+1Ha4QfRawvIOOnOZujv1m6WkjlFi5eFyf8XPHgPNfmPJzZD3XF+q4J2kvU0hHbbs
 ds7D1YpGawaPdjs7ObE1fqSTotZx/va0PLdZU6bDtwCHjzpKIs5Q5Hn0DqXqP7uj6FdxNm3wDVH
 rANNKTgzxMFm4fTFeIwGubYTqaFBkfCzfW9yKj2ZfeNdCETDFUfgBwQYeDoJQ2o9kTh0iMLyvTm
 MRdVWfXmC4u9/3OrKmpToVQcwrmXV3U/wlxvuC70/ZGAq541jdDdzWvCQANeOj7c1DjZ4zJlekc
 nhtvngU7coQpAKJ2BrNfQc2+e9sXnPT9bBpkstQcp5d2VH2ROsdjPvvh5not3Bj6rGGy8LU5pkP
 K92NfXjapn8drVpfIvM8D8uEXMhaXWQjL8nFueD7y0VI1jDZ+35jso7a7F5dIzDEmGd+TOl94BD
 BiACzJ1Q3lWUFLid4ySxiSgQsEoznL6wc0SDswcYZaU8lBe/tcYPmPrk6dRqZcS50VeIcZah+LM
 Fc6PiBH6peu0VvAVgdQ==
X-Received: by 2002:a05:693c:2387:20b0:38a:a6c8:e5d with SMTP id
 5a478bee46e88-38aa6c81094mr4571591eec.3.1797829139450; 
 Sun, 20 Dec 2026 20:58:59 -0800 (PST)
Received: from stoup (61-68-80-90.tpgi.com.au. [61.68.80.90])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a30030bsm22248288eec.9.2026.12.20.20.58.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 20:58:59 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: Matt Turner <mattst88@gmail.com>
Subject: [PULL 13/16] tests/tcg/alpha: Add a test for underflow and flush to
 zero
Date: Mon, 21 Dec 2026 15:58:14 +1100
Message-ID: <20261221045817.3069207-14-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221045817.3069207-1-richard.henderson@linaro.org>
References: <20261221045817.3069207-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1331;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1331.google.com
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

Check that a result rounding up to the smallest normal is delivered
without underflow, both with dynamic rounding toward plus infinity and
when flushing is enabled; that an exact denormal result is flushed to
+0 with underflow and inexact, whatever its sign; and that a VAX
instruction does not leave a flushed flag that zeroes the next IEEE
result.

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
Signed-off-by: Matt Turner <mattst88@gmail.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261215-alpha-fpcr-status-s-v7-8-9724d5f78f6c@gmail.com>
---
 tests/tcg/alpha/test-underflow.c | 119 +++++++++++++++++++++++++++++++
 tests/tcg/alpha/meson.build      |   1 +
 2 files changed, 120 insertions(+)
 create mode 100644 tests/tcg/alpha/test-underflow.c

diff --git a/tests/tcg/alpha/test-underflow.c b/tests/tcg/alpha/test-underflow.c
new file mode 100644
index 0000000000..6ab4928d24
--- /dev/null
+++ b/tests/tcg/alpha/test-underflow.c
@@ -0,0 +1,119 @@
+/*
+ * Test Alpha underflow detection and flush to zero.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include <stdint.h>
+#include <stdio.h>
+#include <string.h>
+
+#define FPCR_DYN_NORMAL (2ULL << 58)
+#define FPCR_DYN_PLUS   (3ULL << 58)
+#define FPCR_INE        (1ULL << 56)
+#define FPCR_UNF        (1ULL << 55)
+
+#define D_MIN           0x0010000000000000ULL   /* 0x4p-1024 */
+#define D_ONE           0x3ff0000000000000ULL
+#define D_TWO           0x4000000000000000ULL
+
+static int failed;
+
+static double from_bits(uint64_t x)
+{
+    double d;
+
+    memcpy(&d, &x, sizeof(d));
+    return d;
+}
+
+static uint64_t to_bits(double d)
+{
+    uint64_t x;
+
+    memcpy(&x, &d, sizeof(x));
+    return x;
+}
+
+static void set_fpcr(uint64_t fpcr)
+{
+    asm volatile("excb\n\tmt_fpcr %0\n\texcb" : : "f"(from_bits(fpcr)));
+}
+
+static uint64_t get_fpcr(void)
+{
+    double fpcr;
+
+    asm volatile("excb\n\tmf_fpcr %0\n\texcb" : "=f"(fpcr));
+    return to_bits(fpcr);
+}
+
+#define OP(name, insn)                                                  \
+static uint64_t name(uint64_t a, uint64_t b)                            \
+{                                                                       \
+    double r;                                                           \
+                                                                        \
+    asm volatile(insn " %1,%2,%0\n\ttrapb"                              \
+                 : "=&f"(r) : "f"(from_bits(a)), "f"(from_bits(b)));    \
+    return to_bits(r);                                                  \
+}
+
+OP(mult, "mult")
+OP(divt_d, "divt/d")
+OP(mulg, "mulg")
+OP(addt, "addt")
+
+static void check(const char *name, uint64_t r, uint64_t want_r,
+                  uint64_t want_exc)
+{
+    uint64_t exc = get_fpcr() & (FPCR_INE | FPCR_UNF);
+
+    if (r != want_r || exc != want_exc) {
+        printf("FAIL %s: got %016llx exc %016llx, "
+               "want %016llx exc %016llx\n", name,
+               (unsigned long long)r, (unsigned long long)exc,
+               (unsigned long long)want_r, (unsigned long long)want_exc);
+        failed = 1;
+    }
+}
+
+int main(void)
+{
+    uint64_t r;
+
+    /* Rounds up to the smallest normal: not tiny, so no underflow. */
+    set_fpcr(FPCR_DYN_PLUS);
+    r = divt_d(D_MIN, 0x3ff0000000000001ULL);
+    check("divt/d up", r, D_MIN, FPCR_INE);
+
+    /* Rounds to the smallest normal, which is delivered, not flushed. */
+    set_fpcr(FPCR_DYN_NORMAL);
+    r = mult(D_MIN, 0x3fefffffffffffffULL);
+    check("mult to min normal", r, D_MIN, FPCR_INE);
+
+    /* An exact denormal is flushed to zero with underflow and inexact. */
+    set_fpcr(FPCR_DYN_NORMAL);
+    r = mult(D_MIN, 0x3fd0000000000000ULL);
+    check("mult denormal", r, 0, FPCR_UNF | FPCR_INE);
+
+    /* A negative one is flushed to +0. */
+    set_fpcr(FPCR_DYN_NORMAL);
+    r = mult(D_MIN | (1ULL << 63), 0x3fd0000000000000ULL);
+    check("mult -denormal", r, 0, FPCR_UNF | FPCR_INE);
+
+    /*
+     * A flushed VAX result does not affect the next IEEE instruction.
+     * The MULT without /U turns on flush to zero.
+     */
+    set_fpcr(FPCR_DYN_NORMAL);
+    mult(D_ONE, D_ONE);
+    mulg(0x0100000000000000ULL, 0x0100000000000000ULL);
+    r = addt(D_ONE, D_ONE);
+    if (r != D_TWO) {
+        printf("FAIL addt after mulg: got %016llx\n", (unsigned long long)r);
+        failed = 1;
+    }
+
+    puts(failed ? "FAILED" : "OK");
+    return failed;
+}
diff --git a/tests/tcg/alpha/meson.build b/tests/tcg/alpha/meson.build
index 970b845ac2..30dfd2800d 100644
--- a/tests/tcg/alpha/meson.build
+++ b/tests/tcg/alpha/meson.build
@@ -27,6 +27,7 @@ tests += {
   'test-cond.c': {},
   'test-cvttq.c': {},
   'test-ovf.c': {},
+  'test-underflow.c': {},
 }
 
 tests += {
-- 
2.53.0


