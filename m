Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB23606A329
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 08:18:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FOGZtAhl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcemi-0004C7-96; Sun, 13 Dec 2026 03:18:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daviolimen2007@gmail.com>)
 id 1xcemg-0004BV-AD
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 03:18:18 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <daviolimen2007@gmail.com>)
 id 1xceme-0002Mj-6D
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 03:18:18 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-386c336eab8so2086341eec.0
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 00:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797149894; x=1797754694; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vUwykGLE0paZUFA3T9tu/UIXfHOEmS4USeN2E7J/+9E=;
 b=FOGZtAhlNTE1QfJ3+V95ayHLYne/9ynavnF1ulctq0q9Tx2jhgBK9PsgnEkSxM/I2E
 3TBOGO9bH8ns0HU4jjdKlJ5NBJ8HimSOQpSYOERUk6t0t3uY0b6W/nqrUbzwNj6YZ7zO
 2bcR4Nky5HxehRq4fSqqHo839uEJxopyFfdnX6K265ET1nV+kNi/vZkL3qVEND4esJM9
 0P2MUymMherMQn0PETR7X8BHP/mwOuCxbuXSTpX8cDhkEK8LTFjv+wjoyeYURFAU75Gh
 OdiItXB1tIX65G9GAid9z3UZxJvI0m9NXkGmJbU+Waz9pgXCAXiIvW2BPF5QngRUc7ng
 PqmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797149894; x=1797754694;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vUwykGLE0paZUFA3T9tu/UIXfHOEmS4USeN2E7J/+9E=;
 b=ereB64E3J5yYAKtcz+ZQGveS5XdQCHPJvcqzVPaniHxqnimjQ20XyT+ikIeM5uotu1
 yCRs99dN8RsbBhPVZKzGTkVok/uNrYVhMW0YFDCCybHKX15ZJLZa5PrvjYvXdrsI9Jhz
 HF+LnebHj4g8f11Y+Iz2+nLbT2WZxcZMlMDsU26o2B3QnDPIzh8tnCSkLQzmf0kU6iOz
 +FJMhP3tqKG6OqAVVk7AQ3MRKT8SZSDYKDCqAjsqDrFid7mTLX1hfvUKVaIukrfbyKkw
 Eo+e0zisYFTvgXARBeNJMvIoGeu0lFHnvOI1XjS/XShZf+CldtRuVssFqKC1nPdXbQIn
 e+1g==
X-Gm-Message-State: AB4q+uE9ozOsd+9LSlqGCs0x4z6Jgh/UbIOMyjdtYCox7p2oetshLSy/
 iYK4P1LzA+IzCEEmUb/VirYaHOxIs2ZhIR0a5tSjB5K2qL9JF3TBE3v51NQBGVe1
X-Gm-Gg: AZFdTZdJT4NwqhzH7TAlqw7Rhni9w+M6T9sqlu54aeu+eerATmsr7Th8Hh7K0KE/CKz
 wjjQvitJgDUhDAviPZzZKiW2fVRFQSCBKcWdDlSNCtNN3XD4D9wTxQ5mfMQZKW5gr1EfVktWhZA
 miRTVVQqLdCPbRVOgPgo5213CEKldjGUy60YV0gCWZAsIzFX5Dgu17sHvQWI1hMFBaI9tATjwTL
 ZLETbxm3eHiPzLm7EFd3WZGj0QTq6fdWPh3CVa10uC9MAmhQDopkEfA15FbhdXDs+4jekkbqL9/
 QxqxfDQyDfHGqryMJGA6BOnGHfys2oUl7c4gjeKUXWIFnVG5WCT8YIqS40fyrOPUjVdG5YCGi0d
 zmiZJVgJL4JHA8vmfgbr5BC1BVtf5Yxot4Wr1n6I1LRrcsp47cUBgozaG1Pr2EG3ZZQvZyO1ymI
 gXK2yi82I8q0YJkpjjCYc9Kcq1+0B/IqOODmZaMGdmNmj+lI6hSm39NjxUGiuldMLVKiQ99pUtv
 3Gq0Sn9b0LqNZp8MzOsMI8UCRYoeMMbOtKH6J2E6Dg/55kOgtEgpFvR74QaYyvBRdcQynAiTdlr
 tqxHSmG+5PCyJcMI3j+vB5Rl25YwVg==
X-Received: by 2002:a05:693c:65d6:b0:386:a75c:4a78 with SMTP id
 5a478bee46e88-389f48f7ed3mr3836292eec.15.1797149894317; 
 Sun, 13 Dec 2026 00:18:14 -0800 (PST)
