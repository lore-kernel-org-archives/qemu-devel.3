Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EEA1606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 05:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WKj7/mCT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf9VO-0004dM-H8; Sun, 20 Dec 2026 00:30:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xf9VG-0004cw-Nj
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 00:30:40 -0500
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xf9VE-0000nz-Ni
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 00:30:38 -0500
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b9c1371301so247099a91.3
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 21:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797744635; x=1798349435; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Bso4EIj9Ly6rpV1zAJUSJM0heYK5W7Chi26Z0JwOi6E=;
 b=WKj7/mCTKkiakZRRZhmwhDACU0VUGW3GFEpEdU0zlpwh88f8sU7592a3KuIWz26nG1
 kLJI5yZ2+YWl+bNZwHvJqfrymBdb3P9jF5V+iGLDcZdStCdTEowckOYmahOweJEia6im
 j83lCLY7frsjL/uPnVv3a3pgzmXz50jygs3YOGO4WC36Bl5tpB7DF+NLy11tlLEor0+C
 e8aVTblwhhxs/oNZAmnDZ3LCu2PzX+qodrBeLMc4oMntINU3o61QOLS+1zhvwPWfxxtv
 iWZ5Jpi1zn7pNEqkv9sEI09UADFZnzd8ZDlUab+jpyhL8HH24a1mU6MVaodBaDXq6E5O
 Urgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797744635; x=1798349435;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Bso4EIj9Ly6rpV1zAJUSJM0heYK5W7Chi26Z0JwOi6E=;
 b=O14gwZS/GwValp+LRu4wtK7XA0qG8juV3cnBdNnlwH95jJc+v/FrtjApz0h+AdnBA0
 NSjXBeNTynfs+N1t8GeL0O0evD+2YTOTF1diKCamhZoJQUGN2NH3bgU46B/1wMrAy69T
 wYqzPKc24vxQsLhapv3h+FpwXuDE+As891T6L8up5etU2mbNLu2USU/fBNZwoXsyJ0Sj
 zoOtY6FSzVpXpKr8Laa9JN2m/hi0L5ppFObD8URz2BZ2HMAWNIJo6dOs0Su0K7p5x7t9
 KvZfhOGHjFk8WhfAzo/rWSuDVr8q8SnIvHypS4QDEsZbfgVOMpLgJ3TPEQXf1nkfgef7
 HPyg==
X-Gm-Message-State: AB4q+uGBsKNLn0N0UM9LqSalkykxOsNrqPKGjxMxuiyuEVYj9F/Tb80i
 tFOvN13UFm0Lkle/zpdm2TxFwZ2UbvnZXE1RD1E9XGOe24429EEjsujOenk+XVVY9a8=
X-Gm-Gg: AZFdTZeIYEi29Zh1xwsSp2l6lPB9eDRMnJNcUDFudR9MdYbTLKMkk0c/+4rU/aY+iwZ
 6CljflgbczPAtdfTgErVIEhpsBCOax+eJ6mzHlcdgqVJkI6wRZyTdVEldQomqNLRVJfiZ+zX8+x
 vJ4VS4c5kEXbTAyTPr8R3PrVu6vgNeyUAzR9ZVYoFfKgRE5WdFt+ae8n+xJPbOHXrLE9wEzfyUL
 tnpK7AQ2bysUgbSiSvXTmfdwO6/exsX7Nokd+vHWg6GZvHb8ZrlIvb8ik8F3HEYiTv6U6+BmTh7
 mQpfMUxBO00napWSc8OofMbMKwm3wrCY4VVpuC43JEqoE4ETsP/OOEx+6Ayu6qtNKUDDx7d4X6H
 nKmLdMvCGm6QK3SK9cOX3ycJK7nRQ2V7kK2fAth4mgwEvhRxyt8jw6BOhKCWn7iT5ZiCy5m2HYo
 zuEzlMrp3Kv0ysqW7PLh+TmSRwbRPQ3MTyR3O7TOUKESyEeT2zwt9IZrXrsGV9wRKW5m3mFNdTS
 uq8IG63ZOSee/nOA080oiBeLpv4jwanUP1+FyD5LT+c/yJnCSXldKNXmuzW+ZBCUPDqcArjXtl3
 UQlpDcmMBLzp20RkGz/LNQPZLCiAtvtComX7D2zUCsc=
X-Received: by 2002:a17:90a:d2cf:b0:3b7:e55b:c579 with SMTP id
 98e67ed59e1d1-3b9b4211503mr2292085a91.63.1797744634968; 
 Sat, 19 Dec 2026 21:30:34 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6b229c3sm6404925a91.7.2026.12.19.21.30.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 21:30:34 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>
