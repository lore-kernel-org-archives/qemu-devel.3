Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD2B4606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bpMQ6fFR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdEfX-0005Mn-Gw; Mon, 14 Dec 2026 17:37:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xdEfC-0004u4-WA
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 17:37:02 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xdEf6-0005Zk-Oo
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 17:36:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797287810;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=IYDeOl1/av63S1HWlUulxf/pkHUAxDzFENR7upd63Js=;
 b=bpMQ6fFRPgo4RCOgof4bHb3x1cD+iyje2MGfqpandb+OiszlC485tiydJEmvnF+gAWzncP
 /1tYpgzpM1wocBfLWELGtZTGpvHM52HrIHE28Ix4Bkw7BmG3a/4QC5oxjLETl3pqVdRaoS
 p2hoAivrjc1SeGzU8TMCtrWeoEFdPN4=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-626-ZoswXH5fOMGxq8XjWmcUtg-1; Mon,
 14 Dec 2026 22:36:48 +0000
X-MC-Unique: ZoswXH5fOMGxq8XjWmcUtg-1
X-Mimecast-MFC-AGG-ID: ZoswXH5fOMGxq8XjWmcUtg_1797287807
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 1E7FA19560AF; Mon, 14 Dec 2026 22:36:47 +0000 (UTC)
Received: from merkur.fritz.box (unknown [10.44.48.27])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 1F0A7195609D; Mon, 14 Dec 2026 22:36:42 +0000 (UTC)
From: Kevin Wolf <kwolf@redhat.com>
To: qemu-block@nongnu.org
Cc: kwolf@redhat.com, hreitz@redhat.com, stefanha@redhat.com, mst@redhat.com,
 cohuck@redhat.com, rjones@redhat.com, afishman@redhat.com,
 atolani@redhat.com, manos.pitsidianakis@linaro.org,
 borntraeger@linux.ibm.com, pkrempa@redhat.com, qemu-devel@nongnu.org
Subject: [RFC PATCH 08/10] virtio-blk-test: Test minimal
 VIRTIO_BLK_F_EXT_GET_ID support
Date: Mon, 14 Dec 2026 23:35:58 +0100
Message-ID: <20261214223600.183165-9-kwolf@redhat.com>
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

Add some tests that perform the same operations as previously tested to
get the existing serial, but with the VIRTIO_BLK_F_EXT_GET_ID feature
flag negotiated.

The serial length in the config space is now checked and the spec
requires it to be present when the host offers the feature flag, even if
it's not (or not yet) negotiated, so add the length to all existing
cases, too.

AI-used-for: tests
Signed-off-by: Kevin Wolf <kwolf@redhat.com>
---
 tests/qtest/virtio-blk-test.c | 64 ++++++++++++++++++++++++++++++++---
 1 file changed, 59 insertions(+), 5 deletions(-)

diff --git a/tests/qtest/virtio-blk-test.c b/tests/qtest/virtio-blk-test.c
index 529dc634cca..c1e0a73c839 100644
--- a/tests/qtest/virtio-blk-test.c
+++ b/tests/qtest/virtio-blk-test.c
@@ -761,12 +761,13 @@ static void resize(void *obj, void *data, QGuestAllocator *t_alloc)
 
 }
 
