Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3EE5606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4sJTJ/1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTtE-0003AZ-SH; Tue, 15 Dec 2026 09:52:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTsr-00032S-95
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:52:06 -0500
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTsp-0004vC-Fy
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:52:05 -0500
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-cd60c5da24cso544960a12.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:52:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797346322; x=1797951122; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BTdA9x7pUx2E0FKlf7Mw49+01RhVaqMANsNUhC28hMA=;
 b=G4sJTJ/1axXeuQmosS0DhhOHVE1fUPLSI8yAH8TFkdxgh7hXpqjjnEnWt3uT9cMEvE
 Xu+8sSLYq7gzN0a7Z1tBqJ+i8Wc9gnLsic1nY7UTrvNFtEmw0gk8UoPUCNJOs5WTbFpI
 6gjtiRTOYXB5EQyWkMzBAxVtfmW+kO5tNq03dKtU0r9eIv5Fq7w+GGcEz2KSHkBeVL2e
 wAPIYrmB4O36VVPWIe3VSmFrwPrr0G2u/PfBSbWiy59A1oDZNWbdK6NmkJKoYMt6SduH
 4M8hO/9glii3oK8PTo+8nFs86S8+7F1rcUFO71JdJat94qGwGIQyYlQ6J+vW1awBRwpS
 Q75g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346322; x=1797951122;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BTdA9x7pUx2E0FKlf7Mw49+01RhVaqMANsNUhC28hMA=;
 b=yriLwh4qKiGW7FllCdXQ65dFaxOu/54VjzVosQEZWyOSG5sNAX7kWvLznc+WTfF812
 EI54fjBrMtkaF6AYO2NVxKpYrGYnJnxMfNp07wuIg0SvNaAtlBq2v9kfJUIDE+EE15Vz
 ZjJK3Ezv2Dc7Orl4ZUO727YnFGYpV3ljFP1CSjLwlCmZPhz+U5JSqhlAEqyY2aPScZQm
 QegbjaNNZdCS/Zv/x9AgQ6oVTFQmJk/Pf29TYRZXQoNYFtMdml4feOm9KxgDKUBGrqR7
 S008fgjO05NjB+7Z/1ypsisd9iwYX8ugN4JuTghIfIFf1nzDS1obWq9iR6dolY40qL40
 BCWQ==
X-Gm-Message-State: AB4q+uG1mBvz1QftYRff0ddi+wlzoZPmGcJzP0sfuxlvc/roUdtQIoor
 Qq0cR/lqGhfN1ULpY4ON+wHBCg6fCHI6uLH3QTAKFqFkprxEHZfjYLgcCf0AS6v6
X-Gm-Gg: AZFdTZfD8V7F7QA85FqbhOL7ywuDB2qPj+sxegBiAlxKWnzLuk875I2iiPcmRm2Sjwe
 oSuJJP+rlVqMp0+fB2wqQnyDYz+UJDPvw1fFSJrNiXZrRPBu5VoJL3yAVQlGdiPHlWJJxPSXD8M
 0wIBBvWluoIK7IMLJwem3VYDMQb08YrIp0A0W/JiAF5gUYVKikgLSjhqATWRvTMTMD/CuYYDe47
 SxPfSissHD9EP9Mb35l8BCbRv0xwkNlULmp+Qnd05kWp9M6XvYiedP1OBPNrEwTtCVRLmmVFMY3
 2j8r/feP9gs5hoo2YeeImdnqaUi+Ere2LjeKB7Nr95oXFVx24CbyonBSJU+FF1D033WvwN/LuE8
 oToDMIIOUIRvxF90N5hxzZtf7IOKx6ZrLQZ4B3AJqB3DKepQKvRoLyV0q4wOUc8Ub2Gbrl6mqOv
 Yv/dunKvUnLtJ+5v/5XmzGIa/EUXUC/izMk773MD4OoweHVIo4a+tafuEVUrvcHgPXwL7VTqiYL
 LMY2ZawdiOItJECR9tD2zrAz9lbuEsE4ElKzWcDGKO9uP/POomWCul5Xlmt+0o4G7KbFpzEUxjl
 bWohik0AMIoC4dMiFcjQ2TbZJcIUdwsd7kDSR7GZIA==
X-Received: by 2002:a05:6a20:244a:b0:41d:f8b2:6b1d with SMTP id
 adf61e73a8af0-42341814747mr9895009637.41.1797346321850; 
 Tue, 15 Dec 2026 06:52:01 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce3c84360bbsm1996562a12.6.2026.12.15.06.52.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 06:52:01 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH 1/2] linux-user: lock the whole filter in
 setsockopt(SO_ATTACH_FILTER)
Date: Tue, 15 Dec 2026 14:51:55 +0000
Message-ID: <20261215145157.1163543-2-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215145157.1163543-1-takano32@gmail.com>
References: <20261215145157.1163543-1-takano32@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::534;
 envelope-from=takano32@gmail.com; helo=mail-pg1-x534.google.com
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

do_setsockopt() locks the target struct sock_fprog with lock_user_struct(),
which covers a single struct sock_filter, and then copies fprog.len
instructions out of that address.  A filter that reaches the end of a
mapped page makes the following instructions unreadable and QEMU dies
with an internal SIGSEGV in do_setsockopt().

Lock fprog.len instructions with lock_user() and unlock the same range.

Fixes: f57d419241e7 ("linux-user: Add setsockopt(SO_ATTACH_FILTER)")
AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/syscall.c                          | 12 +--
 .../multiarch/linux/linux-sockopt-filter.c    | 76 +++++++++++++++++++
 tests/tcg/multiarch/meson.build               |  1 +
 3 files changed, 84 insertions(+), 5 deletions(-)
 create mode 100644 tests/tcg/multiarch/linux/linux-sockopt-filter.c

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index d2a6cfb4547..d1d5dece825 100644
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
index 00000000000..41fb1c55128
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
index 8f2f57d9ab4..8f3a6ae1ed9 100644
--- a/tests/tcg/multiarch/meson.build
+++ b/tests/tcg/multiarch/meson.build
@@ -61,6 +61,7 @@ tests += {
   multiarch/'linux/linux-shmat-maps.c': {},
   multiarch/'linux/linux-shmat-null.c': {},
   multiarch/'linux/linux-sigrtminmax.c': {},
+  multiarch/'linux/linux-sockopt-filter.c': {},
   multiarch/'linux/linux-test.c': {},
   multiarch/'linux/test-vma.c': {},
 }
-- 
2.53.0


