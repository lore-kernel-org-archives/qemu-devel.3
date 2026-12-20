Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B80C606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 05:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=niuApw7C
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf9MZ-0002GQ-E5; Sun, 20 Dec 2026 00:21:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xf9MX-0002G2-CG
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 00:21:37 -0500
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xf9MV-0001m4-LY
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 00:21:37 -0500
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-38a1c3c51bfso5077219eec.1
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 21:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797744093; x=1798348893; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Le3OW+0gKZow6KXvgEBfgss6uAvkogpwNFOwAdUiAY4=;
 b=niuApw7C3X2Gs3gYMeBwoExF4KrIoSoXks3ivWDlSPvgk+z/vaDK86n4pDxUj6Vyt/
 uIjTvomWputIaHbt3G8qU13aWm4ROP86gr0oLHhULizSeK9cDki03/3s6G4rO9vp5kox
 y0hiW9q9r6zTKnIPbjOxyRF3PS+FPV38uTKVk9kvFTPlN8ko8Ymtg7FcRzKuAlIuuPRM
 gZhiDX0sAnNBr02BpMHbfuh/9yTSJ+feSuDIB1amlrTFwdnIfTaqwYU+TlopnnZ2yXFI
 CMrEEf7NgR4C5hqjDSULxSrGROBgVaGgHOcGJD8UtIdNPuuogOYE8mqIyjDf7SNh1Ldh
 a0Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797744093; x=1798348893;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Le3OW+0gKZow6KXvgEBfgss6uAvkogpwNFOwAdUiAY4=;
 b=dlhjGJbTupYflLI8zV55JeJtWQYNQMDX8N3q6u0/pShA/0LZNX9/otUkBR/fLXYTh7
 WMnfBlIWpp1KknBIqGayMGrolHh2IyyplEKU7dvjoZseo8D3rYOgT5zpn+pwFGuDS32t
 qIgxKozgndoP8G6x2TCc/NyE7iYG1xqxsVp/ZVuAIUoGoThVK1o6qlE2vaAq30tcFiTP
 Bg9pMq4yAKC6Zp0qO0oCn7HccCQkDxWQbEpjyfJUERsnNK9SEBoYmyg+W3qUOJP7H9mN
 xoMGAT7znsXqirx0fck0qb8FK3Uz2XlfQmuRsO/ho5SNPyq9K4QSqRlv5Uu4aZ2Z8axI
 QGmw==
X-Gm-Message-State: AB4q+uFMf88aHyb/UIypyX24iK8bP3S+Qx+6x33kGTFDUnS5TzEy7k8P
 zrESvc9dEk1/V9BjJsK6YXklwSodxK+MNbR/U8tlhT5hp376Bw92qtzp0oDRXdls
X-Gm-Gg: AZFdTZc+IDold05hWKQFzEaCKPQJ361rL4CCymcsPVCmJjWxxfLoIgDDJgSyG+rwDox
 4GUpYVI9PGj8Sf+hiFoUBXA50xKJDm8QWlyxENFlHhSyZ6WQXszkkCgDV9cB6eaQ3miwYkvE0qg
 NAakbT6sle9gq0nY6uAhd3/7RLD+6rqo3SvysnPLN6Ixq+gKhcEA9RnW09IKMZXVLl+J/J6HU4U
 bVtBEwURKsy8V+63YkXTjeDJkMjHz0Qp6XzUN2z1hPhKyrqkLU2Mx2AfxQCfa9ECyXqpaR8i2xJ
 mCmX6xuOLc6ig+VqnaufCwsgwH/xl6+hwKvSosx8eWdy7VafuvhhuhlC5OossASZHXgQp3cqcUH
 XDAxadOMh6Uo3nWs/5UQIGfAJShkTEdTdSdXNIEt34sFzYCq4dXpd3i96QZBXoh27Hi4oBI+ldP
 y+eDh49PlLmtiIWY6mu/GL/wppLfK24sjej1WA0CIPAVl4tQc9wye5ZXgMMzqRCbbw8pQ+JA55z
 uUFnky0akyEk1hubzB6Yt2B+KCMDG4ZQDrK/9WvTt/sKeSEscNSA7tDIFeoLuWfE8LDUDD71t3q
 lmJ3uDy1nQztZYtxBY1zdD6+36Ptpf92Ykf6/sLQ5toy/yxpoDB6+xg4Q8ytdjk=
X-Received: by 2002:a05:701a:cc1c:20b0:1ba:5489:6067 with SMTP id
 a92af1059eb24-1c1c3fba7bdmr3146818c88.31.1797744092980; 
 Sat, 19 Dec 2026 21:21:32 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15eb451f9sm12280695c88.7.2026.12.19.21.21.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 21:21:32 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH] linux-user/ppc: put the high word first in 32-bit semid64_ds
