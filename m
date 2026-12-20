Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5421606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 04:51:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nggQVoqs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf8sX-0007Al-Ko; Sat, 19 Dec 2026 23:50:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xf8sU-0007A9-U1
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 23:50:35 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xf8sR-0004De-7Y
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 23:50:33 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8f23e273f34so592753b3a.1
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 20:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797742229; x=1798347029; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GYXIge0GTuDm8rt51CscXQjzLA50Hen7QKKSLmO7gOQ=;
 b=nggQVoqsK1/kuHdoG3Q+Q2qq/9D18HM0WnsvuMa8Pt0hvmFsw3RlSKIDrQqMZniXzc
 PepW387LZfHPTQ27CpIxY5P47yPQu48PFHM0JpWZL/FPpCLq21y1KopqlYYolLnfbgeR
 TlGKkOfVMY1AXsLQ6tQoJWXYjqqJdesNtjYjPc6d04dL2S75EV2j5shceMEouZwCAzZz
 tTCeuOqL4NhO3+/a4e9z5TxvWMs8WCDeTExPZKkPIRdSLEICthB6cjwI9rx646y3BBWM
 Kjax+2wPWZjqZPE+M0rH0QXdLpspbGtDbL3+/S91CgZkI+n8vr/AkNTLM0d9mVhKfORd
 hlSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797742229; x=1798347029;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GYXIge0GTuDm8rt51CscXQjzLA50Hen7QKKSLmO7gOQ=;
 b=ChFQKlpSUBHYaOR8n9Kd7uUK/DJ1pQSuo6lyUPCq1SolXU0Gw4abdxITCMsiSwPdKK
 h5iDFRZ1aGEl9JMigq9WJjBxO1MY5bkbeQWF7HTzq8FFMfAI61tE2p56P8D2nZN5TQUz
 xKVQlkJDblgvnf3+dWJBwPhuPe2NsOQ7FC2jDGBDsjAU1wyb/6pEmDalw2UQ6y57uFCR
 d7DK3jwPpkwvBp1oaBTuwB5pLXVJMmXaCGYvvwL02Zv6KI0+db0Xj5VLHPDyjr1DGy7e
 yN3ewC+NJgo3JNplrAXO+VsPJYry7OSU72WJoqQDCkio3mvsM9x3WMTt8k7oCtF+EJlu
 w7pg==
X-Gm-Message-State: AB4q+uFUVGa8JR+I+mEzDv3VoYzJn19WFDWMvUrJDkLRhkZmRNhIFTJc
 9qoj6904RmDv7KM0AV+sDXp2UNj+Mc0h2XtRW8FYU9FOnNHn4qpMsWluNnCbxwGQP7Y=
X-Gm-Gg: AZFdTZdGUpmWCRAXhNZR5Q3k2otTgEIgyN+eVFHRzkJxlYGibQ5mhFxIYJqMclH8Yom
 NA9KjqArSMwCzxpU9zjoDTRAJMx0YLHZRgpdwJi5Rcke5mCnecjoDy7HHPRSd7NIiyYzQ28ENWf
 g4OJ1F1zlwsvTdaCJZABXJG2f6ulEUW7FkWRmKPMpiPAJp0Zaitz/3wBk8VsiumotSSuwoZECIk
 C0YJalwZA6rXjGpeSJxWP3kVJJ031TsiN5zysZ9Yp2XNprtUA60QSe2BNkPLLFQ2XGXMsbnXjtr
 nZH3Ve1Wt0J2kyXuJRWC1+dp4WASNhJGNeJGeA80uqvQO8i9czEQ4rX9VeuVr1tnK4eBDa7qkLJ
 FGiDnbzeSt5YFwbV9fSmsOgwKAmMWm1TrkvGfEEZYRA+5kzaBe/99nlqr3203wnKcC6w2j5rlWT
 ECp1n11FTOnsjddEQADbxnYLf2LN6W9WjfPJCc7lB1zbNQjb9UoblOYUFrbjyLmuVKyomzNwQvd
 unUNfh0kiFsFYDlP14IJpzBg+acrvVzDV8oRj8/tXz71QCnPh7PGaTTny7HgF3nxG4WXZKwaMEO
 3XbU0oTwJCRt0Sx9I/loj18PPd97Z8jNN/Qc8jnYNmWX8ZcJwL8kiVeQ2sM0cy9s
