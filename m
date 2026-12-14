Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A78606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WeY4MCLO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdEey-0004kv-A7; Mon, 14 Dec 2026 17:36:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xdEew-0004j5-P0
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 17:36:42 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xdEeu-0004lj-M1
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 17:36:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797287800;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=WdVZ+cgzuE+xnI+pgvZiqObyo31Lfn9rglGsH0tjmIU=;
 b=WeY4MCLO1UvKc0Eb1BPgxNhKhJ7R8YGN7DP0BHt+RTmPb/3+HIjUPMKeCUAwQyMcWDt7TL
 +VWUSkgLhECk53WrRKAtUXOA4UkCREPKgcQhSPRNNoqE2ouOKht/9HHtZWOHYQQr6bdEru
 WXDseGfV+1gdESWynE6Ds2/sBhKCA9s=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-496-BUPF36DPO_ivkUTZJYhBGQ-1; Mon,
 14 Dec 2026 22:36:32 +0000
X-MC-Unique: BUPF36DPO_ivkUTZJYhBGQ-1
X-Mimecast-MFC-AGG-ID: BUPF36DPO_ivkUTZJYhBGQ_1797287791
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id CE7481956095; Mon, 14 Dec 2026 22:36:30 +0000 (UTC)
Received: from merkur.fritz.box (unknown [10.44.48.27])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 277FD1956086; Mon, 14 Dec 2026 22:36:26 +0000 (UTC)
From: Kevin Wolf <kwolf@redhat.com>
To: qemu-block@nongnu.org
Cc: kwolf@redhat.com, hreitz@redhat.com, stefanha@redhat.com, mst@redhat.com,
 cohuck@redhat.com, rjones@redhat.com, afishman@redhat.com,
 atolani@redhat.com, manos.pitsidianakis@linaro.org,
 borntraeger@linux.ibm.com, pkrempa@redhat.com, qemu-devel@nongnu.org
Subject: [RFC PATCH 04/10] virtio-blk: Add minimal VIRTIO_BLK_F_EXT_GET_ID
 support
Date: Mon, 14 Dec 2026 23:35:54 +0100
Message-ID: <20261214223600.183165-5-kwolf@redhat.com>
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

This implements the interface changes required by the feature flag
VIRTIO_BLK_F_EXT_GET_ID. It doesn't allow the user to use longer serials
or additional types of identifiers yet.

Signed-off-by: Kevin Wolf <kwolf@redhat.com>
---
 hw/block/virtio-blk-common.c |  2 ++
 hw/block/virtio-blk.c        | 56 +++++++++++++++++++++++++++++-------
 hw/core/machine.c            |  4 +++
 hw/virtio/virtio-qmp.c       |  2 ++
 4 files changed, 54 insertions(+), 10 deletions(-)

diff --git a/hw/block/virtio-blk-common.c b/hw/block/virtio-blk-common.c
index e2f8e2f6da8..50dcbb46b2f 100644
--- a/hw/block/virtio-blk-common.c
+++ b/hw/block/virtio-blk-common.c
@@ -31,6 +31,8 @@ static const VirtIOFeature feature_sizes[] = {
      .end = endof(struct virtio_blk_config, write_zeroes_may_unmap)},
     {.flags = 1ULL << VIRTIO_BLK_F_ZONED,
      .end = endof(struct virtio_blk_config, zoned)},
+    {.flags = 1ULL << VIRTIO_BLK_F_EXT_GET_ID,
+     .end = endof(struct virtio_blk_config, scsi_name_len)},
     {}
 };
 
diff --git a/hw/block/virtio-blk.c b/hw/block/virtio-blk.c
index c55df69e045..708371adb00 100644
--- a/hw/block/virtio-blk.c
+++ b/hw/block/virtio-blk.c
@@ -910,21 +910,50 @@ static void virtio_blk_handle_get_id(VirtIOBlockReq *req, struct iovec *in_iov,
                                      unsigned in_num)
 {
     VirtIOBlock *s = req->dev;
+    VirtIODevice *vdev = VIRTIO_DEVICE(s);
+    const char *id_string;
+    size_t size, padding;
+    size_t req_size = iov_size(in_iov, in_num);
+    unsigned char status = VIRTIO_BLK_S_OK;
+
+    if (virtio_vdev_has_feature(vdev, VIRTIO_BLK_F_EXT_GET_ID)) {
+        uint64_t type = virtio_ldq_p(vdev, &req->out.sector);
+        switch (type) {
+        case VIRTIO_BLK_ID_SERIAL:
+            id_string = s->conf.serial ?: "";
+            break;
+        default:
+            status = VIRTIO_BLK_S_UNSUPP;
+            goto out;
+        }
 
-    /*
-     * The spec requires NUL-padding for the output. The string is
-     * terminated by '\0' only when shorter than buffer.
-     */
-    const char *serial = s->conf.serial ? s->conf.serial : "";
-    size_t req_size = MIN(iov_size(in_iov, in_num), VIRTIO_BLK_ID_BYTES);
-    size_t size = MIN(strlen(serial), req_size);
-    size_t padding = req_size - size;
+        size = strlen(id_string);
+        if (size >= req_size) {
+            status = VIRTIO_BLK_S_IOERR;
+            goto out;
+        }
+        req_size = size + 1;
+    } else {
+        /*
+         * Without VIRTIO_BLK_F_EXT_GET_ID, the buffer has NUL-padding.
+         * Technically drivers have to ask for exactly VIRTIO_BLK_ID_BYTES, but
+         * we have always tolerated other request sizes instead of returning an
+         * error.
+         */
+        id_string = s->conf.serial ?: "";
+        req_size = MIN(req_size, VIRTIO_BLK_ID_BYTES);
+        size = MIN(strlen(id_string), req_size);
+    }
 
-    iov_from_buf(in_iov, in_num, 0, serial, size);
+    /* The string is terminated by '\0' only when shorter than the buffer */
+    padding = req_size - size;
+
+    iov_from_buf(in_iov, in_num, 0, id_string, size);
     if (padding) {
         iov_memset(in_iov, in_num, size, 0, padding);
     }
-    virtio_blk_req_complete(req, VIRTIO_BLK_S_OK);
+out:
+    virtio_blk_req_complete(req, status);
     g_free(req);
 }
 