Received: from laptop ([2804:18:588c:aa8a:c53e:3a9c:d4b5:58ed])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b62f33632fsm3857362c88.4.2026.12.13.00.18.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 00:18:14 -0800 (PST)
From: =?UTF-8?q?Davi=20de=20Oliveira=20Mendon=C3=A7a?=
 <daviolimen2007@gmail.com>
To: qemu-devel@nongnu.org
Cc: alistair.francis@wdc.com, palmer@dabbelt.com, qemu-riscv@nongnu.org,
 =?UTF-8?q?Davi=20de=20Oliveira=20Mendon=C3=A7a?= <daviolimen2007@gmail.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH 2/2] tests/qtest/sifive-plic-test: Test for PLIC completion
 write consistency
Date: Sun, 13 Dec 2026 05:17:54 -0300
Message-ID: <20261213081755.306813-3-daviolimen2007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213081755.306813-1-daviolimen2007@gmail.com>
References: <20261213081755.306813-1-daviolimen2007@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1336;
 envelope-from=daviolimen2007@gmail.com; helo=mail-dy1-x1336.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This qtest asserts that hw/intc/sifive_plic.c adheres to the RISC-V
PLIC specification, which states that a completion write must be
ignored if the corresponding interrupt source is not enabled in that
context.

It is composed of 2 complementary tests, one tests the behavior with an
enabled source and the other with a disabled source. Follows a bug fix
on the issue https://gitlab.com/qemu-project/qemu/-/work_items/5049

Signed-off-by: Davi de Oliveira Mendonça <daviolimen2007@gmail.com>
---
 MAINTAINERS                    |   1 +
 tests/qtest/meson.build        |   4 +-
 tests/qtest/sifive-plic-test.c | 113 +++++++++++++++++++++++++++++++++
 3 files changed, 117 insertions(+), 1 deletion(-)
 create mode 100644 tests/qtest/sifive-plic-test.c

diff --git a/MAINTAINERS b/MAINTAINERS
index ad9dfc4389..e921889aa8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1851,6 +1851,7 @@ F: docs/system/riscv/sifive_u.rst
 F: hw/*/*sifive*.c
 F: include/hw/*/*sifive*.h
 F: tests/functional/riscv64/test_sifive_u.py
+F: tests/qtest/sifive-plic-test.c
 
 Tenstorrent Machines
 M: Joel Stanley <joel@jms.id.au>
diff --git a/tests/qtest/meson.build b/tests/qtest/meson.build
index 6e2938d913..c5795057b4 100644
--- a/tests/qtest/meson.build
+++ b/tests/qtest/meson.build
@@ -326,7 +326,9 @@ qtests_riscv64 = ['riscv-csr-test'] + \
    ['iommu-riscv-test'] : []) + \
   (config_all_devices.has_key('CONFIG_K230') ?
    ['k230-ddr-test', 'k230-wdt-test', 'k230-gsdma-test', 'k230-decomp-gzip-test'] : []) + \
