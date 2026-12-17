Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8DB4606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 21:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=azeqbUfI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeIfU-0000A6-TX; Thu, 17 Dec 2026 16:05:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeE9R-0003zG-Az; Thu, 17 Dec 2026 11:16:28 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeE9C-0007Jv-DR; Thu, 17 Dec 2026 11:16:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797523017; bh=49nvwFNGLeHpokg2B287XP5mY2piOcTWWvYHy3Aq9kU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=azeqbUfIPY/5UG07OZ6KQj68Yl5Ivvqmein2L8P1LAs7tXmkYFYH0vz4Ejw6A8dxe
 ngEWysjhnNAeR/ieTntuCpb14m9dBGjeI9woYXQPKavGD1UnUDRhVI1VTQA53scm25
 G2arOVuBLXyaCu/TGC7sWy/Dr341oQAWTAihRxJlQA8tr0Fo6w035MFAaa71r5Ex8g
 z2DwzUNUH3RQB0U02AGyA/dZomLRfq8m2ylb8V07x17B887pWyVuFWTWno7pgDwogd
 HW6LhGHcJ53GJG16OmneZBVRcD/F3mTa6jPRoqK/dZ/jTuok25Y+R6zpdR+oibOxEH
 UfWrfAfqJC2Zg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id EC31A1F0AEF;
 Thu, 17 Dec 2026 18:56:57 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id E950147BD7B;
 Thu, 17 Dec 2026 18:56:57 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id E32AFF02FE; Thu, 17 Dec 2026 18:56:57 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Matt Turner <mattst88@gmail.com>,
 Helge Deller <deller@gmx.de>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 55/56] tests/tcg/hppa: Test base modification of
 prefetches
Date: Thu, 17 Dec 2026 18:55:49 +0300
Message-ID: <20261217155557.2570656-55-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-11.1.5-20261217183948@cover.tls.msk.ru>
References: <qemu-stable-11.1.5-20261217183948@cover.tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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

The expected values match a PA8900.

Signed-off-by: Matt Turner <mattst88@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
(cherry picked from commit d204ae41d616ca021012f6ac4eef56a11d9f12c0)
(Mjt: back-port test run from meson back to Makefile)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/tests/tcg/hppa/Makefile.target b/tests/tcg/hppa/Makefile.target
index ea5ae2186df..10861a5b4b7 100644
--- a/tests/tcg/hppa/Makefile.target
+++ b/tests/tcg/hppa/Makefile.target
@@ -9,6 +9,8 @@ run-signals: signals
 	$(call skip-test, $<, "BROKEN awaiting vdso support")
 
 VPATH += $(SRC_PATH)/tests/tcg/hppa
+TESTS += refetch
 TESTS += stby
 
+run-prefetch: QEMU_OPTS += -cpu pa-8700
 stby: CFLAGS += -pthread
diff --git a/tests/tcg/hppa/prefetch.c b/tests/tcg/hppa/prefetch.c
new file mode 100644
index 00000000000..27bed63fe34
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
2.47.3