Subject: [PATCH] linux-user/mips: convert SI_TIMER, SI_MESGQ and SI_ASYNCIO
Date: Sun, 20 Dec 2026 14:30:31 +0900
Message-ID: <20261220053031.97271-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=takano32@gmail.com; helo=mail-pj1-x1030.google.com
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

MIPS numbers these si_codes differently from every other architecture:
SI_ASYNCIO is -2, SI_TIMER -3 and SI_MESGQ -4, where the generic values
are -4, -2 and -3.  QEMU passes si_code through unchanged, so a MIPS
guest sees a POSIX timer signal as SI_ASYNCIO, and glibc's SIGEV_THREAD
helper, which waits for SI_TIMER, never calls the callback.

Give MIPS its own TARGET_SI_* values and convert these three codes by
name when siginfo goes to the guest, to signalfd, and back to the host
in rt_sigqueueinfo.

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/fd-trans.c         |  2 +-
 linux-user/signal-common.h    |  1 +
 linux-user/signal.c           | 33 ++++++++++++++++++++++++++++++++-
 linux-user/syscall_defs.h     |  8 +++++++-
 tests/tcg/multiarch/signals.c | 35 +++++++++++++++++++++++++++++++++++
 5 files changed, 76 insertions(+), 3 deletions(-)