@@ -1344,6 +1373,11 @@ static void virtio_blk_update_config(VirtIODevice *vdev, uint8_t *config)
         blkcfg.write_zeroes_may_unmap = 1;
         virtio_stl_p(vdev, &blkcfg.max_write_zeroes_seg, 1);
     }
+
+    if (virtio_host_has_feature(vdev, VIRTIO_BLK_F_EXT_GET_ID)) {
+        blkcfg.serial_len = strlen(s->conf.serial ?: "");
+    }
+
     if (bs->bl.zoned != BLK_Z_NONE) {
         switch (bs->bl.zoned) {
         case BLK_Z_HM:
@@ -2067,6 +2101,8 @@ static const Property virtio_blk_properties[] = {
     DEFINE_BLOCK_ERROR_PROPERTIES(VirtIOBlock, conf.conf),
     DEFINE_BLOCK_CHS_PROPERTIES(VirtIOBlock, conf.conf),
     DEFINE_PROP_STRING("serial", VirtIOBlock, conf.serial),
+    DEFINE_PROP_BIT64("ext-get-id", VirtIOBlock, host_features,
+                      VIRTIO_BLK_F_EXT_GET_ID, true),
     DEFINE_PROP_BIT64("config-wce", VirtIOBlock, host_features,
                       VIRTIO_BLK_F_CONFIG_WCE, true),
     DEFINE_PROP_BIT("request-merging", VirtIOBlock, conf.request_merging, 0,
diff --git a/hw/core/machine.c b/hw/core/machine.c
index 8342a3bb94c..5ced397c39e 100644
--- a/hw/core/machine.c
+++ b/hw/core/machine.c
@@ -41,11 +41,15 @@
 #include "qemu/audio.h"
 #include "hw/arm/smmuv3.h"
 
+/* FIXME ext-get-id will miss 11.2 and should be in a future hw_compat__11_2 */
+
 GlobalProperty hw_compat_11_1[] = {
     { "sysbus-ehci-usb", "x-migrate-fetch-addr-64bit", "off" },
     { "pci-ehci-usb", "x-migrate-fetch-addr-64bit", "off" },
     { "pcie-root-port", "speed", "16" },
     { "virtio-blk-device", "fua", "off" },
+    /* FIXME Should be in a future hw_compat__11_2 */
+    { "virtio-blk-device", "ext-get-id", "off" },
 };
 const size_t hw_compat_11_1_len = G_N_ELEMENTS(hw_compat_11_1);
 
diff --git a/hw/virtio/virtio-qmp.c b/hw/virtio/virtio-qmp.c
index af2f4b73dce..6be57f2cedc 100644
--- a/hw/virtio/virtio-qmp.c
+++ b/hw/virtio/virtio-qmp.c
@@ -190,6 +190,8 @@ static const qmp_virtio_feature_map_t virtio_blk_feature_map[] = {
     FEATURE_ENTRY(VIRTIO_BLK_F_CONFIG_WCE, \
             "VIRTIO_BLK_F_CONFIG_WCE: Cache writeback and writethrough modes "
             "supported"),
+    FEATURE_ENTRY(VIRTIO_BLK_F_EXT_GET_ID, \
+            "VIRTIO_BLK_F_EXT_GET_ID: Extended GET_ID request supported"),
     FEATURE_ENTRY(VHOST_F_LOG_ALL, \
             "VHOST_F_LOG_ALL: Logging write descriptors supported"),
     FEATURE_ENTRY(VHOST_USER_F_PROTOCOL_FEATURES, \
-- 
2.56.1


