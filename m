Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C0E606A332
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 16:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrQTzGGA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfK1E-00036P-Qg; Sun, 20 Dec 2026 11:44:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xfK1D-00035w-4E
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 11:44:19 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xfK1B-0006lM-5M
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 11:44:18 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-387486ad5abso6254400eec.0
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 08:44:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797785056; x=1798389856; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RQNlJeNO/XrDUryqYYL+aUNKHzqZj+IYQ8U16KJzqFA=;
 b=BrQTzGGAgm5LN7FYhkAxuMGxQGLJIcltbY6y49Xl6OeaPHn3+vWMYfys9y/LSIcMLI
 7KDYvlNYH3dl++/Zf1RATal4VnJm4l6TE76cmgnXxr+hwe9KRPwarvcenRhO4ULbk734
 bjCIbGxwE1xru8LDLporNiYLm/luTiV7PvFBaSehUErWqhLzBXjTv5pS1l97YTr1lZxL
 ASGuFhwJmNKwyMMjaK/M9vjdwAF8xt2tPVnNKaB+AS2ShClSLLmffqKtqvpu5Iq8TZ84
 XLFAKgJPKTuylu/qMIdx4ua94gL/zWza/56dARE1OE6PWtFeU0zyuhi0pylLBtkWHG4e
 nbOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797785056; x=1798389856;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RQNlJeNO/XrDUryqYYL+aUNKHzqZj+IYQ8U16KJzqFA=;
 b=dcYkd91bseUgh+ZJjF4OT0m8kighS+rdMy82rZ5KG6rp1QBXAveF+119MDstJasp+o
 +OLxfxgZc6VNNaV7QGgrt8/f/Pf0gWYz9ggC8DZk3gchhaz7ilzHrGIgm/fgKLRraKCb
 BXU+Zb11I+fxPk8XoPmHJrfu7YkUtrn6Bboa1wGaFAh5aMfY25OmfqBvtz8mQKS+BxOW
 7VFUJcF3o1tidZh/YPqVKu2hRi4qfxHtdw95ejVusXfMZEZPP5cWNnprLdOjDSimJ4hW
 jipouOYrzy9s4ypkAeVoJDx9ADDnDWNquYw1gvkZiILpC6y0ufjStT/Coh76xnQlN8aj
 BUag==
X-Gm-Message-State: AB4q+uFJPQ8k/yoJA5GwoNqHiJ68Z9ga4597uAff6fnpwmkidhWLAct2
 yHFjoQPuSoseNjO3+bVNaJjDoOAulzUxMDzwSrQdcQyuO8Tdn5PYHndqB0/s5LVVOFU=
X-Gm-Gg: AZFdTZeDzW4xuiLLZnzbZF6hkIt72fvjx38918nkPx4tkbol0B1m9mqP3Ya2oJBFzMd
 bBgFdRg8yG7944Lt36PJ0svUH+ODxZOv61gjPVVA3NSSEn0F/aMZPF9YdZEyb5OXUeHeW4D8h0u
 UhSbrR6g0PKjbOHStSisViSTIA826aHmcQqpkd5NMexHwPWNGTdzUXht8M6EYKbBIx/9VAWfr71
 vWmi8B1zt7MjLMt5E4wilcqT66Br9KqkSt/cIF3vr3fgCih0SsWMjvyFbmOx17klbv6Gr0XScqw
 x4+gjkzXkaCpAs4aIFo539qXyki68781rVk20yAMztmAyQdBSx+PXsB70Ai5tdfUfByFp0eDmGy
 o3iRUoGRQ/t3W3SNQKUr/R/o2NtQNXUkPNaIhQQKk2+Dkuo0INVmkIS5Uo4WzoBzVNJ76sCNPq+
 JU6xaGOdYPmcWpnB2POaHLa0xEv+yBcV4z2YGeLtmB8d139ihn0DzyvfEhZmVg4hh+MAlFWqmPq
 3LROumqJnt3opGlDHl55Z6ivTnc0JFqoRVUfg5F0k/6pAY5JoGsRlxnLhCVVtSy4lG5+wsqz0mv
 JLdd0y7tovyhqCbtIK5roCHJtIlB4p8r2mM1kh+4pcrOFzkm5wwRQncDhscusSU=
