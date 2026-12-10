Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B53606A325
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 20:36:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXNKKkUW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbks0-0001aS-G8; Thu, 10 Dec 2026 15:36:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xbkrz-0001aE-42
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 15:36:03 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xbkrx-0005Ey-Iw
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 15:36:02 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 244F643B09;
 Thu, 10 Dec 2026 20:35:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 104A31F0092B;
 Thu, 10 Dec 2026 20:35:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796934953;
 bh=C618pi7Lte/7TZGOFEaAwvKBselv9wOG3g2KhX77Q9I=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=NXNKKkUW1wALRP7JiXFJfP8zNyH0uAzVDO2kHZblZQSt2O2jRmZqXd4uOBTkICqjk
 Rd2NNBHDM2b7bw+unvf9H5Kc7DJk43EI64ZWhJOyX6QuPVhT6mfQSyg2XPaQGX3vxc
 jBJgyZCcfpVPEVTTSNPHq0pDdHrUEHd0cE1h4lywjvBxYUtTUc9lqcE9dL3YKpv7qB
 WjDYRlB8ZvHl58IF2oUUdtap1qm4k92IDB21ubCQUWlVP+Ixn1ymilehwBz4Y8avvv
 XRNAfaPnyExMJYPtm9vgNQcuANDY1YXAVCEwaeQjxp5MDbS52sGJSFK9Fz06GPxZUi
 khK/44t5Bv0LQ==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Matt Turner <mattst88@gmail.com>, Helge Deller <deller@gmx.de>,
 Richard Henderson <richard.henderson@linaro.org>
Subject: [PULL for 11.2 2/2] tests/tcg/hppa: Test base modification of
 prefetches
Date: Thu, 10 Dec 2026 21:35:47 +0100
Message-ID: <20261210203547.10393-3-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210203547.10393-1-deller@kernel.org>
References: <20261210203547.10393-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.234.252.31; envelope-from=deller@kernel.org;
 helo=sea.source.kernel.org
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matt Turner <mattst88@gmail.com>

The expected values match a PA8900.

Signed-off-by: Matt Turner <mattst88@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 tests/tcg/hppa/meson.build |  1 +
 tests/tcg/hppa/prefetch.c  | 38 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 tests/tcg/hppa/prefetch.c

diff --git a/tests/tcg/hppa/meson.build b/tests/tcg/hppa/meson.build
index 8c1813636c..5f5532d78b 100644
--- a/tests/tcg/hppa/meson.build
+++ b/tests/tcg/hppa/meson.build
@@ -3,6 +3,7 @@ tests = []
 tests += tcg_tests['multiarch-linux-user']['tests']
 
 tests += {
+  'prefetch.c': {'qemu_args': ['-cpu', 'pa-8700']},
   'stby.c': {'cflags': ['-pthread']},
 }
 
diff --git a/tests/tcg/hppa/prefetch.c b/tests/tcg/hppa/prefetch.c
new file mode 100644
index 0000000000..27bed63fe3
--- /dev/null
+++ b/tests/tcg/hppa/prefetch.c
@@ -0,0 +1,38 @@
+/*
+ * Test base register modification by PA 2.0 prefetches,
+ * which are loads to %r0.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include <stdio.h>
+
+static int buf[64];
+
+#define TEST(insn, idx, expect)                                         \
+    do {                                                                \
+        unsigned long b = (unsigned long)&buf[32];                      \
+        unsigned long x = (idx);                                        \
+        long d;                                                         \
+        asm volatile(insn : "+r"(b) : "r"(x) : "memory");               \
+        d = b - (unsigned long)&buf[32];                                \
+        if (d != (expect)) {                                            \
+            fprintf(stderr, "%s: base moved by %ld, expected %d\n",     \
+                    insn, d, (expect));                                 \
+            err = 1;                                                    \
+        }                                                               \
+    } while (0)
+
+int main(void)
+{
+    int err = 0;
+
+    TEST("ldws,mb 8(%0),%%r0", 0, 8);
+    TEST("ldws,ma 8(%0),%%r0", 0, 8);
+    TEST("ldwm 64(%0),%%r0", 0, 64);
+    TEST("ldwx,sm %1(%0),%%r0", 3, 12);
+    TEST("ldwx,m %1(%0),%%r0", 3, 3);
+    TEST("ldwm -64(%0),%%r0", 0, -64);
+    TEST("ldw 8(%0),%%r0", 0, 0);
+    return err;
+}
-- 
2.54.0


