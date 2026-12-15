Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE187606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHBgeWsI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTq3-0001N2-6g; Tue, 15 Dec 2026 09:49:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTq0-0001Hj-7K
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:49:08 -0500
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTpy-0000WW-9N
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:49:07 -0500
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8a4c72951b8so490526b3a.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797346144; x=1797950944; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4do93nTiXar7eMwnpPDf6iPoSsxnIVVRX0SGl4QXGQI=;
 b=ZHBgeWsIhmcOmClra7+5xmsyVDxen4Hwurbp59i+I5HeL1HoEPT+oVMRuCL/5a1u6q
 xFa1dBK8GOChTiGORcUvj907v2MmaRpzVuPpnlVoLmmj88SJPeU0kQ5ni27Nnh5g1X21
 bOkeEbQi8bI2UiIdvtOfnt8DcZLchgO6E9GBlROYcYiL+T33APwA5+O8ZmH3o9Oeqguu
 y8sIdqRsjMb1d/95jbTG9/oRG0ogF/Yj7PktwSNIgqIyCu0uROO08h5ZAhkypvU8H1cP
 irVAsZIqOU2qE+9qQ3bv06thyAPbhfrxtmcQ/sFJEUNhzmffApaiA0N7wmlh9q1h1I82
 nEgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346144; x=1797950944;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4do93nTiXar7eMwnpPDf6iPoSsxnIVVRX0SGl4QXGQI=;
 b=ZO061RfFs87GuzG2GSXV4RFCtc99Welbqu9CoEEYtmDaVroDDv0VbEgfd4vFfE2ZIb
 I2rJokR51bPfv3h5lOvl97ST4yTThTu8xscWSxb2wmL1q+mHc33igB10pjHG1KgarV7O
 ZM0Xr9bCb/Ui7uL990F3VRGqtWjWo42Eo6uTIZA7oDEsrbehd4OgL4L20/vyn0PcMeWa
 RLpj61bFxh4qkDN/UwUX0NWreWvsVrLnk/R+PDAn2fmdT0H5iQheUkEjPJ0mc5jZLsuu
 rMz8DoOCu7//MZ7c+E9sX/Qgn9+3QLqWws9tix/U625ny4V/+nLXfn+8XafyX/qm7nzT
 irsA==
X-Gm-Message-State: AB4q+uEEeIf/8RbZcLGtZPRB9eOb++YGnJ871GwSmBgu4kQd2fv4W3mi
 aUhyozH7DWXAWzQwzV2FDel+ClnrVnagrB883sNuvrt4+19B6tOO+zzGI0fpE0D3E74=
X-Gm-Gg: AZFdTZdN/Qv/6pQeylEOIPjFhKBHo7cr6jdR4EqM/xXQjk+hp1AvSXYBsFVjvqzBw6N
 HeNeS4b3pE4bQBU43cvlgX0Z9DCLbYoFC093hU5ch/FSZUhkGdBpUtBvUeKojP2Oo/z8pjHXXr1
 RCYQTuiDdbuktj99G2jt1cxhlkuDQ7mbUIAYd4cfmPsTaa7DDogxzxD36kYHnj2XWHbKByof3Sq
 ntD84Jsi/PJFYQCgC9nWeOZpGP0JoxCxR80ahJzSlna3TDt8ABhmmrAeK9w9AvnXUkNYHperVax
 AInHH7IWmcvoTUsGJwR/0nHHjcDt1UarzONCDQp+pvggTOBQWFrXmV8EFSuXXGXlrQaZKO2JfyH
 nm2xdm1ToOjGLfBKkL2oRcs7st5RGlUNxZe7qi1j5gcRhKnbEPpNOkOrhzxQNatDhv9jG0KS9Q9
 c+mRQQlIX49azDrWhXDO6rQZcqgsIV6JE5DEhEYF3YQjCcYvKRdXNZjrwfxqja2iRncifvvZ20f
 yBS3bvA0SJSNWuz3rGKNn/GkBxZqQlxYLJT0jDRFbpvx29wajv2Cq5yRO6WLRd307ufapsUDNff
 DHifSiQcPRoEdShqTpGqI+yVtiqrRrUp+psWm9+HsA==
X-Received: by 2002:a05:6a00:2342:b0:8b5:a10a:a3d8 with SMTP id
 d2e1a72fcca58-8e9ea8bbd9fmr8996324b3a.53.1797346143936; 
 Tue, 15 Dec 2026 06:49:03 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7608bf89sm2386136b3a.1.2026.12.15.06.49.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 06:49:03 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 qemu-stable@nongnu.org
Subject: [PATCH] linux-user: return the timeout from getsockopt(SO_RCVTIMEO,
 SO_SNDTIMEO)
Date: Tue, 15 Dec 2026 14:48:59 +0000
Message-ID: <20261215144859.1160581-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42e;
 envelope-from=takano32@gmail.com; helo=mail-pf1-x42e.google.com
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
---
 linux-user/syscall.c                          |  4 ----
 tests/tcg/multiarch/linux/linux-null-buffer.c | 17 +++++++++++++++++
 tests/tcg/multiarch/linux/linux-test.c        | 19 +++++++++++++++++++
 3 files changed, 36 insertions(+), 4 deletions(-)

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index d2a6cfb4547..31c28a8e6ac 100644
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
index b099803c574..75c4623ab50 100644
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
index 0fa3165602f..5eec3111a3a 100644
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

base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
-- 
2.53.0


