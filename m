Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD528606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 05:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U2/0SFij
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf9iu-0006F6-77; Sun, 20 Dec 2026 00:44:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xf9ip-0006Et-OJ
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 00:44:40 -0500
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xf9io-0003fo-4S
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 00:44:39 -0500
Received: by mail-pg1-x52b.google.com with SMTP id
 41be03b00d2f7-ce3ecf37de5so2521930a12.1
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 21:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797745477; x=1798350277; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+W5GZWFcqHAZJfpXUlIapYAuehGxDhZxD1htW1uXFYo=;
 b=U2/0SFijChicI1QCinIqFVk/7t9fxiEMR8bzfy82TMqlMO1+5wvxr3sqqhzr9mHzyO
 JFwkvhkkJP5nU1mSuNdvzrvIvAoJLxHYgY/5rMzaFOhs0NkogTv/DbnlPadLX8MKnGQR
 xVFD4NDHm74mvMIagvWCfepKZxtyYMl64gpyBP3luQFajaRykuXDSfJgzpyQXxeqbIDC
 gWUwXDmCep1Xf2fDOXR0DWcQix9WwakH2FlNfYq5als0mgJw5DcJ+BOfY3mDvm34PTF2
 4ZkXj9HGVjByhxsGaoentfY2cdQmAypjyI+F9IFETu0SkmGLgN5Ka8kgByz9NPzxOHc4
 e0fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797745477; x=1798350277;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+W5GZWFcqHAZJfpXUlIapYAuehGxDhZxD1htW1uXFYo=;
 b=Ld35UeQDu9X05zxTVyi1N+7UwBVUR2VrvXxZ1yYFrhzEVx0rJtNp8eUa1ls3TfUxH0
 suLg9/N+y8IAdQ0sKYWrqGqLp0eTDMBAzyOR2i4mI+ZfGXJbq9XBvfoIKUS8kaPSLfah
 6Wy4KqXU0txBabqoDCSpqlZ4cEVgLTs/xeHXUVFKTRYatQWq3S6Jb9z8wWZYGSw92o6z
 eaiCAx1BJtDSBFH+LPjHqFcwIvAV9+kVkrXWe8k6AXnZbR8ZOjMECrpTcoUQqxBSxkIW
 UVtYBTEIgq9/1eqOkGYLVM5ULk6lWpVR1wQReQ268BsGdbPvOMOXpwhrtwURKYr7lkDJ
 6thw==
X-Gm-Message-State: AB4q+uGY3MnWTXRZ8Zfv0jAlEbNWe3sD0YYON6QZwjrPBjaBZvjaAbLN
 k93gAxlHBzJuINjvPJPF5+6arbJx85R/NjBpyt048AW400B6nqsZ3FjhUPkGyKmuJFk=
X-Gm-Gg: AZFdTZfujh4fFaVPgQff0q5J7wtSdZEp3YU4PDmpZwh/bTmT3SvGUjZFlx0Cjk9o/Vf
 jvMiLTPMt7yEunIoqqRoig7y4MvhEsJaWhpB/GIHIA32UH8SnP718iO5MVBuhuCDVoVo9j5JR6e
 FwyRdyJUWPaYrWxbqHZ6dSeUat2E5X4sdfnjHDKjaCPRz/hlmThr1Tx7ILr/UbuJx9qxHoz/fJu
 sLfZGcOZPb29ZN0D8d4BBbqLk1gn1PO8htZh5EUQ2f0/ePMCR6RWFsY86+ci+HwUL7Giie6u1dX
 Gmzkp2bkgl5hR8U33awkonhcdKeUi0TuEcmLA0iL//tlg+xlouhX2yF5jT0UGADc2XJtOIvKbTx
 sbQq8fsajo0/ZOHlC0/PbkCyIRHgZ5yvU+/ozsOgo46Ui1Uk1dch3kr71N4GLLOraKHtq1bJSTj
 bPlgNeAIQHDD4hGg51Gs5CjkiPv0l+5Y/aOk/dBEnB4MGSOCrQEhdIKbXKcCaqq6ZDaxtA4KX8T
 SfCG3q7XEwUGzF/rlMsKublCqs1R2yklFEisL+mx5S2X9nfPKOvCTcClC60ud52dBkOpBXMZQxF
 YttnD+2+YY00DX+LS6BGCEuk1LdEhpC3NTa2mfd87A==
