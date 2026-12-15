Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 248BD606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZL4Cril
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTyr-00009t-KG; Tue, 15 Dec 2026 09:58:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTyp-00009Q-Nu
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:58:15 -0500
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTyn-0006st-T4
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:58:15 -0500
Received: by mail-pg1-x536.google.com with SMTP id
 41be03b00d2f7-cdac6d19ddaso398793a12.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797346692; x=1797951492; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZcGJaSUMaP+sfM6L1126de7g36XuXLByaPdH0031Sjo=;
 b=fZL4Cril6mMCmL+0pDftguwPpdZYa/Gsvun/kOiXN83BnFnse6MUgAgWee9SbrMsIq
 wcZ+x91zy1F2UW0x6VcbxJUcNx01JITxSm7oWCszrn4kmAB320PkrOdianLdOpzxA3U5
 7S64pvmqcjQz4z/6Br0fLSXDW8Xm5zlaHI9FhClKs50jvaL7qSSy2D+SfXRvt5mVwAiF
 eTXg2hILe0JdB+OVpnRBYCYFWyamaOR37CFIE9ScxI5+VgpE4h9diQIunfjuQ8KftwZv
 7oZ4YWgK9nxq1AqAc7DjLV3ZnxUWCqc7YQFq0mkmsRx9h4GjevXiDGMjvdz1n3IqqNv5
 Ws0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346692; x=1797951492;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZcGJaSUMaP+sfM6L1126de7g36XuXLByaPdH0031Sjo=;
 b=OdBQvYCD13s7YX7yZ3yQGzV7asOJDruqWfdT2Hr69PW9xHVALiQm0kkXz5OQksmDnS
 DbUmdTixoueeVCjCJvlp9rrNoeDVqJzEK8chO2w5B1JzWBsWZ9+J1KojiEXj/cgFBs03
 Um4F7xGsS72O/Ihg7l7HPcVU4o/2EnDsk8vCreXqqtmsiVQ7DKYFbh82iTUwde0SdHe8
 9XDiIwKV3pP5CAcN+cPv8QE0eJpWxBKMjdpaprAaWm07BXoNp0SBIFbUDe27swv3sori
 n/3X7kq/cAazbfmBU6ugiK7Cc9uF3DolkyfWYJn/n12WwTC47GjYgZMAz5RAfizDGISF
 t0Wg==
X-Gm-Message-State: AB4q+uF19+bst9oFZXMr5pleBaupXGtE0JoZ9RX/F6nMZMFJT4Xycm1b
 Xn+vdFDTCsEZVXdPDnrkupZokvoiOo1YkzJbpYuhumXTbvahNIrLRf/wjpbKTo82K9Y=
X-Gm-Gg: AZFdTZfN6QxzpUrD2/6j91sU3vKgr0aPp6RNLLX8iq0WfvN8BrIUh22GrCH/SXYCeEa
 inInGYEtlrsf5kzyPKZEb6OB9jej2yn7CqCz8bXtKhRcANix+EWF9Af6gPiWfGQBF4CvXm29py6
 MvpC/UwpXsNxQFQavU9fH/BqFLZfQJQlLBK6S9diItm9m3IofCf19NpFO1i69jOS2r8YeV5EzE7
 DNq1xRWeoHBP8WharEG2/8wipI4n+1MWUwvG7R5j5Rqe7pBZhZUdvvQJ5s1skfE8a5MBXX93ZDr
 6mL6CfEgmmcym5W2/W4rzSRsec8A9WiLODOIahEjYamg4esH6wlzvHO7g7BpvX/kmHipoEWpZGL
 uG2IHOecqqX78AaGMdxyO3NLR91vun2T2ZTFChRH6Sr8QHMiqeY/BRFFYZoSOZkgL8+HEVMZPkq
 Ke8zXGkbKQHnq2mREwQP6cv9eZiQBN//9AxK4ngU6+4ckHhy1AovSThrr/F3GbYP58cJwIk67xM
 fj75SIE/EKy9cQIHLuHJmZ1g2E4BqYEeoyKhGeoyOsQxwsrd46gRnc4Z3q+6EYoxc8ElLsFj0sH
 NLgsx+Q0aVQ/fZuzwM+gQzIo8fzFzCTaiqOYysA/KA==
X-Received: by 2002:a05:6a21:4eb3:b0:400:8048:b929 with SMTP id
 adf61e73a8af0-4234201a340mr9146127637.59.1797346692237; 
 Tue, 15 Dec 2026 06:58:12 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce3c8462575sm1910271a12.23.2026.12.15.06.58.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 06:58:11 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 qemu-stable@nongnu.org
Subject: [PATCH] linux-user: align target_time64_t like a pair of longs
Date: Tue, 15 Dec 2026 14:58:08 +0000
Message-ID: <20261215145809.1172873-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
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
---
 linux-user/syscall.c                   |  6 +++-
 tests/tcg/multiarch/linux/linux-test.c | 39 ++++++++++++++++++++++++++
 2 files changed, 44 insertions(+), 1 deletion(-)

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index d2a6cfb4547..cb5915adc01 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -4229,7 +4229,11 @@ static inline abi_long do_semtimedop(int semid,
 }
 #endif
 
-#define target_time64_t         abi_ullong
+/*
+ * The kernel lays a 32-bit time out as a pair of longs: align it like
+ * abi_ulong, not like abi_ullong.
+ */
+typedef uint64_t target_time64_t __attribute__((aligned(ABI_LONG_ALIGNMENT)));
 #define target_swap_time64(x)   tswap64(x)
 
 struct target_msqid_ds
diff --git a/tests/tcg/multiarch/linux/linux-test.c b/tests/tcg/multiarch/linux/linux-test.c
index 0fa3165602f..1ac53513222 100644
--- a/tests/tcg/multiarch/linux/linux-test.c
+++ b/tests/tcg/multiarch/linux/linux-test.c
@@ -41,6 +41,7 @@
 #include <dirent.h>
 #include <setjmp.h>
 #include <sys/shm.h>
+#include <sys/msg.h>
 #include <assert.h>
 
 #define STACK_SIZE 16384
@@ -536,6 +537,43 @@ static void test_shm(void)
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
@@ -551,5 +589,6 @@ int main(int argc, char **argv)
 
     test_signal();
     test_shm();
+    test_msg();
     return 0;
 }

base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
-- 
2.53.0


