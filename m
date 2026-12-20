Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F681606A693
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 17:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VffqXa+R
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfL5Q-0004PX-Ej; Sun, 20 Dec 2026 12:52:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xfL5K-0004Ld-G3
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 12:52:38 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xfL5H-0004EY-DA
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 12:52:36 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 650A5438FE;
 Sun, 20 Dec 2026 17:52:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5428B1F000DB;
 Sun, 20 Dec 2026 17:52:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797789154;
 bh=rbfx7S4gR7Ri3XFY/+DfNj+HsZvtaH4K1+IWp12pjhE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=VffqXa+R9YCmgkgdxlZ3S8DGjyaBWxhax6f6V+y2CI8i+WHZScn06hnK/MGDk2ed3
 Sb427JfaG25mmqeibXYIg68z6Bl08pYJU3QurrEN/aUUF7vYSVtuQplOl0pgL6Wsp5
 fgYaZVv9V5GCVPDmrXBlZciBiA4Wm7Rlc0Y2bbTI3Yef/az35qVtUo51zfPiIQIB/R
 31h6rz9bp1PFdvwuZ3+nK0W+tzchKv9Vq6uaDyt/8iqXXBtbnkQptBDzVcTMkq7Q54
 1dsDPCx/gXbgKUdmVhlYVDU6LiaPu27BuZbHvSJtmnC7TcZMNj6V6uVS8RsTFD/4pz
 x/zztx50vimYQ==
From: Helge Deller <deller@kernel.org>
To: Richard Henderson <richard.henderson@linaro.org>,
	qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>,
	TAKANO Mitsuhiro <takano32@gmail.com>
Subject: [PULL v3 09/18] linux-user: validate the filter in
 setsockopt(SO_ATTACH_FILTER)
Date: Sun, 20 Dec 2026 18:52:08 +0100
Message-ID: <20261220175217.13751-10-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220175217.13751-1-deller@kernel.org>
References: <20261220175217.13751-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.234.252.31; envelope-from=deller@kernel.org;
 helo=sea.source.kernel.org
X-Spam_score_int: -34
X-Spam_score: -3.5
X-Spam_bar: ---
X-Spam_report: (-3.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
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


