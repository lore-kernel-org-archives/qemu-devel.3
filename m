Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85AFF606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 22:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvF8pHxJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xegmP-0006om-90; Fri, 18 Dec 2026 17:50:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xegkz-0005Lw-LV
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:48:58 -0500
Received: from tor.source.kernel.org ([172.105.4.254])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xegkx-0004qp-Uv
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:48:57 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 64ABE60D16;
 Fri, 18 Dec 2026 22:48:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 838C11F000D9;
 Fri, 18 Dec 2026 22:48:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797634135;
 bh=nUlUPcTh1bPI8kn2xDRRd601O7l+CI12qcX5Jc3ReBA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=TvF8pHxJiagZ6pLL9Mh7HxYxfI11SniIzgN/LWwNK0muceS0CleiA+gD80IAEcXBB
 9Rjj20sByjefQU74WQJydw2FmcHqm1xoCPT3nD/qR8BBSA876OSMrWLJ/XJLHcl0Gi
 JAQWqwJ28b1xDL8OjjWccbGYby9PavY3v76eab7zujeQyJ2K0gJNdJKBBBxCeeGOdS
 WPFazseu2Jsu49UbyvcEhp3HAjBZ/FZl8wGk9lVpB/Au8P/RUC4ec52RAJwlW0vwGp
 IP67tC5lHvkw1b8c3hmzKLMeKWr7+6/kCSCh5nMT0dXHuHCmXKlIJaSo+oNoji0O2C
 XgxhqZ0PSicrg==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>,
 TAKANO Mitsuhiro <takano32@gmail.com>
Subject: [PULL 09/19] linux-user: lock the whole filter in
 setsockopt(SO_ATTACH_FILTER)
Date: Fri, 18 Dec 2026 23:48:22 +0100
Message-ID: <20261218224833.3097-10-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218224833.3097-1-deller@kernel.org>
References: <20261218224833.3097-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.105.4.254; envelope-from=deller@kernel.org;
 helo=tor.source.kernel.org
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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

do_setsockopt() locks the target struct sock_fprog with lock_user_struct(),
which covers a single struct sock_filter, and then copies fprog.len
instructions out of that address.  A filter that reaches the end of a
mapped page makes the following instructions unreadable and QEMU dies
with an internal SIGSEGV in do_setsockopt().

Lock fprog.len instructions with lock_user() and unlock the same range.

Fixes: f57d419241e7 ("linux-user: Add setsockopt(SO_ATTACH_FILTER)")
AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 linux-user/syscall.c                          | 12 +--
 .../multiarch/linux/linux-sockopt-filter.c    | 76 +++++++++++++++++++
 tests/tcg/multiarch/meson.build               |  1 +
 3 files changed, 84 insertions(+), 5 deletions(-)
 create mode 100644 tests/tcg/multiarch/linux/linux-sockopt-filter.c

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index 25ab832117..e44e41a412 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -2440,16 +2440,18 @@ static abi_long do_setsockopt(int sockfd, int level, int optname,
                 if (!lock_user_struct(VERIFY_READ, tfprog, optval_addr, 0)) {
                     return -TARGET_EFAULT;
                 }
-                if (!lock_user_struct(VERIFY_READ, tfilter,
-                                      tswapal(tfprog->filter), 0)) {
+
+                fprog.len = tswap16(tfprog->len);
+                tfilter = lock_user(VERIFY_READ, tswapal(tfprog->filter),
+                                    fprog.len * sizeof(*tfilter), 1);
+                if (!tfilter) {
                     unlock_user_struct(tfprog, optval_addr, 1);
                     return -TARGET_EFAULT;
                 }
 
-                fprog.len = tswap16(tfprog->len);
                 filter = g_try_new(struct sock_filter, fprog.len);
                 if (filter == NULL) {
-                    unlock_user_struct(tfilter, tfprog->filter, 1);
+                    unlock_user(tfilter, tswapal(tfprog->filter), 0);
                     unlock_user_struct(tfprog, optval_addr, 1);
                     return -TARGET_ENOMEM;
                 }
@@ -2465,7 +2467,7 @@ static abi_long do_setsockopt(int sockfd, int level, int optname,
                                 SO_ATTACH_FILTER, &fprog, sizeof(fprog)));
                 g_free(filter);
 
-                unlock_user_struct(tfilter, tfprog->filter, 1);
+                unlock_user(tfilter, tswapal(tfprog->filter), 0);
                 unlock_user_struct(tfprog, optval_addr, 1);
                 return ret;
         }