X-Received: by 2002:a17:90b:398e:b0:3bb:6cf3:4b28 with SMTP id
 98e67ed59e1d1-3bb6cf34d57mr859647a91.7.1797742228743; 
 Sat, 19 Dec 2026 20:50:28 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6afb8aesm6298901a91.3.2026.12.19.20.50.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 20:50:28 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Richard Henderson <richard.henderson@linaro.org>,
 Ilya Leoshkevich <iii@linux.ibm.com>, David Hildenbrand <david@kernel.org>,
 qemu-s390x@nongnu.org
Subject: [PATCH] linux-user: convert ipc_perm mode and __seq by their size
Date: Sun, 20 Dec 2026 13:50:24 +0900
Message-ID: <20261220045025.38898-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=takano32@gmail.com; helo=mail-pf1-x42f.google.com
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

target_to_host_ipc_perm() and host_to_target_ipc_perm() choose the
width of mode and __seq with lists of targets.  s390x is not in the
list for mode, although its target_ipc_perm has a 32-bit mode, so the
field is swapped as 16 bits: IPC_STAT shows 0600 as 0x01800000, with
no permission bits, and IPC_SET stores 0, after which even the owner
gets EACCES.  xtensa has the same mismatch for both mode and __seq;
big-endian xtensa breaks the same way, and little-endian xtensa leaves
the upper half of the guest's field untouched.

Use __get_user() and __put_user(), which take the width from the
field, so that each target_structs.h decides it.  Only s390x and
xtensa change; every other target keeps the width the lists chose.

Fixes: 55a2b1631fb3 ("linux-user: create target_structs header to place ipc_perm and shmid_ds")
Fixes: a3da8be5126b ("target/xtensa: linux-user: fix sysv IPC structures")
AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/syscall.c            | 24 ++---------
 tests/tcg/s390x/ipc-perm-mode.c | 76 +++++++++++++++++++++++++++++++++
 tests/tcg/s390x/meson.build     |  1 +
 3 files changed, 81 insertions(+), 20 deletions(-)
 create mode 100644 tests/tcg/s390x/ipc-perm-mode.c

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index d2a6cfb4547..801cc4601c6 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -3879,16 +3879,8 @@ static inline abi_long target_to_host_ipc_perm(struct ipc_perm *host_ip,
     host_ip->gid = tswap32(target_ip->gid);
     host_ip->cuid = tswap32(target_ip->cuid);
     host_ip->cgid = tswap32(target_ip->cgid);
-#if defined(TARGET_ALPHA) || defined(TARGET_MIPS) || defined(TARGET_PPC)
-    host_ip->mode = tswap32(target_ip->mode);
-#else
-    host_ip->mode = tswap16(target_ip->mode);
-#endif
-#if defined(TARGET_PPC)
-    host_ip->__seq = tswap32(target_ip->__seq);
-#else
-    host_ip->__seq = tswap16(target_ip->__seq);
-#endif
+    __get_user(host_ip->mode, &target_ip->mode);
+    __get_user(host_ip->__seq, &target_ip->__seq);
     unlock_user_struct(target_sd, target_addr, 0);
     return 0;
 }
@@ -3907,16 +3899,8 @@ static inline abi_long host_to_target_ipc_perm(abi_ulong target_addr,
     target_ip->gid = tswap32(host_ip->gid);
     target_ip->cuid = tswap32(host_ip->cuid);
     target_ip->cgid = tswap32(host_ip->cgid);
-#if defined(TARGET_ALPHA) || defined(TARGET_MIPS) || defined(TARGET_PPC)
-    target_ip->mode = tswap32(host_ip->mode);
-#else
-    target_ip->mode = tswap16(host_ip->mode);
-#endif
-#if defined(TARGET_PPC)
-    target_ip->__seq = tswap32(host_ip->__seq);
-#else
-    target_ip->__seq = tswap16(host_ip->__seq);
-#endif
+    __put_user(host_ip->mode, &target_ip->mode);
+    __put_user(host_ip->__seq, &target_ip->__seq);
     unlock_user_struct(target_sd, target_addr, 1);
     return 0;
 }
