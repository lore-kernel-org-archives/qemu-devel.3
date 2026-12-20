Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89571606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 03:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QZxX5gA+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf84B-0001Mq-L4; Sat, 19 Dec 2026 22:58:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xf849-0001Ao-5Z
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:58:33 -0500
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xf847-0007Od-EO
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:58:32 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C9C3D601D3;
 Sun, 20 Dec 2026 03:58:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A275B1F000D9;
 Sun, 20 Dec 2026 03:58:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797739110;
 bh=mQFrQE8kInTuMkJFkEvr549uk2Fd+g5YVR9DF38LYI4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=QZxX5gA+Zz2OR9K6RYmlPfWK+q/ttmrKg1/MLU2tCO1Na9Xw4sGr1d5ynhZkcv9/Y
 AtQ+2YT2lWukJkyzpead45mVZ8JQCDfhT09sDH+3jt1qaCsIy0Po4eGPl4WOpYiWvv
 8Jw3YmKg8dQcy9pfIAFv67k29VQgs2YJEBYUNuQBTzPSg1U+QtJCOcYi0IuCdyqr9t
 Yl4O3SkGUiFvSQO/97ToLQGkmnx493zeYfNEF7t5AHS0gZ2qxYJy9OCFKMWrP4BvfV
 4Mhu/VU3sB+Ejsk2wKDvOzMVRO6878sj3X4JV1CzsXF5jO83HWjlO+bIU5sBBaIyh4
 WWLqpbkVpy+NA==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@gmx.de>
Subject: [PULL v2 14/18] linux-user: check mremap's new_size against the host
 page size too
Date: Sun, 20 Dec 2026 04:58:04 +0100
Message-ID: <20261220035808.3555-15-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220035808.3555-1-deller@kernel.org>
References: <20261220035808.3555-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2600:3c04:e001:324:0:1991:8:25;
 envelope-from=deller@kernel.org; helo=tor.source.kernel.org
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

The new_size check rounds to the target page size.  On a host whose page
is larger than the guest's, a new_size below the host page size still
rounds to 0 there and the zero length reaches mmap_find_vma() again.

Round to the host page size in the same check.

AI-used-for: code
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 linux-user/mmap.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/linux-user/mmap.c b/linux-user/mmap.c
index 3106b09d0a..b49705ff62 100644
--- a/linux-user/mmap.c
+++ b/linux-user/mmap.c
@@ -1129,7 +1129,8 @@ abi_long target_mremap(abi_ulong old_addr, abi_ulong old_size,
     int prot;
     void *host_addr;
 
-    if (TARGET_PAGE_ALIGN(new_size) == 0) {
+    if (ROUND_UP(TARGET_PAGE_ALIGN(new_size),
+                 qemu_real_host_page_size()) == 0) {
         errno = EINVAL;
         return -1;
     }
-- 
2.54.0


