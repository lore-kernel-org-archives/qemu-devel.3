Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9D6606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwOAryfs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdVgC-0002BE-1W; Tue, 15 Dec 2026 11:47:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdVfy-000232-Sw
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:46:57 -0500
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdVfx-00027M-5D
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:46:54 -0500
Received: by mail-pj1-x1031.google.com with SMTP id
 98e67ed59e1d1-3b83df6b9baso480950a91.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 08:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797353211; x=1797958011; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sbkY6FxdxbiHYOmNV+U7tBgF8VsgxzGHp0WkWtfpABw=;
 b=NwOAryfsM4xBofr54xOMXJfJQG6zUcagapJHTekArRaAFmotfCFmSg0V5Yt2yf78Zj
 ks7QYuRkjyqrq6mrgsexD8v4LmPhG6+Hk1hUgdoQokqkWXiFpKiF0lE/ob75zWU6rXNw
 mdhfya7G/yVlq9mv4kR4NGhF8YFcMLyOUr2U1W1XW/eQ/hZAFmcyUs+Q3L057NER3uQa
 FVAKoMaEBgZI/znFkpdjlwW5/9rcX7TrDykw1cmPtbdGqTTaE4wqNaLMKWcfqCtysRpj
 lJ/ExPQO9vUyAU0uQaFwhJ5z8GKVFUChi3CwuA5LZD9Rt+QHpC+K7RTHnPIlbdaYJosx
 kROA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797353211; x=1797958011;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sbkY6FxdxbiHYOmNV+U7tBgF8VsgxzGHp0WkWtfpABw=;
 b=UJgZvkBSVnNTwYwwIzCTTx+0d8YuT4mk2ME0woDgChk7zXTbwjbbxq8VWA4JP/+Rqf
 uT3geP3a6EZ14hy9GoLqZWUe4UuNWAhrgQH1WA+E6V1N1gGVzJ0lyYBxfsguIOoYH1OA
 rvEP5I/yAkPDmJrfolOvNKhy8aScmgiwjbfrU7O51W0jovHDbBwzYBM9aUft/Nn0Jpwa
 vZdXbYOfxGve6cu/uTt6TiUPbv9zc1mftFYh25r89Rp7fTbeJVtsoEgzrPcHStI53ckU
 Dkdnbg0V10Dz8AwDeevsUnGllvCBY5oFZ4El5y+rP5J7cNJEzcyX2MqKYeZ3QoqXFCMP
 ixzg==
X-Gm-Message-State: AB4q+uFBFlKDzuM7wmr2K++SD6wIHMPDUqwSldiXSh6ZItIC9x/xgL4k
 xvPmEwmbUtJsDstOZUTIhwHw0RxcaVvIn8EbW+/euqHgosf7/hzlcOY8HIOT4wmOvNo=
X-Gm-Gg: AZFdTZdDqvzJITgfmn4B8x7Mxsax+UCaK/odcvgR6RxT0EKCIskdhxpbNdVtgNnUWvV
 4O3Cvh40tdrncS5G/EHjnIzCodjD1L23v1oiHK63Vtx+b8rDDh4q/l21fNZ1PoYI0vSjoT/ISMv
 vgvXJ3UkXhFjaxvIh9jT02AIx9gBc1Ff8wYbj8r47jLAE9I0oep7moOgoNAGO01/NnEyLZcDCJH
 bTTxlLrlrGRt4pTYx3vrFGQ0ldw62y6kbePnxthfzl3eJlx1I5HjUpWAbwmjwXRCVgqDlM5+EHg
 0OltgMYNTQ4TnUk75TIv9GylJBeQHBvNnfqLJozwq/daDaewlScHbdT1ljyl5PX1NYlx4A20puM
 Nt+KvSdxSGcvoavr0/xNv3BGm788JVXonTBBdP0uakviMCOet6+vordcF5FAGWJyjLLrnB64+6C
 PQ4nz29wq3IC/dW2S/TqnspKpBAOWG0HJMxAw1Wdw85+Dyj37dZ2bJX7L5QKQ0ArARAT3vW754v
 93EfE8vhZwukiYLKVN6l9TNgskqTiIXm0UrzwXtlwgl4A/htnBYbhkzlcEsB4L1w1q0r0SBrImA
 yYwJluFmESyWU8UAdgWTpa/GxpSzFfuTcd/mr/u6EA==
X-Received: by 2002:a17:90b:2f8c:b0:3b5:728d:2d1b with SMTP id
 98e67ed59e1d1-3b9461b0d40mr54591a91.43.1797353211039; 
 Tue, 15 Dec 2026 08:46:51 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934ba4ccbsm5074448a91.8.2026.12.15.08.46.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 08:46:50 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 qemu-stable@nongnu.org
Subject: [PATCH v2] linux-user: align target_time64_t like a pair of longs
Date: Tue, 15 Dec 2026 16:46:48 +0000
Message-ID: <20261215164648.1250646-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215145809.1172873-1-takano32@gmail.com>
References: <20261215145809.1172873-1-takano32@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1031;
 envelope-from=takano32@gmail.com; helo=mail-pj1-x1031.google.com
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
v2: reword the comment.  On a 32-bit target the kernel's msqid64_ds
stores each timestamp as a pair of unsigned longs, so it is aligned
like abi_ulong, not like abi_ullong; the patch itself is unchanged.

 linux-user/syscall.c                   |  7 ++++-
 tests/tcg/multiarch/linux/linux-test.c | 39 ++++++++++++++++++++++++++
 2 files changed, 45 insertions(+), 1 deletion(-)

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index d2a6cfb4547..2e3a37bc643 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -4229,7 +4229,12 @@ static inline abi_long do_semtimedop(int semid,
 }
 #endif
 
-#define target_time64_t         abi_ullong
+/*
+ * On a 32-bit target the kernel's msqid64_ds stores each timestamp as
+ * a pair of unsigned longs, so it is aligned like abi_ulong, not like
+ * abi_ullong.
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


