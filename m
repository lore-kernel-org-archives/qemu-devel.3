Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2BD606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:06:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=frida-re.20260707.gappssmtp.com header.i=@frida-re.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CDPi6kgS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTAF-00071D-Ui; Tue, 15 Dec 2026 09:06:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <oleavr@frida.re>) id 1xdT6D-0005Vd-MA
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:01:52 -0500
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <oleavr@frida.re>) id 1xdT6A-00052G-Ia
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:01:48 -0500
Received: by mail-lj1-x22a.google.com with SMTP id
 38308e7fff4ca-3b02ef6d489so8066021fa.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=frida-re.20260707.gappssmtp.com; s=20260707; t=1797343303; x=1797948103;
 darn=nongnu.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=mkvuBvRLYA6nn+8+KPWEoYAL1UlfRzL8TsEFkEqZQVs=;
 b=CDPi6kgS5xNK2jFr+/VnDoXigxkHTKBz5g40Cv1Fl5ZAiaDKKEj+q8BYGihUZbrxky
 JEKlNnui2p0kD3mLDQVnG5cN9OSZ5JSKo2cu4LQXYgTPhAbyW95DjEGeTAdYTaJe/QjA
 Zn5daeAiwhYQ2JHCszTm/T9m3nQO7MO1VWsgcEux3KCnVBcwsDHoj+INUWvilxGxsBQ1
 J92uTq73DvLgW0QhVBwIjiBkx5weeWUZ4kscA2+08H/zxFnUyiQGpJlvNsH7HJ1RSmMC
 ZrPSNVHzAzwud3n4mOSHQhgpysasod3S8rXgNMffUAr36tUMyk1viyYcVweNlScOpVu0
 eFiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797343303; x=1797948103;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mkvuBvRLYA6nn+8+KPWEoYAL1UlfRzL8TsEFkEqZQVs=;
 b=Jblcpt78C4sRGoayKMiR8Qz/acR7V7KqZtL2+AnPrCKovPxFgNhIS7/zHaV7NFogTn
 909/2lg5Z1JPk210m/N4NIJXLQHc2PiQlEXHSAwlQxqMrpPvXRs8nfxemEDevgf55maW
 qnHt8j6ls5r9eSPo4oj5xR7H71mWb+wP1TPSYocygWHRrX7dR/sVgqqJWhYcrMeXDRz/
 ao1duE8eSwJoC7gApY4Bv7OIG50IsGeO4AWBj+aFoAjA7mGdoKph1D6G3lM83AlqUds+
 JwnLvLtv8G+JMmRC0rUDqmLjkntgin/T7sg+zdG0YpXHfGg2faX5wLtmaA9LJG2Fv6vy
 NQHA==
X-Gm-Message-State: AB4q+uGmj6aBDUXvgawOBB9kKrytwqwvXQegkaTQAobns8p3EXMrfSjv
 6sxI70w75eHMiVkRc5ug8P4bRMs5h05+vnHfXj0GMPUyfvbgQfhHxvC1+cldBSSy2xM+IIZAnE5
 k/jYsC7w=
X-Gm-Gg: AZFdTZfm+4ItdOMBQnxh95xReYQRmVjojXIuPYo9DI1+dr7d+P1vWz578ev/fqeA8AX
 1/Fq3dtX8g2hDJYr3BeYZ1pNNbKtJmNrp2T2QCKXqHiU+HJj1GPRB09mcQKLphLDgWf7Lx6Jsoa
 Di2c5oavlS9EstsQ+2hP+juJ9x8zd68e93aGTOQbvahxk1AwxJWoTxktBgkW3rBxDr1d78uTFpq
 abrD1tXGjLGbg2ntYQGyO9XvhBE29RH3gAVxocv41pAx0B7M7CnBu0Z8gqEci36HLRVuqzTZOLm
 RYGlPafs4fyiLvA8SXP2RcjgFKqMfEzbYF+aIjypLOdm14SlJQ4DfQEj93WmpaUQcID0AW2THDZ
 LJt0zOkiKPBp2AsF12SqHMu0Q1LI7mh3p66d1Lp0UcENoXSRAo1bf8rlASH3qQwjZPSUpsET9qR
 kp0ceyxcJW38tjUFwtm4SxSqVQ9Mh0KRAvvJ5LQY0luki7FQ5W+tolW76NYuRYC1Qad9H2ROY0T
 4CT2vwU9hYK7XTeUSvgUlR1x3T+yM2wrWgUQKmkY2e4+gTMKVRdp51M1VgpHML0Mnu4yuWbTbrq
 ds+hdkpKbjz7HGcWiG8Svl1XGZHyAV+UXHTaXy3cHi32kLgAgCdpeL13g+VUXT8EKTg5L4M=
