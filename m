Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA5AB606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 03:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6tl7LUM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf84F-0001kv-JK; Sat, 19 Dec 2026 22:58:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xf84D-0001YK-Hz
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:58:37 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xf84B-0007eL-Kt
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:58:37 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A234044666;
 Sun, 20 Dec 2026 03:58:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4F6D1F000D9;
 Sun, 20 Dec 2026 03:58:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797739114;
 bh=wT/ESXGTLIbCyJJEr80ntrp1rlPzj4UG5NrzX7Xn6vk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=R6tl7LUMLBxqFBfGmQdpEfjYxassO36R/bw9hvobNk3+OtZS+hdVuQAjLeHZ3jTA4
 dXVfVgEV9as8XYRe3apNay8v3vFn7JVn3UznGtk7+nmchptvhdfBFhkbyFdkbiAzFy
 pCHKNS/mVY42LejJN7+n27kPqxiirBmzgoxtz/Dz3fz5+UV+vZy9+COmCjaKlIuMeK
 cidjI3IhX/m19boN/8/wLWVOqtVZVf11nKCH5H5UEHkb3bb24aw022Q8Ty9y+8YoK5
 /pd3MbygxwsGpVzvqOLUlY7AqPL3y8Vu0YbM7Mbkz4oM1M6xGccnVf6OKMqb8aRbAC
 5dhwZRe6A9qCg==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@gmx.de>
Subject: [PULL v2 17/18] linux-user: convert si_signo in
 target_to_host_siginfo()
Date: Sun, 20 Dec 2026 04:58:07 +0100
Message-ID: <20261220035808.3555-18-deller@kernel.org>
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

pidfd_send_signal() converts the signal argument but
target_to_host_siginfo() copies the guest's si_signo as is.  On targets
whose signal numbers differ from the host's (RT signals, MIPS) the
kernel finds sig != si_signo and fails with EINVAL before delivering the
signal.

Convert si_signo in target_to_host_siginfo().  rt_sigqueueinfo() and
rt_tgsigqueueinfo() are unaffected: the kernel overwrites si_signo for
them.

Fixes: cc054c6f139c ("linux-user: Add pidfd_open(), pidfd_send_signal() and pidfd_getfd() syscalls")
AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 linux-user/signal.c                           |  8 +-
 .../tcg/multiarch/linux/linux-pidfd-siginfo.c | 80 +++++++++++++++++++
 tests/tcg/multiarch/meson.build               |  1 +
 3 files changed, 87 insertions(+), 2 deletions(-)
 create mode 100644 tests/tcg/multiarch/linux/linux-pidfd-siginfo.c

diff --git a/linux-user/signal.c b/linux-user/signal.c
index cabcc2bb28..247f5fd363 100644
--- a/linux-user/signal.c
+++ b/linux-user/signal.c
@@ -488,12 +488,16 @@ void host_to_target_siginfo(target_siginfo_t *tinfo, const siginfo_t *info)
 /* XXX: find a solution for 64 bit (additional malloced data is needed) */
 void target_to_host_siginfo(siginfo_t *info, const target_siginfo_t *tinfo)
 {
-    /* This conversion is used only for the rt_sigqueueinfo syscall,
-     * and so we know that the _rt fields are the valid ones.
+    /*
+     * This conversion is used for the rt_sigqueueinfo, rt_tgsigqueueinfo
+     * and pidfd_send_signal syscalls, and so we know that the _rt fields
+     * are the valid ones.  The first two let the kernel overwrite si_signo,
+     * but pidfd_send_signal requires it to match the signal argument.
      */
     abi_ulong sival_ptr;
 
     __get_user(info->si_signo, &tinfo->si_signo);
+    info->si_signo = target_to_host_signal(info->si_signo);
     __get_user(info->si_errno, &tinfo->si_errno);
     __get_user(info->si_code, &tinfo->si_code);
     __get_user(info->si_pid, &tinfo->_sifields._rt._pid);
diff --git a/tests/tcg/multiarch/linux/linux-pidfd-siginfo.c b/tests/tcg/multiarch/linux/linux-pidfd-siginfo.c
new file mode 100644
index 0000000000..4a317f8c4d
--- /dev/null
+++ b/tests/tcg/multiarch/linux/linux-pidfd-siginfo.c
@@ -0,0 +1,80 @@
+/*
+ * pidfd_send_signal() with a siginfo must accept the guest signal numbers.
+ *
+ * The kernel rejects the call with EINVAL unless si_signo matches the signal
+ * number, so the siginfo has to carry the host number of a signal that QEMU
+ * renumbers, such as SIGRTMIN, just like the signal argument does.  A
+ * si_signo that differs from the signal must still be rejected.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#define _GNU_SOURCE
+#include <assert.h>
+#include <errno.h>
+#include <signal.h>
+#include <stdio.h>
+#include <string.h>
+#include <sys/syscall.h>
+#include <time.h>
+#include <unistd.h>
+
+#if defined(SYS_pidfd_open) && defined(SYS_pidfd_send_signal)
+
+static int send_signal(int pidfd, int sig, int si_signo)
+{
+    siginfo_t si;
+
+    memset(&si, 0, sizeof(si));
+    si.si_signo = si_signo;
+    si.si_code = SI_QUEUE;
+    si.si_value.sival_int = 42;
+    return syscall(SYS_pidfd_send_signal, pidfd, sig, &si, 0);
+}
+
+static void check_delivery(int pidfd, int sig)
+{
+    sigset_t set;
+    siginfo_t si;
+    struct timespec none = { 0, 0 };
+
+    sigemptyset(&set);
+    sigaddset(&set, sig);
+    assert(sigprocmask(SIG_BLOCK, &set, NULL) == 0);
+
+    assert(send_signal(pidfd, sig, sig) == 0);
+
+    /* The signal is already pending, so no time needs to pass. */
+    memset(&si, 0, sizeof(si));
+    assert(sigtimedwait(&set, &si, &none) == sig);
+    assert(si.si_signo == sig);
+    assert(si.si_code == SI_QUEUE);
+    assert(si.si_value.sival_int == 42);
+}
+
+int main(void)
+{
+    int pidfd = syscall(SYS_pidfd_open, getpid(), 0);
+
+    if (pidfd < 0) {
+        /* Too old a kernel, or pidfds are not available. */
+        printf("pidfd_open: %s, skipping\n", strerror(errno));
+        return 0;
+    }
+
+    check_delivery(pidfd, SIGUSR1);
+    check_delivery(pidfd, SIGRTMIN);
+
+    /* A siginfo that names another signal is still an error. */
+    errno = 0;
+    assert(send_signal(pidfd, SIGUSR1, SIGUSR2) == -1 && errno == EINVAL);
+    return 0;
+}
+
+#else
+
+int main(void)
+{
+    return 0;
+}
+
+#endif
diff --git a/tests/tcg/multiarch/meson.build b/tests/tcg/multiarch/meson.build
index 8fbdb025b0..0f03a06273 100644
--- a/tests/tcg/multiarch/meson.build
+++ b/tests/tcg/multiarch/meson.build
@@ -61,6 +61,7 @@ tests += {
   multiarch/'linux/linux-madvise.c': {},
   multiarch/'linux/linux-msgsnd-range.c': {},
   multiarch/'linux/linux-null-buffer.c': {},
+  multiarch/'linux/linux-pidfd-siginfo.c': {},
   multiarch/'linux/linux-shmat-maps.c': {},
   multiarch/'linux/linux-shmat-null.c': {},
   multiarch/'linux/linux-sigrtminmax.c': {},
-- 
2.54.0


