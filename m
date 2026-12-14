Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97715606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QVfFysKX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdEey-0004kt-9y; Mon, 14 Dec 2026 17:36:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xdEew-0004im-9y
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 17:36:42 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xdEeu-0004gm-8n
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 17:36:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797287799;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=XmxANSuZbldZ4WgwSN7KA3JN9v4i1mV/2yqaTeNk3fA=;
 b=QVfFysKXPMYicVit/ao6U/I4q+IJGP3zkX0MXEJjcUPjOC5Y0qL4W9iYFcvKMPvr4bqARx
 R1KkDnfg/IPs9Yy+Y5Hm9DkShqxLM3y9m+RCueHWO0ASCbzxGhynuj6TXWv/Gbk/eqHyBi
 vTiAQD0d45QRLL12tTyNW9I1LLFYVe0=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-632-E-0kaXTNMWq02TB649JiDQ-1; Mon,
 14 Dec 2026 22:36:25 +0000
X-MC-Unique: E-0kaXTNMWq02TB649JiDQ-1
X-Mimecast-MFC-AGG-ID: E-0kaXTNMWq02TB649JiDQ_1797287779
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id F34851800471; Mon, 14 Dec 2026 22:36:18 +0000 (UTC)
Received: from merkur.fritz.box (unknown [10.44.48.27])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 62B011956086; Mon, 14 Dec 2026 22:36:15 +0000 (UTC)
From: Kevin Wolf <kwolf@redhat.com>
To: qemu-block@nongnu.org
Cc: kwolf@redhat.com, hreitz@redhat.com, stefanha@redhat.com, mst@redhat.com,
 cohuck@redhat.com, rjones@redhat.com, afishman@redhat.com,
 atolani@redhat.com, manos.pitsidianakis@linaro.org,
 borntraeger@linux.ibm.com, pkrempa@redhat.com, qemu-devel@nongnu.org
Subject: [RFC PATCH 01/10] [DO NOT MERGE]
 include/standard-headers/linux/virtio_blk.h updates
Date: Mon, 14 Dec 2026 23:35:51 +0100
Message-ID: <20261214223600.183165-2-kwolf@redhat.com>
In-Reply-To: <20261214223600.183165-1-kwolf@redhat.com>
References: <20261214223600.183165-1-kwolf@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124; envelope-from=kwolf@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

Temporary hack to make the code build while corresponding kernel patches
haven't been merged yet. Eventually updated kernel headers will be
synced so that this commit won't be needed.

Signed-off-by: Kevin Wolf <kwolf@redhat.com>
---
 include/standard-headers/linux/virtio_blk.h | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/include/standard-headers/linux/virtio_blk.h b/include/standard-headers/linux/virtio_blk.h
index d7be3cf5e42..a7700868c28 100644
--- a/include/standard-headers/linux/virtio_blk.h
+++ b/include/standard-headers/linux/virtio_blk.h
@@ -42,6 +42,7 @@
 #define VIRTIO_BLK_F_WRITE_ZEROES	14	/* WRITE ZEROES is supported */
 #define VIRTIO_BLK_F_SECURE_ERASE	16 /* Secure Erase is supported */
 #define VIRTIO_BLK_F_ZONED		17	/* Zoned block device */
+#define VIRTIO_BLK_F_EXT_GET_ID	20 /* Long serials, additional IDs */
 
 /* Legacy feature bits */
 #ifndef VIRTIO_BLK_NO_LEGACY
@@ -53,7 +54,10 @@
 #define VIRTIO_BLK_F_WCE VIRTIO_BLK_F_FLUSH
 #endif /* !VIRTIO_BLK_NO_LEGACY */
 
-#define VIRTIO_BLK_ID_BYTES	20	/* ID string length */
+#define VIRTIO_BLK_ID_BYTES	20	/* Legacy ID string length */
+#define VIRTIO_BLK_ID_SERIAL	0
+#define VIRTIO_BLK_ID_DEVICE_ID 1
+#define VIRTIO_BLK_ID_SCSI_NAME 2
 
 struct virtio_blk_config {
 	/* The capacity (in 512-byte sectors). */
@@ -120,7 +124,9 @@ struct virtio_blk_config {
 	 */
 	uint8_t write_zeroes_may_unmap;
 
-	uint8_t unused1[3];
+	uint8_t serial_len;
+	uint8_t device_id_len;
+	uint8_t scsi_name_len;
 
 	/* the next 3 entries are guarded by VIRTIO_BLK_F_SECURE_ERASE */
 	/*
-- 
2.56.1


