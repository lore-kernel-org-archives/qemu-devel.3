Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39EE8606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Bmermhje
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdEek-0004eE-34; Mon, 14 Dec 2026 17:36:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xdEei-0004dw-NW
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 17:36:28 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xdEeh-0003vg-4D
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 17:36:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797287786;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=0K3SvtRnnEun1UGt30u+lBJpXr5nYs8dJRSBA3CdOhU=;
 b=Bmermhje5SrpAgw7tfxcUqhUDptCFErUg2v8LXcDv1ZcyWhfylp3Ru5/BAXpaE0IyUD0ku
 4GUamhwrIyoXbNECyr3NfIj/qstksY6MoslY6F4FhpJf7PIBrClEEJ9+K79UinpIMz6rPq
 OqiWsXvAq0o9DcfM4kp8d2c0xuhq7U4=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-694-gXBOyD4jNUWkv2YG266wlA-1; Mon,
 14 Dec 2026 22:36:24 +0000
X-MC-Unique: gXBOyD4jNUWkv2YG266wlA-1
X-Mimecast-MFC-AGG-ID: gXBOyD4jNUWkv2YG266wlA_1797287783
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id E26D9180034A; Mon, 14 Dec 2026 22:36:22 +0000 (UTC)
Received: from merkur.fritz.box (unknown [10.44.48.27])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 651691956086; Mon, 14 Dec 2026 22:36:19 +0000 (UTC)
From: Kevin Wolf <kwolf@redhat.com>
To: qemu-block@nongnu.org
Cc: kwolf@redhat.com, hreitz@redhat.com, stefanha@redhat.com, mst@redhat.com,
 cohuck@redhat.com, rjones@redhat.com, afishman@redhat.com,
 atolani@redhat.com, manos.pitsidianakis@linaro.org,
 borntraeger@linux.ibm.com, pkrempa@redhat.com, qemu-devel@nongnu.org
Subject: [RFC PATCH 02/10] virtio-blk: Represent truncated serial in qdev
 property
Date: Mon, 14 Dec 2026 23:35:52 +0100
Message-ID: <20261214223600.183165-3-kwolf@redhat.com>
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

If the guest can only see the first 20 characters of the serial, we
shouldn't pretend to have a longer string in the 'serial' qdev property
(which is visible through things like QOM or 'info qtree').

Truncate the serial already in the internal state of the device to make
sure we don't mix both versions anywhere. Apart from making the property
value match reality this is also an important preparation for enabling
true long serials that aren't truncated.

Signed-off-by: Kevin Wolf <kwolf@redhat.com>
---
Stefan thought it was risky to include this in 11.2, so I deferred it,
but now it's back. We really need to keep the truncated version in
conf->serial for the following patches.

If we really think that the change in QOM is risky (I don't expect
anyone looks at it and we never really defined a compatibility promise
for it), we'd have to add a second conf->untruncated_serial as the real
property and then copy the version exposed to the guest to conf->serial
in realize.

 hw/block/virtio-blk.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/hw/block/virtio-blk.c b/hw/block/virtio-blk.c
index d9c3db3e56f..375fc02e25b 100644
--- a/hw/block/virtio-blk.c
+++ b/hw/block/virtio-blk.c
@@ -1884,9 +1884,15 @@ static void virtio_blk_device_realize(DeviceState *dev, Error **errp)
     }
 
     if (conf->serial && strlen(conf->serial) > VIRTIO_BLK_ID_BYTES) {
+        char *truncated;
+
         warn_report("serial is longer than %d characters and will be truncated "
                     "for the guest. This configuration is deprecated.",
                     VIRTIO_BLK_ID_BYTES);
+
+        truncated = g_strndup(conf->serial, VIRTIO_BLK_ID_BYTES);
+        g_free(conf->serial);
+        conf->serial = truncated;
     }
 
     if (!blkconf_apply_backend_options(&conf->conf,
-- 
2.56.1


