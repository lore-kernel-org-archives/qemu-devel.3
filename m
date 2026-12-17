Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1166A606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 23:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pOCUJEq1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKnz-00046r-Du; Thu, 17 Dec 2026 18:22:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeKnk-0003z5-SL
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 18:22:22 -0500
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeKna-00008e-Ra
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 18:22:20 -0500
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bc28257948so10311565e9.3
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 15:22:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797549729; x=1798154529; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UDUl2ikUIpjjMW041vuu5+VoQyKejkJghNIXXWvvQck=;
 b=pOCUJEq1Zwb81atDQNHes457GP+5mOoSb2/YF+SQpwRQi8aJfHuN9KxOOCFgnOA1ON
 swOt9u+XAzFkjJX5UwfEwJD3G/guIzbai2uychRoXCH5hR2Txv6kK0eH5+Lp83OM7DzA
 bdnkGNzPF5FcP5cCqpV1L1KLcvMPYvRKjdUMf9W80wpP8K8/i9ydI2D0fA5JGCMIJrNx
 Twptn3+cutfp8c6HrCIA7tkQLi7eerPD26E7zD0p7mwiKdGkEqulcwFEicWIV5TiFWg1
 Dc1wreNTFUIMjq3gLg3vRzWvptje8aTmxX56E+eNmiFN9OQiXjRh2Wmn2w5eKzFd8v6g
 EdDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797549729; x=1798154529;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UDUl2ikUIpjjMW041vuu5+VoQyKejkJghNIXXWvvQck=;
 b=Dp1uRqOU0phk1lQBxQZjEfOs6V5bvN4xRd7j92Q+KUFV+w28wN8y7Rikf74X+wPyQF
 uURHDq5BAAmQ/TKuo967Bq8pB22sQ8r8t9R4+6FIx83YWW9hkX+KBfYy6uJm5ltQ5vZS
 gtpQynwjHU/9Pz8r7Usl2jqJv6SuFqdVmRorDCb4kmQftnnQRf2k14LgRTCmN0PddTdg
 dxVLXrDwSHBr79qXAssu3B22zkyDRDUqiFgD5Drp6GX0XZ+PRWN+QXp0UqtiJjlAg25F
 pXucezw41Vifitszw3F0KTDrL1zAu7QPmB14jUEDixlv3fUhcSOQZHxD8DsJsQBQe/E4
 /wSQ==
X-Gm-Message-State: AB4q+uFLlvYMoB0l/gKGksZ7eIhfjwvC1fksWkCtBuRvTu8uzEBJEtP0
 TDawDSjbFQOfZc2aAast4KzTxMdPQK5OCjaki061z+HyaQCkGOnN7GSXnePl0PjGvaY=
X-Gm-Gg: AZFdTZe0y4b5Mn/zIpv78JzvAHONuO/zndUO/DjVxHqX56t0wAtXW4+W3tTJN7oPV8D
 lrd7W+GQTMx/5cigGe6Eeq9JjxFTop7XC6xp6c3Ojor4J07oJqV7OrC8VkDhuH6p2/wpe3JvDPq
 /wpe4+MhbbAnct6CIFf3uHI9LrWRdVLtth3oZ0ym4xP+pg2GKjUV+JcMYhGCFj2SVI38jR8R3lS
 VKDgazeAqEi5uBWxv9/9bgWWOh0aR0a+oSTqB5ongd5zINHpI8CWJOPFvJUNYSoM6pXXqWAuQhs
 miDvLbkZ4HYCB7DGfHmTbNfgC1quENOCBP/fhcbq71deDCvD24U4+fZHb4+l+SZeHAdrCON3Dhl
 3MY6XKUQMmUWcG/BWCyyjwdpBiwCZuyuhQC9Fyq6q5NhrMHLl/6y9fvcpedpMPWvA0URcY3mPfh
 izaxBhDKh9VngY9Jx4nSgKuAmgY0JEOm/wOHgVVKp/RgzCr2iAETM09e5/0PYHHNpyOLD11H8Wr
 eRWPpgpQE4OXCOQzgG2VsA5h3yngMSJ2aeA/2jawBOPj7urEI4BwevaDv+uTJCgx9nErY2roJ+X
 l7ANb5wKwn6M20GmB8s7ATjyQzJ+10gYN+TJHS5hIskyHj6RJORtVB8cuQhJOu1cXx0cuCk=
X-Received: by 2002:a05:600c:4715:b0:4bc:1b81:ef5d with SMTP id
 5b1f17b1804b1-4bda5f77448mr2149705e9.31.1797549728862; 
 Thu, 17 Dec 2026 15:22:08 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfd2b3dsm247027915e9.13.2026.12.17.15.22.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 15:22:07 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 8DBFB5FA91;
 Thu, 17 Dec 2026 23:22:04 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Farman <farman@linux.ibm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, Bibo Mao <maobibo@loongson.cn>,
 Palmer Dabbelt <palmer@dabbelt.com>, Cornelia Huck <cohuck@redhat.com>,
 Weiwei Li <liwei1518@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-s390x@nongnu.org,
 qemu-riscv@nongnu.org, Matthew Rosato <mjrosato@linux.ibm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Xudong Zhang <boxzxd@gmail.com>,
 =?UTF-8?q?Ole=20Andr=C3=A9=20Vadla=20Ravn=C3=A5s?= <oleavr@frida.re>,
 David Hildenbrand <david@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Song Gao <17746591750@163.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Alistair Francis <alistair.francis@wdc.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH 9/9] tests/tcg: add testcases for bug #4669
Date: Thu, 17 Dec 2026 23:22:02 +0000
Message-ID: <20261217232203.679653-10-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217232203.679653-1-alex.bennee@linaro.org>
References: <20261217232203.679653-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x32c.google.com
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a collection of test cases posted to the bug tracker that
demonstrate the TB invalidation race.

AI-used-for: importing the test cases
Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
---
 tests/tcg/aarch64/system/smc-cross-modify.c   | 220 +++++++++++++++
 tests/tcg/arm/system/smc-cross-modify.c       | 206 +++++++++++++++
 .../tcg/loongarch64/system/smc-cross-modify.c | 195 ++++++++++++++
 tests/tcg/riscv64/smc-cross-modify.c          | 203 ++++++++++++++
 tests/tcg/s390x/smc-cross-modify.c            | 220 +++++++++++++++
 tests/tcg/x86_64/system/smc-cross-modify.c    | 250 ++++++++++++++++++
 tests/tcg/aarch64/system/meson.build          |   4 +
 tests/tcg/arm/system/meson.build              |   4 +
 tests/tcg/loongarch64/system/meson.build      |   9 +
 tests/tcg/riscv64/system/meson.build          |   9 +
 tests/tcg/s390x/system/meson.build            |   4 +
 tests/tcg/x86_64/system/meson.build           |   4 +
 12 files changed, 1328 insertions(+)
 create mode 100644 tests/tcg/aarch64/system/smc-cross-modify.c
 create mode 100644 tests/tcg/arm/system/smc-cross-modify.c
 create mode 100644 tests/tcg/loongarch64/system/smc-cross-modify.c
 create mode 100644 tests/tcg/riscv64/smc-cross-modify.c
 create mode 100644 tests/tcg/s390x/smc-cross-modify.c
 create mode 100644 tests/tcg/x86_64/system/smc-cross-modify.c

