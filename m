Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63811606A322
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XMwW25K3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYOhB-0001IV-6V; Tue, 01 Dec 2026 09:19:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xYOgu-000167-0l
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:18:45 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xYOgs-0002gG-8q
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:18:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796134722;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=bxHvf1ELX7EyW5prJ5pzC8zuGe5oq7ikxr6fyWKNptk=;
 b=XMwW25K30xkL8PuMmETwTcmeRWmGpSNg3YzvMTUNQHq/a7BNDT7oq0LSe+Nh4NsojlXa8A
 F8j+iKYyxxrfKUU3vwuWKl8ZqIw04UM5YGgoZZ8SU0QIe8w59zPQh1tY4LAVxfSprGNdxV
 9JEAnzrSCmCEGS0w7CNHHJI/AeD5CRw=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-141-pixkwc1FNRmV06P70J2zdQ-1; Tue,
 1 Dec 2026 14:18:40 +0000
X-MC-Unique: pixkwc1FNRmV06P70J2zdQ-1
X-Mimecast-MFC-AGG-ID: pixkwc1FNRmV06P70J2zdQ_1796134719
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 1464C196C415; Tue,  1 Dec 2026 14:18:39 +0000 (UTC)
Received: from merkur.fritz.box (unknown [10.44.32.40])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id B7A7C18011F1; Tue,  1 Dec 2026 14:18:37 +0000 (UTC)
From: Kevin Wolf <kwolf@redhat.com>
To: qemu-block@nongnu.org
Cc: kwolf@redhat.com,
	richard.henderson@linaro.org,
	qemu-devel@nongnu.org
Subject: [PULL 5/6] block/dmg-lzfse: reject truncated LZFSE decodes
Date: Tue,  1 Dec 2026 15:18:25 +0100
Message-ID: <20261201141826.295840-6-kwolf@redhat.com>
In-Reply-To: <20261201141826.295840-1-kwolf@redhat.com>
References: <20261201141826.295840-1-kwolf@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124; envelope-from=kwolf@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 5
X-Spam_score: 0.5
X-Spam_bar: /
X-Spam_report: (0.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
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
---
 block/dmg-lzfse.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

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
2.56.1


