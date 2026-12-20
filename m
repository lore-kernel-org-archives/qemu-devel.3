Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06F49606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 17:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMXWafjr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfL5S-0004Q7-Qe; Sun, 20 Dec 2026 12:52:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xfL5O-0004ON-Ce
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 12:52:42 -0500
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xfL5M-0004i9-Nx
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 12:52:42 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 221A9605EE;
 Sun, 20 Dec 2026 17:52:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D94371F000D9;
 Sun, 20 Dec 2026 17:52:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797789159;
 bh=svkvVrJZyhzkkt1i+5Hdx795qwM6MEotbm9NJZtDoq4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=IMXWafjr2TIA5ehNQXw+95jh3i8L6GkBWu1SkWx/A5ywUyr00nBIRYGZyJpzat3n1
 WCw7t+RT2ACzn+vuubB2jNQzYjZjj52BXVUXwguT9gLYnIu9sDj/YdjqPHaUKNRoSB
 iKtZ7Dz+NRP1ngA1p/ApzrWCUVBS0ffEqq1TTw+DCMwt8Neb6ptMPk70VIUAUsKHQL
 DX2W0Fe3UGObuKZcI5UVhnqK5yixSLFTIbcodk9ZnA6uMJ4Hgby6KbtgL/QfpUMJqm
 5azRGyypNQjSaAhRqujQEsjpxkVLg1388jMc1fd3eH6rBJ8u+mHaDJeAPXjlOxdC1P
 qZ5prn5c/IUTQ==
From: Helge Deller <deller@kernel.org>
To: Richard Henderson <richard.henderson@linaro.org>,
	qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>,
	TAKANO Mitsuhiro <takano32@gmail.com>
Subject: [PULL v3 13/18] linux-user: return EINVAL when mremap's new_size
 rounds to zero
Date: Sun, 20 Dec 2026 18:52:12 +0100
Message-ID: <20261220175217.13751-14-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220175217.13751-1-deller@kernel.org>
References: <20261220175217.13751-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2600:3c04:e001:324:0:1991:8:25;
 envelope-from=deller@kernel.org; helo=tor.source.kernel.org
X-Spam_score_int: -57
X-Spam_score: -5.8
X-Spam_bar: -----
X-Spam_report: (-5.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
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

target_mremap() does not check that new_size survives page alignment.  A
new_size that rounds to 0 reaches mmap_find_vma() as a length of zero: a
32-bit guest hits the assert in page_find_range_empty(), and a 64-bit
guest gets ENOMEM where the kernel reports EINVAL.

Return EINVAL when the aligned new_size is 0, before any mapping is
touched.

Fixes: 4c13048e02d9 ("linux-user: Use page_find_range_empty for mmap_find_vma_reserved")
AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 linux-user/mmap.c               |  5 +++++
 tests/tcg/multiarch/test-mmap.c | 21 +++++++++++++++++++++
 2 files changed, 26 insertions(+)

diff --git a/linux-user/mmap.c b/linux-user/mmap.c
index 273f931e75..3106b09d0a 100644
--- a/linux-user/mmap.c
+++ b/linux-user/mmap.c
@@ -1129,6 +1129,11 @@ abi_long target_mremap(abi_ulong old_addr, abi_ulong old_size,
     int prot;
     void *host_addr;
 
+    if (TARGET_PAGE_ALIGN(new_size) == 0) {
+        errno = EINVAL;
+        return -1;
+    }
+
     if (((flags & MREMAP_FIXED) &&
          !guest_range_valid_untagged(new_addr, new_size)) ||
         ((flags & MREMAP_MAYMOVE) == 0 &&
diff --git a/tests/tcg/multiarch/test-mmap.c b/tests/tcg/multiarch/test-mmap.c
index 848c197029..6e719dc276 100644
--- a/tests/tcg/multiarch/test-mmap.c
+++ b/tests/tcg/multiarch/test-mmap.c
@@ -467,6 +467,27 @@ void check_invalid_mmaps(void)
     fail_unless(addr == MAP_FAILED);
     fail_unless(errno == EFAULT);
 
+    /*
+     * A new size which is, or rounds up to, zero is invalid.  Use the raw
+     * syscall: musl's mremap() fails a new size of SIZE_MAX with ENOMEM
+     * before entering the kernel.
+     */
+    addr = mmap(NULL, pagesize, PROT_READ, MAP_SHARED | MAP_ANONYMOUS, -1, 0);
+    fail_unless(addr != MAP_FAILED);
+    errno = 0;
+    fail_unless(syscall(SYS_mremap, addr, (size_t)pagesize, (size_t)0,
+                        MREMAP_MAYMOVE) == -1);
+    fail_unless(errno == EINVAL);
+    errno = 0;
+    fail_unless(syscall(SYS_mremap, addr, (size_t)0, (size_t)0,
+                        MREMAP_MAYMOVE) == -1);
+    fail_unless(errno == EINVAL);
+    errno = 0;
+    fail_unless(syscall(SYS_mremap, addr, (size_t)pagesize, SIZE_MAX,
+                        MREMAP_MAYMOVE) == -1);
+    fail_unless(errno == EINVAL);
+    munmap(addr, pagesize);
+
     fprintf(stdout, " passed\n");
 }
 
-- 
2.54.0


