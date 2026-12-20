Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3EE606A332
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 05:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xWy/v7qB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf9in-0006EU-Nc; Sun, 20 Dec 2026 00:44:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xf9im-0006Dy-Dk
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 00:44:36 -0500
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xf9ik-000332-K6
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 00:44:36 -0500
Received: by mail-pg1-x536.google.com with SMTP id
 41be03b00d2f7-ce1b8d16c31so1491695a12.1
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 21:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797745473; x=1798350273; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2cMpvmJpGgEqpez3JViupcBNXTrwBdPRbcqwgq8dZVY=;
 b=xWy/v7qBzEK80pwQ5gatiAMd284ipYXxZKtY5dT8U7+xhh3KOY/TtRAF9gXTKv71J6
 sPVJYtHcqH1HHhp5lFDzMcWLxuHV4R45kMu3QbH3E3XpJ662b5AgcK42+H2Gc0K+BI2i
 5LcLFXUtP4Q7ORmks5QODIWz2Xn8+BoFyouHw+d4Dt27uou4ypVvuXpMFM58KadyB7nf
 jBnZ/jt/pb8RsclF6sw4n4Z+Y/9bNantU/HcvSXg4aYHT2arEwwHfmFf/gjTeceb6Px+
 +Sk4eS3SbzmJe3hiPeTWuyCH/HfyGVPxQBaQ2bJhrphFyOja/nHCKlzPcpeKy3Yz6b23
 rv6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797745473; x=1798350273;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2cMpvmJpGgEqpez3JViupcBNXTrwBdPRbcqwgq8dZVY=;
 b=aLB7zJ5VdhD0BYekiGNNO6o1uD70wKmiH85NBikI1xu+N2Z072hq9EL6DJQoRw0A4X
 YV0ML+hB2T9+N/wpezSO0Jn149QlHWduDGxyuzJjBYDcAhmZX5RUe4JK5GYG1Qtg+IMC
 0LvCwJ0eRhPmjq6XiAPCB3FNGgCxnxT80wtJFgb5wGIH0bC7OXsp++ideU0x7GTN96Ts
 G9Z9sj7slk0HohLAOyHe8CE/+DNCGRfnKU/rvndAHeySnHoqUTcV86ziOM2yN2Om6yi0
 oGllgILlGaDiyzAx5ILWbUVNViaarmY+ML/m4IDdLU80rlfqoCFRNzEtr4Nce98XBStg
 e6pQ==
X-Gm-Message-State: AB4q+uGu5IDiHWf58NwNhoDHDEDRu5ioQf0OgjrSkRoeOsLKvyQVwv2e
 AhJkQFUQZYxLalrrhvs6k2dYURP+Iq9sBkNxt5v/gqF27AAjW0wvtfD+2RgW6u/5UBU=
X-Gm-Gg: AZFdTZfoSD/nrLuT7EcyYFXNPjOM7n8qsIryTD8xN34L99GvDMFjwMMbedr8HpyvYe1
 XJ9Pywsc113XB2N86kUnzHJLHb3i/KFnYA3+oada4HFwiKxFjWm68PEE62zCcng/CRA0tnSZ63A
 od0hFQ3tL3TujgsaiIGwk1IPrBm7tlGX22PMPbfgA/PYwriPli84qPU1WDOTrwg6XUbbkjKBSAA
 4NnOgNQGG7j/jBrK1B6+3+gbv7KVHD52J2Jums1BPLjl0H+HTieeWBG8s2zJZ4NtJqJgZk9W/Th
 WU56z6fkidmvfn2+JZWMrtd/PUckR3epvChNciz/W5Vnwdg9HHe7dQsDISpTeW+06i9LLaNEF1Z
 uvXjTCbJ5TNS0Zleu1dz5pERJezx9IN0AuLXCaTucv5k8G7+lr98QPmLTj9CqktvcG6K7gpten+
 t9YykA5MMi/9Xmn9mlniDmbH7PR09wEoCDPt/g4j+TVj7T3QVh3GEvOI+vmnTH3XPVehbq5eN3q
 5fjIVlZf0ZfK8fJaaSG7r/FsY2WQQWIaU5zJPSOc53hLA/luc4bcQ7RHE13/fhASgEskh1P0QcK
 zE12wHw6u/Fe7VzK9LHvwHaU5oh3tlyBA8LT+V9UNA==
X-Received: by 2002:a17:90b:3b4b:b0:3b0:e2a9:3466 with SMTP id
 98e67ed59e1d1-3b9b3f24f72mr2626006a91.16.1797745472865; 
 Sat, 19 Dec 2026 21:44:32 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98c4ed87bsm6019962a91.2.2026.12.19.21.44.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 21:44:32 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH 1/3] linux-user: limit the address buffer to a sockaddr_storage
Date: Sun, 20 Dec 2026 14:44:25 +0900
Message-ID: <20261220054427.110917-2-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220054427.110917-1-takano32@gmail.com>
References: <20261220054427.110917-1-takano32@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::536;
 envelope-from=takano32@gmail.com; helo=mail-pg1-x536.google.com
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

