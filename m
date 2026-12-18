Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2620606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 22:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N247LGvl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeglp-00064R-TL; Fri, 18 Dec 2026 17:49:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xegl3-0005NU-T0
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:49:03 -0500
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xegl2-0005Eb-0W
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:49:01 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6AA4760D16;
 Fri, 18 Dec 2026 22:48:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87F861F000D9;
 Fri, 18 Dec 2026 22:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797634139;
 bh=CYDfmYNAtu8xGZIT7gcRvLaKdofSs0r+InlHia6wEvM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=N247LGvlAnsGPZSIQyyTAYsmFzNJSlxCaDmebKgI90JU5B/KD+YFoUNjZ5eIy/oEl
 TsaeetbBE0DCG3YHFXk74eX0VJFhRNM9SNFgYd4X0w+P+87iyt1WiaMVdUGlddTn7B
 XkLam2yZpVwr0jjSLzx4SXKDSblh35EjwZlrKEk5z5zRq/N9CsPEf2d65nHHMKb5iM
 y9e+t93MJIXrO2EkGhKHn28gJbNUr7jHajaUMypHv0gtosn/u9tINn3QuVcrHKghGw
 Du4lq7o+417nPmyDRhymPZsx1WTuS4ycNB4HrroWRr7CbxNtw+DrePomDQ2+PEmsPj
 qN67dNdpgWH1A==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>,
 TAKANO Mitsuhiro <takano32@gmail.com>
Subject: [PULL 11/19] linux-user: lock msgsz bytes of the message in msgsnd
Date: Fri, 18 Dec 2026 23:48:24 +0100
Message-ID: <20261218224833.3097-12-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218224833.3097-1-deller@kernel.org>
References: <20261218224833.3097-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2600:3c04:e001:324:0:1991:8:25;
 envelope-from=deller@kernel.org; helo=tor.source.kernel.org
X-Spam_score_int: -52
X-Spam_score: -5.3
X-Spam_bar: -----
X-Spam_report: (-5.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: TAKANO Mitsuhiro <takano32@gmail.com>

do_msgsnd() locks the target struct msgbuf with lock_user_struct(), which
covers the mtype only, and then copies msgsz bytes out of the text that
follows it.  When the text crosses into an unmapped page the copy reads
past the locked region and QEMU dies with an internal SIGSEGV.

Lock sizeof(abi_long) + msgsz bytes with lock_user(), the range the
kernel reads in load_msg().

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 linux-user/syscall.c                          |  8 ++-
 .../tcg/multiarch/linux/linux-msgsnd-range.c  | 68 +++++++++++++++++++
 tests/tcg/multiarch/meson.build               |  1 +
 3 files changed, 74 insertions(+), 3 deletions(-)
 create mode 100644 tests/tcg/multiarch/linux/linux-msgsnd-range.c

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index cf30c05841..0ad6662515 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -4370,11 +4370,13 @@ static inline abi_long do_msgsnd(int msqid, abi_long msgp,
         return -TARGET_EINVAL;
     }
 
-    if (!lock_user_struct(VERIFY_READ, target_mb, msgp, 0))
+    target_mb = lock_user(VERIFY_READ, msgp, sizeof(abi_long) + msgsz, 1);
+    if (!target_mb) {
         return -TARGET_EFAULT;
+    }
     host_mb = g_try_malloc(msgsz + sizeof(long));
     if (!host_mb) {
-        unlock_user_struct(target_mb, msgp, 0);
+        unlock_user(target_mb, msgp, 0);
         return -TARGET_ENOMEM;
     }
     host_mb->mtype = (abi_long) tswapal(target_mb->mtype);
@@ -4395,7 +4397,7 @@ static inline abi_long do_msgsnd(int msqid, abi_long msgp,
     }
 #endif
     g_free(host_mb);
-    unlock_user_struct(target_mb, msgp, 0);
+    unlock_user(target_mb, msgp, 0);
 
     return ret;
 }
diff --git a/tests/tcg/multiarch/linux/linux-msgsnd-range.c b/tests/tcg/multiarch/linux/linux-msgsnd-range.c
new file mode 100644
index 0000000000..498b79ad0f
--- /dev/null
+++ b/tests/tcg/multiarch/linux/linux-msgsnd-range.c
@@ -0,0 +1,68 @@
+/*
+ * msgsnd() must read exactly the message the caller describes.
+ *
+ * The kernel fetches the message type and then msgsz bytes of text, so
+ * the part of the buffer that has to be readable is sizeof(long) + msgsz
+ * bytes.  Place the buffer right in front of an unreadable page: a text
+ * that runs into it is EFAULT, and a message that ends exactly at the
+ * boundary is sent.  This holds for any msgsz, including 0, where only
+ * the message type is read.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#define _GNU_SOURCE
+#include <assert.h>
+#include <errno.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/ipc.h>
+#include <sys/mman.h>
+#include <sys/msg.h>
+#include <unistd.h>
+
+#define TEXT_LEN 16
+
+/* A multiple of any page size, so the boundary is a page boundary. */
+#define REGION_SIZE (1024 * 1024)
+
+/* Put a message with @avail readable text bytes at the end of the region. */
+static long send_at_end(int q, char *end, size_t avail, size_t msgsz)
+{
+    long mtype = 1;
+    char *buf = end - sizeof(long) - avail;
+
+    memcpy(buf, &mtype, sizeof(mtype));
+    memset(buf + sizeof(long), 'x', avail);
+    errno = 0;
+    return msgsnd(q, buf, msgsz, IPC_NOWAIT);
+}
+
+int main(void)
+{
+    char *map = mmap(NULL, 2 * REGION_SIZE, PROT_READ | PROT_WRITE,
+                     MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+    char *end = map + REGION_SIZE;
+    int q;
+
+    assert(map != MAP_FAILED);
+    assert(mprotect(end, REGION_SIZE, PROT_NONE) == 0);
+
+    q = msgget(IPC_PRIVATE, 0600);
+    if (q < 0) {
+        /* SysV IPC is not available here. */
+        return EXIT_SUCCESS;
+    }
+
+    /* The whole text is readable. */
+    assert(send_at_end(q, end, TEXT_LEN, TEXT_LEN) == 0);
+
+    /* The text runs into the unreadable page. */
+    assert(send_at_end(q, end, TEXT_LEN, TEXT_LEN * 4) == -1);
+    assert(errno == EFAULT);
+
+    /* An empty text needs only the message type to be readable. */
+    assert(send_at_end(q, end, 0, 0) == 0);
+
+    msgctl(q, IPC_RMID, NULL);
+    return EXIT_SUCCESS;
+}
diff --git a/tests/tcg/multiarch/meson.build b/tests/tcg/multiarch/meson.build
index ed542e4866..bb2079dc0f 100644
--- a/tests/tcg/multiarch/meson.build
+++ b/tests/tcg/multiarch/meson.build
@@ -57,6 +57,7 @@ tests += {
 # Linux tests
 tests += {
   multiarch/'linux/linux-madvise.c': {},
+  multiarch/'linux/linux-msgsnd-range.c': {},
   multiarch/'linux/linux-null-buffer.c': {},
   multiarch/'linux/linux-shmat-maps.c': {},
   multiarch/'linux/linux-shmat-null.c': {},
-- 
2.54.0


