Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DCF4606A696
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vD8r74F1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTy1-0007Yw-Ak; Tue, 15 Dec 2026 09:57:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTxw-0007Qe-1U
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:57:20 -0500
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTxu-00086H-79
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:57:19 -0500
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f0481b35c9so5533745ad.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:57:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797346637; x=1797951437; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=fDmS9W0ajnpL+ukS9aDrmRk8qR9k+nZQBTxYfYWQPIU=;
 b=vD8r74F11/9cq91hxo7MPhcPwrMXdo5z4Bx6bq7/TM5XOFr+Gffo8Q1hvefiO6ifeT
 f3DKFTUioMyHIewX/PlxDvPjqCHx8ZmLES7TUvHjELDd1Akc/d36QjQDIPh3eOMX/vlX
 wqjpBVdynxwi0Tjw4JJHQpemI14xXr71i58kaAc+ZRaYnVE6wVy62CbOE+7erAWd6z9B
 JC3Blrs+CqZFrCq7Uqd/vIHOVBWE/3OyW939nbygLYm0PSTNix/Pko7DyLkAYzk4p3Fw
 As53aN8LC9r3rKVc7q480oG6bDxidw1fhUopWsUpas3+L9887Ex6rOprH5BoJ2Vb4Xmj
 SwkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346637; x=1797951437;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fDmS9W0ajnpL+ukS9aDrmRk8qR9k+nZQBTxYfYWQPIU=;
 b=eblIj0V0A4eIEHiPH3HX+3g51VnPp9fmaEJflgDYogONfdMTRdvCDp3faR9c8oqEmn
 njMVOYOQ/j60mFxOA7TDZFpTQhrKWcjJ8+nzn19mpBXjUlfL7fQz4T5PhnojhoOUGUne
 c+4IKXQtXV48uvUCif1Xpp7fFYpkcx488fRxvxQ1BItkhVxiFMaZIHLjcneBfCqbw5Ih
 B+bfKr+pMf/uWQsPRvxKo7fuVl6X2RZUGZ7EuSu1fDmgVq5GTVe7kWUVbrW0yXnwoNhu
 81yGAsnSOYuocFzakiHV7mtniyLegNMD44FAfcAkqv/TVPBuLkWI/8NcubwksspHwwTP
 CK+Q==
X-Gm-Message-State: AB4q+uF5k3HjpEAyNIzuEpoOKJKPltQLRb5ThrGPT6U/3HxZxSTqyzJs
 cwWN34oLQHFPYqv38HONTzp5Ug55UmEJqrHOliZqHWt/wd1U7Z3/nWSkWEm/O6td
X-Gm-Gg: AZFdTZfAZgNzwdu/Lte2Tt/d7HAZVQupmKFri4FaqB6qZ304EP/tMQu4ptRjSqv32Mk
 QYQMTq94dB9vnQ2d6P8Ujt7IsL3tRtWiMfk6MHfShwUOTJTD8rixYmPEJfFZQTIKA/0hsjjD44R
 PtXyEgm3nJY1eiodVp9ZvgcEoOf4n1wqSwDEgklqABqkCnYZHdtCRCzAa7B0gLbZuqfhAtbdSzd
 cELfZ2g2D3taX9+pBIOQRPd11IiVqruaRxXlkfhcNYBuBSLtDPOqKAb0kbybWWw2NtMYQTLGdze
 Ph3xupzte4KDnTFj+d6TNxPnYkpdrtVLy1jiG9mRztiEF7KubFpVmPpoA0pZ7i5Tzwqyyryafb2
 uuxjUdVcrmqZz4orkTVKE6BeIz27MmEkQzi8DQrD+BxqH535+lk7gb1tL3i6G55ztb3egtSVvbc
 yPLY2xKlpckXgi9VivRskQhGk8ZKC9vMr3xDV2DxV4hcMpWAST244HxLxnMF+XEZVrd4F7MEKTu
 7EcX5yz26NKGJhcyF5y6Yi9/461ojwl4aTXhOXNxXYIdIAoiFxYiu8bsD6w6gFidrsvzzgr8AvP
 WmXAXpz9T0dYHZQi+0bVoeAU6w0oNCi9HApJQ+uT3A==
X-Received: by 2002:a17:903:1b2e:b0:2ef:d9b8:469 with SMTP id
 d9443c01a7336-2f5046b5425mr22376275ad.43.1797346636578; 
 Tue, 15 Dec 2026 06:57:16 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5095e389csm23004875ad.6.2026.12.15.06.57.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 06:57:16 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH] linux-user: add SEM_STAT_ANY, MSG_STAT_ANY and SHM_STAT_ANY
Date: Tue, 15 Dec 2026 14:57:13 +0000
Message-ID: <20261215145713.1171595-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::631;
 envelope-from=takano32@gmail.com; helo=mail-pl1-x631.google.com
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
 linux-user/syscall.c                          |   3 +
 .../tcg/multiarch/linux/linux-sysv-stat-any.c | 113 ++++++++++++++++++
 tests/tcg/multiarch/meson.build               |   1 +
 3 files changed, 117 insertions(+)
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
index 00000000000..5383299e286
--- /dev/null
+++ b/tests/tcg/multiarch/linux/linux-sysv-stat-any.c
@@ -0,0 +1,113 @@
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
+static void test(int mode)
+{
+    int ids[3], kind, idx;
+    char ds[3][512], ds2[512];
+
+    ids[0] = semget(IPC_PRIVATE, 1, IPC_CREAT | mode);
+    ids[1] = msgget(IPC_PRIVATE, IPC_CREAT | mode);
+    ids[2] = shmget(IPC_PRIVATE, 4096, IPC_CREAT | mode);
+    assert(ids[0] != -1 && ids[1] != -1 && ids[2] != -1);
+
+    for (kind = 0; kind < 3; kind++) {
+        assert(kinds[kind].size <= sizeof(ds2));
+        /* *_STAT_ANY finds the object even when its mode denies access. */
+        memset(ds[kind], 0xa5, sizeof(ds[kind]));
+        idx = find(kind, ids[kind], kinds[kind].stat_any, ds[kind]);
+        assert(idx != -1);
+        if (mode) {
+            /* With read permission, *_STAT_ANY matches *_STAT. */
+            memset(ds2, 0xa5, sizeof(ds2));
+            assert(find(kind, ids[kind], kinds[kind].stat, ds2) == idx);
+            assert(memcmp(ds[kind], ds2, kinds[kind].size) == 0);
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

base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
-- 
2.53.0


