Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A88E606A33A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GinOMIMt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoBj-0003zE-5P; Mon, 21 Dec 2026 19:57:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBU-0003PC-8F
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:57 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBQ-0001Eo-Ep
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:55 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8c70c2ab5a2so132537b3a.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:56:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797901011; x=1798505811; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=70Y3tSlLFkxGHjh6owk6DiU2tpt/qha9C8/kfH9cDZc=;
 b=GinOMIMtxfoigpD8Z6cTshJQXtjSS7A20GSuxaoWXa7Oa472Zo0pXNXhoTI1keBZli
 L1UYgskaqTiDuYNSWvBBSvdEfFuHjSQi9DG+IjTwOEv5LutUBIKQTWyK6syafaJ6rw6P
 JQSK6w2fc+o+XMtrC9NeMRbtQ/1U/SbmdlzmEVj3YCYyfxqram1Q2B7vQft5s3Gn1Hg3
 U1uIn8MHykES0xX40/RYh7KlnnAadtHKD0/zG+VRrQUFnCoyBtlnktYNIPp5zLXQpLI2
 WW/bWx45sUaQKPdAI7aZ9htXcvv4s4hlEnGcGiBpkzthdVEodn4alK4K8WRoYxscYnZ3
 Kedw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797901011; x=1798505811;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=70Y3tSlLFkxGHjh6owk6DiU2tpt/qha9C8/kfH9cDZc=;
 b=rmEqEUeJN6p9rjaeyErA15a6m3/w34cjWPXJ969oBUwxziWAOdMwXHn7ZXSQlo8Ig8
 Z72hEPGlJii811jBohm2DMUCl77I2VAZSestXqr8fHhYXNJ3znpu4hNK5SFO65i96Dqt
 +s1NtZgCwovNrQfT2o4Q+9Vn6Psqyk3O6yXXGbV94Tp8n04qAT8hLGMudQo5TbfRy5Z2
 zSNS55tyBm9TAdqr7AcnE4ePjHYT8rCo3mNCXj/0O7gjaXz3epNLCUVywrJvyErnyTki
 T+B+crN9MaUZmFCjXPTMqv4ofLxv30MIGQwR7AGlLb2dbaGxIeBYMFcqJ5mMEwoX3ohP
 2iHw==
X-Gm-Message-State: AB4q+uFw97KVFIGNt2Ua2C901LkcT3dFyH2X7gRqq8BYMLCwVUFIXQqh
 PeczwpTdgZx6EFLoJ84oBgZ7Ebpdxn8HEGlmZW+nk++ozK8Y4CIIPwugGlDv3wrn
X-Gm-Gg: AZFdTZfce/l8kxmSd//pYMwdZbYi+0sQ+46xkRsBYso1KV+E9msu8Eo+B2k5W5xcHJV
 uQz7vEZ9PlTwEVX0yL3ZhpL2UED2XaNzpS5RjxunfLWKrVi9LymX2YGlJjzCj0OZSQeC6w1kcRV
 EtPcrhBf2h1HXk7Bmcc26ealY1tOOlInTX6DDHTWPVxwm5gj+FaH+iRxSD2oQKBRMiAslYYWksB
 vvedl1lwzusyHZjFBZraVz68FfNC9f4nxgMqNT2D8nvTB6UShAO6IfUQghbKVECd4plnCtPhzYd
 PrFhAehT8IMfURzIoaVW0SAsPQmPiJy3JWWe/BP93TaSnUuLkqyQsAejjZo+25mRuelcGlpHvre
 PMhayBBvM0pfB3R5wkbPDyp5N/qIRTPJmRZmRDkm8vs4EUueEp/6wIwSYbmtatCITON0RW7tmEN
 inI6ZwZOSRShVEuvTIqD6OLW2BVEkYSdpCtH+muExyFTxE7iw0hIl00uK8gu5cbonxMXPIf7DpT
 I2lKxWT1fHxnoN1W4ccD8vWf0UIDq/q45VJu9PO0ZJ6xQUkQfdd6foBxIw9jrnRWFtGPG40Y3hV
 yyV/WENdgMJ0SqrsXckX8MF4zuKtPzdbT3Y2pnbsZsAk0fY66LU3kV1E2RiruVjpaoJw
X-Received: by 2002:a05:6a00:1c84:b0:8f1:5f8e:3dc3 with SMTP id
 d2e1a72fcca58-8f274dc8560mr307270b3a.28.1797901010874; 
 Mon, 21 Dec 2026 16:56:50 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.56.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:56:50 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Zixin Wang <w1355457260@gmail.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 70/91] tests/qtest: add a RISC-V mip regression test
