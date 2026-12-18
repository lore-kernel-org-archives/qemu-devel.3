Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3123606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 22:51:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HGO22Ftt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xegmP-0006pP-AO; Fri, 18 Dec 2026 17:50:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xeglE-0005Qf-0m
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:49:12 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xeglC-0005vG-88
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:49:11 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 55DB8418F0;
 Fri, 18 Dec 2026 22:49:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EE701F000D9;
 Fri, 18 Dec 2026 22:49:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797634149;
 bh=pj5t+0ZYpVtHJM/pgTi/dw1YBiVHUTPTQfQKdLOFYl4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=HGO22Ftt0poyZRTqaWkcJUc9qGfazEcICEtfzR0xEj9ic9y5YDJFqgFFt10JCjSwB
 xvhRXQNpqd7OVr0Gz2HX2oewR3aIuaDZRqRALnOUS3dUwXZXXwaU8de39S5ket6+Aj
 Ofalpk92pTHVy1LiBx5NMNmVeYu0nGpqFmyi3BMc+WNtMPrPDZKOBsDVNdcZYntEkQ
 ff8wwe5mgZSZMSu/IGzXO04uFnae/mWqKPyO6DLD4nEpM0hkeseQVkkA4Tgfg1+I6u
 aQidMuJF0/rccPNq8AZZDLAcMMNUFVGJ0++D15HSYqAmPSQ7EfeoND5GRh9NhVWn3X
 rrDE6Z1fxqqvw==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>,
 TAKANO Mitsuhiro <takano32@gmail.com>
Subject: [PULL 16/19] linux-user: do not write mtype when msgrcv fails
Date: Fri, 18 Dec 2026 23:48:29 +0100
Message-ID: <20261218224833.3097-17-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218224833.3097-1-deller@kernel.org>
References: <20261218224833.3097-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.234.252.31; envelope-from=deller@kernel.org;
 helo=sea.source.kernel.org
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: TAKANO Mitsuhiro <takano32@gmail.com>

do_msgrcv() stores host_mb->mtype into the guest's buffer unconditionally,
so a failed call (EINVAL, E2BIG, ENOMSG, ...) still overwrites the mtype
field the caller set up, with whatever the uninitialised host buffer
holds.

Write the mtype only when the host call returned a message, as bsd-user
already does.

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 linux-user/syscall.c                     |  4 +-
 tests/tcg/multiarch/linux/linux-msgrcv.c | 79 ++++++++++++++++++++++++
 tests/tcg/multiarch/meson.build          |  1 +
 3 files changed, 83 insertions(+), 1 deletion(-)
 create mode 100644 tests/tcg/multiarch/linux/linux-msgrcv.c

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index d2adedbe7d..37e1e3ad0e 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -4459,7 +4459,9 @@ static inline abi_long do_msgrcv(int msqid, abi_long msgp,
         unlock_user(target_mtext, target_mtext_addr, ret);
     }
 
-    target_mb->mtype = tswapal(host_mb->mtype);
+    if (!is_error(ret)) {
+        target_mb->mtype = tswapal(host_mb->mtype);
+    }
 
 end:
     if (target_mb)
diff --git a/tests/tcg/multiarch/linux/linux-msgrcv.c b/tests/tcg/multiarch/linux/linux-msgrcv.c
new file mode 100644
index 0000000000..73ccbe23c0
--- /dev/null
+++ b/tests/tcg/multiarch/linux/linux-msgrcv.c
@@ -0,0 +1,79 @@
+/*
+ * A failed msgrcv() must leave the message type in the guest buffer alone,
+ * and a successful one must fill it in.
+ *
+ * The buffer starts with a marker in mtype.  If msgrcv() fails, the kernel
+ * never touches the user buffer, so the marker has to survive; copying
+ * back whatever the emulator's host-side buffer holds would show up here.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#include <assert.h>
+#include <errno.h>
+#include <string.h>
+#include <sys/ipc.h>
+#include <sys/msg.h>
+
+#define MARKER 0x1234
+
+struct msg {
+    long mtype;
+    char mtext[16];
+};
+
+static void init(struct msg *m)
+{
+    memset(m, 0, sizeof(*m));
+    m->mtype = MARKER;
+}
+
+int main(void)
+{
+    struct msg m;
+    int id = msgget(IPC_PRIVATE, IPC_CREAT | 0600);
+
+    assert(id >= 0);
+
+    /* Empty queue. */
+    init(&m);
+    assert(msgrcv(id, &m, sizeof(m.mtext), 0, IPC_NOWAIT) == -1);
+    assert(errno == ENOMSG);
+    assert(m.mtype == MARKER);
+
+    /* Message too long for the buffer, without MSG_NOERROR. */
+    m.mtype = 7;
+    strcpy(m.mtext, "hello");
+    assert(msgsnd(id, &m, sizeof("hello"), 0) == 0);
+    init(&m);
+    assert(msgrcv(id, &m, 2, 0, IPC_NOWAIT) == -1);
+    assert(errno == E2BIG);
+    assert(m.mtype == MARKER);
+
+    /* No message of the requested type. */
+    init(&m);
+    assert(msgrcv(id, &m, sizeof(m.mtext), 8, IPC_NOWAIT) == -1);
+    assert(errno == ENOMSG);
+    assert(m.mtype == MARKER);
+
+    /* A truncated message succeeds and reports its type. */
+    init(&m);
+    assert(msgrcv(id, &m, 2, 0, IPC_NOWAIT | MSG_NOERROR) == 2);
+    assert(m.mtype == 7);
+    assert(memcmp(m.mtext, "he", 2) == 0);
+
+    /* So does an empty one. */
+    m.mtype = 9;
+    assert(msgsnd(id, &m, 0, 0) == 0);
+    init(&m);
+    assert(msgrcv(id, &m, sizeof(m.mtext), 0, IPC_NOWAIT) == 0);
+    assert(m.mtype == 9);
+
+    /* Removed queue. */
+    assert(msgctl(id, IPC_RMID, NULL) == 0);
+    init(&m);
+    assert(msgrcv(id, &m, sizeof(m.mtext), 0, IPC_NOWAIT) == -1);
+    assert(errno == EIDRM || errno == EINVAL);
+    assert(m.mtype == MARKER);
+
+    return 0;
+}
diff --git a/tests/tcg/multiarch/meson.build b/tests/tcg/multiarch/meson.build
index 150c4d44e2..556f99a20a 100644
--- a/tests/tcg/multiarch/meson.build
+++ b/tests/tcg/multiarch/meson.build
@@ -51,6 +51,7 @@ tests += {
   multiarch/'test-xpage-chain.c': {'cflags': ['-lpthread']},
   multiarch/'testthread.c': {'cflags': ['-lpthread']},
   multiarch/'threadcount.c': {'cflags': ['-lpthread']},
+  multiarch/'linux/linux-msgrcv.c': {},
   multiarch/'vma-pthread.c': {'cflags': ['-lpthread']},
 }
 
-- 
2.54.0


