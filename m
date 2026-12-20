Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330B0606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 03:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNeE3kwv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf849-0001Bj-Ko; Sat, 19 Dec 2026 22:58:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xf846-0000yK-El
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:58:30 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xf844-0007A3-S4
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:58:30 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F008741FF6;
 Sun, 20 Dec 2026 03:58:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F283A1F000D9;
 Sun, 20 Dec 2026 03:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797739107;
 bh=VqQt3Ttvl6yWii/tA1QNQ/AYITnxTTiEQZcAxcddHEI=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=TNeE3kwv5ceyIPEZ/2pP/utbt/msPnqT0V77L6ob2kVVrBxGGa0IYCfbXXUQ2fdZ4
 dl0rO3x4SKAFrmvv0hEyk6eSj2DBRXrabS7HNVK9RJ4LzgWsYwcWWGY5eFtDIrcFGi
 B+0QjBjhF6cJ90zHvyT+JMTWGj+KYUxHegLrSfv7nYy3OgRjyLXWWHLKKMCp+5OZbK
 kFojtPtUSKCWa5IR/1iux/09Y8Pep15ZEfyC6hGWPmoHlR51v/bzzb8eqd2nZplI+I
 iNAzHAtUB7JIALu4eOiHDxUM5gHTsx/S30xmnvsbds4eYZDdwi/yhCyfu1XxLbak6w
 44FFSoITA0JgA==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@gmx.de>
Subject: [PULL v2 12/18] linux-user: reject a zero length after page rounding
 in mprotect
Date: Sun, 20 Dec 2026 04:58:02 +0100
Message-ID: <20261220035808.3555-13-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220035808.3555-1-deller@kernel.org>
References: <20261220035808.3555-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.234.252.31; envelope-from=deller@kernel.org;
 helo=sea.source.kernel.org
X-Spam_score_int: -33
X-Spam_score: -3.4
X-Spam_bar: ---
X-Spam_report: (-3.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.272,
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

target_mprotect() aligns len to the guest page size and then only asks
guest_range_valid_untagged() whether the range is usable.  For a 64-bit
guest a length that rounds to 0 passes that test -- start + 0 does not
overflow -- and page_set_flags() marks the whole address space from 0 to
-1 as allocated.

Treat a rounded length of 0 as an invalid range, as munmap and madvise
already do; the kernel returns ENOMEM for it.

Fixes: 7bdc1acc249b ("linux-user: Rewrite target_mprotect")
AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 linux-user/mmap.c               | 2 +-
 tests/tcg/multiarch/test-mmap.c | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/linux-user/mmap.c b/linux-user/mmap.c
index 676964ed8e..273f931e75 100644
--- a/linux-user/mmap.c
+++ b/linux-user/mmap.c
@@ -196,7 +196,7 @@ int target_mprotect(abi_ulong start, abi_ulong len, int target_prot)
         return 0;
     }
     len = TARGET_PAGE_ALIGN(len);
-    if (!guest_range_valid_untagged(start, len)) {
+    if (len == 0 || !guest_range_valid_untagged(start, len)) {
         return -TARGET_ENOMEM;
     }
 
diff --git a/tests/tcg/multiarch/test-mmap.c b/tests/tcg/multiarch/test-mmap.c
index 2bfa529127..825b294394 100644
--- a/tests/tcg/multiarch/test-mmap.c
+++ b/tests/tcg/multiarch/test-mmap.c
@@ -452,6 +452,10 @@ void check_invalid_mmaps(void)
     fail_unless(addr == MAP_FAILED);
     fail_unless(errno == ENOMEM);
 
+    /* Attempt to protect a length that wraps to zero when rounded up.  */
+    fail_unless(mprotect(NULL, SIZE_MAX, PROT_NONE) == -1);
+    fail_unless(errno == ENOMEM);
+
     /* Attempt to remap a region which exceeds the bounds of memory. */
     addr = mremap((void *)((uintptr_t)pagesize * 10), SIZE_MAX & ~(size_t)pagemask, pagesize, 0);
     fprintf(stdout, "%s mremap addr=%p errno=%d\n", __func__, (void *)addr, errno);
-- 
2.54.0


