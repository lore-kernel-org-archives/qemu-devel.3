Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C15A606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=C9gQ32cx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdEfW-0005Hu-9A; Mon, 14 Dec 2026 17:37:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xdEfM-0005Aq-1X
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 17:37:10 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xdEfC-00067A-T8
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 17:37:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797287816;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=1OIU58fpsFmI0KR15ux5H6zQ2/Pqq9oU2jMMC6UuqH4=;
 b=C9gQ32cxSGtFz8JVp7k2Li4YItIhmCTtCCg+BHL5vaVkLHVQHE+C8XtZaIADymUHbo1ZZB
 hoTFOH3buai/zIcf6odfvqAQVjuwKyp2D+z9R+q394VnfElDD9jD8H1SyTzDOt6w4GpxBN
 vubzIJeeU0Az1HnEWMT47hN5PpEvZw4=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-245-8RgSULqfM9uLZT_JO_h68A-1; Mon,
 14 Dec 2026 22:36:52 +0000
X-MC-Unique: 8RgSULqfM9uLZT_JO_h68A-1
X-Mimecast-MFC-AGG-ID: 8RgSULqfM9uLZT_JO_h68A_1797287811
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id E02F519560A2; Mon, 14 Dec 2026 22:36:50 +0000 (UTC)
Received: from merkur.fritz.box (unknown [10.44.48.27])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 865DF1956086; Mon, 14 Dec 2026 22:36:47 +0000 (UTC)
From: Kevin Wolf <kwolf@redhat.com>
To: qemu-block@nongnu.org
Cc: kwolf@redhat.com, hreitz@redhat.com, stefanha@redhat.com, mst@redhat.com,
 cohuck@redhat.com, rjones@redhat.com, afishman@redhat.com,
 atolani@redhat.com, manos.pitsidianakis@linaro.org,
 borntraeger@linux.ibm.com, pkrempa@redhat.com, qemu-devel@nongnu.org
Subject: [RFC PATCH 09/10] virtio-blk-test: Test long-serial property
Date: Mon, 14 Dec 2026 23:35:59 +0100
Message-ID: <20261214223600.183165-10-kwolf@redhat.com>
In-Reply-To: <20261214223600.183165-1-kwolf@redhat.com>
References: <20261214223600.183165-1-kwolf@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124; envelope-from=kwolf@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -9
X-Spam_score: -1.0
X-Spam_bar: -
X-Spam_report: (-1.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add test cases for long serials: Check that the full serial is
accessible with VIRTIO_BLK_F_EXT_GET_ID enabled, that it has to be read
in full (short buffers are an error), and that an error is returned and
the buffer cleared without the feature flag.

AI-used-for: tests
Signed-off-by: Kevin Wolf <kwolf@redhat.com>
---
 tests/qtest/virtio-blk-test.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/tests/qtest/virtio-blk-test.c b/tests/qtest/virtio-blk-test.c
index c1e0a73c839..db54a8853f9 100644
--- a/tests/qtest/virtio-blk-test.c
+++ b/tests/qtest/virtio-blk-test.c
@@ -922,6 +922,30 @@ static const VirtioBlkGetIdTest get_id_tests[] = {
         .id_type = VIRTIO_BLK_ID_SERIAL + 42,
         .buf_len = 25,
         .expected_status = VIRTIO_BLK_S_UNSUPP,
+    }, {
+        .name = "get_id/ext_serial_long",
+        .device_opts = "long-serial=on,serial=012345678901234567890123456789",
+        .extra_features = 1ull << VIRTIO_BLK_F_EXT_GET_ID,
+        .buf_len = 35,
+        .expected_string = "012345678901234567890123456789",
+        .expected_zeros = 1,
+        .expected_config_len = 30,
+    }, {
+        /* Legacy GET_ID clears 20 bytes and returns IOERR */
+        .name = "get_id/serial_long_no_ext",
+        .device_opts = "long-serial=on,serial=012345678901234567890123456789",
+        .buf_len = 25,
+        .expected_zeros = 20,
+        .expected_config_len = 30,
+        .expected_status = VIRTIO_BLK_S_IOERR,
+    }, {
+        /* The NUL terminator doesn't fit */
+        .name = "get_id/ext_serial_long_buf_too_small",
+        .device_opts = "long-serial=on,serial=012345678901234567890123456789",
+        .extra_features = 1ull << VIRTIO_BLK_F_EXT_GET_ID,
+        .buf_len = 30,
+        .expected_config_len = 30,
+        .expected_status = VIRTIO_BLK_S_IOERR,
     },
 };
 
-- 
2.56.1


