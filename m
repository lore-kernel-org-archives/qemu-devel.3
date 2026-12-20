Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D5D606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 05:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwsWVoFQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf9ZM-0005AM-Oi; Sun, 20 Dec 2026 00:34:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xf9ZI-0005AD-Jc
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 00:34:48 -0500
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xf9ZG-0000Oy-R3
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 00:34:48 -0500
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-33fb4680717so6427415eec.1
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 21:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797744883; x=1798349683; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=M/uOqrS1tEG7y/tJvvIWASn1xaM8CMYAlaSzKoSzupA=;
 b=nwsWVoFQtRy67cRm2/4/ENgpSudrvUDJmQnqF3JzkwupQEjzfyihs1CWiGjwY4rIXu
 EqG8UHTIahU+q6vxybG7Vg9+iLMaIKMzMQQsF8jw9Ldk+EgMqBWmN7b7kaKnNITLoBt2
 LaBe4cfDcKmvfZKKGE9sldIa/P+2+JDT/m7QlRl5gTtmf85LGuw3vPuRKJwR6GeVlyIa
 eFyqxRAFjcDJHQuLPbkm08TMKkGlpo2EeZj+renGxAB+A4+Wqi5cWFKsIMXYAc/VtG/b
 dAHCQVOBfjfmPjHHoRdG0JTv41R55MmV4G2yy61sIbRq0nBcJV5CEowp6g3Qah2qaEjI
 Mgtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797744883; x=1798349683;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M/uOqrS1tEG7y/tJvvIWASn1xaM8CMYAlaSzKoSzupA=;
 b=aGDmAUiqRro4ZT9MlYld6kNR0/pgRKbEpQ6LFjdi5FqA05e8EFRhEEV/Ow/a/2l4Gg
 p8lJD6sAogS/lAq9wh2LYU/ZDO37IJvZH1GzbiggBdwTkzKRdwd+ePnl+zmiOFT4vdG7
 iXxt1DKIwJgpQ4ibFWNZtPbehCwzArIkIHzVT79VEIB631nJ2iTunLNeTgktgGR3EIuZ
 7E1RExal2iVpe2tw1II0Ry0DpXa6uUkzb+8wzi2587CxuGoNPJWTosAYyFtDkk//P/Gw
 qAC6I0HQY6kUkGQF+dc+r3uAL1clIKNnvZQZrR29FpWZI/LvW5d3P7+vAyvYSeDP+3X1
 eL1A==
X-Gm-Message-State: AB4q+uExmtz2XqfYALT9t+NONfJlrYoM4BMa3J98KVu/LQIh+G2frsZP
 8awIkJu0d5VvpLd1/zNbSeT0xlWvQCXT9Ga5VNiyr0s9nc05s4VK4QYuZfCZE2tRM1Y=
X-Gm-Gg: AZFdTZcLKmiYyN+aHbBgBmeOWk7iselAig55RCFBb0uYWMAjvtfWfmSC2ie0Wd4S7zQ
 pOzjNXXe3KKQfRpsbcfzHuLjnMm/8FF0eo83AQ1gjqw/J1KA4y0fii3FTqvVBXwqNpppk3ZhIAK
 ojgl7ujDsQo1VGcIOXImdAmxg7DrYHzwnSHii1zHzXCAfqD5Ji2WRKoSo/W9n9RiUpq36cvI7z9
 O/eFqLypKBH64reYUXJLWSLQB14JhEUXqmnh6BpkLDHmYe7xle310XWomZDJhOuMos9mOte1q4+
 o/vouFMPnSVfLVZ/D3Rd3vHUpMUtX95VGB9Bacfb8g3AvWg0WEHoNk/7MpeRSLhVXzj7PSOlSxM
 ldEJIrzA6k/5sVKVVg/EbHJrs+XPihaHnvVxaBeAqXBGSVYsxYYJ5wGF5f07+HL0U/e4gyMYo7N
 GMWVHcXO60MATQnW/lHV2yNtzz44P5lB9nTi4N9LMEfJCGd2fzLTc/zineuSgd51oXteQTPwpB6
 MrzJyCBoG6dpDgJboZWIff+OGiUvOsC0BBJrBzvGdB33EqpNX6D6IAtTNp9KBqQPXp7Extt3Sv5
 BVeyF/3LK6CYLQxbX1ljBiNZ12bOkjeFrIz+MdTZJko=
X-Received: by 2002:a05:7300:4350:b0:369:21a:dcca with SMTP id
 5a478bee46e88-38a9a33edafmr5300563eec.10.1797744882435; 
 Sat, 19 Dec 2026 21:34:42 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a2ffc12sm12791587eec.7.2026.12.19.21.34.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 21:34:42 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH] linux-user: resend a signal that reaches a thread without a
 CPU
Date: Sun, 20 Dec 2026 14:34:39 +0900
Message-ID: <20261220053439.101407-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132f;
 envelope-from=takano32@gmail.com; helo=mail-dy1-x132f.google.com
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

