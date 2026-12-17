Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74367606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=wllVsnT+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeGNh-0008Cy-1Z; Thu, 17 Dec 2026 13:39:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEI3-00066S-7m; Thu, 17 Dec 2026 11:25:23 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEHw-0007J6-Ne; Thu, 17 Dec 2026 11:25:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797522939; bh=tqZIcad1wL3mtGkkiXbFTt7Az5+utgkIgWvpH7RVN6k=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=wllVsnT+Wsv+3qayZHyW/1WeNS/PC6K08VyNz2ehBgEERb7hbk2XFOh3DiP0R1Jnb
 /LnYGuxtoNWPAzLa7zpVOZIp7zWsdEkhVtjTcp7F6gpFs5E3b4d0JeTMzJxaM7oRm3
 KK+Fgj5c/p55/KSaP+JcHBUTidvOOO8C7mRAL75MbUSKLeT5MXsBUdmLHUJXJxpkp8
 TGEURbMMRm5hppq1sZF8fk49gxXKRHOXIAqSejtnRb8bV8WcLhCfpNBE3wW9MoFQdv
 b+4BOv5jcJbSaOd4S8OgW3jLh4fSz1R/9GzDMXvOgUNDg55cZmXj2aTWqxTnfE2XR/
 GgSbeS/M38BOA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id D46D91F0A27;
 Thu, 17 Dec 2026 18:55:39 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id D149447BD0A;
 Thu, 17 Dec 2026 18:55:39 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id CA7EDF023A; Thu, 17 Dec 2026 18:55:39 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Kevin Wolf <kwolf@redhat.com>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 10/52] block/vhdx-log: Fix loop index type in
 vhdx_log_flush_desc()
Date: Thu, 17 Dec 2026 18:54:31 +0300
Message-ID: <20261217155527.2551635-10-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-10.0.17-20261217183944@cover.tls.msk.ru>
References: <qemu-stable-10.0.17-20261217183944@cover.tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peter Maydell <peter.maydell@linaro.org>

In vhdx_log_flush_desc(), the when the log descriptor is a zero
descriptor it has a 64-bit "zero_length" field telling us how many
bytes of zeroes we should be writing.  However, the 'i' variable we
use as a loop index when we're actually writing out the zeroes is
only of "int" type, so we will mishandle the descriptor if it
specifies a large number of bytes.

Fix the type mismatch; since we're touching it anyway, restrict the
variable to the minimum necessary scope (the loop).

Note that although this bug could cause us to spin in this loop
performing disk writes for 2^31 iterations, the image could equally
well ask us to do that directly, since the file format permits a
valid log descriptor to specify a very large length.  This is at most
"guest self-DoS"; management applications should be imposing CPU and
memory caps when they validate untrusted images.

Cc: qemu-stable@nongnu.org
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4019
Reported-by: Tristan <https://gitlab.com/TristanInSec>
Fixes: 0a43a1b5d7c33 ("block: vhdx - log parsing, replay, and flush support")
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
Message-ID: <20261123184324.4085961-1-peter.maydell@linaro.org>
Reviewed-by: Kevin Wolf <kwolf@redhat.com>
Signed-off-by: Kevin Wolf <kwolf@redhat.com>
(cherry picked from commit 37553c2db772747aa3a041ada99b970ff7591399)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/block/vhdx-log.c b/block/vhdx-log.c
index 5c20468e1e6..6f2996ee3b8 100644
--- a/block/vhdx-log.c
+++ b/block/vhdx-log.c
@@ -427,7 +427,6 @@ vhdx_log_flush_desc(BlockDriverState *bs, VHDXLogDescriptor *desc,
     uint32_t offset = 0;
     void *buffer = NULL;
     uint64_t count = 1;
-    int i;
 
     buffer = qemu_blockalign(bs, VHDX_LOG_SECTOR_SIZE);
 
@@ -473,7 +472,7 @@ vhdx_log_flush_desc(BlockDriverState *bs, VHDXLogDescriptor *desc,
     file_offset = desc->file_offset;
 
     /* count is only > 1 if we are writing zeroes */
-    for (i = 0; i < count; i++) {
+    for (uint64_t i = 0; i < count; i++) {
         ret = bdrv_pwrite_sync(bs->file, file_offset, VHDX_LOG_SECTOR_SIZE,
                                buffer, 0);
         if (ret < 0) {
-- 
2.47.3


