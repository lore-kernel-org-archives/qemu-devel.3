Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B8F606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 22:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nqRXeBep
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeglQ-0005eg-AW; Fri, 18 Dec 2026 17:49:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xegl7-0005PO-HF
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:49:07 -0500
Received: from tor.source.kernel.org ([172.105.4.254])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xegl6-0005UO-3J
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:49:05 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7946160D16;
 Fri, 18 Dec 2026 22:49:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 978861F000D9;
 Fri, 18 Dec 2026 22:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797634143;
 bh=fayuPu46hLgzJMz5bjL2r3Ha5/ZIK9Ztly4HBstYn7Q=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=nqRXeBepiv5h7VRCcJDfj9Y730O9yLTpGGCIN6p64SgFYBda8BrHiVo+nNhAB8WCN
 EpbJ4Fo96vGTNKpXv7Y+/ZHaj53JP1bP9cyeR3v7zEhUZ3UVWg4oMCdDm2F8jLQ3A1
 MrtSfzELZyncoBBlJdpemd0t8dWiypKlBSpFz2laBUXJxqNV4GppE6D6+DbHcCECXP
 PbSS6+FScp/Sdm95ib4+0IzCxvvKCpQg2FFCJ7RG+tuGM2fcopaPpYHdNuLCa3Rv1w
 Z123saxzev+SicrDMRhiSZaaFYPVQOXXTh/myyXp7e7ET2jANjg+N6Q8DOBFf5qjw9
 ljpID7bT63hhg==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>,
 TAKANO Mitsuhiro <takano32@gmail.com>
Subject: [PULL 13/19] linux-user: reject a zero length after page rounding in
 mprotect
Date: Fri, 18 Dec 2026 23:48:26 +0100
Message-ID: <20261218224833.3097-14-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218224833.3097-1-deller@kernel.org>
References: <20261218224833.3097-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.105.4.254; envelope-from=deller@kernel.org;
 helo=tor.source.kernel.org
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index b960a45d4f..532f329bb5 100644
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


