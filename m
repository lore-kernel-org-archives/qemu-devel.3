Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE03606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 22:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FqUVAzNq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xegmS-00073Y-GX; Fri, 18 Dec 2026 17:50:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>)
 id 1xeglK-0005UB-5A; Fri, 18 Dec 2026 17:49:18 -0500
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>)
 id 1xeglI-0006NG-LE; Fri, 18 Dec 2026 17:49:17 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AF98760D16;
 Fri, 18 Dec 2026 22:49:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A73FD1F000D9;
 Fri, 18 Dec 2026 22:49:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797634155;
 bh=RgBaK7wxtONkfnwgzADqweDpPD5gSCTR9hZKVnga0mQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=FqUVAzNqoGP8KoF0/3kK8cYl7iu4BjwwVJCQbGmkFbjFW556OvPKKnpH+zCvQT5ev
 rpCk1N4aswQ46Y1ofLHSkHEwxPDyvqkWEihCnuVFxxGjpulE4dDPTHsYt525tYy3lR
 jboC8SBZ71GN23Z7LVzaHFNjqSr/6kfjS4vw/OBtvWkb76C9KtH+yD6xKJykhzzE9I
 1dc1G5QFif06kS54V4s4p5r/49bPICG03Jalu6dYHlZ6qnVYxEt3urGZeNgbkH92a1
 LDSYdppej08JWoEgEjDdNzsHPYVnzqE8ZT7WZ+AkgaJ3VIb+4WJ7QoQzZWuYKkA0c5
 90cQZN9osj8kw==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>,
 TAKANO Mitsuhiro <takano32@gmail.com>, qemu-stable@nongnu.org
Subject: [PULL 19/19] linux-user: align target_time64_t like a pair of longs
Date: Fri, 18 Dec 2026 23:48:32 +0100
Message-ID: <20261218224833.3097-20-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218224833.3097-1-deller@kernel.org>
References: <20261218224833.3097-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2600:3c04:e001:324:0:1991:8:25;
 envelope-from=deller@kernel.org; helo=tor.source.kernel.org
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

target_time64_t is abi_ullong, so it is 8-byte aligned on every target.
The kernel's 32-bit msqid_ds lays the timestamps out as pairs of 32-bit
longs, aligned like abi_ulong.  On arm, mips and mipsel the two views
differ by four bytes, so everything after target_ipc_perm -- qnum,
cbytes, lspid -- shifts: IPC_STAT reports the wrong fields and IPC_SET
silently drops msg_qbytes.

Give target_time64_t the alignment of abi_ulong.  Where the long is
64-bit nothing changes.

Fixes: 9e3df3019d21 ("linux-user: Fix msqid_ds struct wrt 32-bit big endian architectures")
Cc: qemu-stable@nongnu.org
AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 linux-user/syscall.c                   |  7 ++++-
 tests/tcg/multiarch/linux/linux-test.c | 39 ++++++++++++++++++++++++++
 2 files changed, 45 insertions(+), 1 deletion(-)

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index 7cf6fb1f54..52b99b89ff 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -4234,7 +4234,12 @@ static inline abi_long do_semtimedop(int semid,
 }
 #endif
 
-#define target_time64_t         abi_ullong
+/*
+ * On a 32-bit target the kernel's msqid64_ds stores each timestamp as
+ * a pair of unsigned longs, so it is aligned like abi_ulong, not like
+ * abi_ullong.
+ */
+typedef uint64_t target_time64_t __attribute__((aligned(ABI_LONG_ALIGNMENT)));
 #define target_swap_time64(x)   tswap64(x)
 
 struct target_msqid_ds
diff --git a/tests/tcg/multiarch/linux/linux-test.c b/tests/tcg/multiarch/linux/linux-test.c
index 5eec3111a3..7588ba8819 100644
--- a/tests/tcg/multiarch/linux/linux-test.c
+++ b/tests/tcg/multiarch/linux/linux-test.c
@@ -41,6 +41,7 @@
 #include <dirent.h>
 #include <setjmp.h>
 #include <sys/shm.h>
+#include <sys/msg.h>
 #include <assert.h>
 
 #define STACK_SIZE 16384
@@ -555,6 +556,43 @@ static void test_shm(void)
     chk_error(shmdt(ptr));
 }
 
+static void test_msg(void)
+{
+    struct {
+        long mtype;
+        char mtext[4];
+    } buf = { 1, "abc" };
+    struct msqid_ds ds;
+    unsigned long qbytes;
+    int msqid;
+
+    msqid = chk_error(msgget(IPC_PRIVATE, IPC_CREAT | 0600));
+
+    chk_error(msgsnd(msqid, &buf, 3, 0));
+
+    /* Every field after the times must be at the offset the kernel uses. */
+    memset(&ds, 0, sizeof(ds));
+    chk_error(msgctl(msqid, IPC_STAT, &ds));
+    if (ds.msg_qnum != 1 || ds.msg_cbytes != 3 || ds.msg_lspid != getpid()) {
+        error("msgctl(IPC_STAT) qnum=%lu cbytes=%lu lspid=%d",
+              (unsigned long)ds.msg_qnum, (unsigned long)ds.msg_cbytes,
+              (int)ds.msg_lspid);
+    }
+
+    /* msg_qbytes must reach the kernel in IPC_SET. */
+    qbytes = ds.msg_qbytes;
+    ds.msg_qbytes = qbytes / 2;
+    chk_error(msgctl(msqid, IPC_SET, &ds));
+    memset(&ds, 0, sizeof(ds));
+    chk_error(msgctl(msqid, IPC_STAT, &ds));
+    if (ds.msg_qbytes != qbytes / 2) {
+        error("msgctl(IPC_SET) msg_qbytes=%lu, expected %lu",
+              (unsigned long)ds.msg_qbytes, qbytes / 2);
+    }
+
+    chk_error(msgctl(msqid, IPC_RMID, NULL));
+}
+
 int main(int argc, char **argv)
 {
     test_file();
@@ -570,5 +608,6 @@ int main(int argc, char **argv)
 
     test_signal();
     test_shm();
+    test_msg();
     return 0;
 }
-- 
2.54.0


