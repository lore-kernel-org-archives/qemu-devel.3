Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD57606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 03:59:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqB9tisv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf842-0000u1-BX; Sat, 19 Dec 2026 22:58:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xf840-0000t8-BB
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:58:24 -0500
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xf83y-0006dv-Iy
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:58:24 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 75FED601D3;
 Sun, 20 Dec 2026 03:58:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AA1E1F000D9;
 Sun, 20 Dec 2026 03:58:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797739101;
 bh=u5Tuj/FbM8FNHNY1lZwTV+52gapPXT0yEKj/mY9hKl4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=gqB9tisvrja7K1SAn1/obguUHSx8yUSQeZVLoP/bTzJkd1gAYBdbRhiSPgeyB8cKe
 s11928xu1RTf0RuHWSxFTH0C8MM4iIyxcL57x/ltpiHtmLmj2jXGa59oG+Xl0Inw3q
 TVkYgcajxHwDNhJctF/2vY5c/wMUwf7r3cZgfRJQYGK8iHGYfp1jmlhrEjV3MPJvQv
 zWINpUwVgfBK37hQrUMlyCROGMWzqhHEz1KRauZqUF1srHRMltP2elybQ9vI9Q6Ufc
 e7CO4cdNt6xMIWXiCdBvlPiMh/UVr4UExUO7STwk05vwwRzrKARDey7EOF62ngBA6J
 erp+E/l3GHtKQ==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@gmx.de>
Subject: [PULL v2 07/18] linux-user: return the timeout from
 getsockopt(SO_RCVTIMEO, SO_SNDTIMEO)
Date: Sun, 20 Dec 2026 04:57:57 +0100
Message-ID: <20261220035808.3555-8-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220035808.3555-1-deller@kernel.org>
References: <20261220035808.3555-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2600:3c04:e001:324:0:1991:8:25;
 envelope-from=deller@kernel.org; helo=tor.source.kernel.org
X-Spam_score_int: -56
X-Spam_score: -5.7
X-Spam_bar: -----
X-Spam_report: (-5.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.272,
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: TAKANO Mitsuhiro <takano32@gmail.com>

do_getsockopt()'s get_timeout: label zeroes the length it hands back as
soon as the destination address is non-NULL:

    /* special case: destination address is NULL, return 0 */
    if (optval_addr) {
        len = 0;
    }

The condition is inverted, so an ordinary getsockopt(SO_RCVTIMEO) call
succeeds with optlen 0 and leaves the caller's timeval untouched.  Drop
the block: the host getsockopt() has already produced the timeval and
the length that goes with it.

Fixes: 08dc3e240fc0 ("linux-user: Allow getsockopt() with NULL optval address")
Cc: qemu-stable@nongnu.org
AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 linux-user/syscall.c                          |  4 ----
 tests/tcg/multiarch/linux/linux-null-buffer.c | 17 +++++++++++++++++
 tests/tcg/multiarch/linux/linux-test.c        | 19 +++++++++++++++++++
 3 files changed, 36 insertions(+), 4 deletions(-)

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index 7023ea9f9f..25ab832117 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -2664,10 +2664,6 @@ get_timeout:
             if (ret < 0) {
                 return ret;
             }
-            /* special case: destination address is NULL, return 0 */
-            if (optval_addr) {
-                len = 0;
-            }
             if (len == sizeof(struct target__kernel_sock_timeval)) {
                 if (copy_to_user_timeval64(optval_addr, &tv)) {
                     return -TARGET_EFAULT;
diff --git a/tests/tcg/multiarch/linux/linux-null-buffer.c b/tests/tcg/multiarch/linux/linux-null-buffer.c
index b099803c57..75c4623ab5 100644
--- a/tests/tcg/multiarch/linux/linux-null-buffer.c
+++ b/tests/tcg/multiarch/linux/linux-null-buffer.c
@@ -11,6 +11,9 @@
  * and copies the result out itself, so it would follow the NULL pointer
  * before the kernel's answer could be seen.
  *
+ * getsockopt() of a timeout option follows the same rule: a NULL buffer
+ * with a zero length succeeds, one with room for a timeval is EFAULT.
+ *
  * SPDX-License-Identifier: GPL-2.0-or-later
  */
 #define _GNU_SOURCE
@@ -18,6 +21,7 @@
 #include <errno.h>
 #include <stdlib.h>
 #include <sys/random.h>
+#include <sys/socket.h>
 #include <sys/syscall.h>
 #include <sys/sysinfo.h>
 #include <sys/time.h>
@@ -28,6 +32,8 @@ int main(void)
     char buf[8];
     struct itimerval it;
     struct sysinfo si;
+    int fds[2];
+    socklen_t len;
 
     /* A zero-length request is not rejected for a NULL buffer. */
     errno = 0;
@@ -39,6 +45,17 @@ int main(void)
     errno = 0;
     assert(syscall(SYS_getitimer, ITIMER_REAL, NULL) == -1 && errno == EFAULT);
 
+    assert(socketpair(AF_UNIX, SOCK_STREAM, 0, fds) == 0);
+    len = 0;
+    assert(syscall(SYS_getsockopt, fds[0], SOL_SOCKET, SO_RCVTIMEO,
+                   NULL, &len) == 0);
+    len = sizeof(struct timeval);
+    errno = 0;
+    assert(syscall(SYS_getsockopt, fds[0], SOL_SOCKET, SO_RCVTIMEO,
+                   NULL, &len) == -1 && errno == EFAULT);
+    close(fds[0]);
+    close(fds[1]);
+
     /* The ordinary calls still work. */
     assert(getrandom(buf, sizeof(buf), 0) == sizeof(buf));
     assert(sysinfo(&si) == 0);
diff --git a/tests/tcg/multiarch/linux/linux-test.c b/tests/tcg/multiarch/linux/linux-test.c
index 0fa3165602..5eec3111a3 100644
--- a/tests/tcg/multiarch/linux/linux-test.c
+++ b/tests/tcg/multiarch/linux/linux-test.c
@@ -295,6 +295,7 @@ static void test_socket(void)
     int server_fd, client_fd, fd, pid, ret, val;
     struct sockaddr_in sockaddr;
     struct sockaddr_in server_addr;
+    struct timeval tv;
     socklen_t len, socklen;
     uint16_t server_port;
     char buf[512];
@@ -312,6 +313,24 @@ static void test_socket(void)
     if (val != SOCK_STREAM)
         error("getsockopt");
 
+    /*
+     * A receive timeout must read back as it was set.  Use a separate
+     * socket, as accept() on server_fd would honour the timeout, and a
+     * whole number of seconds, as the kernel rounds the microseconds to
+     * jiffies.
+     */
+    fd = chk_error(socket(PF_INET, SOCK_STREAM, 0));
+    tv.tv_sec = 2;
+    tv.tv_usec = 0;
+    chk_error(setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &tv, sizeof(tv)));
+    memset(&tv, 0, sizeof(tv));
+    len = sizeof(tv);
+    chk_error(getsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &tv, &len));
+    if (len != sizeof(tv) || tv.tv_sec != 2 || tv.tv_usec != 0) {
+        error("getsockopt SO_RCVTIMEO");
+    }
+    chk_error(close(fd));
+
     pid = chk_error(fork());
     if (pid == 0) {
         client_fd = client_socket(server_port);
-- 
2.54.0