diff --git a/tests/tcg/aarch64/system/smc-cross-modify.c b/tests/tcg/aarch64/system/smc-cross-modify.c
new file mode 100644
index 00000000000..1323e196b30
--- /dev/null
+++ b/tests/tcg/aarch64/system/smc-cross-modify.c
@@ -0,0 +1,220 @@
+/*
+ * Cross-modifying code: one CPU rewrites an instruction while other
+ * CPUs keep executing it (https://gitlab.com/qemu-project/qemu/-/issues/4669).
+ *
+ * CPU0 owns a page of code holding "movz x0, #n; ret". For each round
+ * it stores a new n, performs the architected cache maintenance
+ * (DC CVAU, DSB ISH, IC IVAU, DSB ISH, ISB) and then publishes n with a
+ * store-release. The other CPUs load-acquire the published value v,
+ * execute an ISB and call the page. Once v has been observed the
+ * modification has completed, so the call must return at least v; a
+ * smaller value means a stale translation of the old instruction ran.
+ *
+ * Run with -smp 2 or more; up to MAX_CPUS are used.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include <stdint.h>
+#include <stdbool.h>
+#include <minilib.h>
+
+#define MAX_CPUS        8
+#define ROUNDS          20000   /* must fit in movz's 16-bit immediate */
+#define DELAY_LOOPS     1000    /* writer pause after each publish */
+
+#define PSCI_CPU_ON_64  0xc4000003ul
+
+#define MOVZ_X0(imm)    (0xd2800000u | ((uint32_t)(imm) << 5))
+#define RET             0xd65f03c0u
+
+#define READ_ONCE(x)        __atomic_load_n(&(x), __ATOMIC_RELAXED)
+#define WRITE_ONCE(x, v)    __atomic_store_n(&(x), (v), __ATOMIC_RELAXED)
+
+/* from Linux's include/linux/stringify.h */
+#define __stringify_1(x...) #x
+#define __stringify(x...)   __stringify_1(x)
+
+#define read_sysreg(r) ({                                           \
+            uint64_t __val;                                         \
+            asm volatile("mrs %0, " __stringify(r) : "=r" (__val)); \
+            __val;                                                  \
+})
+
+/*
+ * A page of its own in the executable (and writable) text mapping, so
+ * no other code shares the page being modified.
+ */
+asm(".text\n"
+    ".balign 4096\n"
+    "code_page:\n"
+    ".space 4096\n");
+extern uint32_t code_page[];
+
+static uint32_t published;
+static uint32_t finished[MAX_CPUS];
+static uint64_t calls[MAX_CPUS];
+static uint64_t stale_calls[MAX_CPUS];
+static uint32_t stale_rounds[MAX_CPUS];
+static uint32_t first_stale[MAX_CPUS];
+
+/* CPU0's EL1 MMU configuration, copied by the secondaries */
+struct boot_regs {
+    uint64_t vbar, mair, tcr, ttbr0, sctlr, cpacr;
+};
+static struct boot_regs __attribute__((used)) boot_regs;
+
+#define STACK_SIZE 4096
+static uint8_t stacks[MAX_CPUS][STACK_SIZE] __attribute__((aligned(16)));
+
+static uint32_t this_cpu(void)
+{
+    return read_sysreg(mpidr_el1) & 0xff;
+}
+
+/* Make a store to code visible to instruction fetch on all CPUs */
+static void sync_code(void *addr)
+{
+    asm volatile("dc cvau, %0\n"
+                 "dsb ish\n"
+                 "ic ivau, %0\n"
+                 "dsb ish\n"
+                 "isb"
+                 : : "r" (addr) : "memory");
+}
+
+static void __attribute__((used)) secondary_main(void)
+{
+    uint64_t (*fn)(void) = (uint64_t (*)(void))code_page;
+    uint32_t cpu = this_cpu();
+    uint32_t v, last_stale = 0;
+
+    do {
+        uint64_t r;
+
+        v = __atomic_load_n(&published, __ATOMIC_ACQUIRE);
+        asm volatile("isb" : : : "memory");
+        r = fn();
+        calls[cpu]++;
+        if (r < v) {
+            stale_calls[cpu]++;
+            if (v != last_stale) {
+                stale_rounds[cpu]++;
+                last_stale = v;
+            }
+            if (!first_stale[cpu]) {
+                first_stale[cpu] = v;
+            }
+        }
+    } while (v < ROUNDS);
+
+    __atomic_store_n(&finished[cpu], 1, __ATOMIC_RELEASE);
+}
+
+/*
+ * Entered by PSCI CPU_ON at EL1 with the MMU off; x0 holds the context
+ * ID, which is the top of this CPU's stack.
+ */
+asm(".text\n"
+    ".type secondary_entry, %function\n"
+    "secondary_entry:\n"
+    "    mov sp, x0\n"
+    "    adrp x1, boot_regs\n"
+    "    add x1, x1, :lo12:boot_regs\n"
+    "    ldp x2, x3, [x1, #0]\n"
+    "    msr vbar_el1, x2\n"
+    "    msr mair_el1, x3\n"
+    "    ldp x2, x3, [x1, #16]\n"
+    "    msr tcr_el1, x2\n"
+    "    msr ttbr0_el1, x3\n"
+    "    ldp x2, x3, [x1, #32]\n"
+    "    msr cpacr_el1, x3\n"
+    "    isb\n"
+    "    dsb sy\n"
+    "    msr sctlr_el1, x2\n"
+    "    isb\n"
+    "    bl secondary_main\n"
+    "1:  wfi\n"
+    "    b 1b\n");
+
+static int64_t psci_cpu_on(uint64_t mpidr, uint64_t entry, uint64_t ctx)
+{
+    register uint64_t x0 asm("x0") = PSCI_CPU_ON_64;
+    register uint64_t x1 asm("x1") = mpidr;
+    register uint64_t x2 asm("x2") = entry;
+    register uint64_t x3 asm("x3") = ctx;
+
+    asm volatile("hvc #0"
+                 : "+r" (x0), "+r" (x1), "+r" (x2), "+r" (x3)
+                 :
+                 : "memory");
+    return x0;
+}
+
+int main(void)
+{
+    uint32_t ncpus = 1, readers, done, total_rounds = 0;
+    uint64_t total_calls = 0, total_stale = 0, entry;
+
+    boot_regs.vbar = read_sysreg(vbar_el1);
+    boot_regs.mair = read_sysreg(mair_el1);
+    boot_regs.tcr = read_sysreg(tcr_el1);
+    boot_regs.ttbr0 = read_sysreg(ttbr0_el1);
+    boot_regs.sctlr = read_sysreg(sctlr_el1);
+    boot_regs.cpacr = read_sysreg(cpacr_el1);
+
+    WRITE_ONCE(code_page[0], MOVZ_X0(0));
+    WRITE_ONCE(code_page[1], RET);
+    sync_code(&code_page[0]);
+    asm volatile("dsb sy" : : : "memory");
+
+    asm("adrp %0, secondary_entry\n"
+        "add %0, %0, :lo12:secondary_entry" : "=r" (entry));
+
+    for (uint32_t cpu = 1; cpu < MAX_CPUS; cpu++) {
+        if (psci_cpu_on(cpu, entry,
+                        (uint64_t)&stacks[cpu][STACK_SIZE]) != 0) {
+            break;
+        }
+        ncpus++;
+    }
+    readers = ncpus - 1;
+    if (readers < 1) {
+        ml_printf("SKIP: need -smp 2 or more (found %d CPUs)\n", ncpus);
+        return 0;
+    }
+    ml_printf("%d CPUs, %d readers, %d rounds\n", ncpus, readers, ROUNDS);
+
+    for (uint32_t n = 1; n <= ROUNDS; n++) {
+        WRITE_ONCE(code_page[0], MOVZ_X0(n));
+        sync_code(&code_page[0]);
+        __atomic_store_n(&published, n, __ATOMIC_RELEASE);
+        for (uint32_t spin = 0; spin < DELAY_LOOPS; spin++) {
+            asm volatile("" : : : "memory");
+        }
+    }
+
+    do {
+        done = 0;
+        for (uint32_t cpu = 1; cpu < ncpus; cpu++) {
+            done += __atomic_load_n(&finished[cpu], __ATOMIC_ACQUIRE);
+        }
+    } while (done < readers);
+
+    for (uint32_t cpu = 1; cpu < ncpus; cpu++) {
+        ml_printf("cpu%d: %ld calls, %ld stale in %d rounds (first at %d)\n",
+                  cpu, calls[cpu], stale_calls[cpu], stale_rounds[cpu],
+                  first_stale[cpu]);
+        total_calls += calls[cpu];
+        total_stale += stale_calls[cpu];
+        total_rounds += stale_rounds[cpu];
+    }
+
+    if (total_stale) {
+        ml_printf("FAIL: %ld of %ld calls ran stale code (%d rounds)\n",
+                  total_stale, total_calls, total_rounds);
+        return 1;
+    }
+    ml_printf("PASS\n");
+    return 0;
+}
diff --git a/tests/tcg/arm/system/smc-cross-modify.c b/tests/tcg/arm/system/smc-cross-modify.c
new file mode 100644
index 00000000000..e6d0d34e73f
--- /dev/null
+++ b/tests/tcg/arm/system/smc-cross-modify.c
@@ -0,0 +1,206 @@
+/*
+ * Cross-modifying code: one CPU rewrites an instruction while other
+ * CPUs keep executing it (https://gitlab.com/qemu-project/qemu/-/issues/4669).
+ *
+ * CPU0 owns a page of code holding "movw r0, #n; bx lr". For each round
+ * it stores a new n, performs the architected cache maintenance
+ * (DCCMVAU, DSB ISH, ICIMVAU, DSB ISH, ISB) and then publishes n with a
+ * store-release. The other CPUs load-acquire the published value v,
+ * execute an ISB and call the page. Once v has been observed the
+ * modification has completed, so the call must return at least v; a
+ * smaller value means a stale translation of the old instruction ran.
+ *
+ * boot.S maps .text read-only and .data execute-never, so CPU0 maps a
+ * separate read/write/execute section for the code page.
+ *
+ * Run with -smp 2 or more; up to MAX_CPUS are used.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include <stdint.h>
+#include <stdbool.h>
+#include <minilib.h>
+
+#define MAX_CPUS        8
+#define ROUNDS          20000   /* must fit in movw's 16-bit immediate */
+#define DELAY_LOOPS     1000    /* writer pause after each publish */
+
+#define PSCI_CPU_ON     0x84000003u
+
+/* A 1MB section above the test image, inside the default 128MB of RAM */
+#define CODE_BASE       0x40400000u
+#define SECTION_RWX     ((3 << 2) | (1 << 10) | 2) /* WB, RW @ PL1, section */
+
+#define MOVW_R0(imm)    (0xe3000000u | (((imm) & 0xf000) << 4) | ((imm) & 0xfff))
+#define BX_LR           0xe12fff1eu
+
+#define READ_ONCE(x)        __atomic_load_n(&(x), __ATOMIC_RELAXED)
+#define WRITE_ONCE(x, v)    __atomic_store_n(&(x), (v), __ATOMIC_RELAXED)
+
+static uint32_t published;
+static uint32_t finished[MAX_CPUS];
+static uint32_t calls[MAX_CPUS];
+static uint32_t stale_calls[MAX_CPUS];
+static uint32_t stale_rounds[MAX_CPUS];
+static uint32_t first_stale[MAX_CPUS];
+
+#define STACK_SIZE 4096
+static uint8_t stacks[MAX_CPUS][STACK_SIZE] __attribute__((aligned(16)));
+
+static volatile uint32_t * const code_page = (volatile uint32_t *)CODE_BASE;
+
+static uint32_t this_cpu(void)
+{
+    uint32_t mpidr;
+
+    asm volatile("mrc p15, 0, %0, c0, c0, 5" : "=r" (mpidr));
+    return mpidr & 0xff;
+}
+
+/* Make a store to code visible to instruction fetch on all CPUs */
+static void sync_code(volatile void *addr)
+{
+    asm volatile("mcr p15, 0, %0, c7, c11, 1\n"    /* DCCMVAU */
+                 "dsb ish\n"
+                 "mcr p15, 0, %0, c7, c5, 1\n"     /* ICIMVAU */
+                 "dsb ish\n"
+                 "isb"
+                 : : "r" (addr) : "memory");
+}
+
+static void map_code_section(void)
+{
+    uint32_t ttbr0, *ttb;
+
+    asm volatile("mrc p15, 0, %0, c2, c0, 0" : "=r" (ttbr0));
+    ttb = (uint32_t *)(ttbr0 & ~0x7fu);
+    ttb[CODE_BASE >> 20] = CODE_BASE | SECTION_RWX;
+    asm volatile("dsb ish\n"
+                 "mcr p15, 0, %0, c8, c3, 0\n"     /* TLBIALLIS */
+                 "dsb ish\n"
+                 "isb"
+                 : : "r" (0) : "memory");
+}
+
+static void __attribute__((used)) secondary_main(void)
+{
+    uint32_t (*fn)(void) = (uint32_t (*)(void))CODE_BASE;
+    uint32_t cpu = this_cpu();
+    uint32_t v, last_stale = 0;
+
+    do {
+        uint32_t r;
+
+        v = __atomic_load_n(&published, __ATOMIC_ACQUIRE);
+        asm volatile("isb" : : : "memory");
+        r = fn();
+        calls[cpu]++;
+        if (r < v) {
+            stale_calls[cpu]++;
+            if (v != last_stale) {
+                stale_rounds[cpu]++;
+                last_stale = v;
+            }
+            if (!first_stale[cpu]) {
+                first_stale[cpu] = v;
+            }
+        }
+    } while (v < ROUNDS);
+
+    __atomic_store_n(&finished[cpu], 1, __ATOMIC_RELEASE);
+}
+
+/*
+ * Entered by PSCI CPU_ON in SVC mode with the MMU off; r0 holds the
+ * context ID, which is the top of this CPU's stack.  Use the same
+ * vectors and translation table as CPU0 (mmu_setup is in boot.S and
+ * leaves the code section added by CPU0 in place).
+ */
+asm(".text\n"
+    ".type secondary_entry, %function\n"
+    "secondary_entry:\n"
+    "    ldr r1, =vector_table\n"
+    "    mcr p15, 0, r1, c12, c0, 0\n"
+    "    mov sp, r0\n"
+    "    bl mmu_setup\n"
+    "    bl secondary_main\n"
+    "1:  wfi\n"
+    "    b 1b\n"
+    "    .ltorg\n");
+
+static int32_t psci_cpu_on(uint32_t mpidr, uint32_t entry, uint32_t ctx)
+{
+    register uint32_t r0 asm("r0") = PSCI_CPU_ON;
+    register uint32_t r1 asm("r1") = mpidr;
+    register uint32_t r2 asm("r2") = entry;
+    register uint32_t r3 asm("r3") = ctx;
+
+    asm volatile(".arch_extension virt\n"
+                 "hvc #0"
+                 : "+r" (r0)
+                 : "r" (r1), "r" (r2), "r" (r3)
+                 : "memory");
+    return r0;
+}
+
+int main(void)
+{
+    uint32_t ncpus = 1, readers, done, entry;
+    uint32_t total_calls = 0, total_stale = 0, total_rounds = 0;
+
+    map_code_section();
+    code_page[0] = MOVW_R0(0);
+    code_page[1] = BX_LR;
+    sync_code(&code_page[0]);
+
+    asm("movw %0, #:lower16:secondary_entry\n"
+        "movt %0, #:upper16:secondary_entry" : "=r" (entry));
+
+    for (uint32_t cpu = 1; cpu < MAX_CPUS; cpu++) {
+        if (psci_cpu_on(cpu, entry,
+                        (uint32_t)&stacks[cpu][STACK_SIZE]) != 0) {
+            break;
+        }
+        ncpus++;
+    }
+    readers = ncpus - 1;
+    if (readers < 1) {
+        ml_printf("SKIP: need -smp 2 or more (found %d CPUs)\n", ncpus);
+        return 0;
+    }
+    ml_printf("%d CPUs, %d readers, %d rounds\n", ncpus, readers, ROUNDS);
+
+    for (uint32_t n = 1; n <= ROUNDS; n++) {
+        code_page[0] = MOVW_R0(n);
+        sync_code(&code_page[0]);
+        __atomic_store_n(&published, n, __ATOMIC_RELEASE);
+        for (uint32_t spin = 0; spin < DELAY_LOOPS; spin++) {
+            asm volatile("" : : : "memory");
+        }
+    }
+
+    do {
+        done = 0;
+        for (uint32_t cpu = 1; cpu < ncpus; cpu++) {
+            done += __atomic_load_n(&finished[cpu], __ATOMIC_ACQUIRE);
+        }
+    } while (done < readers);
+
+    for (uint32_t cpu = 1; cpu < ncpus; cpu++) {
+        ml_printf("cpu%d: %d calls, %d stale in %d rounds (first at %d)\n",
+                  cpu, calls[cpu], stale_calls[cpu], stale_rounds[cpu],
+                  first_stale[cpu]);
+        total_calls += calls[cpu];
+        total_stale += stale_calls[cpu];
+        total_rounds += stale_rounds[cpu];
+    }
+
+    if (total_stale) {
+        ml_printf("FAIL: %d of %d calls ran stale code (%d rounds)\n",
+                  total_stale, total_calls, total_rounds);
+        return 1;
+    }
+    ml_printf("PASS\n");
+    return 0;
+}
diff --git a/tests/tcg/loongarch64/system/smc-cross-modify.c b/tests/tcg/loongarch64/system/smc-cross-modify.c
new file mode 100644
index 00000000000..4ace039a106
--- /dev/null
+++ b/tests/tcg/loongarch64/system/smc-cross-modify.c
@@ -0,0 +1,195 @@
+/*
+ * Cross-modifying code: one CPU rewrites an instruction while other
+ * CPUs keep executing it (https://gitlab.com/qemu-project/qemu/-/issues/4669).
+ *
+ * CPU 0 owns a page of code holding "lu12i.w $a0, n; jirl $zero, $ra, 0".
+ * For each round it stores a new n and publishes n with a store-release.
+ * The other CPUs load-acquire the published value v, execute IBAR and
+ * call the page. Once v has been observed the modification has
+ * completed, so the call must return at least v; a smaller value means
+ * a stale translation of the old instruction ran.
+ *
+ * The other CPUs wait in QEMU's secondary boot code for an IPI and then
+ * jump to the address in their mailbox 0; CPU 0 starts them one at a
+ * time. _exit() cannot report a status on this machine, so the test
+ * relies on the "FAIL" output being caught. Expects -smp NCPUS.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include <stdint.h>
+#include <stdbool.h>
+#include <minilib.h>
+
+#define NCPUS           4
+#define ROUNDS          20000   /* must fit in lu12i.w's 20-bit immediate */
+#define DELAY_LOOPS     1000    /* writer pause after each publish */
+#define BOOT_TIMEOUT    100000000
+#define RESEND_INTERVAL 100000
+
+/* IOCSR IPI registers, as used by Linux's csr_mail_send() */
+#define IOCSR_IPI_SEND          0x1040
+#define IOCSR_MBUF_SEND         0x1048
+#define IOCSR_SEND_BLOCKING     (1ul << 31)
+#define IOCSR_SEND_CPU_SHIFT    16
+#define IOCSR_MBUF_SEND_BOX_SHIFT 2
+
+#define LU12I_A0(imm)   (0x14000000u | ((uint32_t)(imm) << 5) | 4)
+#define RET             0x4c000020u     /* jirl $zero, $ra, 0 */
+
+#define STACK_SIZE 4096
+static uint8_t stacks[NCPUS][STACK_SIZE] __attribute__((aligned(16)));
+
+/* Handed to each secondary CPU as it is started */
+struct {
+    uint64_t stack;
+    uint64_t cpu;
+} ap_boot;
+
+/* A page of its own, outside any other code or data */
+static uint32_t code_page[1024] __attribute__((aligned(4096))) = {
+    LU12I_A0(0), RET,
+};
+
+static uint32_t online;
+static uint32_t published;
+static uint32_t finished[NCPUS];
+static uint64_t calls[NCPUS];
+static uint64_t stale_calls[NCPUS];
+static uint32_t stale_rounds[NCPUS];
+static uint32_t first_stale[NCPUS];
+
+void ap_main(uint64_t cpu);
+
+asm(".text\n"
+    ".global ap_entry\n"
+    "ap_entry:\n"
+    "    la.local $t0, ap_boot\n"
+    "    ld.d $sp, $t0, 0\n"
+    "    ld.d $a0, $t0, 8\n"
+    "    bl ap_main\n"
+    "1:  idle 0\n"
+    "    b 1b\n");
+
+extern char ap_entry[];
+
+static void iocsr_write64(uint64_t val, uint32_t reg)
+{
+    asm volatile("iocsrwr.d %0, %1" : : "r" (val), "r" (reg) : "memory");
+}
+
+static void iocsr_write32(uint32_t val, uint32_t reg)
+{
+    asm volatile("iocsrwr.w %0, %1" : : "r" (val), "r" (reg) : "memory");
+}
+
+static void mail_send(uint64_t data, uint32_t cpu, uint32_t mailbox)
+{
+    uint64_t val = IOCSR_SEND_BLOCKING | (cpu << IOCSR_SEND_CPU_SHIFT);
+
+    /* high word first: the boot code polls the low word */
+    iocsr_write64(val | (((mailbox << 1) + 1) << IOCSR_MBUF_SEND_BOX_SHIFT) |
+                  (data & 0xffffffff00000000ul), IOCSR_MBUF_SEND);
+    iocsr_write64(val | ((mailbox << 1) << IOCSR_MBUF_SEND_BOX_SHIFT) |
+                  (data << 32), IOCSR_MBUF_SEND);
+}
+
+void ap_main(uint64_t cpu)
+{
+    uint64_t (*fn)(void) = (uint64_t (*)(void))code_page;
+    uint32_t v, last_stale = 0;
+
+    __atomic_fetch_add(&online, 1, __ATOMIC_RELEASE);
+
+    do {
+        uint64_t r;
+
+        v = __atomic_load_n(&published, __ATOMIC_ACQUIRE);
+        asm volatile("ibar 0" : : : "memory");
+        r = fn() >> 12;
+        calls[cpu]++;
+        if (r < v) {
+            stale_calls[cpu]++;
+            if (v != last_stale) {
+                stale_rounds[cpu]++;
+                last_stale = v;
+            }
+            if (!first_stale[cpu]) {
+                first_stale[cpu] = v;
+            }
+        }
+    } while (v < ROUNDS);
+
+    __atomic_store_n(&finished[cpu], 1, __ATOMIC_RELEASE);
+}
+
+static bool start_cpu(uint32_t cpu)
+{
+    ap_boot.stack = (uint64_t)&stacks[cpu][STACK_SIZE];
+    ap_boot.cpu = cpu;
+    asm volatile("dbar 0" : : : "memory");
+
+    /*
+     * The secondary boot code clears its mailbox when it starts, which
+     * may be after our first message, so keep resending until it is up.
+     */
+    for (uint32_t spin = 0;
+         __atomic_load_n(&online, __ATOMIC_ACQUIRE) < cpu; spin++) {
+        if (spin % RESEND_INTERVAL == 0) {
+            mail_send((uint64_t)ap_entry, cpu, 0);
+            iocsr_write32(IOCSR_SEND_BLOCKING | (cpu << IOCSR_SEND_CPU_SHIFT),
+                          IOCSR_IPI_SEND);
+        }
+        if (spin > BOOT_TIMEOUT) {
+            return false;
+        }
+    }
+    return true;
+}
+
+int main(void)
+{
+    uint32_t readers = NCPUS - 1, done, total_rounds = 0;
+    uint64_t total_calls = 0, total_stale = 0;
+
+    for (uint32_t cpu = 1; cpu < NCPUS; cpu++) {
+        if (!start_cpu(cpu)) {
+            ml_printf("FAIL: could not start CPU %d\n", cpu);
+            return 1;
+        }
+    }
+    ml_printf("%d CPUs, %d readers, %d rounds\n", NCPUS, readers, ROUNDS);
+
+    for (uint32_t n = 1; n <= ROUNDS; n++) {
+        __atomic_store_n(&code_page[0], LU12I_A0(n), __ATOMIC_RELAXED);
+        asm volatile("ibar 0" : : : "memory");
+        __atomic_store_n(&published, n, __ATOMIC_RELEASE);
+        for (uint32_t spin = 0; spin < DELAY_LOOPS; spin++) {
+            asm volatile("" : : : "memory");
+        }
+    }
+
+    do {
+        done = 0;
+        for (uint32_t cpu = 1; cpu < NCPUS; cpu++) {
+            done += __atomic_load_n(&finished[cpu], __ATOMIC_ACQUIRE);
+        }
+    } while (done < readers);
+
+    for (uint32_t cpu = 1; cpu < NCPUS; cpu++) {
+        ml_printf("cpu%d: %ld calls, %ld stale in %d rounds (first at %d)\n",
+                  cpu, calls[cpu], stale_calls[cpu], stale_rounds[cpu],
+                  first_stale[cpu]);
+        total_calls += calls[cpu];
+        total_stale += stale_calls[cpu];
+        total_rounds += stale_rounds[cpu];
+    }
+
+    if (total_stale) {
+        ml_printf("FAIL: %ld of %ld calls ran stale code (%d rounds)\n",
+                  total_stale, total_calls, total_rounds);
+        return 1;
+    }
+    ml_printf("PASS\n");
+    return 0;
+}
diff --git a/tests/tcg/riscv64/smc-cross-modify.c b/tests/tcg/riscv64/smc-cross-modify.c
new file mode 100644
index 00000000000..a7a83f360f7
--- /dev/null
+++ b/tests/tcg/riscv64/smc-cross-modify.c
@@ -0,0 +1,203 @@
+/*
+ * Cross-modifying code: one hart rewrites an instruction while other
+ * harts keep executing it (https://gitlab.com/qemu-project/qemu/-/issues/4669).
+ *
+ * Hart 0 owns a page of code holding "lui a0, n; ret". For each round
+ * it stores a new n, executes FENCE.I and publishes n with a
+ * store-release. The other harts load-acquire the published value v,
+ * execute FENCE.I and call the page. Once v has been observed the
+ * modification has completed, so the call must return at least v; a
+ * smaller value means a stale translation of the old instruction ran.
+ *
+ * Loaded with -bios, so every hart starts at _start in M-mode with
+ * translation off. Expects -smp NCPUS.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include <stdint.h>
+#include <stdbool.h>
+#include <minilib.h>
+
+#define NCPUS           4
+#define ROUNDS          20000   /* must fit in lui's 20-bit immediate */
+#define DELAY_LOOPS     1000    /* writer pause after each publish */
+#define BOOT_TIMEOUT    100000000
+
+#define LUI_A0(imm)     (((uint32_t)(imm) << 12) | (10 << 7) | 0x37)
+#define RET             0x00008067u
+
+/* from Linux's include/linux/stringify.h */
+#define __stringify_1(x...) #x
+#define __stringify(x...)   __stringify_1(x)
+
+#define STACK_SIZE 4096
+uint8_t stacks[NCPUS][STACK_SIZE] __attribute__((aligned(16)));
+
+/*
+ * A page of its own, outside any other code or data. Initialised in the
+ * image because the readers may call it before hart 0 gets going.
+ */
+uint32_t code_page[1024] __attribute__((aligned(4096), section(".data"))) = {
+    LUI_A0(0), RET
+};
+
+static uint32_t online;
+static uint32_t published;
+static uint32_t finished[NCPUS];
+static uint64_t calls[NCPUS];
+static uint64_t stale_calls[NCPUS];
+static uint32_t stale_rounds[NCPUS];
+static uint32_t first_stale[NCPUS];
+
+void hart_main(uint64_t hart);
+int writer_main(void);
+
+/*
+ * Each hart gets its own stack and calls hart_main(mhartid). Harts
+ * beyond NCPUS park.
+ */
+asm(".text\n"
+    ".option push\n"
+    ".option norvc\n"
+    ".global _start\n"
+    "_start:\n"
+    "    lla t0, trap\n"
+    "    csrw mtvec, t0\n"
+    "    csrr a0, mhartid\n"
+    "    li t0, " __stringify(NCPUS) "\n"
+    "    bgeu a0, t0, 2f\n"
+    "    lla sp, stacks\n"
+    "    addi t0, a0, 1\n"
+    "    slli t0, t0, 12\n"
+    "    add sp, sp, t0\n"
+    "    call hart_main\n"
+    "2:  wfi\n"
+    "    j 2b\n"
+    /* any trap is a failure; the stack may be unusable so exit directly */
+    ".balign 4\n"
+    "trap:\n"
+    "    li a0, 2\n"
+    "    j _exit\n"
+    /* exit code in a0 */
+    ".global _exit\n"
+    "_exit:\n"
+    "    lla a1, semiargs\n"
+    "    li t0, 0x20026\n"           /* ADP_Stopped_ApplicationExit */
+    "    sd t0, 0(a1)\n"
+    "    sd a0, 8(a1)\n"
+    "    li a0, 0x20\n"              /* TARGET_SYS_EXIT_EXTENDED */
+    "    .balign 16\n"
+    "    slli zero, zero, 0x1f\n"
+    "    ebreak\n"
+    "    srai zero, zero, 0x7\n"
+    "    j .\n"
+    /* character in a0 */
+    ".global __sys_outc\n"
+    "__sys_outc:\n"
+    "    addi sp, sp, -16\n"
+    "    sb a0, 0(sp)\n"
+    "    mv a1, sp\n"
+    "    li a0, 0x03\n"              /* SYS_WRITEC */
+    "    .balign 16\n"
+    "    slli zero, zero, 0x1f\n"
+    "    ebreak\n"
+    "    srai zero, zero, 0x7\n"
+    "    addi sp, sp, 16\n"
+    "    ret\n"
+    ".option pop\n"
+    ".data\n"
+    ".balign 16\n"
+    "semiargs:\n"
+    "    .space 16\n");
+
+void _exit(int code) __attribute__((noreturn));
+
+static void reader_main(uint32_t cpu)
+{
+    uint64_t (*fn)(void) = (uint64_t (*)(void))code_page;
+    uint32_t v, last_stale = 0;
+
+    do {
+        uint64_t r;
+
+        v = __atomic_load_n(&published, __ATOMIC_ACQUIRE);
+        asm volatile("fence.i" : : : "memory");
+        r = fn() >> 12;
+        calls[cpu]++;
+        if (r < v) {
+            stale_calls[cpu]++;
+            if (v != last_stale) {
+                stale_rounds[cpu]++;
+                last_stale = v;
+            }
+            if (!first_stale[cpu]) {
+                first_stale[cpu] = v;
+            }
+        }
+    } while (v < ROUNDS);
+
+    __atomic_store_n(&finished[cpu], 1, __ATOMIC_RELEASE);
+}
+
+int writer_main(void)
+{
+    uint32_t readers, done, total_rounds = 0;
+    uint64_t total_calls = 0, total_stale = 0;
+
+    for (uint32_t spin = 0;
+         __atomic_load_n(&online, __ATOMIC_ACQUIRE) < NCPUS - 1; spin++) {
+        if (spin > BOOT_TIMEOUT) {
+            ml_printf("FAIL: only %d of %d harts came up\n",
+                      __atomic_load_n(&online, __ATOMIC_ACQUIRE) + 1, NCPUS);
+            return 1;
+        }
+    }
+    readers = NCPUS - 1;
+    ml_printf("%d harts, %d readers, %d rounds\n", NCPUS, readers, ROUNDS);
+
+    for (uint32_t n = 1; n <= ROUNDS; n++) {
+        __atomic_store_n(&code_page[0], LUI_A0(n), __ATOMIC_RELAXED);
+        asm volatile("fence.i" : : : "memory");
+        __atomic_store_n(&published, n, __ATOMIC_RELEASE);
+        for (uint32_t spin = 0; spin < DELAY_LOOPS; spin++) {
+            asm volatile("" : : : "memory");
+        }
+    }
+
+    do {
+        done = 0;
+        for (uint32_t cpu = 1; cpu < NCPUS; cpu++) {
+            done += __atomic_load_n(&finished[cpu], __ATOMIC_ACQUIRE);
+        }
+    } while (done < readers);
+
+    for (uint32_t cpu = 1; cpu < NCPUS; cpu++) {
+        ml_printf("hart%d: %ld calls, %ld stale in %d rounds (first at %d)\n",
+                  cpu, calls[cpu], stale_calls[cpu], stale_rounds[cpu],
+                  first_stale[cpu]);
+        total_calls += calls[cpu];
+        total_stale += stale_calls[cpu];
+        total_rounds += stale_rounds[cpu];
+    }
+
+    if (total_stale) {
+        ml_printf("FAIL: %ld of %ld calls ran stale code (%d rounds)\n",
+                  total_stale, total_calls, total_rounds);
+        return 1;
+    }
+    ml_printf("PASS\n");
+    return 0;
+}
+
+void hart_main(uint64_t hart)
+{
+    if (hart == 0) {
+        _exit(writer_main());
+    }
+    __atomic_fetch_add(&online, 1, __ATOMIC_RELEASE);
+    reader_main(hart);
+    for (;;) {
+        asm volatile("wfi");
+    }
+}
diff --git a/tests/tcg/s390x/smc-cross-modify.c b/tests/tcg/s390x/smc-cross-modify.c
new file mode 100644
index 00000000000..bb268f36ee9
--- /dev/null
+++ b/tests/tcg/s390x/smc-cross-modify.c
@@ -0,0 +1,220 @@
+/*
+ * Cross-modifying code: one CPU rewrites an instruction while other
+ * CPUs keep executing it (https://gitlab.com/qemu-project/qemu/-/issues/4669).
+ *
+ * CPU 0 owns a page of code holding "lghi %r2, n; br %r14". For each
+ * round it stores a new n and then publishes n. The other CPUs read the
+ * published value v, serialize with BCR 15,0 and call the page. Once v
+ * has been observed the modification has completed, so the call must
+ * return at least v; a smaller value means a stale translation of the
+ * old instruction ran.
+ *
+ * The other CPUs start in the stopped state; CPU 0 starts them one at
+ * a time with SIGP RESTART using the restart new PSW in the (shared,
+ * prefix 0) lowcore. DAT stays off. Expects -smp NCPUS.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include <stdint.h>
+#include <stdbool.h>
+#include <minilib.h>
+
+#define NCPUS           4
+#define ROUNDS          20000   /* must fit in lghi's 16-bit immediate */
+#define DELAY_LOOPS     1000    /* writer pause after each publish */
+#define BOOT_TIMEOUT    100000000
+
+#define SIGP_SENSE      1
+#define SIGP_STOP       5
+#define SIGP_RESTART    6
+#define SIGP_STAT_STOPPED 0x40
+#define LC_RESTART_NEW_PSW 0x1a0
+#define PSW_MASK_64     0x0000000180000000ul   /* EA + BA, DAT off */
+
+#define LGHI_R2(imm)    (0xa7290000u | ((imm) & 0xffff))
+#define BR_R14          0x07fe
+
+#define STACK_SIZE 4096
+static uint8_t stacks[NCPUS][STACK_SIZE] __attribute__((aligned(8)));
+
+/* Handed to each secondary CPU as it is restarted */
+struct {
+    uint64_t stack;
+    uint64_t cpu;
+} ap_boot;
+
+/* A page of its own, outside any other code or data */
+static uint16_t code_page[2048] __attribute__((aligned(4096))) = {
+    LGHI_R2(0) >> 16, LGHI_R2(0) & 0xffff, BR_R14,
+};
+#define CODE_IMM        (&code_page[1])
+
+static uint32_t online;
+static uint32_t published;
+static uint32_t finished[NCPUS];
+static uint64_t calls[NCPUS];
+static uint64_t stale_calls[NCPUS];
+static uint32_t stale_rounds[NCPUS];
+static uint32_t first_stale[NCPUS];
+
+void ap_main(uint64_t cpu);
+
+asm(".text\n"
+    ".global ap_entry\n"
+    "ap_entry:\n"
+    "    larl %r1, ap_boot\n"
+    "    lg %r15, 0(%r1)\n"
+    "    lg %r2, 8(%r1)\n"
+    "    aghi %r15, -160\n"
+    "    brasl %r14, ap_main\n"
+    "0:  j 0b\n");
+
+extern char ap_entry[];
+
+static int sigp_status(uint16_t cpu, unsigned long order, uint32_t *status)
+{
+    register unsigned long r1 asm("1") = 0;
+    int cc;
+
+    asm volatile("sigp %[r1], %[cpu], 0(%[order])\n"
+                 "ipm %[cc]\n"
+                 "srl %[cc], 28"
+                 : [cc] "=d" (cc), [r1] "+d" (r1)
+                 : [cpu] "d" (cpu), [order] "a" (order)
+                 : "cc", "memory");
+    *status = r1;
+    return cc;
+}
+
+static int sigp(uint16_t cpu, unsigned long order)
+{
+    uint32_t status;
+
+    return sigp_status(cpu, order, &status);
+}
+
+/*
+ * QEMU only honours the success wait PSW if it is loaded by the last
+ * running CPU, so stop the others before returning from main().
+ */
+static void stop_cpu(uint32_t cpu)
+{
+    uint32_t status;
+
+    sigp(cpu, SIGP_STOP);
+    while (sigp_status(cpu, SIGP_SENSE, &status) != 1 ||
+           !(status & SIGP_STAT_STOPPED)) {
+        /* wait */
+    }
+}
+
+static void serialize(void)
+{
+    asm volatile("bcr 15, 0" : : : "memory");
+}
+
+void ap_main(uint64_t cpu)
+{
+    uint64_t (*fn)(void) = (uint64_t (*)(void))code_page;
+    uint32_t v, last_stale = 0;
+
+    __atomic_fetch_add(&online, 1, __ATOMIC_RELEASE);
+
+    do {
+        uint64_t r;
+
+        v = __atomic_load_n(&published, __ATOMIC_ACQUIRE);
+        serialize();
+        r = fn();
+        calls[cpu]++;
+        if (r < v) {
+            stale_calls[cpu]++;
+            if (v != last_stale) {
+                stale_rounds[cpu]++;
+                last_stale = v;
+            }
+            if (!first_stale[cpu]) {
+                first_stale[cpu] = v;
+            }
+        }
+    } while (v < ROUNDS);
+
+    __atomic_store_n(&finished[cpu], 1, __ATOMIC_RELEASE);
+}
+
+static bool start_cpu(uint32_t cpu)
+{
+    uint64_t *restart_psw;
+
+    /* launder the lowcore address so the compiler doesn't see a NULL page */
+    asm("lghi %0, %1" : "=d" (restart_psw) : "i" (LC_RESTART_NEW_PSW));
+    restart_psw[0] = PSW_MASK_64;
+    restart_psw[1] = (uint64_t)ap_entry;
+
+    ap_boot.stack = (uint64_t)&stacks[cpu][STACK_SIZE];
+    ap_boot.cpu = cpu;
+    serialize();
+
+    if (sigp(cpu, SIGP_RESTART) != 0) {
+        return false;
+    }
+    for (uint32_t spin = 0;
+         __atomic_load_n(&online, __ATOMIC_ACQUIRE) < cpu; spin++) {
+        if (spin > BOOT_TIMEOUT) {
+            return false;
+        }
+    }
+    return true;
+}
+
+int main(void)
+{
+    uint32_t readers = NCPUS - 1, done, total_rounds = 0;
+    uint64_t total_calls = 0, total_stale = 0;
+
+    for (uint32_t cpu = 1; cpu < NCPUS; cpu++) {
+        if (!start_cpu(cpu)) {
+            ml_printf("FAIL: could not start CPU %d\n", cpu);
+            return 1;
+        }
+    }
+    ml_printf("%d CPUs, %d readers, %d rounds\n", NCPUS, readers, ROUNDS);
+
+    for (uint32_t n = 1; n <= ROUNDS; n++) {
+        __atomic_store_n(CODE_IMM, (uint16_t)n, __ATOMIC_RELAXED);
+        serialize();
+        __atomic_store_n(&published, n, __ATOMIC_RELEASE);
+        for (uint32_t spin = 0; spin < DELAY_LOOPS; spin++) {
+            asm volatile("" : : : "memory");
+        }
+    }
+
+    do {
+        done = 0;
+        for (uint32_t cpu = 1; cpu < NCPUS; cpu++) {
+            done += __atomic_load_n(&finished[cpu], __ATOMIC_ACQUIRE);
+        }
+    } while (done < readers);
+
+    for (uint32_t cpu = 1; cpu < NCPUS; cpu++) {
+        stop_cpu(cpu);
+    }
+
+    for (uint32_t cpu = 1; cpu < NCPUS; cpu++) {
+        ml_printf("cpu%d: %ld calls, %ld stale in %d rounds (first at %d)\n",
+                  cpu, calls[cpu], stale_calls[cpu], stale_rounds[cpu],
+                  first_stale[cpu]);
+        total_calls += calls[cpu];
+        total_stale += stale_calls[cpu];
+        total_rounds += stale_rounds[cpu];
+    }
+
+    if (total_stale) {
+        ml_printf("FAIL: %ld of %ld calls ran stale code (%d rounds)\n",
+                  total_stale, total_calls, total_rounds);
+        return 1;
+    }
+    ml_printf("PASS\n");
+    return 0;
+}
diff --git a/tests/tcg/x86_64/system/smc-cross-modify.c b/tests/tcg/x86_64/system/smc-cross-modify.c
new file mode 100644
index 00000000000..42fa8777c1a
--- /dev/null
+++ b/tests/tcg/x86_64/system/smc-cross-modify.c
@@ -0,0 +1,250 @@
+/*
+ * Cross-modifying code: one CPU rewrites an instruction while other
+ * CPUs keep executing it (https://gitlab.com/qemu-project/qemu/-/issues/4669).
+ *
+ * The BSP owns a page of code holding "mov $n, %eax; ret". For each
+ * round it stores a new n and then publishes n. Following the
+ * cross-modifying code protocol in the Intel SDM (vol 3, 9.1.3), the
+ * APs read the published value v, execute a serializing CPUID and call
+ * the page. Once v has been observed the modification has completed,
+ * so the call must return at least v; a smaller value means a stale
+ * translation of the old instruction ran.
+ *
+ * The APs are started with INIT/SIPI through a real-mode trampoline
+ * copied below 1MB, then switch to long mode using the BSP's page
+ * tables. Expects -smp NCPUS.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include <stdint.h>
+#include <stdbool.h>
+#include <minilib.h>
+
+#define NCPUS           4
+#define ROUNDS          20000
+#define DELAY_LOOPS     1000    /* writer pause after each publish */
+#define BOOT_TIMEOUT    100000000
+
+#define TRAMPOLINE      0x8000  /* SIPI vector 0x08 */
+#define LAPIC_BASE      0xfee00000ul
+#define LAPIC_SVR       0x0f0
+#define LAPIC_ICR_LO    0x300
+#define LAPIC_ICR_HI    0x310
+#define ICR_ALL_BUT_SELF (3 << 18)
+#define ICR_INIT        (5 << 8)
+#define ICR_STARTUP     (6 << 8)
+#define ICR_ASSERT      (1 << 14)
+#define ICR_BUSY        (1 << 12)
+
+#define STACK_SIZE 4096
+uint8_t ap_stacks[NCPUS][STACK_SIZE] __attribute__((aligned(16)));
+uint64_t ap_cr3;
+
+/*
+ * A page of its own, outside any other code or data. The immediate of
+ * "mov $n, %eax" (b8 imm32) is placed at offset 4 so the writer can
+ * update it with one aligned 32-bit store; execution starts at offset 3.
+ */
+uint8_t code_page[4096] __attribute__((aligned(4096), section(".data"))) = {
+    [3] = 0xb8, [4 ... 7] = 0, [8] = 0xc3,
+};
+#define CODE_ENTRY      (&code_page[3])
+#define CODE_IMM        ((uint32_t *)&code_page[4])
+
+static uint32_t online;
+static uint32_t published;
+static uint32_t finished[NCPUS];
+static uint64_t calls[NCPUS];
+static uint64_t stale_calls[NCPUS];
+static uint32_t stale_rounds[NCPUS];
+static uint32_t first_stale[NCPUS];
+
+void ap_main(uint32_t cpu);
+
+/*
+ * AP start-up. ap_tramp..ap_tramp_end is copied to TRAMPOLINE and runs
+ * in real mode; ap_gdtr is inside it so it can be addressed with DS=0.
+ * The GDT itself can live anywhere in the first 4GB.
+ */
+asm(".section .text\n"
+    ".code16\n"
+    ".global ap_tramp, ap_tramp_end\n"
+    "ap_tramp:\n"
+    "    cli\n"
+    "    xorw %ax, %ax\n"
+    "    movw %ax, %ds\n"
+    "    lgdtl " "(ap_gdtr - ap_tramp + 0x8000)\n"
+    "    movl %cr0, %eax\n"
+    "    orl $1, %eax\n"
+    "    movl %eax, %cr0\n"
+    "    ljmpl $0x08, $ap_start32\n"
+    "    .balign 8\n"
+    "ap_gdtr:\n"
+    "    .short ap_gdt_end - ap_gdt - 1\n"
+    "    .long ap_gdt\n"
+    "ap_tramp_end:\n"
+    ".code32\n"
+    "ap_start32:\n"
+    "    movl $0x10, %eax\n"
+    "    movl %eax, %ds\n"
+    "    movl %eax, %es\n"
+    "    movl %eax, %ss\n"
+    "    movl %cr4, %eax\n"
+    "    btsl $5, %eax\n"                  /* PAE */
+    "    movl %eax, %cr4\n"
+    "    movl $0xc0000080, %ecx\n"          /* EFER */
+    "    rdmsr\n"
+    "    btsl $8, %eax\n"                  /* LME */
+    "    wrmsr\n"
+    "    movl ap_cr3, %eax\n"
+    "    movl %eax, %cr3\n"
+    "    movl %cr0, %eax\n"
+    "    btsl $31, %eax\n"                 /* PG */
+    "    movl %eax, %cr0\n"
+    "    ljmp $0x18, $ap_start64\n"
+    ".code64\n"
+    "ap_start64:\n"
+    "    movl $1, %eax\n"
+    "    cpuid\n"
+    "    shrl $24, %ebx\n"                 /* initial APIC ID */
+    "    movl %ebx, %edi\n"
+    "    leaq 1(%rbx), %rax\n"
+    "    shlq $12, %rax\n"
+    "    leaq ap_stacks(%rax), %rsp\n"
+    "    call ap_main\n"
+    "1:  cli\n"
+    "    hlt\n"
+    "    jmp 1b\n"
+    ".section .data\n"
+    ".balign 16\n"
+    "ap_gdt:\n"
+    "    .quad 0\n"
+    "    .quad 0x00cf9b000000ffff\n"        /* 0x08: 32-bit code */
+    "    .quad 0x00cf93000000ffff\n"        /* 0x10: data */
+    "    .quad 0x00af9b000000ffff\n"        /* 0x18: 64-bit code */
+    "ap_gdt_end:\n"
+    ".section .text\n");
+
+extern uint8_t ap_tramp[], ap_tramp_end[];
+
+static void lapic_write(uint32_t reg, uint32_t val)
+{
+    *(volatile uint32_t *)(LAPIC_BASE + reg) = val;
+}
+
+static uint32_t lapic_read(uint32_t reg)
+{
+    return *(volatile uint32_t *)(LAPIC_BASE + reg);
+}
+
+static void send_ipi(uint32_t lo)
+{
+    lapic_write(LAPIC_ICR_HI, 0);
+    lapic_write(LAPIC_ICR_LO, lo);
+    while (lapic_read(LAPIC_ICR_LO) & ICR_BUSY) {
+        asm volatile("pause");
+    }
+}
+
+static void serialize(void)
+{
+    uint32_t a = 0, b, c = 0, d;
+
+    asm volatile("cpuid" : "+a" (a), "=b" (b), "+c" (c), "=d" (d)
+                 : : "memory");
+}
+
+static void start_aps(void)
+{
+    uint8_t *dst = (uint8_t *)TRAMPOLINE;
+
+    for (uint8_t *src = ap_tramp; src < ap_tramp_end; src++) {
+        *dst++ = *src;
+    }
+    asm volatile("mov %%cr3, %0" : "=r" (ap_cr3));
+
+    lapic_write(LAPIC_SVR, lapic_read(LAPIC_SVR) | 0x100);
+    send_ipi(ICR_ALL_BUT_SELF | ICR_INIT | ICR_ASSERT);
+    for (int i = 0; i < 2; i++) {
+        send_ipi(ICR_ALL_BUT_SELF | ICR_STARTUP | (TRAMPOLINE >> 12));
+    }
+}
+
+void ap_main(uint32_t cpu)
+{
+    uint32_t (*fn)(void) = (uint32_t (*)(void))CODE_ENTRY;
+    uint32_t v, last_stale = 0;
+
+    __atomic_fetch_add(&online, 1, __ATOMIC_RELEASE);
+
+    do {
+        uint32_t r;
+
+        v = __atomic_load_n(&published, __ATOMIC_ACQUIRE);
+        serialize();
+        r = fn();
+        calls[cpu]++;
+        if (r < v) {
+            stale_calls[cpu]++;
+            if (v != last_stale) {
+                stale_rounds[cpu]++;
+                last_stale = v;
+            }
+            if (!first_stale[cpu]) {
+                first_stale[cpu] = v;
+            }
+        }
+    } while (v < ROUNDS);
+
+    __atomic_store_n(&finished[cpu], 1, __ATOMIC_RELEASE);
+}
+
+int main(void)
+{
+    uint32_t readers = NCPUS - 1, done, total_rounds = 0;
+    uint64_t total_calls = 0, total_stale = 0;
+
+    start_aps();
+    for (uint32_t spin = 0;
+         __atomic_load_n(&online, __ATOMIC_ACQUIRE) < readers; spin++) {
+        if (spin > BOOT_TIMEOUT) {
+            ml_printf("FAIL: only %d of %d CPUs came up\n",
+                      __atomic_load_n(&online, __ATOMIC_ACQUIRE) + 1, NCPUS);
+            return 1;
+        }
+    }
+    ml_printf("%d CPUs, %d readers, %d rounds\n", NCPUS, readers, ROUNDS);
+
+    for (uint32_t n = 1; n <= ROUNDS; n++) {
+        __atomic_store_n(CODE_IMM, n, __ATOMIC_RELAXED);
+        __atomic_store_n(&published, n, __ATOMIC_RELEASE);
+        for (uint32_t spin = 0; spin < DELAY_LOOPS; spin++) {
+            asm volatile("" : : : "memory");
+        }
+    }
+
+    do {
+        done = 0;
+        for (uint32_t cpu = 1; cpu < NCPUS; cpu++) {
+            done += __atomic_load_n(&finished[cpu], __ATOMIC_ACQUIRE);
+        }
+    } while (done < readers);
+
+    for (uint32_t cpu = 1; cpu < NCPUS; cpu++) {
+        ml_printf("cpu%d: %ld calls, %ld stale in %d rounds (first at %d)\n",
+                  cpu, calls[cpu], stale_calls[cpu], stale_rounds[cpu],
+                  first_stale[cpu]);
+        total_calls += calls[cpu];
+        total_stale += stale_calls[cpu];
+        total_rounds += stale_rounds[cpu];
+    }
+
+    if (total_stale) {
+        ml_printf("FAIL: %ld of %ld calls ran stale code (%d rounds)\n",
+                  total_stale, total_calls, total_rounds);
+        return 1;
+    }
+    ml_printf("PASS\n");
+    return 0;
+}
diff --git a/tests/tcg/aarch64/system/meson.build b/tests/tcg/aarch64/system/meson.build
index a3cc77c1a0d..10447b2c281 100644
--- a/tests/tcg/aarch64/system/meson.build
+++ b/tests/tcg/aarch64/system/meson.build
@@ -52,6 +52,10 @@ tests += {
   },
   'rme_gdi.c': {'cflags': cflags, 'qemu_args': qemu_def_args},
   'semiheap.c': {'cflags': cflags, 'qemu_args': qemu_def_args},
