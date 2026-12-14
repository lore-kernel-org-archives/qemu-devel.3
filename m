Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C712D606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fm2QlxWe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdEed-0004co-UE; Mon, 14 Dec 2026 17:36:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xdEec-0004cN-9E
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 17:36:22 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xdEeZ-0003up-R4
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 17:36:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797287778;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=yiCuF6eg4eIhU0rHGqfo95cfwNxwyAebAWWAw3LWoh4=;
 b=fm2QlxWebbzfQi8frLFKpmVRGSu+Sei9QqwH0r39Owc5TjqfmzY92jR0Vno6b89HhoZs45
 dL/kYf93XbPV0URNQwixrza3zSRTZ8ftkrhKp3KYmX1zZaE8cPC1Z1BPfEIayDgwSht1vD
 4H6xrXugVkLjHTkqIwRV2pkOpE1uGnw=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-381-4kKHWlFyPmufTLztx2dztA-1; Mon,
 14 Dec 2026 22:36:16 +0000
X-MC-Unique: 4kKHWlFyPmufTLztx2dztA-1
X-Mimecast-MFC-AGG-ID: 4kKHWlFyPmufTLztx2dztA_1797287775
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id D1D26180034A; Mon, 14 Dec 2026 22:36:14 +0000 (UTC)
Received: from merkur.fritz.box (unknown [10.44.48.27])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 3336B1956086; Mon, 14 Dec 2026 22:36:09 +0000 (UTC)
From: Kevin Wolf <kwolf@redhat.com>
To: qemu-block@nongnu.org
Cc: kwolf@redhat.com, hreitz@redhat.com, stefanha@redhat.com, mst@redhat.com,
 cohuck@redhat.com, rjones@redhat.com, afishman@redhat.com,
 atolani@redhat.com, manos.pitsidianakis@linaro.org,
 borntraeger@linux.ibm.com, pkrempa@redhat.com, qemu-devel@nongnu.org
Subject: [RFC PATCH 00/10] virtio-blk: Support extended device identifiers
Date: Mon, 14 Dec 2026 23:35:50 +0100
Message-ID: <20261214223600.183165-1-kwolf@redhat.com>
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

So far, VIRTIO_BLK_T_GET_ID requests returned arbitrary ASCII strings
that were limited to 20 bytes and had no particular meaning attached.
Both of these properties are too limiting for some use cases.

While in theory, 20 ASCII bytes are enough to distinguish all devices of
a single machine, in practice users want descriptive names and sometimes
can't even freely choose the identifier. A common case is conversion of
an existing VM from a different device type while keeping the existing
(potentially longer) identifier so that the disk can still be recognised
with an identifier stored before the conversion.

A different use case involves identifying the disk with a WWID, which
should be separate from the serial and have a defined structure and
meaning.

v1 of the corresponding spec change proposal can be found here:
https://lore.kernel.org/virtio-comment/20261204093804.16684-1-kwolf@redhat.com/

I'm planning to send v2 for the spec change soon, which however doesn't
currently contain major changes compared to v1.

Obviously, a few things have to happen before this can be merged:
- The spec change has to be accepted
- Either Linux headers have to be changed first or local definitions
  have to be added temporarily
- 12.0 machine types have to be added to turn off ext-get-id by default
  for older machine types (the FIXME comments should make sure that
  merge conflicts arise and this isn't accidentally missed)

Kevin Wolf (10):
  [DO NOT MERGE] include/standard-headers/linux/virtio_blk.h updates
  virtio-blk: Represent truncated serial in qdev property
  virtio-blk: Factor out virtio_blk_handle_get_id()
  virtio-blk: Add minimal VIRTIO_BLK_F_EXT_GET_ID support
  virtio-blk: Add long-serial property
  virtio-blk: Add device_id and scsi_name properties
  virtio-blk-test: Make get_id tests data-driven
  virtio-blk-test: Test minimal VIRTIO_BLK_F_EXT_GET_ID support
  virtio-blk-test: Test long-serial property
  virtio-blk-test: Test device_id and scsi_name properties

 docs/about/deprecated.rst                   |   4 +-
 include/hw/virtio/virtio-blk.h              |   3 +
 include/standard-headers/linux/virtio_blk.h |  10 +-
 hw/block/virtio-blk-common.c                |   2 +
 hw/block/virtio-blk.c                       | 146 ++++++++++--
 hw/core/machine.c                           |   4 +
 hw/virtio/virtio-qmp.c                      |   2 +
 tests/qtest/virtio-blk-test.c               | 238 +++++++++++++++-----
 8 files changed, 331 insertions(+), 78 deletions(-)

-- 
2.56.1


