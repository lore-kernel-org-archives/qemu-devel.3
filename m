Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9744A606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dNg6qfHu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdEfZ-0005Sw-4x; Mon, 14 Dec 2026 17:37:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xdEfM-0005As-E2
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 17:37:10 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xdEfE-0006Lb-Pa
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 17:37:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797287819;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ITq+08mWSxpcSMB7tkExdE1Uheue2t7RCPFRk+LBJQM=;
 b=dNg6qfHur3YR42bYD+c2AL02x4syggtzSAKzMPuTY+0kZiEO0Y5Bqjhm74JeH+ZZ2Et+X+
 bOjgbJyRvU3KDsEHbW8Y321AusyEROI8FxJs8jTr3tOgw29yqpJzu+eOmzgH/Xy7vpsrY5
 Rst0xch3JqJpaHhZJX2MA9RumnwpFUY=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-179-WDlodf8gPISroCawYg2daw-1; Mon,
 14 Dec 2026 22:36:55 +0000
X-MC-Unique: WDlodf8gPISroCawYg2daw-1
X-Mimecast-MFC-AGG-ID: WDlodf8gPISroCawYg2daw_1797287814
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 9962C18003FD; Mon, 14 Dec 2026 22:36:54 +0000 (UTC)
Received: from merkur.fritz.box (unknown [10.44.48.27])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 516DA1956086; Mon, 14 Dec 2026 22:36:51 +0000 (UTC)
From: Kevin Wolf <kwolf@redhat.com>
To: qemu-block@nongnu.org
Cc: kwolf@redhat.com, hreitz@redhat.com, stefanha@redhat.com, mst@redhat.com,
 cohuck@redhat.com, rjones@redhat.com, afishman@redhat.com,
 atolani@redhat.com, manos.pitsidianakis@linaro.org,
 borntraeger@linux.ibm.com, pkrempa@redhat.com, qemu-devel@nongnu.org
Subject: [RFC PATCH 10/10] virtio-blk-test: Test device_id and scsi_name
 properties
Date: Mon, 14 Dec 2026 23:36:00 +0100
Message-ID: <20261214223600.183165-11-kwolf@redhat.com>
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
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

These identifiers are different from serial in that they are only
accessible with VIRTIO_BLK_F_EXT_GET_ID negotiated, and they are
optional (serial falls back to an empty string, device_id and scsi_name
instead return VIRTIO_BLK_S_UNSUPP).

AI-used-for: tests
Signed-off-by: Kevin Wolf <kwolf@redhat.com>
---
 tests/qtest/virtio-blk-test.c | 52 +++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/tests/qtest/virtio-blk-test.c b/tests/qtest/virtio-blk-test.c
index db54a8853f9..1f3a9d35e2a 100644
--- a/tests/qtest/virtio-blk-test.c
+++ b/tests/qtest/virtio-blk-test.c
@@ -946,6 +946,58 @@ static const VirtioBlkGetIdTest get_id_tests[] = {
         .buf_len = 30,
         .expected_config_len = 30,
         .expected_status = VIRTIO_BLK_S_IOERR,
+    }, {
+        .name = "get_id/ext_device_id",
+        .device_opts = "device_id=device-id-1",
+        .extra_features = 1ull << VIRTIO_BLK_F_EXT_GET_ID,
+        .id_type = VIRTIO_BLK_ID_DEVICE_ID,
+        .buf_len = 20,
+        .expected_string = "device-id-1",
+        .expected_zeros = 1,
+        .expected_config_len = 11,
+    }, {
+        .name = "get_id/ext_scsi_name",
+        .device_opts = "scsi_name=naa.1234567890abcdef",
+        .extra_features = 1ull << VIRTIO_BLK_F_EXT_GET_ID,
+        .id_type = VIRTIO_BLK_ID_SCSI_NAME,
+        .buf_len = 30,
+        .expected_string = "naa.1234567890abcdef",
+        .expected_zeros = 1,
+        .expected_config_len = 20,
+    }, {
+        .name = "get_id/ext_device_id_unset",
+        .device_opts = "serial=abc",
+        .extra_features = 1ull << VIRTIO_BLK_F_EXT_GET_ID,
+        .id_type = VIRTIO_BLK_ID_DEVICE_ID,
+        .buf_len = 20,
+        .expected_config_len = 0,
+        .expected_status = VIRTIO_BLK_S_UNSUPP,
+    }, {
+        .name = "get_id/ext_scsi_name_unset",
+        .device_opts = "serial=abc",
+        .extra_features = 1ull << VIRTIO_BLK_F_EXT_GET_ID,
+        .id_type = VIRTIO_BLK_ID_SCSI_NAME,
+        .buf_len = 20,
+        .expected_config_len = 0,
+        .expected_status = VIRTIO_BLK_S_UNSUPP,
+    }, {
+        /* The NUL terminator doesn't fit */
+        .name = "get_id/ext_device_id_buf_too_small",
+        .device_opts = "device_id=device-id-1",
+        .extra_features = 1ull << VIRTIO_BLK_F_EXT_GET_ID,
+        .id_type = VIRTIO_BLK_ID_DEVICE_ID,
+        .buf_len = 11,
+        .expected_config_len = 11,
+        .expected_status = VIRTIO_BLK_S_IOERR,
+    }, {
+        /* The NUL terminator doesn't fit */
+        .name = "get_id/ext_scsi_name_buf_too_small",
+        .device_opts = "scsi_name=naa.1234567890abcdef",
+        .extra_features = 1ull << VIRTIO_BLK_F_EXT_GET_ID,
+        .id_type = VIRTIO_BLK_ID_SCSI_NAME,
+        .buf_len = 20,
+        .expected_config_len = 20,
+        .expected_status = VIRTIO_BLK_S_IOERR,
     },
 };
 
-- 
2.56.1