X-Received: by 2002:a05:651c:893:b0:3a9:7f37:9bbc with SMTP id
 38308e7fff4ca-3b4c1f96127mr25042231fa.11.1797343303210; 
 Tue, 15 Dec 2026 06:01:43 -0800 (PST)
Received: from localhost.localdomain ([81.166.38.67])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b8d757b84csm4323611fa.1.2026.12.15.06.01.42
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 06:01:42 -0800 (PST)
From: =?UTF-8?q?Ole=20Andr=C3=A9=20Vadla=20Ravn=C3=A5s?= <oleavr@frida.re>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>
Subject: [PATCH 5/5] tests/tcg/aarch64: Add test for code patched by another
 vCPU
Date: Tue, 15 Dec 2026 15:00:56 +0100
Message-ID: <20261215140056.23902-6-oleavr@frida.re>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215140056.23902-1-oleavr@frida.re>
References: <20261215140056.23902-1-oleavr@frida.re>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: none client-ip=2a00:1450:4864:20::22a;
 envelope-from=oleavr@frida.re; helo=mail-lj1-x22a.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 15 Dec 2026 09:05:47 -0500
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

One vCPU runs a function in a loop while the other patches its first
instruction between NOP and B, which the architecture allows while
another PE executes it, and waits for each change to be seen.  Without
the preceding fixes the running vCPU keeps executing the old code.

Signed-off-by: Ole André Vadla Ravnås <oleavr@frida.re>
---
 tests/tcg/aarch64/system/meson.build      |   7 +
 tests/tcg/aarch64/system/smc-cross-vcpu.c | 159 ++++++++++++++++++++++
 2 files changed, 166 insertions(+)
 create mode 100644 tests/tcg/aarch64/system/smc-cross-vcpu.c

diff --git a/tests/tcg/aarch64/system/meson.build b/tests/tcg/aarch64/system/meson.build
index a3cc77c..e289781 100644
--- a/tests/tcg/aarch64/system/meson.build
+++ b/tests/tcg/aarch64/system/meson.build
@@ -79,6 +79,13 @@ tests += {
                   '-semihosting-config', 'enable=on,arg=2',
                   qemu_base_args]
   },