QEMU's helper threads, such as the RCU thread, leave SIGILL and SIGFPE
unblocked.  When a guest blocks one of them and sends it to itself
with kill(), the host may deliver it to such a helper thread.
host_signal_handler() then calls get_task_state() on a NULL thread_cpu
and QEMU crashes.

When a signal that was sent by a process reaches a thread with no CPU,
block it in that thread and send it to the process again, so that the
host delivers it to a guest thread or keeps it pending.  The original
siginfo (si_code, sender pid and uid, si_value) is lost, because QEMU
sends the signal again itself.

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/signal.c                           | 17 ++++++-
 .../tcg/multiarch/linux/linux-kill-blocked.c  | 46 +++++++++++++++++++
 tests/tcg/multiarch/meson.build               |  1 +
 3 files changed, 62 insertions(+), 2 deletions(-)
 create mode 100644 tests/tcg/multiarch/linux/linux-kill-blocked.c

diff --git a/linux-user/signal.c b/linux-user/signal.c
index cabcc2bb288..70f87fd3658 100644
--- a/linux-user/signal.c
+++ b/linux-user/signal.c
@@ -1037,8 +1037,8 @@ static uintptr_t host_sigbus_handler(CPUState *cpu, siginfo_t *info,
 static void host_signal_handler(int host_sig, siginfo_t *info, void *puc)
 {
     CPUState *cpu = thread_cpu;
-    CPUArchState *env = cpu_env(cpu);
-    TaskState *ts = get_task_state(cpu);
+    CPUArchState *env;
+    TaskState *ts;
     target_siginfo_t tinfo;
     host_sigcontext *uc = puc;
     struct emulated_sigtable *k;
@@ -1047,6 +1047,19 @@ static void host_signal_handler(int host_sig, siginfo_t *info, void *puc)
     bool sync_sig = false;
     void *sigmask;
 
+    /*
+     * The host may deliver a signal sent to the process to a QEMU
+     * helper thread, which has no guest CPU.  Block it there and send
+     * it again, so that it reaches a guest thread.
+     */
+    if (!cpu && info->si_code <= 0) {
+        sigaddset(host_signal_mask(uc), host_sig);
+        kill(getpid(), host_sig);
+        return;
+    }
+    env = cpu_env(cpu);
+    ts = get_task_state(cpu);
+
     if (host_sig == host_interrupt_signal) {
         ts->signal_pending = 1;
         cpu_exit(thread_cpu);
diff --git a/tests/tcg/multiarch/linux/linux-kill-blocked.c b/tests/tcg/multiarch/linux/linux-kill-blocked.c
new file mode 100644
index 00000000000..3cad7ee82f4
--- /dev/null
+++ b/tests/tcg/multiarch/linux/linux-kill-blocked.c
@@ -0,0 +1,46 @@
+/*
+ * Test that a blocked SIGILL or SIGFPE sent with kill() stays pending.
+ *
+ * QEMU's helper threads do not block these signals, so the host may
+ * deliver them to a thread that has no guest CPU.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#include <assert.h>
+#include <signal.h>
+#include <stdlib.h>
+#include <sys/wait.h>
+#include <time.h>
+#include <unistd.h>
+
+static void test_signal(int sig)
+{
+    struct timespec timeout = { .tv_sec = 5 };
+    sigset_t set;
+    int status;
+    pid_t pid;
+
+    /* Fork so that each round starts with fresh helper threads. */
+    pid = fork();
+    assert(pid != -1);
+    if (pid == 0) {
+        sigemptyset(&set);
+        sigaddset(&set, sig);
+        assert(sigprocmask(SIG_BLOCK, &set, NULL) == 0);
+        assert(kill(getpid(), sig) == 0);
+        _exit(sigtimedwait(&set, NULL, &timeout) == sig ? 0 : 1);
+    }
+    assert(waitpid(pid, &status, 0) == pid);
+    assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+}
+
+int main(void)
+{
+    int i;
+
+    for (i = 0; i < 10; i++) {
+        test_signal(SIGILL);
+        test_signal(SIGFPE);
+    }
+    return EXIT_SUCCESS;
+}
diff --git a/tests/tcg/multiarch/meson.build b/tests/tcg/multiarch/meson.build
index 8f2f57d9ab4..9fa9653d676 100644
--- a/tests/tcg/multiarch/meson.build
+++ b/tests/tcg/multiarch/meson.build
@@ -56,6 +56,7 @@ tests += {
 
 # Linux tests
 tests += {
+  multiarch/'linux/linux-kill-blocked.c': {},
   multiarch/'linux/linux-madvise.c': {},
   multiarch/'linux/linux-null-buffer.c': {},
   multiarch/'linux/linux-shmat-maps.c': {},

base-commit: e3245deb0de0f44ac2b779cda2ff21fb0f1b0e49
-- 
2.53.0


