Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842CA606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JiQiRvsp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTtV-0003KZ-Dm; Tue, 15 Dec 2026 09:52:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTtB-0003CD-IH
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:52:28 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTt9-0006XN-Kz
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:52:25 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8e0bcaeed37so630298b3a.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797346341; x=1797951141; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=nLvHQoI7BhmT1ObS4RkoHRCA9PUMi4z/lFf3E1Hs0XQ=;
 b=JiQiRvspcRuLkqr499YpBVVn5pPZSz8qU9KDiS57mMXtdTfLnCP1NWD8aTdCOrDQpT
 hPxjyuQTy8QZMNoAhBBIpN+RkUM6WGrOFrCIaXrkmrbxtZh+AEEXSjgq2h1ol90FkM3K
 ZZ5swj3/8zgHvG4XWlafDnSJjpe7M+QEE8TX92EODGOKFbOFO32nuS4dXOZSLU9rBNvx
 SGTdnJGquDPwkqsCfZ+XTe4i8BmGblLNyllPOo28YqL5uWse/Ym9N+I+VYYofjI4Cf4C
 Vf54noFUkSlDagGsM4ZxIH0XTBJVgApSoJHHPL2bnCfL1U1ePlSN9LC6/bgcZhCLLYgc
 yzbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346341; x=1797951141;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nLvHQoI7BhmT1ObS4RkoHRCA9PUMi4z/lFf3E1Hs0XQ=;
 b=2N/fHskBxZma6Dk/zBRCQAL943tBhMMDhMb1L1Cjhno9ppiecf4AkFjlxn7n00pDxp
 Hvn3pJ7HBea18XSc0D8gH+p4ppCem6uDVA9+IzcwxCG7IOOGAtf/N5yooK370FanL91g
 g0jwEYVjt7PEwrm6ljGdQePy28NWFW/BRtswS/eSSwP3n4IYsBNJns2XeAgngRv3XWe/
 zfhnBuf3m8P1ZhUZ0p68ouwB3kE7l8ny24NytTojk6hMvdnH0nGgYqilwXHtSiukCY0T
 LB0VmvLDeeZI4uqA+Hn5h6LBdCwa7TYSI6WUTl+o956jk7kj6aWJpXJUvoWQdM7QtUMX
 JLXg==
X-Gm-Message-State: AB4q+uHI3S1/8pfeYynHfuHrC4Im30D8Fu49haPSSmRbmvRCuIIFkLD9
 qcO7DgVfjw8ObgVshTAhH3aFWtScmeIKiDB33XReKmofx6iA2mCJZGqWyNiECQ==
X-Gm-Gg: AZFdTZcEiBJepw/KNf9b9myTiu1Kj7LlrQaNfHiq9LoCFO95/55nbG4VYHazcvLbwZG
 wsaMeL+XxLlB4pSoBv3YWJzM6lhzDgku+wS9fweUEloDC60S9iGWutkcBD/EWZs/fieazw6stds
 HQr8bD2vkhn8qUEEjvZ2d7CGJRVxJhquM1VoJDJxqePN+kCGveyCcyAGfVEgDjCgASZJb1OAno0
 GlZWtPc1TKp+IKLyb68HO3dgWr+z+GJmcu1yWXgXbCvo1uuVpKEJJ1uuS9HhUoTmD6V4x1ZRhLa
 Hcp7XTc7ymF2HFX2LBYY0agh4IMFqDS6aA206VMdQaZU0r4x6qBwRzz3Sha43aXhDT7pixp5H9Z
 hyMu3riSlCmNFQOC6sYajANC0ulmVeGjrX2z9Ukr0RUkMPw/XWrWduIRFgxoyoJYXzFdc1Vweeg
 8zhbeQR9C6+ztE1Msu5yj50LubdUmOI8b1PMkOvgS1D3ghYi1RdAsrSHkFg6sTnWVyNi9B7kriQ
 Vl+svRDMSyS653mwU6SSn5xhPcHI5XwlF+sGipgt4OSZm+B2zBiO+j58j7rLTVwkp71AtvFiBLB
 Jn3x/ClV78XwTD1cyOVGm5ysUWrOmOrsSdYqqx4Fvg==
X-Received: by 2002:a17:90b:558b:b0:3b4:1b37:ac89 with SMTP id
 98e67ed59e1d1-3b8e9fd4f9emr8275827a91.34.1797346341071; 
 Tue, 15 Dec 2026 06:52:21 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a59fe6esm2295299b3a.49.2026.12.15.06.52.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 06:52:20 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH] linux-user: lock msgsz bytes of the message in msgsnd
Date: Tue, 15 Dec 2026 14:52:17 +0000
Message-ID: <20261215145218.1164385-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=takano32@gmail.com; helo=mail-pf1-x42d.google.com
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

do_msgsnd() locks the target struct msgbuf with lock_user_struct(), which
covers the mtype only, and then copies msgsz bytes out of the text that
follows it.  When the text crosses into an unmapped page the copy reads
past the locked region and QEMU dies with an internal SIGSEGV.

Lock sizeof(abi_long) + msgsz bytes with lock_user(), the range the
kernel reads in load_msg().

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/syscall.c                          |  8 ++-
 .../tcg/multiarch/linux/linux-msgsnd-range.c  | 68 +++++++++++++++++++
 tests/tcg/multiarch/meson.build               |  1 +
 3 files changed, 74 insertions(+), 3 deletions(-)
 create mode 100644 tests/tcg/multiarch/linux/linux-msgsnd-range.c

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index d2a6cfb4547..c17306d9fe5 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -4366,11 +4366,13 @@ static inline abi_long do_msgsnd(int msqid, abi_long msgp,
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
@@ -4391,7 +4393,7 @@ static inline abi_long do_msgsnd(int msqid, abi_long msgp,
     }
 #endif
     g_free(host_mb);
-    unlock_user_struct(target_mb, msgp, 0);
+    unlock_user(target_mb, msgp, 0);
 
     return ret;
 }
diff --git a/tests/tcg/multiarch/linux/linux-msgsnd-range.c b/tests/tcg/multiarch/linux/linux-msgsnd-range.c
new file mode 100644
index 00000000000..498b79ad0fa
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
index 8f2f57d9ab4..d451051f6d1 100644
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

base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
-- 
2.53.0


