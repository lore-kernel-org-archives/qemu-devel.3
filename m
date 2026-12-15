Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8CF1606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prmOf+tS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdKHo-0007MA-Vj; Mon, 14 Dec 2026 23:37:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdKHm-0007LA-Vr
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 23:37:11 -0500
Received: from mail-yw1-x1132.google.com ([2607:f8b0:4864:20::1132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdKHk-0004Bd-R4
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 23:37:10 -0500
Received: by mail-yw1-x1132.google.com with SMTP id
 00721157ae682-8b5c0d8a835so3376937b3.2
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 20:37:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797309428; x=1797914228; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GQGvLl5TDPDlB7vpVajPPqmzabiaJQIQLI3nvng1wWw=;
 b=prmOf+tSb7+aZu+yuOrDcflgtpzdqAZRvtnw1zPEE+/6Nyc+7F3aB7iA1czUbV1jpr
 JjxwuP1V19dsgSbZy8qtRUog2KZtJZQsM4i/6yIaJ2MaLsUBc/6R6Dj4/kwO3CugItS1
 7J4DJDNLG9RLgfb+9T+WGclmbQ6JsAnTUfH229GpdWVxw8HYNgxqORv+oyC8eTCvGoS1
 Xl/ZiMZ1EvaRQ1XEEA4BuhYi0AKhJZ7afyj9ltMnIKLd5thbIGg/tKrHoApACFczNJbp
 AKSTXKc4caULsC68VFHmd3YIUKqu8ihmLJCHZCjCEMcXuUeFUYAPZdLLOdc+PuoAP/d9
 sGvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797309428; x=1797914228;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GQGvLl5TDPDlB7vpVajPPqmzabiaJQIQLI3nvng1wWw=;
 b=QVrlJSwTJbjGMcGcbJOYjcgGW0QZkcedy6FW/waetTRuJlNbu0n9uDpBzOnHWtPT9T
 Y7Iu71c3Y6uL0Kct3kqtUu0/D3num102o9OEPJJvjcafV/c2axL9JWcW4mJaBZxPvA8N
 09cQ5iXxhhaSgkPPJrQb2m/y+VJSONRsesPEkRu+6j5x3zZOoIWeSfo8y1Pd6cbI6RRS
 WqngFBdxP/LOF0aS3CHCq9Peo8iY4rJvO/yAEMPxbsgfBrWeNqsJVnucuLoQUoCV+oUF
 eTRJwhAikXSoKAYQnZDAuoWAgIV5eLXmRMDpTTRfx7/8eK+L98FDrrGcTuwWmOSthzms
 shzA==
X-Gm-Message-State: AB4q+uFzBh8pU03BywH5WaGJpekUEUIrZoYwVTOahJbnkveILG8KUHY/
 jiyxWtmQq5kXLs3MukZlTtYq+llous6kLiyNHwgJc6r9i2gF/HW55A57725YorxeDKk=
X-Gm-Gg: AZFdTZdK0z6X7tGRPtBhkz3nB+h4az5yo8HSTNq5rmVx+2iSgLcWZ9/YvJkuCONP3Rf
 eh0soEeHS97agFbDbh3bZdzsl0+CkdTNtrT1W+HC+kYCcohAOWtBk5pmL62/1gt82Bp0DJ0rean
 c7K83zRQ8nZhkAsoevkunjAYk+e98baSZ41lIKxcbnOA/CtBO/NoC6YcLwUS+WQMf+OZFuMqzXb
 3GgWeo6SnMYkTzX2TycPTHorm8dgmDQJB6QNN54mhPTtCTN8I4yZ/ivl/3Mhi6t3UxCfioKqPU8
 2949obOdW1P++s1H/kVNUVAcUsDvG1pw6IE2s4GLG7sTJFVrc8pS3ZlIwW8kZ4/CDZn5SkCSpQi
 Kx23euW+2U4N8bZxwWQsJi+uDMR7brqUayCLzBZdTfTGcrFfyFNUDP/LvZ5s5Bm+83viwo2DNLO
 ai96OqTcBwEIkGr/Cl9xtO13nvwWI6SeHRXEtQrQD1xyDH656de2j+Bxe/av9zVmlCdhwwDCSyR
 d0xJK5gnJZ8sFQqbtYTKjF01TdsFp6toYarIecfL4WsrNymJi+0upRLsU0IHqCTGNkOGc/WQFSP
 /6PEcJSvt/s+IG8eb9PYJKkCIkDcIFWMuNm2y8N4X3T4TvrV3tKxNfVqJbReXo5yWhMlnVCYciv
 moccYQgNpT4JBVEwpYvnqs8wJODHDk9/jkSe2mA6ELYmmfvWpkJCrEzpP18JsGJ0=
X-Received: by 2002:a05:690e:12cf:b0:680:9546:1111 with SMTP id
 956f58d0204a3-680956595a7mr298563d50.103.1797309427700; 
 Mon, 14 Dec 2026 20:37:07 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-680953c5823sm317039d50.19.2026.12.14.20.37.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 20:37:05 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 23:36:51 -0500
Subject: [PATCH v6 8/9] tests/tcg/alpha: Add a test for underflow and flush
 to zero
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-alpha-fpcr-status-s-v6-8-01a5c85b22b9@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4737; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=bxqh05XR7BSMUKe/19gjRnxkb1HyLHH6aG9Bk9MZMYI=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVDt/1/bjkMs+x4q5+RtGjC/ddT9qhLRGgbe51eXrYc
 VXun07HOz6yMIhxMcwUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDxygeIqfHoJFZXFyaWqSbVlDkkJdfkliSmZ9XrJdfkJpXkF6gl5aZVpKRkV9UnAo0Qi8vtcT
 U1dHNyNDAxNLRwszJwtHUxNnZydDJzdHR2dXJyNLcxMDZ0tHE1dKcgYtTAOaaJf8YGVa+m7aeo8
 GllvHt4v07w072rX0s219zQHIrg6ZA/45Tu3cz/K9fZ6puIiqts+vXbTZFOWEebkezU96LU82Xm
 vLPVir+zwAA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::1132;
 envelope-from=mattst88@gmail.com; helo=mail-yw1-x1132.google.com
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

Check that a result rounding up to the smallest normal is delivered
without underflow, both with dynamic rounding toward plus infinity and
when flushing is enabled; that an exact denormal result is flushed to
+0 with underflow and inexact, whatever its sign; and that a VAX
instruction does not leave a flushed flag that zeroes the next IEEE
result.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 tests/tcg/alpha/meson.build      |   1 +
 tests/tcg/alpha/test-underflow.c | 119 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 120 insertions(+)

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

-- 
2.56.1