X-Received: by 2002:a05:7300:50a:b0:387:47d9:aa0e with SMTP id
 5a478bee46e88-38a9a56739cmr6354481eec.31.1797785055458; 
 Sun, 20 Dec 2026 08:44:15 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a366873sm16573400eec.18.2026.12.20.08.44.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 08:44:15 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH v2 4/4] linux-user: add SEM_STAT_ANY,
 MSG_STAT_ANY and SHM_STAT_ANY
Date: Mon, 21 Dec 2026 01:44:05 +0900
Message-ID: <20261220164405.472904-5-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220164405.472904-1-takano32@gmail.com>
References: <20261215145511.1169613-2-takano32@gmail.com>
 <20261220164405.472904-1-takano32@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=takano32@gmail.com; helo=mail-dy1-x1332.google.com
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

semctl(), msgctl() and shmctl() have no case for the *_STAT_ANY commands
added in Linux 4.17, so they fall through to the default and return
EINVAL without calling the host.  These commands fill the same buffer as
IPC_STAT and *_STAT.

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v2: only the tests changed in this series (see the cover letter);
rebased onto master.

 linux-user/syscall.c                          |   3 +
 .../tcg/multiarch/linux/linux-sysv-stat-any.c | 124 ++++++++++++++++++
 tests/tcg/multiarch/meson.build               |   1 +
 3 files changed, 128 insertions(+)
 create mode 100644 tests/tcg/multiarch/linux/linux-sysv-stat-any.c

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index d2a6cfb4547..85f6bd70c30 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -4109,6 +4109,7 @@ static inline abi_long do_semctl(int semid, int semnum, int cmd,
 	case IPC_STAT:
 	case IPC_SET:
 	case SEM_STAT:
+        case SEM_STAT_ANY:
             err = target_to_host_semid_ds(&dsarg, target_su.buf);
             if (err)
                 return err;
@@ -4330,6 +4331,7 @@ static inline abi_long do_msgctl(int msgid, int cmd, abi_long ptr)
     case IPC_STAT:
     case IPC_SET:
     case MSG_STAT:
+    case MSG_STAT_ANY:
         if (target_to_host_msqid_ds(&dsarg,ptr))
             return -TARGET_EFAULT;
         ret = get_errno(msgctl(msgid, cmd, &dsarg));
@@ -4563,6 +4565,7 @@ static inline abi_long do_shmctl(int shmid, int cmd, abi_long buf)
     case IPC_STAT:
     case IPC_SET:
     case SHM_STAT:
+    case SHM_STAT_ANY:
         if (target_to_host_shmid_ds(&dsarg, buf))
             return -TARGET_EFAULT;
         ret = get_errno(shmctl(shmid, cmd, &dsarg));
diff --git a/tests/tcg/multiarch/linux/linux-sysv-stat-any.c b/tests/tcg/multiarch/linux/linux-sysv-stat-any.c
new file mode 100644
index 00000000000..487634e70b9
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
index 8f2f57d9ab4..1987cc3c7bc 100644
--- a/tests/tcg/multiarch/meson.build
+++ b/tests/tcg/multiarch/meson.build
@@ -61,6 +61,7 @@ tests += {
   multiarch/'linux/linux-shmat-maps.c': {},
   multiarch/'linux/linux-shmat-null.c': {},
   multiarch/'linux/linux-sigrtminmax.c': {},
+  multiarch/'linux/linux-sysv-stat-any.c': {},
   multiarch/'linux/linux-test.c': {},
   multiarch/'linux/test-vma.c': {},
 }
-- 
2.53.0


