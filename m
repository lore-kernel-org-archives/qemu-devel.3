Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB1D606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 17:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TXrHxDBL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfL5v-0004ip-Ih; Sun, 20 Dec 2026 12:53:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xfL5S-0004QD-Tj
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 12:52:48 -0500
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xfL5R-00052U-0J
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 12:52:46 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1ED724010B;
 Sun, 20 Dec 2026 17:52:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D6171F000D9;
 Sun, 20 Dec 2026 17:52:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797789164;
 bh=Q5vlMnFus8i89KcFLHJxwGUAz+iAXNtDuiA0pnr0EVE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=TXrHxDBLVuODlL03NB67O5lJYITm4u1OQsF0r646aZT7sYPPBqT0Md6P5CExpdGvh
 +zuu7zw58+W8fKWZ7+hKyzfJzisvDQ91nZMLxkdVUps528jlEHdYyuDRW8V0o4raQb
 kBEWpmZnUXynzvAuBZqOdU108OihPCl8HnCnBHusoY1uw1sWLgW6waU2AZeyKfD1rQ
 hw3NcED4EViF4uCla1/72nGaHnR3aW7eOmW5mjG4FOrelRo/Gp8EnMbDpxBafJjRbL
 scb5N0f++03ZKk3H7WGHTL0XUEorZVsh5EUf1bkSKB4yorVetVRvtvM0uMPxgvzyF8
 SazcJ8utWpl0g==
From: Helge Deller <deller@kernel.org>
To: Richard Henderson <richard.henderson@linaro.org>,
	qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>,
	TAKANO Mitsuhiro <takano32@gmail.com>
Subject: [PULL v3 16/18] linux-user: add SEM_STAT_ANY,
 MSG_STAT_ANY and SHM_STAT_ANY
Date: Sun, 20 Dec 2026 18:52:15 +0100
Message-ID: <20261220175217.13751-17-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220175217.13751-1-deller@kernel.org>
References: <20261220175217.13751-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2600:3c0a:e001:78e:0:1991:8:25;
 envelope-from=deller@kernel.org; helo=sea.source.kernel.org