diff --git a/linux-user/fd-trans.c b/linux-user/fd-trans.c
index 7f55a0690bc..bc80ab6d4e0 100644
--- a/linux-user/fd-trans.c
+++ b/linux-user/fd-trans.c
@@ -1802,7 +1802,7 @@ host_to_target_signalfd_siginfo(struct signalfd_siginfo *tinfo,
 
     tinfo->ssi_signo = tswap32(sig);
     tinfo->ssi_errno = tswap32(tinfo->ssi_errno);
-    tinfo->ssi_code = tswap32(info->ssi_code);
+    tinfo->ssi_code = tswap32(host_to_target_si_code(info->ssi_code));
     tinfo->ssi_pid = tswap32(info->ssi_pid);
     tinfo->ssi_uid = tswap32(info->ssi_uid);
     tinfo->ssi_fd = tswap32(info->ssi_fd);
diff --git a/linux-user/signal-common.h b/linux-user/signal-common.h
index 8a44714251a..19aee544d74 100644
--- a/linux-user/signal-common.h
+++ b/linux-user/signal-common.h
@@ -69,6 +69,7 @@ void queue_signal(CPUArchState *env, int sig, int si_type,
 void host_to_target_siginfo(target_siginfo_t *tinfo, const siginfo_t *info);
 void target_to_host_siginfo(siginfo_t *info, const target_siginfo_t *tinfo);
 int host_to_target_signal(int sig);
+int host_to_target_si_code(int code);
 long do_sigreturn(CPUArchState *env);
 long do_rt_sigreturn(CPUArchState *env);
 abi_long do_sigaltstack(abi_ulong uss_addr, abi_ulong uoss_addr,
diff --git a/linux-user/signal.c b/linux-user/signal.c
index cabcc2bb288..0cfed846650 100644
--- a/linux-user/signal.c
+++ b/linux-user/signal.c
@@ -338,6 +338,35 @@ abi_long target_restore_altstack(target_stack_t *uss, CPUArchState *env)
 
 /* siginfo conversion */
 
+/* MIPS numbers SI_TIMER, SI_MESGQ and SI_ASYNCIO differently. */
+int host_to_target_si_code(int code)
+{
+    switch (code) {
+    case SI_TIMER:
+        return TARGET_SI_TIMER;
+    case SI_MESGQ:
+        return TARGET_SI_MESGQ;
+    case SI_ASYNCIO:
+        return TARGET_SI_ASYNCIO;
+    default:
+        return code;
+    }
+}
+
+static int target_to_host_si_code(int code)
+{
+    switch (code) {
+    case TARGET_SI_TIMER:
+        return SI_TIMER;
+    case TARGET_SI_MESGQ:
+        return SI_MESGQ;
+    case TARGET_SI_ASYNCIO:
+        return SI_ASYNCIO;
+    default:
+        return code;
+    }
+}
+
 static inline void host_to_target_siginfo_noswap(target_siginfo_t *tinfo,
                                                  const siginfo_t *info)
 {
@@ -416,7 +445,8 @@ static inline void host_to_target_siginfo_noswap(target_siginfo_t *tinfo,
         break;
     }
 
-    tinfo->si_code = deposit32(si_code, 16, 16, si_type);
+    tinfo->si_code = deposit32(host_to_target_si_code(si_code),
+                               16, 16, si_type);
 }
 
 static void tswap_siginfo(target_siginfo_t *tinfo,
@@ -496,6 +526,7 @@ void target_to_host_siginfo(siginfo_t *info, const target_siginfo_t *tinfo)
     __get_user(info->si_signo, &tinfo->si_signo);
     __get_user(info->si_errno, &tinfo->si_errno);
     __get_user(info->si_code, &tinfo->si_code);
+    info->si_code = target_to_host_si_code(info->si_code);
     __get_user(info->si_pid, &tinfo->_sifields._rt._pid);
     __get_user(info->si_uid, &tinfo->_sifields._rt._uid);
     __get_user(sival_ptr, &tinfo->_sifields._rt._sigval.sival_ptr);
diff --git a/linux-user/syscall_defs.h b/linux-user/syscall_defs.h
index f5831a6badd..ad47b9e8683 100644
--- a/linux-user/syscall_defs.h
+++ b/linux-user/syscall_defs.h
@@ -631,9 +631,15 @@ typedef struct target_siginfo {
 #define TARGET_SI_USER          0       /* sent by kill, sigsend, raise */
 #define TARGET_SI_KERNEL        0x80    /* sent by the kernel from somewhere */
 #define TARGET_SI_QUEUE -1              /* sent by sigqueue */
+#if defined(TARGET_MIPS)
+#define TARGET_SI_ASYNCIO       -2      /* sent by AIO completion */
+#define TARGET_SI_TIMER -3              /* sent by timer expiration */
+#define TARGET_SI_MESGQ -4 /* sent by real time mesq state change */
+#else
 #define TARGET_SI_TIMER -2              /* sent by timer expiration */
-#define TARGET_SI_MESGQ -3              /* sent by real time mesq state change */
+#define TARGET_SI_MESGQ -3 /* sent by real time mesq state change */
 #define TARGET_SI_ASYNCIO       -4      /* sent by AIO completion */
+#endif
 #define TARGET_SI_SIGIO -5              /* sent by queued SIGIO */
 
 /*
diff --git a/tests/tcg/multiarch/signals.c b/tests/tcg/multiarch/signals.c
index 998c8fdefd6..229caa7951d 100644
--- a/tests/tcg/multiarch/signals.c
+++ b/tests/tcg/multiarch/signals.c
@@ -16,6 +16,7 @@
 #include <string.h>
 #include <signal.h>
 #include <time.h>
+#include <sys/syscall.h>
 #include <sys/time.h>
 
 static void error1(const char *filename, int line, const char *fmt, ...)
@@ -100,6 +101,9 @@ static void sig_alarm(int sig, siginfo_t *info, void *puc)
     if (sig != SIGRTMIN) {
         error("unexpected signal");
     }
+    if (info->si_code != SI_TIMER) {
+        error("unexpected si_code %d", info->si_code);
+    }
     signal_count++;
     __atomic_fetch_add(&total_signal_count, 1, __ATOMIC_SEQ_CST);
 }
@@ -142,8 +146,39 @@ static void test_signals(void)
     chk_error(timer_delete(tid));
 }
 
+/* Written by the signal handler. */
+static volatile int queued_si_code;
+
+static void sig_queued(int sig, siginfo_t *info, void *puc)
+{
+    queued_si_code = info->si_code;
+}
+
+/* A si_code queued by the guest must come back unchanged. */
+static void test_queued_si_code(void)
+{
+    struct sigaction act;
+    siginfo_t info;
+
+    act.sa_sigaction = sig_queued;
+    sigemptyset(&act.sa_mask);
+    act.sa_flags = SA_SIGINFO;
+    chk_error(sigaction(SIGRTMIN + 1, &act, NULL));
+
+    memset(&info, 0, sizeof(info));
+    info.si_signo = SIGRTMIN + 1;
+    info.si_code = SI_ASYNCIO;
+    info.si_pid = getpid();
+    info.si_uid = getuid();
+    chk_error(syscall(SYS_rt_sigqueueinfo, getpid(), SIGRTMIN + 1, &info));
+    if (queued_si_code != SI_ASYNCIO) {
+        error("unexpected si_code %d", queued_si_code);
+    }
+}
+
 int main(int argc, char **argv)
 {
+    test_queued_si_code();
     test_signals();
     return 0;
 }

base-commit: e3245deb0de0f44ac2b779cda2ff21fb0f1b0e49
-- 
2.53.0


