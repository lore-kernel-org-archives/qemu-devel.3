Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F2C606A681
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 17:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mq0RUfHb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfL5g-0004SH-S2; Sun, 20 Dec 2026 12:53:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xfL5P-0004Ow-HK
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 12:52:43 -0500
Received: from tor.source.kernel.org ([172.105.4.254])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xfL5O-0004p5-5E
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 12:52:43 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 805AC6053E;
 Sun, 20 Dec 2026 17:52:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 450FF1F000D9;
 Sun, 20 Dec 2026 17:52:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797789161;
 bh=mQFrQE8kInTuMkJFkEvr549uk2Fd+g5YVR9DF38LYI4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Mq0RUfHbo5qnzKAKqAX2IQC5KNY2OaTSKSqDkVdFQyCSWbF74fyxZ0mRDWayCjRiN
 pwPY8/c70SzRJg/8VcP9hgF4Et4AoaXQDjcfgL0inYsi6XIz9lR/dLi5iU+i48Vost
 Fn0iNlzLqSifHAcwCOTDr2dAPS6DamhVrHDRx5bN/57a6RK4yb3OrMpqne1hXCirSg
 cTNieYfvcQplS+0pNP2X3asr2ZufKJ9yHO/2JHv/9iWbMOGo4pYUpXSym1qVv4M8I5
 OPUli9HYtQyQtwxVswzItoXIFUk9kb4h17elFyVbolmMtLRCQxakSZFMJyKkqj4c12
 K/w6AiBOe66ag==
From: Helge Deller <deller@kernel.org>
To: Richard Henderson <richard.henderson@linaro.org>,
	qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>,
	TAKANO Mitsuhiro <takano32@gmail.com>
Subject: [PULL v3 14/18] linux-user: check mremap's new_size against the host
 page size too
Date: Sun, 20 Dec 2026 18:52:13 +0100
Message-ID: <20261220175217.13751-15-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220175217.13751-1-deller@kernel.org>
References: <20261220175217.13751-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.105.4.254; envelope-from=deller@kernel.org;
 helo=tor.source.kernel.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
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


