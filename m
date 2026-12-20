Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3750606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 03:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwi/l+jy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf845-0000xz-Ue; Sat, 19 Dec 2026 22:58:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xf844-0000wP-8Y
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:58:28 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xf842-0006vf-95
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:58:27 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4C3AC44EB7;
 Sun, 20 Dec 2026 03:58:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E1701F000D9;
 Sun, 20 Dec 2026 03:58:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797739105;
 bh=CYDfmYNAtu8xGZIT7gcRvLaKdofSs0r+InlHia6wEvM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=gwi/l+jyB8INZkE65HPDXZohneupyQd2egMpiAghgQxlkJbpuNg+OnxlqV6GJMyos
 pTIAlcT+No7f9QvjFeC3tSQLNPmuiNS/6g1XxvAsZtk+lKAgNfp5z3dHwAyDt0/7Me
 1w0kp9NvvNzrd5We4fuMawW2UP7VoRG8XSUD/K5mk6V3cTNw3SXmncTGdGrdBrhxod
 IScFCg+FmFVgTaEc2benxtCwWAxaoimx6n2p7CSXhFPU7qTtj1mPln+wI17qF+OEWo
 bRCtv9Ysu6BacyB5x2rApF+cFDF/zCfrzbkDH6REVLIEnU5A/OdnRWYVdWtxrd6U33
 RN/+xEfVhT8/g==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@gmx.de>
Subject: [PULL v2 10/18] linux-user: lock msgsz bytes of the message in msgsnd
Date: Sun, 20 Dec 2026 04:58:00 +0100
Message-ID: <20261220035808.3555-11-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220035808.3555-1-deller@kernel.org>
References: <20261220035808.3555-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.234.252.31; envelope-from=deller@kernel.org;
 helo=sea.source.kernel.org
X-Spam_score_int: -33
X-Spam_score: -3.4
X-Spam_bar: ---
X-Spam_report: (-3.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.272,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