Date: Sun, 20 Dec 2026 14:21:30 +0900
Message-ID: <20261220052130.87941-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1333;
 envelope-from=takano32@gmail.com; helo=mail-dy1-x1333.google.com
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

On 32-bit powerpc the kernel's semid64_ds stores each time as the
high word followed by the low word.  ppc has no semid64_ds of its own,
so it uses the generic layout with the low word first, and the time
that IPC_STAT writes lands in the slot the guest reads as the high
word; sem_otime and sem_ctime come back as whatever the buffer held.

Add the powerpc layout to ppc/target_structs.h, as mips, x86_64 and
xtensa already do.  64-bit powerpc keeps the generic layout.

The test skips hppa and 32-bit sparc, which have the same layout as
32-bit powerpc and the same problem.

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/ppc/target_structs.h            | 18 ++++++++
 tests/tcg/multiarch/linux/linux-sem-time.c | 48 ++++++++++++++++++++++
 tests/tcg/multiarch/meson.build            |  1 +
 3 files changed, 67 insertions(+)
 create mode 100644 tests/tcg/multiarch/linux/linux-sem-time.c

diff --git a/linux-user/ppc/target_structs.h b/linux-user/ppc/target_structs.h
index 520e32664f0..02e78609574 100644
--- a/linux-user/ppc/target_structs.h
+++ b/linux-user/ppc/target_structs.h
@@ -57,4 +57,22 @@ struct target_shmid_ds {
     abi_ulong __unused6;
 };
 
+#define TARGET_SEMID64_DS
+
+/* On 32-bit, the high word of each time comes first. */
+struct target_semid64_ds {
+    struct target_ipc_perm sem_perm;
+#if TARGET_ABI_BITS == 32
+    abi_ulong __unused1;
+#endif
+    abi_ulong sem_otime;
+#if TARGET_ABI_BITS == 32
+    abi_ulong __unused2;
+#endif
+    abi_ulong sem_ctime;
+    abi_ulong sem_nsems;
+    abi_ulong __unused3;
+    abi_ulong __unused4;
+};
+
 #endif
diff --git a/tests/tcg/multiarch/linux/linux-sem-time.c b/tests/tcg/multiarch/linux/linux-sem-time.c
new file mode 100644
index 00000000000..383c79817ea
--- /dev/null
+++ b/tests/tcg/multiarch/linux/linux-sem-time.c
@@ -0,0 +1,48 @@
+/*
+ * Test that semctl(IPC_STAT) reports sem_otime and sem_ctime.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#include <assert.h>
+#include <string.h>
+#include <sys/utsname.h>
+#include <sys/ipc.h>
+#include <sys/sem.h>
+#include <time.h>
+
+union semun {
+    int val;
+    struct semid_ds *buf;
+};
+
+int main(void)
+{
+    struct sembuf op = { .sem_num = 0, .sem_op = 1, .sem_flg = 0 };
+    struct semid_ds ds;
+    union semun arg = { .buf = &ds };
+    time_t before, after;
+    struct utsname u;
+    int id;
+
+    /*
+     * hppa and 32-bit sparc put the high word of each time first, like
+     * 32-bit ppc, but QEMU does not handle them yet.
+     */
+    assert(uname(&u) == 0);
+    if (!strcmp(u.machine, "parisc") || !strcmp(u.machine, "sparc")) {
+        return 0;
+    }
+
+    before = time(NULL);
+    id = semget(IPC_PRIVATE, 1, IPC_CREAT | 0600);
+    assert(id != -1);
+    assert(semop(id, &op, 1) == 0);
+    after = time(NULL);
+
+    memset(&ds, 0, sizeof(ds));
+    assert(semctl(id, 0, IPC_STAT, arg) == 0);
+    assert(ds.sem_otime >= before && ds.sem_otime <= after);
+    assert(ds.sem_ctime >= before && ds.sem_ctime <= after);
+    assert(semctl(id, 0, IPC_RMID) == 0);
+    return 0;
+}
diff --git a/tests/tcg/multiarch/meson.build b/tests/tcg/multiarch/meson.build
index 8f2f57d9ab4..78cb8eceeaa 100644
--- a/tests/tcg/multiarch/meson.build
+++ b/tests/tcg/multiarch/meson.build
@@ -58,6 +58,7 @@ tests += {
 tests += {
   multiarch/'linux/linux-madvise.c': {},
   multiarch/'linux/linux-null-buffer.c': {},
+  multiarch/'linux/linux-sem-time.c': {},
   multiarch/'linux/linux-shmat-maps.c': {},
   multiarch/'linux/linux-shmat-null.c': {},
   multiarch/'linux/linux-sigrtminmax.c': {},

base-commit: e3245deb0de0f44ac2b779cda2ff21fb0f1b0e49
-- 
2.53.0