diff --git a/tests/tcg/multiarch/linux/linux-sockopt-filter.c b/tests/tcg/multiarch/linux/linux-sockopt-filter.c
new file mode 100644
index 0000000000..41fb1c5512
--- /dev/null
+++ b/tests/tcg/multiarch/linux/linux-sockopt-filter.c
@@ -0,0 +1,76 @@
+/*
+ * setsockopt(SO_ATTACH_FILTER) must check the whole filter array.
+ *
+ * The array holds sock_fprog.len instructions.  When it ends before that,
+ * at an unmapped page, the kernel fails with EFAULT.  Before looking at the
+ * array, it also rejects an empty one, a NULL one and one longer than
+ * BPF_MAXINSNS with EINVAL.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#define _GNU_SOURCE
+#include <assert.h>
+#include <errno.h>
+#include <stdint.h>
+#include <stdlib.h>
+#include <sys/auxv.h>
+#include <sys/mman.h>
+#include <sys/socket.h>
+#include <sys/syscall.h>
+#include <unistd.h>
+
+/*
+ * The kernel's <linux/filter.h> is not available to every cross toolchain,
+ * so define what the test needs.
+ */
+#define BPF_RET        0x06
+#define BPF_K          0x00
+#define BPF_MAXINSNS   4096
+
+struct sock_filter {
+    uint16_t code;
+    uint8_t jt;
+    uint8_t jf;
+    uint32_t k;
+};
+
+struct sock_fprog {
+    unsigned short len;
+    struct sock_filter *filter;
+};
+
+static int attach(int fd, struct sock_filter *insn, unsigned short len)
+{
+    struct sock_fprog prog = { .len = len, .filter = insn };
+
+    return syscall(SYS_setsockopt, fd, SOL_SOCKET, SO_ATTACH_FILTER,
+                   &prog, sizeof(prog));
+}
+
+int main(void)
+{
+    long pagesize = getauxval(AT_PAGESZ);
+    char *map = mmap(NULL, 2 * pagesize, PROT_READ | PROT_WRITE,
+                     MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+    struct sock_filter *insn;
+    int fd = socket(AF_UNIX, SOCK_DGRAM, 0);
+
+    assert(map != MAP_FAILED);
+    assert(fd >= 0);
+    assert(mprotect(map + pagesize, pagesize, PROT_NONE) == 0);
+
+    /* The array has room for a single instruction. */
+    insn = (struct sock_filter *)(map + pagesize - sizeof(*insn));
+    *insn = (struct sock_filter){ .code = BPF_RET | BPF_K, .k = 0xffff };
+
+    errno = 0;
+    assert(attach(fd, insn, 1) == 0);
+
+    /* Claiming more instructions than the array holds fails. */
+    errno = 0;
+    assert(attach(fd, insn, 2) == -1 && errno == EFAULT);
+    errno = 0;
+    assert(attach(fd, insn, 64) == -1 && errno == EFAULT);
+
+    return EXIT_SUCCESS;
+}
diff --git a/tests/tcg/multiarch/meson.build b/tests/tcg/multiarch/meson.build
index 57857f0c7f..ed542e4866 100644
--- a/tests/tcg/multiarch/meson.build
+++ b/tests/tcg/multiarch/meson.build
@@ -61,6 +61,7 @@ tests += {
   multiarch/'linux/linux-shmat-maps.c': {},
   multiarch/'linux/linux-shmat-null.c': {},
   multiarch/'linux/linux-sigrtminmax.c': {},
+  multiarch/'linux/linux-sockopt-filter.c': {},
   multiarch/'linux/linux-test.c': {},
   multiarch/'linux/proc-openat.c': {},
   multiarch/'linux/proc-openat2.c': {},
-- 
2.54.0


