Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD85606A32F
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 17:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2N6Uync
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfL5Q-0004PF-66; Sun, 20 Dec 2026 12:52:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xfL5C-0004Ij-6Y
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 12:52:32 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xfL5A-0003QK-PA
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 12:52:29 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 55E6D41F28;
 Sun, 20 Dec 2026 17:52:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAE001F000DC;
 Sun, 20 Dec 2026 17:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797789148;
 bh=Myak1lENrLa3Fg6WcApqBOm+5TizUw6F6QSnncwTbJo=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=i2N6UynczYSlGTWW+BA6v+b7Qc4GZ1yLhIn53qK9cN3ePsHr7cmRCxoZraJo4CjF5
 YaxhnxfEr5hbrzl67kxXfwE1aO2y9RpLEfGiYOiX8fEnYVjincdxzPCtfH3waaJbFX
 Gy2lEaeXtHupkKwq9FH4do3Ci2Scc4s+ntyALCqPoWBXPhva/GNuyMMA0V9fujZQq/
 T0bI/zvzTYC+9OYYA5ZsQOKkWpgl7KU7fap3zEJk6krsBhznNcIgKDCihvdfixj/2n
 1YP1O7C5yMMitvkNzBrk2/tqzZiHrcDMAvvFd/ggJNGwAve81RyYGSVR0HO6xi/qA7
 VjinQZdpZmUrg==
From: Helge Deller <deller@kernel.org>
To: Richard Henderson <richard.henderson@linaro.org>,
	qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>, TAKANO Mitsuhiro <takano32@gmail.com>,
 =?UTF-8?q?Alex=20R=C3=B8nne=20Petersen?= <alex@alexrp.com>,
 =?UTF-8?q?Oscar=20Alejandro=20S=C3=A1nchez=20Lucero?= <aleszlucero@gmail.com>
Subject: [PULL v3 05/18] linux-user/mmap: reject writable MAP_SHARED_VALIDATE
 fragments
Date: Sun, 20 Dec 2026 18:52:04 +0100
Message-ID: <20261220175217.13751-6-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220175217.13751-1-deller@kernel.org>
References: <20261220175217.13751-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

From: Alex Rønne Petersen <alex@alexrp.com>

The old check here failed to catch MAP_SHARED_VALIDATE.

Signed-off-by: Alex Rønne Petersen <alex@alexrp.com>
Reviewed-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Tested-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 linux-user/mmap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/linux-user/mmap.c b/linux-user/mmap.c
index dd957db55a..058f7d4e8d 100644
--- a/linux-user/mmap.c
+++ b/linux-user/mmap.c
@@ -347,7 +347,7 @@ static bool mmap_frag(abi_ulong real_start, abi_ulong start, abi_ulong last,
     int host_prot_old, host_prot_new;
 
     if (!(flags & MAP_ANONYMOUS)
-        && (flags & MAP_TYPE) == MAP_SHARED
+        && (flags & MAP_TYPE) != MAP_PRIVATE
         && (prot & PROT_WRITE)) {
         /*
          * msync() won't work with the partial page, so we return an
-- 
2.54.0