do_accept4(), do_getpeername(), do_getsockname() and do_recvfrom()
allocate the guest's addrlen bytes on the stack, so a large addrlen
crashes QEMU.  The kernel never returns an address longer than struct
sockaddr_storage, so allocate at most that much; the length reported
back to the guest stays the full one, as in move_addr_to_user().

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/syscall.c                      | 19 +++++-----
 tests/tcg/multiarch/linux/linux-big-len.c | 43 +++++++++++++++++++++++
 tests/tcg/multiarch/meson.build           |  1 +
 3 files changed, 52 insertions(+), 11 deletions(-)
 create mode 100644 tests/tcg/multiarch/linux/linux-big-len.c

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index d2a6cfb4547..ae7a191b25c 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -3550,9 +3550,8 @@ static abi_long do_accept4(int fd, abi_ulong target_addr,
         return -TARGET_EFAULT;
     }
 
-    addr = alloca(addrlen);
-
-    ret_addrlen = addrlen;
+    ret_addrlen = MIN(addrlen, sizeof(struct sockaddr_storage));
+    addr = alloca(ret_addrlen);
     ret = get_errno(safe_accept4(fd, addr, &ret_addrlen, host_flags));
     if (!is_error(ret)) {
         host_to_target_sockaddr(target_addr, addr, MIN(addrlen, ret_addrlen));
@@ -3582,9 +3581,8 @@ static abi_long do_getpeername(int fd, abi_ulong target_addr,
         return -TARGET_EFAULT;
     }
 
-    addr = alloca(addrlen);
-
-    ret_addrlen = addrlen;
+    ret_addrlen = MIN(addrlen, sizeof(struct sockaddr_storage));
+    addr = alloca(ret_addrlen);
     ret = get_errno(getpeername(fd, addr, &ret_addrlen));
     if (!is_error(ret)) {
         host_to_target_sockaddr(target_addr, addr, MIN(addrlen, ret_addrlen));
@@ -3614,9 +3612,8 @@ static abi_long do_getsockname(int fd, abi_ulong target_addr,
         return -TARGET_EFAULT;
     }
 
-    addr = alloca(addrlen);
-
-    ret_addrlen = addrlen;
+    ret_addrlen = MIN(addrlen, sizeof(struct sockaddr_storage));
+    addr = alloca(ret_addrlen);
     ret = get_errno(getsockname(fd, addr, &ret_addrlen));
     if (!is_error(ret)) {
         host_to_target_sockaddr(target_addr, addr, MIN(addrlen, ret_addrlen));
@@ -3719,8 +3716,8 @@ static abi_long do_recvfrom(int fd, abi_ulong msg, size_t len, int flags,
             ret = -TARGET_EINVAL;
             goto fail;
         }
-        addr = alloca(addrlen);
-        ret_addrlen = addrlen;
+        ret_addrlen = MIN(addrlen, sizeof(struct sockaddr_storage));
+        addr = alloca(ret_addrlen);
         ret = get_errno(safe_recvfrom(fd, host_msg, len, flags,
                                       addr, &ret_addrlen));
     } else {
diff --git a/tests/tcg/multiarch/linux/linux-big-len.c b/tests/tcg/multiarch/linux/linux-big-len.c
new file mode 100644
index 00000000000..d0c9019b43d
--- /dev/null
+++ b/tests/tcg/multiarch/linux/linux-big-len.c
@@ -0,0 +1,43 @@
+/*
+ * Test syscalls that take a buffer length from the guest with very
+ * large lengths.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#include <assert.h>
+#include <errno.h>
+#include <stdlib.h>
+#include <sys/mman.h>
+#include <sys/socket.h>
+#include <unistd.h>
+
+#define BIG_LEN (16 * 1024 * 1024)
+
+static void test_sockaddr_len(void *buf)
+{
+    socklen_t len;
+    char c;
+    int sv[2];
+
+    assert(socketpair(AF_UNIX, SOCK_DGRAM, 0, sv) == 0);
+    len = BIG_LEN;
+    assert(getsockname(sv[0], buf, &len) == 0);
+    len = BIG_LEN;
+    assert(getpeername(sv[0], buf, &len) == 0);
+    len = BIG_LEN;
+    assert(recvfrom(sv[0], &c, 1, MSG_DONTWAIT, buf, &len) == -1);
+    assert(errno == EAGAIN);
+    close(sv[0]);
+    close(sv[1]);
+}
+
+int main(void)
+{
+    void *buf;
+
+    buf = mmap(NULL, BIG_LEN, PROT_READ | PROT_WRITE,
+               MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+    assert(buf != MAP_FAILED);
+    test_sockaddr_len(buf);
+    return EXIT_SUCCESS;
+}
diff --git a/tests/tcg/multiarch/meson.build b/tests/tcg/multiarch/meson.build
index 8f2f57d9ab4..4e4f18ac471 100644
--- a/tests/tcg/multiarch/meson.build
+++ b/tests/tcg/multiarch/meson.build
@@ -56,6 +56,7 @@ tests += {
 
 # Linux tests
 tests += {
+  multiarch/'linux/linux-big-len.c': {},
   multiarch/'linux/linux-madvise.c': {},
   multiarch/'linux/linux-null-buffer.c': {},
   multiarch/'linux/linux-shmat-maps.c': {},
-- 
2.53.0


