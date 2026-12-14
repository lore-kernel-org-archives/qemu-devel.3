Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE95606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J7oWLq+X
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdEey-0004lT-Qy; Mon, 14 Dec 2026 17:36:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xdEew-0004is-DQ
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 17:36:42 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xdEet-0004cZ-D2
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 17:36:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797287798;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=t7xuBhw4hL9ANOoQoDOc4/WgTzohHRTv7V8cvzZeVVA=;
 b=J7oWLq+XdaASU5Mk6Y4kfYruut8EstF6dTS8Bi5ZXcj4OsDekVsDyA12qhG8bGqOgtWK0G
 Ox7P5Ud8AVT25OrWRek1yMZL4OZLZwPJSTdHswhfJa23L8Wo9K5eamrs4xD2LlQKqP3QzL
 0C3xXLvBXujV1I0/h1z48J2LM29fI/8=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-649-wG1DlbgjN9a9X7BqkJmEGA-1; Mon,
 14 Dec 2026 22:36:36 +0000
X-MC-Unique: wG1DlbgjN9a9X7BqkJmEGA-1
X-Mimecast-MFC-AGG-ID: wG1DlbgjN9a9X7BqkJmEGA_1797287795
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 179A5180049F; Mon, 14 Dec 2026 22:36:35 +0000 (UTC)
Received: from merkur.fritz.box (unknown [10.44.48.27])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 403331956086; Mon, 14 Dec 2026 22:36:31 +0000 (UTC)
From: Kevin Wolf <kwolf@redhat.com>
To: qemu-block@nongnu.org
Cc: kwolf@redhat.com, hreitz@redhat.com, stefanha@redhat.com, mst@redhat.com,
 cohuck@redhat.com, rjones@redhat.com, afishman@redhat.com,
 atolani@redhat.com, manos.pitsidianakis@linaro.org,
 borntraeger@linux.ibm.com, pkrempa@redhat.com, qemu-devel@nongnu.org
Subject: [RFC PATCH 05/10] virtio-blk: Add long-serial property
Date: Mon, 14 Dec 2026 23:35:55 +0100
Message-ID: <20261214223600.183165-6-kwolf@redhat.com>
In-Reply-To: <20261214223600.183165-1-kwolf@redhat.com>
References: <20261214223600.183165-1-kwolf@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124; envelope-from=kwolf@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

This option enables serials that are longer than the traditional
20 byte limit. The option is disabled by default to avoid breaking
existing guests that were installed with a truncated serial number.

If the guest doesn't support VIRTIO_BLK_F_EXT_GET_ID and the serial is
longer than 20 bytes, GET_ID requests return an error and a cleared data
buffer now. It is better not to return any serial than a truncated one.

Signed-off-by: Kevin Wolf <kwolf@redhat.com>
---
 docs/about/deprecated.rst      |  4 +++-
 include/hw/virtio/virtio-blk.h |  1 +
 hw/block/virtio-blk.c          | 44 +++++++++++++++++++++++++++-------
 3 files changed, 39 insertions(+), 10 deletions(-)

diff --git a/docs/about/deprecated.rst b/docs/about/deprecated.rst
index 5ab329705b6..24575441460 100644
--- a/docs/about/deprecated.rst
+++ b/docs/about/deprecated.rst
@@ -391,7 +391,9 @@ guests.
 Specifying a longer serial than can be exposed to the guest is a configuration
 error and deprecated; it will become a hard error in later versions. If the
 truncation is intentional, explicitly specify the serial already in truncated
-form on the command line instead.
+form on the command line instead. If the longer serial is intentional and
+doesn't cause compatibility problems in the guest, explicitly enable the new
+option ``long-serial=on``.
 
 Block device options
 ''''''''''''''''''''
