Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22CC1606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 05:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBkX6vHh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf9Q9-0002t3-0X; Sun, 20 Dec 2026 00:25:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xf9Q1-0002rx-3r
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 00:25:14 -0500
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xf9Pz-0006mw-CN
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 00:25:12 -0500
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3bb70e0be6fso146894a91.2
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 21:25:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797744310; x=1798349110; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=W/tf1CLrrR6dSCH+KicxaNOi8gaA6GcVcNk2ypNcFXs=;
 b=kBkX6vHhWbMz9MsPdbiPxTGLon+7MVv93EwpA5tyryXywZpwRFseCFNz9hrt9jq16h
 nZmQ6UBG0YKbvRGPy52PVX8UUtJhijFUpC4bPh4J6SBZLg1DqZoguhsdVhRjV1uf65Bt
 FCkW35S2Nf2zydprZ1G0Qb3hUyoNCHGuV7D8HoMXK10iRStG9ASIApptJ9LfhWvmuTA+
 4XjaThIq+i2e0tJ7gyHvo0h2PXlQFUN7qOXi+40BhrLrTca8uFHf1mbQInzRMTzV3SZi
 dF+9xKHDbYuwrjjMSDkSPEJGyloJITPl24+3g2A97GGnsz58q6nXlHEOBM20HNuih5Ad
 Va7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797744310; x=1798349110;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=W/tf1CLrrR6dSCH+KicxaNOi8gaA6GcVcNk2ypNcFXs=;
 b=o1brd7khdPVL/IqJTjreOmpW4uEg9wjHXBRGCFlcfdpUDO/XXXfu6Tv4OhiuqBYioD
 AGWHFeYZM61nE1ycbD8JY9h46BbMN+wIsLfvU/C7rkHLZ9xFMOS1IoGbO+4ppGYxIjbA
 TP7sdiriFve2qSrqVWDPanriSz1Q27FmdyWM9QNxAXsVprUCWHEgXHhv3VyAO7m17Fpu
 wDLrZVPc3NstsHsY6vF4ndEVHVQiXe4XOJinlNe2T82Ynr1RW7C12YM9vr5CYxx6ucwZ
 PB4mqE6bRCUAbXhgZJKRVnM6dIj+oF/y1hGyXN6gHdF+v/oWlDOSdDJdkPe5KCW7I5Ao
 L+sQ==
X-Gm-Message-State: AB4q+uFa3zToU2w01cuHvChURbNneCm7MJtO5XxlZaGPnwO9YxB1L4qj
 Yx6zWoXvKYv38K2pq9873Ak3caRN23ISc/biYOWj2Rnmv9JtCtzupU9SRVqJpKyJ
X-Gm-Gg: AZFdTZfhCA+eI+RlJyCbyBjdprPFIcLVgfcZhqwlZnfqAYvGlByJyAVNthHhgexzZup
 PHngclRNREK0uLhDx/GIBXZqdx8FmSJtFlX6e1+J8/Lwga7w1m5fvtEtTK12suTVBwEqqIfz1NS
 Xx0JIslNsYkXLJNHXhSjsbPqN6YkNw+gtUlpSyRvXLG81wFAleZLEjDLJ89JPSLPe0Z/cIVIrSY
 v1rh2faRLEOjtrA6l+X+YTATsFAfB+Az3V8M9DcELMYtjnUF1FsEfJJEACIQMufZGXcw4v14aBP
 3vHwUzuFSrJ9OD7aJV2mUi6lRU+DCPbLGSSY1EhA8SdeanPpHMbQU/dRAAGUB/fbT9B/Erzd547
 O647c9T1FvwTTJi5IwJBFMlSUnRruemJ0lm3duIBFm7hcoFUjUwadwtuJxNdztmEX+oPMdmrTR1
 kwS9/LFBvAYoOaiXQmNAZocEk5CTVEo8LXwsTQVzUfT/FJP1mZoFpknbUrhLmNmPBPD2uMvnXPd
 fwhogbmkM1LMm3a2XsjZXoajRSWovgCHLzNvwCIpOTJ/shgaHmtZbv9ph9a0WFRl6iYuCtvoYgw
 TqpQIoT0Wly8Tedd5VVyHFF8LU5VNX+KDHXRdyYEQw==
