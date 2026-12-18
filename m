Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62447606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 22:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oc4nrVcR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xegl9-0005PP-68; Fri, 18 Dec 2026 17:49:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xegku-0005JJ-VI
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:48:56 -0500
Received: from tor.source.kernel.org ([172.105.4.254])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xegks-0004XK-3Z
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:48:52 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0DCD860D3A;
 Fri, 18 Dec 2026 22:48:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0594D1F000D9;
 Fri, 18 Dec 2026 22:48:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797634128;
 bh=RDWKAFK1KInOlj99BzgN2M+MlOpSd6+yPV+lKEl02cs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=oc4nrVcRyzCG5D2mNUVsmSyiRVOWRi7p3NkA3Q3mYQznGBrIFSC4lkKZaFnPA+7fC
 RPHJDCD79qruoFcVJsh06rR7TBLqrZCt1R437cf5FNrjMeE+5ecP5TCKVK55yQNb4x
 xQ4lUGFOFIjJOKiUX0P7llsWOXDcWEfT1CQe9bd+91E1cz4rxYoctqjbhRjfbuPczp
 alx12ysznEEUCRe8cJjUb/6K3VAm2e/hS7gTdtRm3IRyruv2Qj+h5Bqj4YEHn46Io1
 vxnw/dLqZ1EECAKb3wL5qegtHusVaogalW7TQkDpQuUdxEKyGBezqBZrgI4X7fse5J
 HiA+7pB1CIl1g==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>,
 =?UTF-8?q?Alex=20R=C3=B8nne=20Petersen?= <alex@alexrp.com>,
 =?UTF-8?q?Oscar=20Alejandro=20S=C3=A1nchez=20Lucero?= <aleszlucero@gmail.com>
Subject: [PULL 06/19] linux-user/mmap: reject writable MAP_SHARED_VALIDATE
 fragments
Date: Fri, 18 Dec 2026 23:48:19 +0100
Message-ID: <20261218224833.3097-7-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218224833.3097-1-deller@kernel.org>
References: <20261218224833.3097-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
index 61bf46bb67..409087a285 100644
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


