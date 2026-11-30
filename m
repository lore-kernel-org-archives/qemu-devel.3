Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB26606A325
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 10:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fSOMUnb/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXyjV-0000o4-8o; Mon, 30 Nov 2026 05:35:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xXyjB-0000dU-TU
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 05:35:23 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xXyj9-0001Ce-8O
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 05:35:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796034916;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=UmhxR8W7KvGbH2HMde5MKD2A5HoKTVkzbaJgeLlJWLg=;
 b=fSOMUnb/nMEHotUtpQh8T3vR/PnVi46f4hG4BXTj2rQ4q1I/XlEiHlNDg8mo1xM/zXtQDy
 uNAEZz8Sfdd61cicvK0FoYkaZWCJMkEtngv1r/AhE6moihalomP6a90dGbwaCcoeuzj0XU
 8PLZdjOZBiP6gVRkiP8TJCAluzZIUPQ=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-678-84-qXghKP5ubvUH4wTgZeA-1; Mon,
 30 Nov 2026 10:35:10 +0000
X-MC-Unique: 84-qXghKP5ubvUH4wTgZeA-1
X-Mimecast-MFC-AGG-ID: 84-qXghKP5ubvUH4wTgZeA_1796034908
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 634C619540DE; Mon, 30 Nov 2026 10:35:08 +0000 (UTC)
Received: from merkur.fritz.box (unknown [10.44.32.15])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 8DF7630002C7; Mon, 30 Nov 2026 10:35:05 +0000 (UTC)
From: Kevin Wolf <kwolf@redhat.com>
To: qemu-block@nongnu.org
Cc: kwolf@redhat.com, hreitz@redhat.com, borntraeger@linux.ibm.com,
 pbonzini@redhat.com, qemu-s390x@nongnu.org, qemu-devel@nongnu.org,
 qemu-stable@nongnu.org
Subject: [PATCH for-11.2] block: Restore fast path for non-serialising requests
Date: Mon, 30 Nov 2026 11:35:01 +0100
Message-ID: <20261130103501.38910-1-kwolf@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.133.124; envelope-from=kwolf@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 5
X-Spam_score: 0.5
X-Spam_bar: /
X-Spam_report: (0.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 0bd5a1b3d60c added a bdrv_wait_serialising_requests_locked() call
without the fast path for bs->serialising_in_flight == 0, which was
present in the bdrv_wait_serialising_requests() it replaced (removed in
cf4f672c11d6). This causes performance regressions when there are no
serialising requests in flight: Instead of just comparing the counter,
this now has to iterate through the whole list of tracked requests.

Add the fast path back in bdrv_wait_serialising_requests_locked().

Now that all users of bs->serialising_in_flight hold the mutex, more
changes could be made (e.g. it doesn't have to be atomic any more, or it
could be changed to keep a separate list of serialising requests), but
given how late we're in the release cycle, this is left for another day.

Cc: qemu-stable@nongnu.org
Fixes: 0bd5a1b3d60c ('block: Fix corruption from broken RMW atomicity')
Reported-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Kevin Wolf <kwolf@redhat.com>
---
Paolo had suggested moving the check to bdrv_find_conflicting_request(),
and while I think this should be semantically equivalent, I decided to
keep the exact shape of the patch that Christian actually tested to be
on the safe side.

For 12.0, I think having a list of serialising requests instead of a
counter would be the better solution anyway.

 block/io.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/block/io.c b/block/io.c
index e4568d4d244..5e2734e540a 100644
--- a/block/io.c
+++ b/block/io.c
@@ -703,6 +703,10 @@ bdrv_wait_serialising_requests_locked(BdrvTrackedRequest *self)
 {
     BdrvTrackedRequest *req;
 
+    if (!qatomic_read(&self->bs->serialising_in_flight)) {
+        return;
+    }
+
     while ((req = bdrv_find_conflicting_request(self))) {
         /*
          * If this request is the active owner of the data blocks it accesses,
-- 
2.56.1


