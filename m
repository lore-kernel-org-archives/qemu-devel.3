Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74AB606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 05:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=guc/REWv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf9Q4-0002s8-Ss; Sun, 20 Dec 2026 00:25:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xf9Py-0002pi-L4
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 00:25:10 -0500
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xf9Pw-0006YN-1W
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 00:25:10 -0500
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8b2382bf051so1523322b3a.3
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 21:25:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797744307; x=1798349107; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9MtdcnbtJQSzndexrZW5CitbPAXWq1r+cAcNXR1pLbo=;
 b=guc/REWvQgpj8E99J8UgBxRyZzy9i/Isl+rxxxLFzavz4VnIR+IVE9JfrT+JYxAnY/
 QoxC6KZmCjzXqChQDuQstQhUnGbMB7cGi9yCmqE+B83alt+pnUj6iUTFYtDlfzn/k+eh
 cebXO2fgpj/NbG2jH8hkMTBeenBhQVHzVWL/Sz54V633SLsUoqfU13amXeYo/DdreCd+
 fxQOGd4uKKGONm0mGeOaGWfW8DORtwr1JIxEqzSP1u95xhOHwxpnbJvQvkMf+M+Aop6w
 S7NlGsuN9qpvoZtLjEOOqmva8Ll+cGzdYZSugW13pfgmCCrawoFibdHZJGQjVUerdqy0
 n+iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797744307; x=1798349107;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9MtdcnbtJQSzndexrZW5CitbPAXWq1r+cAcNXR1pLbo=;
 b=uoTAlS5JTonj7iCmReHNZ3ad9jHBk2MVfWthrQhv+sWXwv4Uj4CgHkPtuNNZRLnmr2
 Q/bbhXsCKxeTANz7cL6vH9TuYMKHzCptl6tOByyMnE5rUlYUzkFBqOdh/9zyZSP0gSw9
 Min9YnnnEXNddXZd9XCB2KCoo1uIEBTPAsBJBnoDZYhyR/CpCYT7B2L+tFN4wgs4URX+
 qScEx2b4BpHQXuj+VPj1j54v7I6OHJJqT3G2NDju1tC2aNR2hhfRR44N6eXMGEd605k6
 F/1f3Z74LH6ld5OSXLv2KS0q4iO3Yu/By7cPMyyom71ebMDsmgz+gFxxkNQWdgPlGMGj
 7kbw==
X-Gm-Message-State: AB4q+uFcWi2zvsTCuaYQps8pPVQydpRkQISUjgJUafqT/ekQF3HRHhNf
 lGrIWhIb1g1il+NzQ9fmZCvvs7/E9D9jhNgW9uNW4pRhWLvcfvfDiL/vthtajsiW
X-Gm-Gg: AZFdTZd3xCMp6EH4DGJFz+Jv+UUUbBwEHqnSYxKRIPJkHPgMEXhR6exe7mGbzbvs04O
 MDipbevrabi6NzLMX1SPBS1GyDJSES1WKNr7U+qesC6Ke8G36OuBAlg4dDjIsvWSUX7fCrh7xe+
 0CItpU6oyuSaMz+ZIm4qpeB50trhOqwq9eutjhH3SbfBsC9Eq5k30V1udWYOtr/oKh4nYHEw6hH
 sYQc+YukEW2VHIWMDIF9c9vIJOtImu2x9dAjXk59Cil6L04biMnNGKcM43aw05o7SmkM5Jgo/su
 /Tf/CNb28fe7aMQRIKm20/nDNh2QBqSfz7AU7JvI+hRuKSeu06In0Al8N0+OwL+t56rzDfqyKEW
 57PVp+Uvd2elrIzD+BuJ789JHav2cjnKheg2zXCbHigBmjnRMEmzsV066ye02SaB4OtYpoSPyoV
 3YSk4zUq0a2s7FXUO8+KBDQGgCYmxjKs0wgmyBpeh29j59JZkvaTsawfk/Iw7+2y9YbCIAysCF/
 kEUcAdKa3ugobZuFSrSmzZHJYWBiHkYuJDw0/rizFZMDlT0w+g6xm/pk31V+pNB1RaxSr1ri8mA
 MyJSGK1K0jpLARi4J7iVdmOFLTi3/9ouAkumawqd1g==
X-Received: by 2002:a17:90b:2792:b0:3bb:7591:4a9a with SMTP id
 98e67ed59e1d1-3bb75914b46mr420628a91.33.1797744306494; 
 Sat, 19 Dec 2026 21:25:06 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9c41db686sm3616504a91.10.2026.12.19.21.25.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 21:25:06 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH 1/3] linux-user: reject an oversized address in bind,
 connect and sendto