X-Received: by 2002:a17:90a:e184:b0:3b9:b75d:c4b3 with SMTP id
 98e67ed59e1d1-3b9b75dc4e2mr2247167a91.15.1797745476724; 
 Sat, 19 Dec 2026 21:44:36 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98c4ed87bsm6019962a91.2.2026.12.19.21.44.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 21:44:36 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Michael Tokarev <mjt@tls.msk.ru>
Subject: [PATCH 3/3] linux-user: allocate the pollfd array of poll/ppoll on
 the heap
Date: Sun, 20 Dec 2026 14:44:27 +0900
Message-ID: <20261220054427.110917-4-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220054427.110917-1-takano32@gmail.com>
References: <20261220054427.110917-1-takano32@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52b;
 envelope-from=takano32@gmail.com; helo=mail-pg1-x52b.google.com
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

do_ppoll() allocates nfds struct pollfd on the stack, so a large nfds
crashes QEMU instead of returning EINVAL from the host poll() when it
is above RLIMIT_NOFILE.  Allocate the array with g_try_new() instead,
and fail with ENOMEM if that fails.

Michael Tokarev posted a broader rewrite of do_ppoll() that also
removes this alloca() in 2023; it was not merged.

Cc: Michael Tokarev <mjt@tls.msk.ru>
AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/syscall.c                      |  9 ++++++---
 tests/tcg/multiarch/linux/linux-big-len.c | 17 +++++++++++++++++
 2 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index 94dece72989..03f8040956b 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -1546,11 +1546,10 @@ static abi_long do_ppoll(abi_long arg1, abi_long arg2, abi_long arg3,
 {
     struct target_pollfd *target_pfd;
     unsigned int nfds = arg2;
-    struct pollfd *pfd;
+    g_autofree struct pollfd *pfd = NULL;
     unsigned int i;
     abi_long ret;
 
-    pfd = NULL;
     target_pfd = NULL;
     if (nfds) {
         if (nfds > (INT_MAX / sizeof(struct target_pollfd))) {
@@ -1562,7 +1561,11 @@ static abi_long do_ppoll(abi_long arg1, abi_long arg2, abi_long arg3,
             return -TARGET_EFAULT;
         }
 
-        pfd = alloca(sizeof(struct pollfd) * nfds);
+        pfd = g_try_new(struct pollfd, nfds);
+        if (!pfd) {
+            unlock_user(target_pfd, arg1, 0);
+            return -TARGET_ENOMEM;
+        }
         for (i = 0; i < nfds; i++) {
             pfd[i].fd = tswap32(target_pfd[i].fd);
             pfd[i].events = tswap16(target_pfd[i].events);
diff --git a/tests/tcg/multiarch/linux/linux-big-len.c b/tests/tcg/multiarch/linux/linux-big-len.c
index b8f6190b3b6..c44c7442d93 100644
--- a/tests/tcg/multiarch/linux/linux-big-len.c
+++ b/tests/tcg/multiarch/linux/linux-big-len.c
@@ -7,9 +7,11 @@
 #define _GNU_SOURCE
 #include <assert.h>
 #include <errno.h>
+#include <poll.h>
 #include <sched.h>
 #include <stdlib.h>
 #include <sys/mman.h>
+#include <sys/resource.h>
 #include <sys/socket.h>
 #include <unistd.h>
 
@@ -40,6 +42,20 @@ static void test_affinity_len(void *buf)
     assert(sched_setaffinity(0, BIG_LEN, buf) == 0);
 }
 
+static void test_poll_nfds(void *buf)
+{
+    struct rlimit rl;
+
+    /* The kernel rejects more fds than RLIMIT_NOFILE. */
+    assert(getrlimit(RLIMIT_NOFILE, &rl) == 0);
+    if (rl.rlim_cur > 1024) {
+        rl.rlim_cur = 1024;
+        assert(setrlimit(RLIMIT_NOFILE, &rl) == 0);
+    }
+    assert(poll(buf, BIG_LEN / sizeof(struct pollfd), 0) == -1);
+    assert(errno == EINVAL);
+}
+
 int main(void)
 {
     void *buf;
@@ -49,5 +65,6 @@ int main(void)
     assert(buf != MAP_FAILED);
     test_sockaddr_len(buf);
     test_affinity_len(buf);
+    test_poll_nfds(buf);
     return EXIT_SUCCESS;
 }
-- 
2.53.0


