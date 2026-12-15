Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E68EA606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6La6zvV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTwv-0006Ot-Lu; Tue, 15 Dec 2026 09:56:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTwj-0006A2-0I
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:56:06 -0500
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTwh-0006cV-53
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:56:04 -0500
Received: by mail-pg1-x52f.google.com with SMTP id
 41be03b00d2f7-ce1d97764b4so645333a12.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797346561; x=1797951361; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=AHnfskh0dF3YxSW0XRY/OUU76eSInHObKB9lsZw4L3E=;
 b=z6La6zvV6w5OQJKIJvKmX1AU4sm/A8rp9xfcnPfWYHsl8rST38MFbLkm0LdWH2IxZI
 0BxHblHkVNVEzgj254GZaus1F171TDZ3wFR79eVqZFv/Sf3xxFsVDOYImfucKKyN0ddG
 LDzaPTqJjOGhMO756PnT1nZQPrRMwqqx7GfRmJbe2igZ4aTDCzwIbxNX1A1lRwUO/tnf
 6AgeZSQ6w8oTTTg4F5noo9y+yFXk62eKCulWOf7CzvYiQrUwUJiXJFy7mjdi+dSfJ+u9
 TEW/1r3uXY2GUtpQZC9O/BnVoxe81bZYT8zc09iWeyQyMRexlZWbYL5vv646+Fon/ViU
 OZ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346561; x=1797951361;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AHnfskh0dF3YxSW0XRY/OUU76eSInHObKB9lsZw4L3E=;
 b=xW4LZE3gQiBO4VTzhZ1fSxnr/wSonDTiSbFdqCT1nuBsu2ThPxyMEkouDM1e5wygBz
 fRdlwYglBfyVC5IIwH3We+tFfYFa0xfjzopcNkjWo+OD9DHEeuT6MGLP4Tu2VvF7sMVA
 sDaUeQjPu4pIehncLSYA89peWo2O3krAE0OiVrfqsHgSvXKkDfSl1r0r18B6S5Xgjrms
 1IcVAgXzL6TQJbr71EzmlxQ6dhme9JUWrWZ1ZKDdVA96bOvAav8KX/AKNSZEFIL5uUwI
 aP+WMDWmoHSutyIVp3oCtZ+hjTowlZ1hmU8VaX0lWiI4X+l54T/ErVE7bNkw6Jfx07Fg
 +zgw==
X-Gm-Message-State: AB4q+uHKFPv3246RTukZ3pHyU5+NJHX939Ot30WYSZgtL0tvAjlNTZbE
 PQFdPP5Ki4DZVNImHwb43EZPdKb8+obkKODdW5e4Kts8jAoUU0FKsczsVA0y0/po
X-Gm-Gg: AZFdTZdnoOevmzWBbDy8b/VlvzNrR2ZEaTqR3RcbgGeo3MikpbY7PrsX58F2FCcW7RD
 MIpKeu4J9FUah4rafuuSFOQG3zTBWt5njPnkvg4jOYcOznXEpNvjOwTYHYvX2JEaJ3yuDhq2w9k
 REyTqp14/WrRBMWmwvnjEBHj6khksW4JMydgZvhV6YyXO7wSt1P04joSsZ8IuPCXoqr6ZchFBx0
 xnWN/efx16S3O7TE0+pX0Hxmb2OWZ6HSROtIZAzKHiqf89oPuUw7P65OxrJwzUI9ze3BZKTXb1m
 v4+4lQE/lDoGmKaIn4ZTmM8BTInZBL9tRq5gU6EMP9VJSf3sJFZrh6vZ9h+rIXaEosTpQ2NyyQC
 PIzY+MD3aJ7fPZ0x7X3gChMZPD3AJP3OaEqZJIVqSLhMZlbCRhuhB782AmwUX4F2hx4xH9p4Pua
 6tAcvXYE4jX+/PbP021WcrNwm523zA5DFx5u+lnjwveNLukBwthcLvUbOaQbbdr0Il94n0KL8fe
 vig9Cs9g88BA2xEHofCfoS6yONiwbMvM6wMk0bjHxZgLx5fw1WUDs/Tk/Y8jx6wD5icgxD5dhR6
 6+s+cLbeJbbcwiNwe2AXgpJVy4pf3QzjUjORgesiCAI=
X-Received: by 2002:a05:6a21:8201:b0:424:7416:6dfd with SMTP id
 adf61e73a8af0-42474167202mr7985675637.62.1797346560213; 
 Tue, 15 Dec 2026 06:56:00 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce3c8447281sm1939658a12.15.2026.12.15.06.55.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 06:55:59 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH] linux-user: do not write mtype when msgrcv fails
Date: Tue, 15 Dec 2026 14:55:57 +0000
Message-ID: <20261215145557.1170687-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52f;
 envelope-from=takano32@gmail.com; helo=mail-pg1-x52f.google.com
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

do_msgrcv() stores host_mb->mtype into the guest's buffer unconditionally,
so a failed call (EINVAL, E2BIG, ENOMSG, ...) still overwrites the mtype
field the caller set up, with whatever the uninitialised host buffer
holds.

Write the mtype only when the host call returned a message, as bsd-user
already does.

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/syscall.c                     |  4 +-
 tests/tcg/multiarch/linux/linux-msgrcv.c | 79 ++++++++++++++++++++++++
 tests/tcg/multiarch/meson.build          |  1 +
 3 files changed, 83 insertions(+), 1 deletion(-)
 create mode 100644 tests/tcg/multiarch/linux/linux-msgrcv.c

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index d2a6cfb4547..2da396782d6 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -4453,7 +4453,9 @@ static inline abi_long do_msgrcv(int msqid, abi_long msgp,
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
index 00000000000..73ccbe23c0e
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
index 8f2f57d9ab4..8ab8843329c 100644
--- a/tests/tcg/multiarch/meson.build
+++ b/tests/tcg/multiarch/meson.build
@@ -57,6 +57,7 @@ tests += {
 # Linux tests
 tests += {
   multiarch/'linux/linux-madvise.c': {},
+  multiarch/'linux/linux-msgrcv.c': {},
   multiarch/'linux/linux-null-buffer.c': {},
   multiarch/'linux/linux-shmat-maps.c': {},
   multiarch/'linux/linux-shmat-null.c': {},

base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
-- 
2.53.0