-   ['milkv-duo-test']
+   ['milkv-duo-test'] + \
+  (config_all_devices.has_key('CONFIG_RISCV_VIRT') ?
+   ['sifive-plic-test'] : [])
 
 qtests_hexagon = ['boot-serial-test', 'hexagon-config-test', 'l2vic-test',
                   'qcom-dsp-test',
diff --git a/tests/qtest/sifive-plic-test.c b/tests/qtest/sifive-plic-test.c
new file mode 100644
index 0000000000..56327964ff
--- /dev/null
+++ b/tests/qtest/sifive-plic-test.c
@@ -0,0 +1,113 @@
+/*
+ * QTest Testcase for SiFive PLIC (Platform-Level Interrupt Controller)
+ *
+ * Copyright (c) 2026 Davi de Oliveira Mendonça <daviolimen2007@gmail.com>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "libqtest.h"
+
+#define PLIC_BASE_ADDR      0x0c000000
+
+#define UART0_BASE_ADDR     0x10000000
+
+static void test_plic_enabled_source_completion(void)
+{
+    QTestState *qts = qtest_init("-machine virt,aia=none -smp 1 -m 128M");
+
+    uint32_t val;
+
+    /*
+     * We configure the interrupt source 10 on context 0
+     * then generate a second UART THRE request without
+     * completing the first claimed interrupt, then we
+     * write its completion ID and check it
+     * Expected result is:
+     * The final claim should return 0xa
+     */
+
+    qtest_writel(qts, PLIC_BASE_ADDR + 0x28, 0x1); /* set INT10 priority */
+    qtest_writel(qts, PLIC_BASE_ADDR + 0x2000, 0x400); /* enable INT10 */
+    qtest_writel(qts, PLIC_BASE_ADDR + 0x200000, 0x0); /* set ctx 0 threshold */
+    qtest_writeb(qts, UART0_BASE_ADDR + 0x1, 0x2); /* enable THRE interrupt */
+
+    val = qtest_readl(qts, PLIC_BASE_ADDR + 0x200004); /* get claim result */
+    g_assert_cmphex(val, ==, 0xa);
+    val = qtest_readb(qts, UART0_BASE_ADDR + 0x2); /* get IIR result */
+    g_assert_cmphex(val, ==, 0x2);
+
+    qtest_writeb(qts, UART0_BASE_ADDR + 0x1, 0x0); /* disable THRE interrupt */
+    qtest_writeb(qts, UART0_BASE_ADDR + 0x1, 0x2); /* re-enable THRE INT */
+    val = qtest_readb(qts, UART0_BASE_ADDR + 0x2); /* get UART IIR */
+    g_assert_cmphex(val, ==, 0x2);
+    val = qtest_readl(qts, PLIC_BASE_ADDR + 0x1000); /* get pending register */
+    g_assert_cmphex(val, ==, 0x400);
+
+    qtest_writel(qts, PLIC_BASE_ADDR + 0x200004, 0xa); /* write INT10 compl */
+    val = qtest_readl(qts, PLIC_BASE_ADDR + 0x200004); /* get final claim */
+    g_assert_cmphex(val, ==, 0xa);
+
+    qtest_quit(qts);
+}
+
+static void test_plic_disabled_source_completion(void)
+{
+    QTestState *qts = qtest_init("-machine virt,aia=none -smp 1 -m 128M");
+
+    uint32_t val;
+
+    /*
+     * We configure the interrupt source 10 on context 0
+     * then generate a second UART THRE request without
+     * completing the first claimed interrupt, then we
+     * disable interrupt source 10, write its completion
+     * ID and re-enable it
+     * Expected result is:
+     * The final claim should return 0x0
+     */
+
+    qtest_writel(qts, PLIC_BASE_ADDR + 0x28, 0x1); /* set INT10 priority */
+    qtest_writel(qts, PLIC_BASE_ADDR + 0x2000, 0x400); /* enable INT10 */
+    qtest_writel(qts, PLIC_BASE_ADDR + 0x200000, 0x0); /* set ctx 0 threshold */
+    qtest_writeb(qts, UART0_BASE_ADDR + 0x1, 0x2); /* enable THRE interrupt */
+
+    val = qtest_readl(qts, PLIC_BASE_ADDR + 0x200004); /* get claim result */
+    g_assert_cmphex(val, ==, 0xa);
+    val = qtest_readb(qts, UART0_BASE_ADDR + 0x2); /* get IIR result */
+    g_assert_cmphex(val, ==, 0x2);
+
+    qtest_writeb(qts, UART0_BASE_ADDR + 0x1, 0x0); /* disable THRE interrupt */
+    qtest_writeb(qts, UART0_BASE_ADDR + 0x1, 0x2); /* re-enable THRE INT */
+    val = qtest_readb(qts, UART0_BASE_ADDR + 0x2); /* get UART IIR */
+    g_assert_cmphex(val, ==, 0x2);
+    val = qtest_readl(qts, PLIC_BASE_ADDR + 0x1000); /* get pending register */
+    g_assert_cmphex(val, ==, 0x400);
+
+    qtest_writel(qts, PLIC_BASE_ADDR + 0x2000, 0x0); /* disable INT10 */
+    val = qtest_readl(qts, PLIC_BASE_ADDR + 0x2000); /* get enable bits */
+    g_assert_cmphex(val, ==, 0x0);
+
+    qtest_writel(qts, PLIC_BASE_ADDR + 0x200004, 0xa); /* write INT10 compl */
+    qtest_writel(qts, PLIC_BASE_ADDR + 0x2000, 0x400); /* re-enable INT10 */
+    val = qtest_readl(qts, PLIC_BASE_ADDR + 0x2000); /* get enable bits */
+    g_assert_cmphex(val, ==, 0x400);
+
+    val = qtest_readl(qts, PLIC_BASE_ADDR + 0x200004); /* get final claim */
+    g_assert_cmphex(val, ==, 0x0);
+
+    qtest_quit(qts);
+}
+
+int main(int argc, char **argv)
+{
+    g_test_init(&argc, &argv, NULL);
+
+    qtest_add_func("/sifive/sifive-plic/plic-enabled-source-completion",
+                   test_plic_enabled_source_completion);
+    qtest_add_func("/sifive/sifive-plic/plic-disabled-source-completion",
+                   test_plic_disabled_source_completion);
+
+    return g_test_run();
+}
-- 
2.56.1


