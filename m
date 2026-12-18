Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21FAA606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 22:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TWpPi5KX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeglI-0005Rj-D5; Fri, 18 Dec 2026 17:49:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>)
 id 1xegky-0005Lq-Mh; Fri, 18 Dec 2026 17:48:58 -0500
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>)
 id 1xegkw-0004o8-Qi; Fri, 18 Dec 2026 17:48:56 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3826F4351A;
 Fri, 18 Dec 2026 22:48:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 597E51F000D9;
 Fri, 18 Dec 2026 22:48:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797634133;
 bh=u5Tuj/FbM8FNHNY1lZwTV+52gapPXT0yEKj/mY9hKl4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=TWpPi5KXZfhcXFRgBEJHOJ+PYxKt6rDKGaqyicl1vEqkaEAIe9Q3EoKEWJIPkfsDZ
 vYAoUFR2XVmJ1nmdy4JM9K+Wk1KqNUa+IogoQK9vhDbY23NJOwNWvHjUod5l2zuCvG
 6zNZfP5vzJourbwFn1e6sXpSfcNReFrlvuUUgJVzkubdNzL32daUHkDUIzDLsYerAZ
 M+sx4sGNWQAkplQcUZr7xXAvzF8xf9I/JRSNpj43FarQkvA5raas44qINbl2bh/QoH
 /YwuboDsMSysxK83FZPxDQFN98YXdDPwGDfKfkDoirlyXI594zUPk+lDpaV48AEifq
 y4A24Ih4Eujyw==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>,
 TAKANO Mitsuhiro <takano32@gmail.com>, qemu-stable@nongnu.org
Subject: [PULL 08/19] linux-user: return the timeout from
 getsockopt(SO_RCVTIMEO, SO_SNDTIMEO)
Date: Fri, 18 Dec 2026 23:48:21 +0100
Message-ID: <20261218224833.3097-9-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218224833.3097-1-deller@kernel.org>
References: <20261218224833.3097-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2600:3c0a:e001:78e:0:1991:8:25;
 envelope-from=deller@kernel.org; helo=sea.source.kernel.org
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