+  'smc-cross-modify.c': {
+    'cflags': cflags,
+    'qemu_args': ['-smp', '4', qemu_def_args],
+  },
   'semiconsole.c': {
     'cflags': cflags,
     'qemu_args': ['-serial', 'none', '-chardev', 'stdio,mux=on,id=stdio0',
diff --git a/tests/tcg/arm/system/meson.build b/tests/tcg/arm/system/meson.build
index c20818f0893..3b212f9df9e 100644
--- a/tests/tcg/arm/system/meson.build
+++ b/tests/tcg/arm/system/meson.build
@@ -51,6 +51,10 @@ tests += {
                '-T', files('test-armv6m-undef.ld')],
     'qemu_args': ['-M', 'microbit', qemu_base_args],
   },
+  'smc-cross-modify.c': {
+    'cflags': cflags,
+    'qemu_args': ['-smp', '4', qemu_def_args],
+  },
   'semiconsole.c': {
     'cflags': cflags,
     'qemu_args': ['-serial', 'none', '-chardev', 'stdio,mux=on,id=stdio0',
diff --git a/tests/tcg/loongarch64/system/meson.build b/tests/tcg/loongarch64/system/meson.build
index 37b72bafc4d..c62db1a63f9 100644
--- a/tests/tcg/loongarch64/system/meson.build
+++ b/tests/tcg/loongarch64/system/meson.build
@@ -36,6 +36,15 @@ foreach t: tcg_tests['multiarch-softmmu']['tests']
   endforeach
 endforeach
 
+tests += {
+  'smc-cross-modify.c': {
+    'cflags': cflags,
+    'qemu_args': ['-smp', '4', qemu_def_args],
+    # _exit() can't report a status, so look for the failure instead
+    'wrapper': [prog_run_and_check_forbidden_output, 'FAIL'],
+  },
+}
+
 if 'qemu-system-loongarch64' in emulators
   tcg_tests += {
     'loongarch64-softmmu': {
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 9edab1fd7ad..d703cd06c14 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -39,6 +39,15 @@ tests += {
   },
 }
 
+minilib_dir = meson.current_source_dir() / '..' / '..' / 'minilib'
+tests += {
+  'smc-cross-modify.c': {
+    'cflags': cflags + ['-O2', '-I', minilib_dir,
+                        files(minilib_dir / 'printf.c')[0]],
+    'qemu_args': ['-smp', '4', qemu_args],
+  }
+}
+
 tests += {
   'test-rv128-mstatus.S': {
     'cflags': cflags,
diff --git a/tests/tcg/s390x/system/meson.build b/tests/tcg/s390x/system/meson.build
index d45975d8044..90f880dd2c0 100644
--- a/tests/tcg/s390x/system/meson.build
+++ b/tests/tcg/s390x/system/meson.build
@@ -46,6 +46,10 @@ endforeach
 
 tests += {
   'mvc-smc.c': {'cflags': [cflags], 'qemu_args': qemu_args},
+  'smc-cross-modify.c': {
+    'cflags': [cflags],
+    'qemu_args': ['-smp', '4', qemu_args],
+  },
 }
 
 setup_asm = {'cflags': [asmflags], 'qemu_args': qemu_args}
diff --git a/tests/tcg/x86_64/system/meson.build b/tests/tcg/x86_64/system/meson.build
index 46a35d227d0..bf05bc78da3 100644
--- a/tests/tcg/x86_64/system/meson.build
+++ b/tests/tcg/x86_64/system/meson.build
@@ -36,6 +36,10 @@ foreach t: tcg_tests['multiarch-softmmu']['tests']
 endforeach
 
 tests += {
+  'smc-cross-modify.c': {
+    'cflags': cflags,
+    'qemu_args': ['-smp', '4', qemu_def_args],
+  },
   'patch-target.c': {
     'cflags': cflags,
     'qemu_args': qemu_def_args,
-- 
2.47.3