-static QVirtQueue *get_id_setup(QVirtioDevice *dev, QGuestAllocator *t_alloc)
+static QVirtQueue *get_id_setup(QVirtioDevice *dev, uint64_t extra_features,
+                                QGuestAllocator *t_alloc)
 {
     QVirtQueue *vq;
     uint64_t features = qvirtio_get_features(dev);
 
-    features = features & (1ull << VIRTIO_F_VERSION_1);
+    features = features & (1ull << VIRTIO_F_VERSION_1 | extra_features);
     qvirtio_set_features(dev, features);
 
     vq = qvirtqueue_setup(dev, t_alloc, 0);
@@ -775,7 +776,7 @@ static QVirtQueue *get_id_setup(QVirtioDevice *dev, QGuestAllocator *t_alloc)
 }
 
 static uint8_t get_id_request(QVirtioDevice *dev, QVirtQueue *vq,
-                              char *buf, size_t buf_len,
+                              int id_type, char *buf, size_t buf_len,
                               char pattern_byte,
                               QGuestAllocator *t_alloc)
 {
@@ -787,6 +788,7 @@ static uint8_t get_id_request(QVirtioDevice *dev, QVirtQueue *vq,
     QVirtioBlkReq req = {
         .type = VIRTIO_BLK_T_GET_ID,
         .data = buf,
+        .sector = id_type,
     };
 
     req_addr = virtio_blk_request(t_alloc, dev, &req, buf_len);
@@ -813,14 +815,33 @@ static uint8_t get_id_request(QVirtioDevice *dev, QVirtQueue *vq,
 typedef struct VirtioBlkGetIdTest {
     const char *name;
     const char *device_opts;
+    uint64_t extra_features;
     int id_type;
     size_t buf_len;
     /* Expected buffer: string, then zeros, then 0xa5 to buf_len */
     const char *expected_string;
     size_t expected_zeros;
+    uint8_t expected_config_len;
     uint8_t expected_status;
 } VirtioBlkGetIdTest;
 
+static bool get_id_config_len_offset(int id_type, size_t *offset)
+{
+    switch (id_type) {
+    case VIRTIO_BLK_ID_SERIAL:
+        *offset = offsetof(struct virtio_blk_config, serial_len);
+        return true;
+    case VIRTIO_BLK_ID_DEVICE_ID:
+        *offset = offsetof(struct virtio_blk_config, device_id_len);
+        return true;
+    case VIRTIO_BLK_ID_SCSI_NAME:
+        *offset = offsetof(struct virtio_blk_config, scsi_name_len);
+        return true;
+    default:
+        return false;
+    }
+}
+
 static void get_id_test(void *obj, void *data, QGuestAllocator *t_alloc)
 {
     QVirtioBlk *blk_if = obj;
@@ -830,6 +851,7 @@ static void get_id_test(void *obj, void *data, QGuestAllocator *t_alloc)
     g_autofree char *buf = g_malloc(t->buf_len);
     g_autofree char *expected = g_malloc(t->buf_len);
     size_t str_len = t->expected_string ? strlen(t->expected_string) : 0;
+    size_t config_len_offset;
     uint8_t status;
 
     g_assert_cmpuint(str_len + t->expected_zeros, <=, t->buf_len);
@@ -840,9 +862,15 @@ static void get_id_test(void *obj, void *data, QGuestAllocator *t_alloc)
     }
     memset(expected + str_len, 0, t->expected_zeros);
 
-    vq = get_id_setup(dev, t_alloc);
+    vq = get_id_setup(dev, t->extra_features, t_alloc);
 
-    status = get_id_request(dev, vq, buf, t->buf_len, 0xa5, t_alloc);
+    if (get_id_config_len_offset(t->id_type, &config_len_offset)) {
+        g_assert_cmpint(qvirtio_config_readb(dev, config_len_offset), ==,
+                        t->expected_config_len);
+    }
+
+    status = get_id_request(dev, vq, t->id_type, buf, t->buf_len, 0xa5,
+                            t_alloc);
     g_assert_cmpint(status, ==, t->expected_status);
     g_assert_cmpmem(buf, t->buf_len, expected, t->buf_len);
 
@@ -856,18 +884,44 @@ static const VirtioBlkGetIdTest get_id_tests[] = {
         .buf_len = 20,
         .expected_string = "abc",
         .expected_zeros = 17,
+        .expected_config_len = 3,
+    }, {
+        .name = "get_id/ext_serial_short",
+        .device_opts = "serial=abc",
+        .extra_features = 1ull << VIRTIO_BLK_F_EXT_GET_ID,
+        .buf_len = 20,
+        .expected_string = "abc",
+        .expected_zeros = 1,
+        .expected_config_len = 3,
     }, {
         /* Exactly 20 characters: no NUL termination */
         .name = "get_id/serial_short_20_characters",
         .device_opts = "serial=01234567890123456789",
         .buf_len = 25,
         .expected_string = "01234567890123456789",
+        .expected_config_len = 20,
     }, {
         /* Truncated to 20 characters, no NUL */
         .name = "get_id/serial_short_trunc",
         .device_opts = "serial=012345678901234567890123456789",
         .buf_len = 25,
         .expected_string = "01234567890123456789",
+        .expected_config_len = 20,
+    }, {
+        .name = "get_id/ext_serial_short_trunc",
+        .device_opts = "serial=012345678901234567890123456789",
+        .extra_features = 1ull << VIRTIO_BLK_F_EXT_GET_ID,
+        .buf_len = 25,
+        .expected_string = "01234567890123456789",
+        .expected_zeros = 1,
+        .expected_config_len = 20,
+    }, {
+        .name = "get_id/ext_serial_invalid_type",
+        .device_opts = "serial=012345678901234567890123456789",
+        .extra_features = 1ull << VIRTIO_BLK_F_EXT_GET_ID,
+        .id_type = VIRTIO_BLK_ID_SERIAL + 42,
+        .buf_len = 25,
+        .expected_status = VIRTIO_BLK_S_UNSUPP,
     },
 };
 
-- 
2.56.1