diff --git a/tests/tcg/s390x/ipc-perm-mode.c b/tests/tcg/s390x/ipc-perm-mode.c
new file mode 100644
index 00000000000..1b2167aad54
--- /dev/null
+++ b/tests/tcg/s390x/ipc-perm-mode.c
@@ -0,0 +1,76 @@
+/*
+ * Test that IPC_STAT and IPC_SET preserve ipc_perm.mode.
+ *
+ * On s390x mode is 32 bits wide; converting it as 16 bits yields 0
+ * on IPC_STAT and stores 0 on IPC_SET.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#include <assert.h>
+#include <stddef.h>
+#include <sys/ipc.h>
+#include <sys/msg.h>
+#include <sys/sem.h>
+#include <sys/shm.h>
+
+union semun {
+    int val;
+    struct semid_ds *buf;
+};
+
+static void test_shm(void)
+{
+    struct shmid_ds ds;
+    int id;
+
+    id = shmget(IPC_PRIVATE, 4096, IPC_CREAT | 0600);
+    assert(id != -1);
+    assert(shmctl(id, IPC_STAT, &ds) == 0);
+    assert((ds.shm_perm.mode & 0777) == 0600);
+    ds.shm_perm.mode = 0640;
+    assert(shmctl(id, IPC_SET, &ds) == 0);
+    assert(shmctl(id, IPC_STAT, &ds) == 0);
+    assert((ds.shm_perm.mode & 0777) == 0640);
+    assert(shmctl(id, IPC_RMID, NULL) == 0);
+}
+
+static void test_sem(void)
+{
+    struct semid_ds ds;
+    union semun arg = { .buf = &ds };
+    int id;
+
+    id = semget(IPC_PRIVATE, 1, IPC_CREAT | 0600);
+    assert(id != -1);
+    assert(semctl(id, 0, IPC_STAT, arg) == 0);
+    assert((ds.sem_perm.mode & 0777) == 0600);
+    ds.sem_perm.mode = 0640;
+    assert(semctl(id, 0, IPC_SET, arg) == 0);
+    assert(semctl(id, 0, IPC_STAT, arg) == 0);
+    assert((ds.sem_perm.mode & 0777) == 0640);
+    assert(semctl(id, 0, IPC_RMID) == 0);
+}
+
+static void test_msg(void)
+{
+    struct msqid_ds ds;
+    int id;
+
+    id = msgget(IPC_PRIVATE, IPC_CREAT | 0600);
+    assert(id != -1);
+    assert(msgctl(id, IPC_STAT, &ds) == 0);
+    assert((ds.msg_perm.mode & 0777) == 0600);
+    ds.msg_perm.mode = 0640;
+    assert(msgctl(id, IPC_SET, &ds) == 0);
+    assert(msgctl(id, IPC_STAT, &ds) == 0);
+    assert((ds.msg_perm.mode & 0777) == 0640);
+    assert(msgctl(id, IPC_RMID, NULL) == 0);
+}
+
+int main(void)
+{
+    test_shm();
+    test_sem();
+    test_msg();
+    return 0;
+}
diff --git a/tests/tcg/s390x/meson.build b/tests/tcg/s390x/meson.build
index 15a63c7dea4..ba759ae58d5 100644
--- a/tests/tcg/s390x/meson.build
+++ b/tests/tcg/s390x/meson.build
@@ -76,6 +76,7 @@ tests += {
   'cpacf-pckmo.c': {},
   'cpacf-prno.c': {},
   'issue4449.c': {},
+  'ipc-perm-mode.c': {},
 }
 
 foreach src: tests_s390x_pgm

base-commit: e3245deb0de0f44ac2b779cda2ff21fb0f1b0e49
-- 
2.53.0