Date: Tue, 22 Dec 2026 10:51:01 +1000
Message-ID: <20261222005122.284896-71-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x433.google.com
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

From: Zixin Wang <w1355457260@gmail.com>

Drive the ACLINT MSIP and MTIMER inputs under the qtest accelerator and
check mip through the qtest "csr" command.  The test fails while the
architectural pending state is not updated and passes with the
corresponding fix.

The "csr" command is only registered in CONFIG_TCG builds, so register
this test only when TCG is enabled.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
Message-ID: <20261123104909.197758-3-w1355457260@gmail.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 tests/qtest/riscv-mip-test.c | 71 ++++++++++++++++++++++++++++++++++++
 tests/qtest/meson.build      |  1 +
 2 files changed, 72 insertions(+)
 create mode 100644 tests/qtest/riscv-mip-test.c

diff --git a/tests/qtest/riscv-mip-test.c b/tests/qtest/riscv-mip-test.c
new file mode 100644
index 000000000000..0ecfaaedc95f
--- /dev/null
+++ b/tests/qtest/riscv-mip-test.c
@@ -0,0 +1,71 @@
+/*
+ * QTest testcase for RISC-V interrupt-pending state under qtest
+ *
+ * Copyright (c) 2026 Zixin Wang <w1355457260@gmail.com>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "libqtest.h"
+
+#define ACLINT_MSWI_BASE     0x2000000
+#define ACLINT_MTIMECMP_BASE 0x2004000
+#define CSR_MIP              0x344
+#define MIP_MSIP             (1ULL << 3)
+#define MIP_MTIP             (1ULL << 7)
+#define NS_PER_MS            1000000
+
+#define QEMU_ARGS "-M virt,aia=none,aclint=on -cpu rv64 -smp 1 -bios none"
+
+static uint64_t read_mip(QTestState *qts)
+{
+    uint64_t val = 0;
+
+    qtest_csr_call(qts, "get_csr", 0, CSR_MIP, &val);
+    return val;
+}
+
+static void test_msip(void)
+{
+    QTestState *qts = qtest_init(QEMU_ARGS);
+
+    /* Program a far-future MTIMECMP so MTIP stays clear. */
+    qtest_writeq(qts, ACLINT_MTIMECMP_BASE, UINT64_MAX);
+    g_assert_cmphex(read_mip(qts), ==, 0);
+
+    qtest_writel(qts, ACLINT_MSWI_BASE, 1);
+    g_assert_cmphex(read_mip(qts), ==, MIP_MSIP);
+
+    qtest_writel(qts, ACLINT_MSWI_BASE, 0);
+    g_assert_cmphex(read_mip(qts), ==, 0);
+
+    qtest_quit(qts);
+}
+
+static void test_mtip(void)
+{
+    QTestState *qts = qtest_init(QEMU_ARGS);
+
+    /*
+     * MTIMECMP=1 is in the future at reset (MTIME is 0), so MTIP is
+     * raised by the timer callback once the clock steps past it.
+     */
+    qtest_writeq(qts, ACLINT_MTIMECMP_BASE, 1);
+    qtest_clock_step(qts, NS_PER_MS);
+    g_assert_cmphex(read_mip(qts), ==, MIP_MTIP);
+
+    qtest_quit(qts);
+}
+
+int main(int argc, char **argv)
+{
+    g_test_init(&argc, &argv, NULL);
+
+    if (qtest_has_machine("virt")) {
+        qtest_add_func("/riscv/mip/msip", test_msip);
+        qtest_add_func("/riscv/mip/mtip", test_mtip);
+    }
+
+    return g_test_run();
+}
diff --git a/tests/qtest/meson.build b/tests/qtest/meson.build
index 7a96b49cd551..4bd1c3e63a62 100644
--- a/tests/qtest/meson.build
+++ b/tests/qtest/meson.build
@@ -323,6 +323,7 @@ qtests_riscv32 = \
   (config_all_devices.has_key('CONFIG_SIFIVE_E_AON') ? ['sifive-e-aon-watchdog-test'] : [])
 
 qtests_riscv64 = ['riscv-csr-test'] + \
+  (config_all_accel.has_key('CONFIG_TCG') ? ['riscv-mip-test'] : []) + \
   (unpack_edk2_blobs ? ['bios-tables-test'] : []) + \
   (config_all_devices.has_key('CONFIG_IOMMU_TESTDEV') and
    config_all_devices.has_key('CONFIG_RISCV_IOMMU') ?
-- 
2.56.1


