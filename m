Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D54F0606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 03:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZt98T+F
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf843-0000uT-La; Sat, 19 Dec 2026 22:58:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xf842-0000u3-DG
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:58:26 -0500
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xf840-0006qO-RA
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:58:26 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id ED90543968;
 Sun, 20 Dec 2026 03:58:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F01761F000D9;
 Sun, 20 Dec 2026 03:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797739103;
 bh=rbfx7S4gR7Ri3XFY/+DfNj+HsZvtaH4K1+IWp12pjhE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=LZt98T+FdcTL3odVXr+B+JCerr5D5gaV5cMMdu4dFRTcv8/c9ZOHhajBYoUVM4GSO
 11OUg/a+O0ZYugdfAcqXK7925W/vPTWrsempUZ5/rv6Rn1PGJ44/nAwpUOJSH2oOat
 0LjmkvbI4beg5weKIDhfKnHnuHic0PcL1NQ2IrH/4oBfF9tmmBohcrw0MXp8/hrCdS
 NNMgP8Lyv9z7yp0TcvjVwGAF4bFkwj+QLruItI7TFcX9Ph6KpHwOKkXQfr4LuFWMa9
 ONZjd+em+j7B+w7x1cFn2DozE43q22DFxg/A2L+hqIvMwxH/XVLwBotbZNZBowxE/4
 qPvAiwnyvNvzA==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@gmx.de>
Subject: [PULL v2 09/18] linux-user: validate the filter in
 setsockopt(SO_ATTACH_FILTER)
Date: Sun, 20 Dec 2026 04:57:59 +0100
Message-ID: <20261220035808.3555-10-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220035808.3555-1-deller@kernel.org>
References: <20261220035808.3555-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2600:3c0a:e001:78e:0:1991:8:25;
 envelope-from=deller@kernel.org; helo=sea.source.kernel.org
X-Spam_score_int: -56
X-Spam_score: -5.7
X-Spam_bar: -----
X-Spam_report: (-5.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.272,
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

The kernel's bpf_check_basics_ok() rejects a NULL filter, a zero length
and a length above BPF_MAXINSNS with EINVAL before allocating anything.
do_setsockopt() goes straight to lock_user() and g_try_new(), so those
calls return EFAULT or ENOMEM where the kernel says EINVAL.

Check the three conditions once the program has been read and before the
instructions are locked, in the kernel's order.

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 linux-user/syscall.c                             | 6 ++++++
 tests/tcg/multiarch/linux/linux-sockopt-filter.c | 8 ++++++++
 2 files changed, 14 insertions(+)

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index e44e41a412..cf30c05841 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -2442,6 +2442,12 @@ static abi_long do_setsockopt(int sockfd, int level, int optname,
                 }
 
                 fprog.len = tswap16(tfprog->len);
+                /* Like the kernel's bpf_check_basics_ok() */
+                if (!tfprog->filter || fprog.len == 0 ||
+                    fprog.len > BPF_MAXINSNS) {
+                    unlock_user_struct(tfprog, optval_addr, 1);
+                    return -TARGET_EINVAL;
+                }
                 tfilter = lock_user(VERIFY_READ, tswapal(tfprog->filter),
                                     fprog.len * sizeof(*tfilter), 1);
                 if (!tfilter) {
diff --git a/tests/tcg/multiarch/linux/linux-sockopt-filter.c b/tests/tcg/multiarch/linux/linux-sockopt-filter.c
index 41fb1c5512..bf42bb0ca9 100644
--- a/tests/tcg/multiarch/linux/linux-sockopt-filter.c
+++ b/tests/tcg/multiarch/linux/linux-sockopt-filter.c
@@ -72,5 +72,13 @@ int main(void)
     errno = 0;
     assert(attach(fd, insn, 64) == -1 && errno == EFAULT);
 
+    /* EINVAL comes first, whatever the array looks like. */
+    errno = 0;
+    assert(attach(fd, insn, 0) == -1 && errno == EINVAL);
+    errno = 0;
+    assert(attach(fd, NULL, 1) == -1 && errno == EINVAL);
+    errno = 0;
+    assert(attach(fd, insn, BPF_MAXINSNS + 1) == -1 && errno == EINVAL);
+
     return EXIT_SUCCESS;
 }
-- 
2.54.0