X-Spam_score_int: -57
X-Spam_score: -5.8
X-Spam_bar: -----
X-Spam_report: (-5.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: TAKANO Mitsuhiro <takano32@gmail.com>

semctl(), msgctl() and shmctl() have no case for the *_STAT_ANY commands
added in Linux 4.17, so they fall through to the default and return
EINVAL without calling the host.  These commands fill the same buffer as
IPC_STAT and *_STAT.

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 linux-user/syscall.c                          |   3 +
 .../tcg/multiarch/linux/linux-sysv-stat-any.c | 124 ++++++++++++++++++
 tests/tcg/multiarch/meson.build               |   1 +
 3 files changed, 128 insertions(+)
 create mode 100644 tests/tcg/multiarch/linux/linux-sysv-stat-any.c

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index 37e1e3ad0e..2008c626c8 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -4113,6 +4113,7 @@ static inline abi_long do_semctl(int semid, int semnum, int cmd,
 	case IPC_STAT:
 	case IPC_SET:
 	case SEM_STAT:
+       case SEM_STAT_ANY:
             err = target_to_host_semid_ds(&dsarg, target_su.buf);
             if (err)
                 return err;
@@ -4334,6 +4335,7 @@ static inline abi_long do_msgctl(int msgid, int cmd, abi_long ptr)
     case IPC_STAT:
     case IPC_SET:
     case MSG_STAT:
+    case MSG_STAT_ANY:
         if (target_to_host_msqid_ds(&dsarg,ptr))
             return -TARGET_EFAULT;
         ret = get_errno(msgctl(msgid, cmd, &dsarg));
@@ -4571,6 +4573,7 @@ static inline abi_long do_shmctl(int shmid, int cmd, abi_long buf)
     case IPC_STAT:
     case IPC_SET:
     case SHM_STAT:
+    case SHM_STAT_ANY:
         if (target_to_host_shmid_ds(&dsarg, buf))
             return -TARGET_EFAULT;
         ret = get_errno(shmctl(shmid, cmd, &dsarg));
diff --git a/tests/tcg/multiarch/linux/linux-sysv-stat-any.c b/tests/tcg/multiarch/linux/linux-sysv-stat-any.c
new file mode 100644
index 0000000000..487634e70b
--- /dev/null
+++ b/tests/tcg/multiarch/linux/linux-sysv-stat-any.c
@@ -0,0 +1,124 @@
+/*
+ * Test SEM_STAT_ANY, MSG_STAT_ANY and SHM_STAT_ANY.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#include <assert.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/ipc.h>
+#include <sys/msg.h>
+#include <sys/sem.h>
+#include <sys/shm.h>
+
+#ifndef SEM_STAT_ANY
+#define SEM_STAT_ANY 20
+#endif
+#ifndef MSG_STAT_ANY
+#define MSG_STAT_ANY 13
+#endif
+#ifndef SHM_STAT_ANY
+#define SHM_STAT_ANY 15
+#endif
+
+union sem_arg {
+    int val;
+    struct semid_ds *buf;
+    unsigned short *array;
+};
+
+typedef int (*ctl_fn)(int idx, int cmd, void *buf);
+
+static int sem_ctl(int idx, int cmd, void *buf)
+{
+    union sem_arg arg = { .buf = buf };
+
+    return semctl(idx, 0, cmd, arg);
+}
+
+static int msg_ctl(int idx, int cmd, void *buf)
+{
+    return msgctl(idx, cmd, buf);
+}
+
+static int shm_ctl(int idx, int cmd, void *buf)
+{
+    return shmctl(idx, cmd, buf);
+}
+
+static const struct {
+    ctl_fn ctl;
+    int info, stat, stat_any;
+    size_t size;
+} kinds[] = {
+    { sem_ctl, SEM_INFO, SEM_STAT, SEM_STAT_ANY, sizeof(struct semid_ds) },
+    { msg_ctl, MSG_INFO, MSG_STAT, MSG_STAT_ANY, sizeof(struct msqid_ds) },
+    { shm_ctl, SHM_INFO, SHM_STAT, SHM_STAT_ANY, sizeof(struct shmid_ds) },
+};
+
+/* Find the index of @id by trying every index up to the highest in use. */
+static int find(int kind, int id, int cmd, void *ds)
+{
+    union {
+        struct seminfo s;
+        struct msginfo m;
+        struct shm_info h;
+    } info;
+    int i, max;
+
+    max = kinds[kind].ctl(0, kinds[kind].info, &info);
+    assert(max >= 0);
+    for (i = 0; i <= max; i++) {
+        if (kinds[kind].ctl(i, cmd, ds) == id) {
+            return i;
+        }
+    }
+    return -1;
+}
+
+/*
+ * Room for any of the structures, aligned as they need: QEMU reads the
+ * guest buffer through its own structure type.
+ */
+union ds {
+    struct semid_ds s;
+    struct msqid_ds m;
+    struct shmid_ds h;
+    char pad[512];
+};
+
+static void test(int mode)
+{
+    int ids[3], kind, idx;
+    union ds ds[3], ds2;
+
+    ids[0] = semget(IPC_PRIVATE, 1, IPC_CREAT | mode);
+    ids[1] = msgget(IPC_PRIVATE, IPC_CREAT | mode);
+    ids[2] = shmget(IPC_PRIVATE, 4096, IPC_CREAT | mode);
+    assert(ids[0] != -1 && ids[1] != -1 && ids[2] != -1);
+
+    for (kind = 0; kind < 3; kind++) {
+        assert(kinds[kind].size <= sizeof(ds2));
+        /* *_STAT_ANY finds the object even when its mode denies access. */
+        memset(&ds[kind], 0xa5, sizeof(ds[kind]));
+        idx = find(kind, ids[kind], kinds[kind].stat_any, &ds[kind]);
+        assert(idx != -1);
+        if (mode) {
+            /* With read permission, *_STAT_ANY matches *_STAT. */
+            memset(&ds2, 0xa5, sizeof(ds2));
+            assert(find(kind, ids[kind], kinds[kind].stat, &ds2) == idx);
+            assert(memcmp(&ds[kind], &ds2, kinds[kind].size) == 0);
+        }
+    }
+
+    assert(semctl(ids[0], 0, IPC_RMID) == 0);
+    assert(msgctl(ids[1], IPC_RMID, NULL) == 0);
+    assert(shmctl(ids[2], IPC_RMID, NULL) == 0);
+}
+
+int main(void)
+{
+    test(0);
+    test(0600);
+    return EXIT_SUCCESS;
+}
diff --git a/tests/tcg/multiarch/meson.build b/tests/tcg/multiarch/meson.build
index 556f99a20a..8fbdb025b0 100644
--- a/tests/tcg/multiarch/meson.build
+++ b/tests/tcg/multiarch/meson.build
@@ -65,6 +65,7 @@ tests += {
   multiarch/'linux/linux-shmat-null.c': {},
   multiarch/'linux/linux-sigrtminmax.c': {},
   multiarch/'linux/linux-sockopt-filter.c': {},
+  multiarch/'linux/linux-sysv-stat-any.c': {},
   multiarch/'linux/linux-test.c': {},
   multiarch/'linux/proc-openat.c': {},
   multiarch/'linux/proc-openat2.c': {},
-- 
2.54.0