diff --git a/include/hw/virtio/virtio-blk.h b/include/hw/virtio/virtio-blk.h
index 26e35351d7d..f1732463dde 100644
--- a/include/hw/virtio/virtio-blk.h
+++ b/include/hw/virtio/virtio-blk.h
@@ -60,6 +60,7 @@ struct VirtIOBlock {
     VirtIOBlkConf conf;
     unsigned short sector_mask;
     bool original_wce;
+    bool long_serial;
     VMChangeStateEntry *change;
     bool ioeventfd_disabled;
     bool ioeventfd_started;
diff --git a/hw/block/virtio-blk.c b/hw/block/virtio-blk.c
index 708371adb00..01bd68022af 100644
--- a/hw/block/virtio-blk.c
+++ b/hw/block/virtio-blk.c
@@ -939,10 +939,19 @@ static void virtio_blk_handle_get_id(VirtIOBlockReq *req, struct iovec *in_iov,
          * Technically drivers have to ask for exactly VIRTIO_BLK_ID_BYTES, but
          * we have always tolerated other request sizes instead of returning an
          * error.
+         *
+         * If the serial is longer than VIRTIO_BLK_ID_BYTES, fill the whole
+         * buffer with NUL bytes and return an error.
          */
         id_string = s->conf.serial ?: "";
+        size = strlen(id_string);
+        if (size > VIRTIO_BLK_ID_BYTES) {
+            id_string = "";
+            size = 0;
+            status = VIRTIO_BLK_S_IOERR;
+        }
         req_size = MIN(req_size, VIRTIO_BLK_ID_BYTES);
-        size = MIN(strlen(id_string), req_size);
+        size = MIN(size, req_size);
     }
 
     /* The string is terminated by '\0' only when shorter than the buffer */
@@ -1923,16 +1932,32 @@ static void virtio_blk_device_realize(DeviceState *dev, Error **errp)
         return;
     }
 
-    if (conf->serial && strlen(conf->serial) > VIRTIO_BLK_ID_BYTES) {
-        char *truncated;
+    if (!virtio_has_feature(s->host_features, VIRTIO_BLK_F_EXT_GET_ID)) {
+        if (s->long_serial) {
+            error_setg(errp, "long-serial=on requires ext-get-id=on");
+            return;
+        }
+    }
+    if (conf->serial) {
+        if (!s->long_serial && strlen(conf->serial) > VIRTIO_BLK_ID_BYTES) {
+            char *truncated;
 
-        warn_report("serial is longer than %d characters and will be truncated "
-                    "for the guest. This configuration is deprecated.",
-                    VIRTIO_BLK_ID_BYTES);
+            warn_report("serial is longer than %d characters and will be "
+                        "truncated for the guest. This configuration is "
+                        "deprecated.", VIRTIO_BLK_ID_BYTES);
+            if (strlen(conf->serial) <= UINT8_MAX) {
+                error_printf("Hint: Consider enabling long-serial=on if the "
+                             "length of serial is intentional\n");
+            }
 
-        truncated = g_strndup(conf->serial, VIRTIO_BLK_ID_BYTES);
-        g_free(conf->serial);
-        conf->serial = truncated;
+            truncated = g_strndup(conf->serial, VIRTIO_BLK_ID_BYTES);
+            g_free(conf->serial);
+            conf->serial = truncated;
+        } else if (strlen(conf->serial) > UINT8_MAX) {
+            error_setg(errp, "serial must be at most %d characters",
+                       UINT8_MAX);
+            return;
+        }
     }
 
     if (!blkconf_apply_backend_options(&conf->conf,
@@ -2101,6 +2126,7 @@ static const Property virtio_blk_properties[] = {
     DEFINE_BLOCK_ERROR_PROPERTIES(VirtIOBlock, conf.conf),
     DEFINE_BLOCK_CHS_PROPERTIES(VirtIOBlock, conf.conf),
     DEFINE_PROP_STRING("serial", VirtIOBlock, conf.serial),
+    DEFINE_PROP_BOOL("long-serial", VirtIOBlock, long_serial, false),
     DEFINE_PROP_BIT64("ext-get-id", VirtIOBlock, host_features,
                       VIRTIO_BLK_F_EXT_GET_ID, true),
     DEFINE_PROP_BIT64("config-wce", VirtIOBlock, host_features,
-- 
2.56.1