Date: Sun, 20 Dec 2026 14:24:59 +0900
Message-ID: <20261220052502.92501-2-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220052502.92501-1-takano32@gmail.com>
References: <20261220052502.92501-1-takano32@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::436;
 envelope-from=takano32@gmail.com; helo=mail-pf1-x436.google.com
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

do_bind(), do_connect() and do_sendto() allocate the guest's addrlen
bytes on the stack with alloca(), so a large addrlen overruns the
stack and crashes QEMU.  The kernel rejects an address longer than
struct sockaddr_storage with EINVAL in move_addr_to_kernel(); do the
same before the allocation.

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/syscall.c                         |  8 +++-
 tests/tcg/multiarch/linux/linux-socket-len.c | 40 ++++++++++++++++++++
 tests/tcg/multiarch/meson.build              |  1 +
 3 files changed, 47 insertions(+), 2 deletions(-)
 create mode 100644 tests/tcg/multiarch/linux/linux-socket-len.c

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index d2a6cfb4547..48af15e27c5 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -3303,7 +3303,7 @@ static abi_long do_bind(int sockfd, abi_ulong target_addr,
     void *addr;
     abi_long ret;
 
-    if ((int)addrlen < 0) {
+    if (addrlen > sizeof(struct sockaddr_storage)) {
         return -TARGET_EINVAL;
     }
 
@@ -3323,7 +3323,7 @@ static abi_long do_connect(int sockfd, abi_ulong target_addr,
     void *addr;
     abi_long ret;
 
-    if ((int)addrlen < 0) {
+    if (addrlen > sizeof(struct sockaddr_storage)) {
         return -TARGET_EINVAL;
     }
 
@@ -3674,6 +3674,10 @@ static abi_long do_sendto(int fd, abi_ulong msg, size_t len, int flags,
         }
     }
     if (target_addr) {
+        if (addrlen > sizeof(struct sockaddr_storage)) {
+            ret = -TARGET_EINVAL;
+            goto fail;
+        }
         addr = alloca(addrlen+1);
         ret = target_to_host_sockaddr(fd, addr, target_addr, addrlen);
         if (ret) {
diff --git a/tests/tcg/multiarch/linux/linux-socket-len.c b/tests/tcg/multiarch/linux/linux-socket-len.c
new file mode 100644
index 00000000000..adf065bac6e
--- /dev/null
+++ b/tests/tcg/multiarch/linux/linux-socket-len.c
@@ -0,0 +1,40 @@
+/*
+ * Test socket calls with very large address and control lengths.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#include <assert.h>
+#include <errno.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/socket.h>
+#include <sys/un.h>
+#include <unistd.h>
+
+#define BIG_LEN 0x7fffffff
+
+static void test_addr_len(int fd)
+{
+    struct sockaddr_un addr;
+
+    memset(&addr, 0, sizeof(addr));
+    addr.sun_family = AF_UNIX;
+    assert(bind(fd, (struct sockaddr *)&addr, BIG_LEN) == -1);
+    assert(errno == EINVAL);
+    assert(connect(fd, (struct sockaddr *)&addr, BIG_LEN) == -1);
+    assert(errno == EINVAL);
+    assert(sendto(fd, "x", 1, MSG_DONTWAIT,
+                  (struct sockaddr *)&addr, BIG_LEN) == -1);
+    assert(errno == EINVAL);
+}
+
+int main(void)
+{
+    int sv[2];
+
+    assert(socketpair(AF_UNIX, SOCK_DGRAM, 0, sv) == 0);
+    test_addr_len(sv[0]);
+    close(sv[0]);
+    close(sv[1]);
+    return EXIT_SUCCESS;
+}
diff --git a/tests/tcg/multiarch/meson.build b/tests/tcg/multiarch/meson.build
index 8f2f57d9ab4..030185f29c7 100644
--- a/tests/tcg/multiarch/meson.build
+++ b/tests/tcg/multiarch/meson.build
@@ -61,6 +61,7 @@ tests += {
   multiarch/'linux/linux-shmat-maps.c': {},
   multiarch/'linux/linux-shmat-null.c': {},
   multiarch/'linux/linux-sigrtminmax.c': {},
+  multiarch/'linux/linux-socket-len.c': {},
   multiarch/'linux/linux-test.c': {},
   multiarch/'linux/test-vma.c': {},
 }
-- 
2.53.0


