Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30635606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 21:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=s8qtFLbx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeJEJ-0003T2-Fb; Thu, 17 Dec 2026 16:41:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEIG-00069Y-5O; Thu, 17 Dec 2026 11:25:46 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEI2-0007EY-Ud; Thu, 17 Dec 2026 11:25:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797522939; bh=ZMbw6oRtFFMd3vE5+Akocd8lz0wpuJbnIiws9eSCQcM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=s8qtFLbxpyYL/NdFAvkDt2A7vdbF1uJNjo7R0RmUFuaakeIfl1sylf7j0eP5wvKxM
 OcGXcB6eXo8boEpGvGktHU5Mj2gC2VlKOOvG/H4bHHjVFfV55rUzZsQ2X/9Vr51mFD
 GZ39VrsSVUdRhWGuoSUsuZxzcmiwHwGfWhlU/NVwYHvb0Jce1QbZ7QTUFBSAqkJ2HE
 PtbCAZyrOPCj/DUhPhOLi8tM4AgeKT70s0nJAdM09N1GioH5WzNlNpAsOXt3buyWZY
 RCPDY3b0jVc/MWPul0o3jX+oKEGSNd89iuUV3ZS82lIRzLC6UUhrdv4gdJAg4XpJRL
 SDfUB4VJ/6UUA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id DC7391F0A29;
 Thu, 17 Dec 2026 18:55:39 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id D9E9847BD0B;
 Thu, 17 Dec 2026 18:55:39 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id CDDD5F023C; Thu, 17 Dec 2026 18:55:39 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Julio Faracco <jcfaracco@gmail.com>,
 oxsignal <awo@kakao.com>, Kevin Wolf <kwolf@redhat.com>,
 Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 11/52] block/dmg-lzfse: reject truncated LZFSE decodes
Date: Thu, 17 Dec 2026 18:54:32 +0300
Message-ID: <20261217155527.2551635-11-mjt@tls.msk.ru>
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