+  'smc-cross-vcpu.c': {
+    'cflags': cflags,
+    'qemu_args': ['-M', 'virt,virtualization=on,gic-version=2',
+                  '-cpu', 'max', '-smp', '2',
+                  '-semihosting-config', 'enable=on,arg=2',
+                  qemu_base_args]
+  },
   'ttbr-baddr.c': {
     'cflags': cflags,
     'qemu_args': ['-M', 'virt,virtualization=on', '-cpu', 'max',
diff --git a/tests/tcg/aarch64/system/smc-cross-vcpu.c b/tests/tcg/aarch64/system/smc-cross-vcpu.c
new file mode 100644
index 0000000..9760d65
--- /dev/null
+++ b/tests/tcg/aarch64/system/smc-cross-vcpu.c
@@ -0,0 +1,159 @@
+/*
+ * Code patched by one vCPU while another one runs it
+ *
+ * Copyright (c) 2026 Ole André Vadla Ravnås
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include <stdint.h>
+#include <minilib.h>
+
+#define ROUNDS 10000
+
+#define INSN_NOP   0xd503201fu
+#define INSN_B_12  0x14000003u
+#define INSN_MOV_1 0x52800020u
+#define INSN_MOV_2 0x52800040u
+#define INSN_RET   0xd65f03c0u
+
+/*
+ * Patching the first instruction between NOP and B selects which value is
+ * returned.  Both are among the instructions that may be modified while
+ * another PE executes them.
+ */
+static uint32_t code[1024] __attribute__((aligned(4096), section(".data")));
+
+static uint64_t seen[3];
+
+#define read_sysreg(r) ({                                   \
+            uint64_t __val;                                 \
+            asm volatile("mrs %0, " #r : "=r" (__val));     \
+            __val;                                          \
+})
+
+/*
+ * At EL2 with virtualization enabled, QEMU's PSCI implementation uses the
+ * SMC conduit.
+ */
+#define PSCI_CPU_ON 0xc4000003UL
+
+static uint64_t psci_cpu_on(uint64_t mpidr, uint64_t entry)
+{
+    register uint64_t x0 asm("x0") = PSCI_CPU_ON;
+    register uint64_t x1 asm("x1") = mpidr;
+    register uint64_t x2 asm("x2") = entry;
+    register uint64_t x3 asm("x3") = 0;
+
+    asm volatile("smc #0" : "+r" (x0) : "r" (x1), "r" (x2), "r" (x3)
+                 : "memory");
+    return x0;
+}
+
+asm(".pushsection .bss\n"
+    ".balign 16\n"
+    "secondary_stack:\n"
+    ".space 4096\n"
+    "secondary_stack_end:\n"
+    ".popsection\n"
+    ".global secondary_entry\n"
+    "secondary_entry:\n"
+    "adrp x0, secondary_stack_end\n"
+    "add x0, x0, :lo12:secondary_stack_end\n"
+    "mov sp, x0\n"
+    "b secondary_main\n");
+
+static void __attribute__((used)) secondary_main(void)
+{
+    int (*func)(void) = (int (*)(void))code;
+
+    for (;;) {
+        int r;
+
+        asm volatile("isb" : : : "memory");
+        r = func();
+        uint64_t *counter = &seen[(r == 1 || r == 2) ? r : 0];
+
+        /* Only this CPU writes the counters. */
+        __atomic_store_n(counter, *counter + 1, __ATOMIC_RELAXED);
+    }
+}
+
+static void sync_code(void *start, void *end)
+{
+    asm volatile("dc cvau, %0" : : "r" (start) : "memory");
+    asm volatile("dsb ish" : : : "memory");
+    for (uint8_t *p = start; p < (uint8_t *)end; p += 4) {
+        asm volatile("ic ivau, %0" : : "r" (p) : "memory");
+    }
+    asm volatile("dsb ish\n\tisb" : : : "memory");
+}
+
+static void patch(uint32_t insn)
+{
+    __atomic_store_n(&code[0], insn, __ATOMIC_RELAXED);
+    sync_code(&code[0], &code[1]);
+}
+
+static int await_sighting(int value, uint64_t deadline)
+{
+    uint64_t before = __atomic_load_n(&seen[value], __ATOMIC_RELAXED);
+
+    while (__atomic_load_n(&seen[value], __ATOMIC_RELAXED) == before) {
+        if (read_sysreg(cntvct_el0) > deadline) {
+            return 0;
+        }
+    }
+    return 1;
+}
+
+int main(void)
+{
+    uint64_t entry, freq;
+    int round;
+
+    ml_printf("Cross-vCPU code modification test\n");
+
+    code[0] = INSN_NOP;
+    code[1] = INSN_MOV_1;
+    code[2] = INSN_RET;
+    code[3] = INSN_MOV_2;
+    code[4] = INSN_RET;
+    sync_code(&code[0], &code[5]);
+
+    asm("adrp %0, secondary_entry\n"
+        "add %0, %0, :lo12:secondary_entry" : "=r" (entry));
+    if (psci_cpu_on(1, entry) != 0) {
+        ml_printf("FAIL: cannot start CPU 1\n");
+        return 1;
+    }
+
+    freq = read_sysreg(cntfrq_el0);
+    if (!await_sighting(1, read_sysreg(cntvct_el0) + 10 * freq)) {
+        ml_printf("FAIL: CPU 1 does not run the code\n");
+        return 1;
+    }
+
+    for (round = 0; round < ROUNDS; round++) {
+        patch(INSN_B_12);
+        if (!await_sighting(2, read_sysreg(cntvct_el0) + 5 * freq)) {
+            break;
+        }
+        patch(INSN_NOP);
+        if (!await_sighting(1, read_sysreg(cntvct_el0) + 5 * freq)) {
+            break;
+        }
+    }
+
+    if (round != ROUNDS) {
+        ml_printf("FAIL: CPU 1 still runs the old code in round %d\n", round);
+        return 1;
+    }
+    if (seen[0] != 0) {
+        ml_printf("FAIL: unexpected return value\n");
+        return 1;
+    }
+
+    ml_printf("PASS\n");
+    return 0;
+}
-- 
2.56.0


