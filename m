Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4751B606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VJYSFcLi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdEer-0004gJ-9c; Mon, 14 Dec 2026 17:36:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xdEep-0004fl-Nv
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 17:36:35 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xdEen-0004D8-TH
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 17:36:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797287793;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=DcDb87W+Z4COOO8hS30yugmR1wJXP4K9gG0qMFuJoCk=;
 b=VJYSFcLimKZggI7uCOd86vcq4q73YtM8qm3VYBltE+Ma9t6BMVGtzb4n7pKkuvU8ppgIiq
 i0IedQ15QQfyiXcMAiT6C1MxEgJTZe3tnBMTJ82eqsWuRURonVK3g3HmlJURCWGj/n6Xls
 3cMEZBfalDSAZsqpo9Ee8H/7EDFUH8I=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-368-T-TrACjFNx2QxRU27CBzIg-1; Mon,
 14 Dec 2026 22:36:28 +0000
X-MC-Unique: T-TrACjFNx2QxRU27CBzIg-1
X-Mimecast-MFC-AGG-ID: T-TrACjFNx2QxRU27CBzIg_1797287786
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id B769F195609D; Mon, 14 Dec 2026 22:36:26 +0000 (UTC)
Received: from merkur.fritz.box (unknown [10.44.48.27])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 5245C1956086; Mon, 14 Dec 2026 22:36:23 +0000 (UTC)
From: Kevin Wolf <kwolf@redhat.com>
To: qemu-block@nongnu.org
Cc: kwolf@redhat.com, hreitz@redhat.com, stefanha@redhat.com, mst@redhat.com,
 cohuck@redhat.com, rjones@redhat.com, afishman@redhat.com,
 atolani@redhat.com, manos.pitsidianakis@linaro.org,
 borntraeger@linux.ibm.com, pkrempa@redhat.com, qemu-devel@nongnu.org
Subject: [RFC PATCH 03/10] virtio-blk: Factor out virtio_blk_handle_get_id()
Date: Mon, 14 Dec 2026 23:35:53 +0100
Message-ID: <20261214223600.183165-4-kwolf@redhat.com>
In-Reply-To: <20261214223600.183165-1-kwolf@redhat.com>
References: <20261214223600.183165-1-kwolf@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124; envelope-from=kwolf@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -9
X-Spam_score: -1.0
X-Spam_bar: -
X-Spam_report: (-1.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This command is going to become a bit more complex, so move it into a
separate function.

Signed-off-by: Kevin Wolf <kwolf@redhat.com>
---
 hw/block/virtio-blk.c | 40 +++++++++++++++++++++++-----------------
 1 file changed, 23 insertions(+), 17 deletions(-)

diff --git a/hw/block/virtio-blk.c b/hw/block/virtio-blk.c
index 375fc02e25b..c55df69e045 100644
--- a/hw/block/virtio-blk.c
+++ b/hw/block/virtio-blk.c
@@ -906,6 +906,28 @@ out:
     return err_status;
 }
 
+static void virtio_blk_handle_get_id(VirtIOBlockReq *req, struct iovec *in_iov,
+                                     unsigned in_num)
+{
+    VirtIOBlock *s = req->dev;
+
+    /*
+     * The spec requires NUL-padding for the output. The string is
+     * terminated by '\0' only when shorter than buffer.
+     */
+    const char *serial = s->conf.serial ? s->conf.serial : "";
+    size_t req_size = MIN(iov_size(in_iov, in_num), VIRTIO_BLK_ID_BYTES);
+    size_t size = MIN(strlen(serial), req_size);
+    size_t padding = req_size - size;
+
+    iov_from_buf(in_iov, in_num, 0, serial, size);
+    if (padding) {
+        iov_memset(in_iov, in_num, size, 0, padding);
+    }
+    virtio_blk_req_complete(req, VIRTIO_BLK_S_OK);
+    g_free(req);
+}
+
 static int virtio_blk_handle_request(VirtIOBlockReq *req, MultiReqBuffer *mrb)
 {
     uint32_t type;
@@ -1030,24 +1052,8 @@ static int virtio_blk_handle_request(VirtIOBlockReq *req, MultiReqBuffer *mrb)
         virtio_blk_handle_scsi(req);
         break;
     case VIRTIO_BLK_T_GET_ID:
-    {
-        /*
-         * The spec requires NUL-padding for the output. The string is
-         * terminated by '\0' only when shorter than buffer.
-         */
-        const char *serial = s->conf.serial ? s->conf.serial : "";
-        size_t req_size = MIN(iov_size(in_iov, in_num), VIRTIO_BLK_ID_BYTES);
-        size_t size = MIN(strlen(serial), req_size);
-        size_t padding = req_size - size;
-
-        iov_from_buf(in_iov, in_num, 0, serial, size);
-        if (padding) {
-            iov_memset(in_iov, in_num, size, 0, padding);
-        }
-        virtio_blk_req_complete(req, VIRTIO_BLK_S_OK);
-        g_free(req);
+        virtio_blk_handle_get_id(req, in_iov, in_num);
         break;
-    }
     case VIRTIO_BLK_T_ZONE_APPEND & ~VIRTIO_BLK_T_OUT:
         /*
          * Passing out_iov/out_num and in_iov/in_num is not safe
-- 
2.56.1