X-Received: by 2002:a17:90b:278f:b0:3b3:bd07:6646 with SMTP id
 98e67ed59e1d1-3b9b4364cbfmr2612168a91.52.1797744309633; 
 Sat, 19 Dec 2026 21:25:09 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9c41db686sm3616504a91.10.2026.12.19.21.25.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 21:25:09 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH 3/3] linux-user: allocate the control buffer of
 sendmsg/recvmsg on the heap
Date: Sun, 20 Dec 2026 14:25:01 +0900
Message-ID: <20261220052502.92501-4-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220052502.92501-1-takano32@gmail.com>
References: <20261220052502.92501-1-takano32@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=takano32@gmail.com; helo=mail-pj1-x1030.google.com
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

do_sendrecvmsg_locked() allocates twice the guest's msg_controllen on
the stack, so a large msg_controllen crashes QEMU even for recvmsg(),
where the kernel never copies the buffer.  Allocate it with
g_try_malloc0() instead, and fail with ENOMEM if that fails.

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/syscall.c                         |  9 +++++++--
 tests/tcg/multiarch/linux/linux-socket-len.c | 21 ++++++++++++++++++++
 2 files changed, 28 insertions(+), 2 deletions(-)

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index c6315f337aa..b38211ec561 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -3345,6 +3345,7 @@ static abi_long do_sendrecvmsg_locked(int fd, struct target_msghdr *msgp,
     abi_ulong count;
     struct iovec *vec;
     abi_ulong target_vec;
+    g_autofree void *control = NULL;
 
     if (msgp->msg_name) {
         msg.msg_namelen = tswap32(msgp->msg_namelen);
@@ -3374,8 +3375,12 @@ static abi_long do_sendrecvmsg_locked(int fd, struct target_msghdr *msgp,
         msg.msg_namelen = 0;
     }
     msg.msg_controllen = 2 * tswapal(msgp->msg_controllen);
-    msg.msg_control = alloca(msg.msg_controllen);
-    memset(msg.msg_control, 0, msg.msg_controllen);
+    control = g_try_malloc0(msg.msg_controllen);
+    if (msg.msg_controllen && !control) {
+        ret = -TARGET_ENOMEM;
+        goto out2;
+    }
+    msg.msg_control = control;
 
     msg.msg_flags = tswap32(msgp->msg_flags);
 
diff --git a/tests/tcg/multiarch/linux/linux-socket-len.c b/tests/tcg/multiarch/linux/linux-socket-len.c
index fac934ff4c4..208983b477c 100644
--- a/tests/tcg/multiarch/linux/linux-socket-len.c
+++ b/tests/tcg/multiarch/linux/linux-socket-len.c
@@ -3,6 +3,7 @@
  *
  * SPDX-License-Identifier: GPL-2.0-or-later
  */
+#define _GNU_SOURCE
 #include <assert.h>
 #include <errno.h>
 #include <stdlib.h>
@@ -49,6 +50,25 @@ static void test_msg_namelen(int fd)
     assert(errno == EINVAL);
 }
 
+static void test_msg_controllen(int fd)
+{
+    char buf[1];
+    struct iovec iov = { .iov_base = buf, .iov_len = sizeof(buf) };
+    struct msghdr msg = {
+        .msg_iov = &iov,
+        .msg_iovlen = 1,
+        .msg_control = buf,
+        .msg_controllen = 0x1000000,
+    };
+    struct mmsghdr mmsg[2] = { { .msg_hdr = msg }, { .msg_hdr = msg } };
+
+    /* Nothing is queued, and the kernel does not copy the control. */
+    assert(recvmsg(fd, &msg, MSG_DONTWAIT) == -1);
+    assert(errno == EAGAIN);
+    assert(recvmmsg(fd, mmsg, 2, MSG_DONTWAIT, NULL) == -1);
+    assert(errno == EAGAIN);
+}
+
 int main(void)
 {
     int sv[2];
@@ -56,6 +76,7 @@ int main(void)
     assert(socketpair(AF_UNIX, SOCK_DGRAM, 0, sv) == 0);
     test_addr_len(sv[0]);
     test_msg_namelen(sv[0]);
+    test_msg_controllen(sv[0]);
     close(sv[0]);
     close(sv[1]);
     return EXIT_SUCCESS;
-- 
2.53.0


