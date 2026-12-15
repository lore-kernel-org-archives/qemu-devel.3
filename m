Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 594C4606A321
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SMQzLETL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdbon-00070Y-6v; Tue, 15 Dec 2026 18:20:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdbog-0006ti-8M
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:20:18 -0500
Received: from mail-yw1-x1132.google.com ([2607:f8b0:4864:20::1132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdboe-0007r2-3B
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:20:17 -0500
Received: by mail-yw1-x1132.google.com with SMTP id
 00721157ae682-8b4cd576f2aso12742617b3.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 15:20:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797376815; x=1797981615; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Zf+dx4TKGpUXeu7rJMzcEe9lL4Z3OauR/saUw3eEjxE=;
 b=SMQzLETL2MceY5FY11X8tgTZGsR6NiLzH5veDD0+5HwBM7h3awR6lgIKwKPbTl35Ps
 yZxB697Tmgsev0NEPLfMRjiv25Y1KeYfCnFTPwVehFTy1YT9EymtC3hRkv+h7cXoyl1c
 Dp7IJWjtNTsEmazoHTJAKEBOkzZRV/L8Y5x2MDz24Q6BWWqAQjCR29lIJrTL9bV8K2oB
 WKOBa6uxzhZf+5aRKml3jyqu90mm0P9aTpt7CaDrtqwNc1fqPYRxQksI3ixe1otQpgXz
 LBilS4mI9MA9u+dKHJPQ2KWn7v11ZFAWRGI+HHdP0fJdHXcUtsTtboRM8LDjKuOXCS56
 7Qow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797376815; x=1797981615;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Zf+dx4TKGpUXeu7rJMzcEe9lL4Z3OauR/saUw3eEjxE=;
 b=OAXChHh/Mt/S+W/Z+0aF35d1sGA37eUoY0BS4eDE58pjxC+L8h/bOjXdh0fW/pur5l
 8ilCRvKd9UF6Llm4Z07t42u6TDBVKB6GIPhZXMjUPoLz3jIMeI8ssWKVZ15rC7CZJdQm
 s2n526ywhRE8Y7DzTTOwrMdP04O95YsCVpNeyfoey1PibTxJ3CP7+jURaRQl+8/wyoKQ
 fFnW5OZK5YVUwUq0Avw0L2d6PmvlJXVAHvP0d1giqpbqbtWVHJoS9Y04ivBFUXh1Hs49
 js0OneOmYPW5lcxNGMhZZ1Hsetjqcr20bqnwj5ebxu4hj8yxUqwf2T//zWcLWsL1Kz5U
 rNNA==
X-Gm-Message-State: AB4q+uEqmN/p4Jr3C8Q3Zpxg/vacj8KhCYyFA1AHvujwvYb3kSMlsNyX
 wot0TmfLuYq+3UKzDTe0tu+yJCh7VvLRaXsz0hC/s1pBvsEfAyMBoV0Nx+Tb4kHsluzjfQ==
X-Gm-Gg: AZFdTZcGYBvDUrNejsrV3QeQZPvEj5VFH7sO+YGlJ9eji1L5/w5UBU9YfMOAxm5Ocn2
 jUPZb5k6nYoS91uaL37zhnBmS0wpeh9xpjzNno+RILn1IJbrRiNd4JZ3/Y6QDB57IYkvpegeZXL
 ZlicjTcgxPxx/Qa9JLpIprDu/+lD04J7j4sXyBRfheibJxc0XhOqVkorZvcoNjWbiybVBWyVCrQ
 UrBP7G9EpVX5DTW14jKoBreY6843QLZUFueh9uxYWDRbQmx/8bOFnObxQNit3NkTxwZ0dJhFwwd
 XqyEaAsR3GT6/0N2A0a2h4epVLTByjazZLtzM+q/TZu3+nw6x4vt/OsJAjl3iPaqvuU+O4iDpqP
 Wl8+TdmUQuwf151ue11dRBeAGh+lY5HWRMEgUDp0CUJ9qedKbuQabeFc552pHt6G+ZoFPRIXqLi
 CxI9sJAQjxNh+8npdju0VZqMQA5i6AiGkWgDOIZbNgfS+dROE/IsDPwz1bjGrYPFJ+vGpYDDr3Y
 /odXmumlE2dETQAGfnbOuVIL7dbm+Fp3Mo+Pm9x+10+dTfpqC07kzldfQuU/QIwd4YrX8vI89CS
 /cA1/UsbcXJ9onK47Xgi+d6eyyG1NV98qi6eNKiKOjGfcjIoUuwn0GtumUO4ZDs4TWhTRS5o7dx
 fhkrxsqyw/v+W07/G2uFhqdkbgzR1uEGTXGZxk3IEjnilB+oPXUz8hj0gfVBHCLxg
X-Received: by 2002:a05:690c:8009:20b0:8b4:e12c:2f50 with SMTP id
 00721157ae682-8b7bf28e9a5mr490927b3.54.1797376814763; 
 Tue, 15 Dec 2026 15:20:14 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8482d7bsm16223817b3.37.2026.12.15.15.20.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 15:20:14 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 18:20:04 -0500
Subject: [PATCH v7 08/11] tests/tcg/alpha: Add a test for underflow and
 flush to zero
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-alpha-fpcr-status-s-v7-8-9724d5f78f6c@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4800; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=pKYNPt31cDo87BJMXobuRMX+ciBxPinW5Rfd4tTxdHQ=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVT8t67Y/karx79uyiSr9TdVPL0u7sfPssabfKF6evH
 U5hZ1scOz6yMIhxMcwUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDxygeIqfHoJFZXFyaWqSbVlDkkJdfkliSmZ9XrJdfkJpXkF6gl5aZVpKRkV9UnAo0Qi8vtcT
 U1dHNyNDAxNLRwszJwtHUxNnZydDJzdHR2dXJyNLcxMDZ0tHE1dKcgYtTAOYaaUeGfyYBAtbK1Z
 WPxCZ5zC3+E5MyiSG50j5J3Ubs84r9FdxLJBgZbql2t5cnVXq0bzuWXsEwf9X0LV/WGfn/WvAlW
 XhG99ZeRgA=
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

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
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


