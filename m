Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A5E606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F3VIUHhL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTzY-0001Br-Nv; Tue, 15 Dec 2026 09:59:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTzU-00013s-Aa
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:58:57 -0500
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTzS-0001uZ-5q
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:58:55 -0500
Received: by mail-pg1-x52e.google.com with SMTP id
 41be03b00d2f7-cc4aa18f9afso406665a12.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797346732; x=1797951532; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=2NS9pi8kq/pnotLqSczNwzF0C2TdpqQD+mqeYPH9fBg=;
 b=F3VIUHhL6tci/H+VO/TqadnEfgy3gY2KgE6zxRD93hGtjTu4ye6/yI7eSrW8gykzoG
 IIluDpgPycFk8AsqsaGXURq0DS6ed/ghPglNCtOQeq9VyAfdtg0+n5/DmdyyxdrZY/Q0
 LCxww8JH4dSqr4u06mncl9qB6ScuU6VUQybiqi5JoVUFHiiI3IOb4uUnCTQSyOgZt3B+
 HHyu5FbOQFbb6x2nrXW9rH7fMUfoAD0PxqoboxXE/dbFKfYSz+TP3N3Nrz5PI08kqC0f
 dgQY+vvgbmPQ1jTLyLckxma83KgnNrpZjDqClDhzxOWkIdRcgfmtvOmrQgFlOMSpWXva
 3dRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346732; x=1797951532;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2NS9pi8kq/pnotLqSczNwzF0C2TdpqQD+mqeYPH9fBg=;
 b=oo836zq3zEiQzFYxHyJ6pA4fDcYWyvkjd4N3bXZ3o3skdonhMJwovSxpjCN6dE4v+A
 5XuL0DEgwXEq2UrHCxmDQiAXThVNZ74COqyWXKeANW+hVkIEl+uxe2fu1lhBNSmf2tVD
 vY6ZAxXVbi/hJ6MxbQMx3TuWTEyw8O3OVwmUhQpqs6IJAvZDaFHioVicxgRqk7xFuV2P
 zxsyCrvsFdzHXT/uGMHykEbgHNl1WHJW8XtGxFQqnXMM3nFS1mxJHIfjbvCeXFyS8Fqi
 U4aZQr95FA9VyhuS9uU4q8busGvA2HCE6Wh41X5TLfIdi5DOqlDYik4lKAQNgaqN5k61
 bTqQ==
X-Gm-Message-State: AB4q+uFZWQmtviJhyVqHrb5UE0g78mtcAJkzz05WNeZ47kIkZocFT+Iy
 mnjYhBnOCvoTJBdu3dEUydNkCEpjgUc9tVuSWUHHLhhd6qlPosAS59262IORlbHt
X-Gm-Gg: AZFdTZcmlToLSEAgQvfWcXb8s2YB1SsHgr5bSafIFlyl0Fad8KfFHP4/Z++mR3xbpks
 DRtxfDD31W0ZwSfvS58DVhtyfTXvglX9kVwxnlu2WG58cTq0qis2LeIX33h2qf5Yi3ac37jnb5b
 SA0vsyNj7xWtoe64qEQ0iYoe+vCuqH79rl3Q3GjRD/eBACVwoEtiQu0eZyUAIU70rkXV9wjTG2r
 pNF4MEfjBK+6B5MxiekoJO19wXA3eC50YD0QYEyCRInjnafJHjRb2rL+vlPti1NTd19ZOV/rQGQ
 +CrqrdhSD3uJAVWNDka3+gAormj+9OE3BAbTWV6gOWhBrIIdmMddsGRUkexN/oZms6GIhzmfsDr
 /aiV9tT4EuKB0A4Ns9bqUkxWRqLd4HpBtLrdm7VnGc+phBEOTy6DCWOdjayKisLYjcZ+PEajRu2
 mNTlIOZ6olVa/oym6LUUVgnYTiOmOogkW/4MMrWfs3MoWHrutjQ5VFUdEHSSCJNuDJ6/NPqw3rs
 A7KvyK7KJ9j7hcgImkqkCJ82ZzZYpgZyMe8kTNl/EQuqraq4WgmKwKmoC99UJRRD6BCclJ3Jco3
 ImTnGl2ERYhe1ko7JGJkuSk71UPCkbH//HZVcRDeSg==
X-Received: by 2002:a05:6a20:a124:b0:3e0:d038:eb22 with SMTP id
 adf61e73a8af0-42340b2475bmr9219397637.17.1797346732163; 
 Tue, 15 Dec 2026 06:58:52 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce3c8436150sm2095836a12.9.2026.12.15.06.58.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 06:58:51 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH] linux-user: convert si_signo in target_to_host_siginfo()
Date: Tue, 15 Dec 2026 14:58:48 +0000
Message-ID: <20261215145848.1174178-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52e;
 envelope-from=takano32@gmail.com; helo=mail-pg1-x52e.google.com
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
---
 linux-user/signal.c                           |  8 +-
 .../tcg/multiarch/linux/linux-pidfd-siginfo.c | 80 +++++++++++++++++++
 tests/tcg/multiarch/meson.build               |  1 +
 3 files changed, 87 insertions(+), 2 deletions(-)
 create mode 100644 tests/tcg/multiarch/linux/linux-pidfd-siginfo.c

diff --git a/linux-user/signal.c b/linux-user/signal.c
index cabcc2bb288..247f5fd363d 100644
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
index 00000000000..4a317f8c4d0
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
index 8f2f57d9ab4..ba68a12d1ff 100644
--- a/tests/tcg/multiarch/meson.build
+++ b/tests/tcg/multiarch/meson.build
@@ -58,6 +58,7 @@ tests += {
 tests += {
   multiarch/'linux/linux-madvise.c': {},
   multiarch/'linux/linux-null-buffer.c': {},
+  multiarch/'linux/linux-pidfd-siginfo.c': {},
   multiarch/'linux/linux-shmat-maps.c': {},
   multiarch/'linux/linux-shmat-null.c': {},
   multiarch/'linux/linux-sigrtminmax.c': {},

base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
-- 
2.53.0


