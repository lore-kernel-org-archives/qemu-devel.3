Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7077A606A337
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 17:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=iliEKY0T
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeESE-0008I6-Fw; Thu, 17 Dec 2026 11:35:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeE1y-0000F3-9f; Thu, 17 Dec 2026 11:08:38 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeE1t-0005k1-7G; Thu, 17 Dec 2026 11:08:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797523014; bh=ZMbw6oRtFFMd3vE5+Akocd8lz0wpuJbnIiws9eSCQcM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=iliEKY0T0bk4leHSdipmVT+AFKe9kSC22FdaOvcRNWE/O8rC/Tg//b2hebwlcK9r2
 yaCzMc8TvxeTGffW2FQHYPl+1FKTetXvYz9G33/emU2aBjSOnCFP1ksUGJCCaw98B4
 koG3piFccm08fnQ5KHWhCnToy/9fmVq48AKbJbrmHOnMjW8x9Ge4Y+plkc8411Rpt7
 yLwQ+abJksaUkwDdVNyrMVj4iqnhhBksHDcXRIn3K9j7r3WA2Lq1j2rnI/RYn+NUup
 QuXRss3qnXpx4vvM9N9b8WElneKA8eF+DUtBJ1LLKiLuKsLfOiqw8ieVvcMRvEp4+i
 wKVYCw3m60+AQ==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 8BE411F0A9D;
 Thu, 17 Dec 2026 18:56:54 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 8969047BD49;
 Thu, 17 Dec 2026 18:56:54 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 7E02FF02AC; Thu, 17 Dec 2026 18:56:54 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Julio Faracco <jcfaracco@gmail.com>,
 oxsignal <awo@kakao.com>, Kevin Wolf <kwolf@redhat.com>,
 Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 14/56] block/dmg-lzfse: reject truncated LZFSE decodes
Date: Thu, 17 Dec 2026 18:55:08 +0300
Message-ID: <20261217155557.2570656-14-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-11.1.5-20261217183948@cover.tls.msk.ru>
References: <qemu-stable-11.1.5-20261217183948@cover.tls.msk.ru>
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

From: Julio Faracco <jcfaracco@gmail.com>

dmg_uncompress_lzfse_do() treated any non-zero lzfse_decode_buffer()
return as success.  A crafted DMG can declare a larger chunk output
size than its LZFSE stream decodes to, so the uninitialized tail of
uncompressed_chunk is handed to the guest as sector data -- a heap
disclosure.

Fix this by requiring out_size == avail_out: if lzfse_decode_buffer()
returns less than avail_out the decode was truncated and the chunk is
rejected with an error.  When the return value equals avail_out the
stream may also have been oversized (destination too small), but that
ambiguity is harmless -- the guest never sees stale data either way.

zlib and bzip2 chunk paths already enforce exact output size; LZFSE
did not.

Fixes: CVE-2026-116483
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4662
Reported-by: oxsignal <awo@kakao.com>
Signed-off-by: Julio Faracco <jcfaracco@gmail.com>
Message-ID: <20261123-dmg-short-decode-v2-v2-1-e1dee5893891@gmail.com>
Reviewed-by: Kevin Wolf <kwolf@redhat.com>
Signed-off-by: Kevin Wolf <kwolf@redhat.com>
(cherry picked from commit 0bc215484d66822ba0a9967f7719eaf59b662f42)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/block/dmg-lzfse.c b/block/dmg-lzfse.c
index 4ea0b9b20da..61b6d567c17 100644
--- a/block/dmg-lzfse.c
+++ b/block/dmg-lzfse.c
@@ -37,12 +37,17 @@ static int dmg_uncompress_lzfse_do(char *next_in, unsigned int avail_in,
                                           (uint8_t *) next_in, avail_in,
                                           NULL);
 
-    /* We need to decode the single chunk only. */
-    /* So, out_size == avail_out is not an error here. */
-    if (out_size > 0) {
-        return out_size;
+    /*
+     * lzfse_decode_buffer() returns the number of bytes written to the
+     * destination buffer, or the destination capacity if the buffer is
+     * too small.  Reject any decode that did not fill the full chunk:
+     * a truncated decode would expose the uninitialized tail of the
+     * uncompressed_chunk buffer to the guest.
+     */
+    if (out_size < avail_out) {
+        return -1;
     }
-    return -1;
+    return out_size;
 }
 
 __attribute__((constructor))
-- 
2.47.3


