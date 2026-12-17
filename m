Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 405BC60A381D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 16:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Vph9h8Vl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeDwX-0004HZ-Lj; Thu, 17 Dec 2026 11:02:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xeDwV-0004GM-59
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:02:55 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xeDwS-0006BY-96
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:02:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797523371;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=pBrUcMXwmPMsGUw3zXc98SgBoxpar/0sRFGMJXf7KMg=;
 b=Vph9h8Vl9IpyNH0CHaf1sbGCA7VljljoUWTk/o9nBWJaUBzgQVaSkV4pYeF34Ed1aEZGEO
 j1E5pbzLCvCkHBcM1aqrV5Yxs5U9KZvQpEzywK3CK2iMe/G6afKFM9pUXzN7xMLRd3d7uT
 OJE9NZ33qa7ZvPiJFIOzMWqtjuzqAN4=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-547-DcsiGv6gPM6B8H1InyQfAA-1; Thu,
 17 Dec 2026 15:23:26 +0000
X-MC-Unique: DcsiGv6gPM6B8H1InyQfAA-1
X-Mimecast-MFC-AGG-ID: DcsiGv6gPM6B8H1InyQfAA_1797521005
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C853118004F7; Thu, 17 Dec 2026 15:23:25 +0000 (UTC)
Received: from circe.redhat.com (unknown [10.44.32.26])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id E715A180034D; Thu, 17 Dec 2026 15:23:23 +0000 (UTC)
From: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.caveayland@nutanix.com>,
 Thanos Makatos <thanos.makatos@nutanix.com>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
Subject: [PULL 15/15] vfio-user.rst: clarify handling of VFIO_USER_VERSION
 capabilities
Date: Thu, 17 Dec 2026 16:22:41 +0100
Message-ID: <20261217152241.75079-16-clg@redhat.com>
In-Reply-To: <20261217152241.75079-1-clg@redhat.com>
References: <20261217152241.75079-1-clg@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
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

From: Mark Cave-Ayland <mark.caveayland@nutanix.com>

The vfio-user protocol specification currently lists each individual capability
as being optional and provides an indication of the default value within the
description text.

Clarify that all VFIO_USER_VERSION capabilities are optional (including if no
capabilities are provided in "version data") and move the default values to
their own separate column within the capabilities table to make them more
visible.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Reviewed-by: Thanos Makatos <thanos.makatos@nutanix.com>
Link: https://lore.kernel.org/qemu-devel/20261214175525.80858-1-mark.caveayland@nutanix.com
Signed-off-by: Cédric Le Goater <clg@redhat.com>
---
 docs/interop/vfio-user.rst | 72 ++++++++++++++++++++++----------------
 1 file changed, 41 insertions(+), 31 deletions(-)

diff --git a/docs/interop/vfio-user.rst b/docs/interop/vfio-user.rst
index bdd73f41f419..248daa1d0d87 100644
--- a/docs/interop/vfio-user.rst
+++ b/docs/interop/vfio-user.rst
@@ -515,37 +515,41 @@ format:
 
 Capabilities:
 
-+--------------------+---------+-----------------------------------------------+
-| Name               | Type    | Description                                   |
-+====================+=========+===============================================+
-| max_msg_fds        | number  | Maximum number of file descriptors that can   |
-|                    |         | be received by the sender in one message.     |
-|                    |         | Optional. If not specified then the receiver  |
-|                    |         | must assume a value of ``1``.                 |
-+--------------------+---------+-----------------------------------------------+
-| max_data_xfer_size | number  | Maximum ``count`` for data transfer messages; |
-|                    |         | see `Read and Write Operations`_. Optional,   |
-|                    |         | with a default value of 1048576 bytes.        |
-+--------------------+---------+-----------------------------------------------+
-| max_dma_maps       | number  | Maximum number DMA map windows that can be    |
-|                    |         | valid simultaneously.  Optional, with a       |
-|                    |         | value of 65535 (64k-1).                       |
-+--------------------+---------+-----------------------------------------------+
-| pgsizes            | number  | Page sizes supported in DMA map operations    |
-|                    |         | or'ed together. Optional, with a default      |
-|                    |         | value of supporting only 4k pages.            |
-+--------------------+---------+-----------------------------------------------+
-| twin_socket        | object  | Parameters for twin-socket mode, which        |
-|                    |         | handles server-to-client commands and their   |
-|                    |         | replies on a separate socket. Optional.       |
-+--------------------+---------+-----------------------------------------------+
-| write_multiple     | boolean | ``VFIO_USER_REGION_WRITE_MULTI`` messages     |
-|                    |         | are supported if the value is ``true``.       |
-+--------------------+---------+-----------------------------------------------+
-| sparse_mmap_fds    | boolean | ``VFIO_REGION_INFO_CAP_SPARSE_MMAP_FDS``      |
-|                    |         | capability is supported if the value is       |
-|                    |         | ``true``.                                     |
-+--------------------+---------+-----------------------------------------------+
+All capabilities are optional. If a capability is not included in the request
+sent by the client, the server should assume the default values specified in
+the table below:
+
++--------------------+---------+-----------------------------+-----------------------------------------------------------------------+
+| Name               | Type    | Default (if unspecified)    | Description                                                           |
++====================+=========+=============================+=======================================================================+
+| max_msg_fds        | number  | ``1``                       | Maximum number of file descriptors that can                           |
+|                    |         |                             | be received by the sender in one message.                             |
++--------------------+---------+-----------------------------+-----------------------------------------------------------------------+
+| max_data_xfer_size | number  | ``1048576``                 | Maximum ``count`` in bytes for data transfer                          |
+|                    |         |                             | messages; see `Read and Write Operations`_.                           |
++--------------------+---------+-----------------------------+-----------------------------------------------------------------------+
+| max_dma_maps       | number  | ``65535`` (64 KiB - 1)      | Maximum number of :ref:`DMA map <VFIO_USER_DMA_MAP>` windows that can |
+|                    |         |                             | be valid simultaneously.                                              |
++--------------------+---------+-----------------------------+-----------------------------------------------------------------------+
+| pgsizes            | number  | ``4096`` (4 KiB pages only) | Page sizes supported in :ref:`DMA map <VFIO_USER_DMA_MAP>` operations |
+|                    |         |                             | or'ed together.                                                       |
++--------------------+---------+-----------------------------+-----------------------------------------------------------------------+
+| twin_socket        | object  | (empty)                     | Parameters for :ref:`twin-socket mode <twin_socket_mode>`, which      |
+|                    |         |                             | handles server-to-client commands and their replies on a separate     |
+|                    |         |                             | socket.                                                               |
++--------------------+---------+-----------------------------+-----------------------------------------------------------------------+
+| write_multiple     | boolean | ``false``                   | |lit_VFIO_USER_REGION_WRITE_MULTI|_ commands are supported if the     |
+|                    |         |                             | value is ``true``.                                                    |
++--------------------+---------+-----------------------------+-----------------------------------------------------------------------+
+| sparse_mmap_fds    | boolean | ``false``                   | |lit_VFIO_REGION_INFO_CAP_SPARSE_MMAP_FDS|_ capability is supported   |
+|                    |         |                             | if the value is ``true``.                                             |
++--------------------+---------+-----------------------------+-----------------------------------------------------------------------+
+
+.. |lit_VFIO_USER_REGION_WRITE_MULTI| replace:: ``VFIO_USER_REGION_WRITE_MULTI``
+.. _lit_VFIO_USER_REGION_WRITE_MULTI: VFIO_USER_REGION_WRITE_MULTI_
+
+.. |lit_VFIO_REGION_INFO_CAP_SPARSE_MMAP_FDS| replace:: ``VFIO_REGION_INFO_CAP_SPARSE_MMAP_FDS``
+.. _lit_VFIO_REGION_INFO_CAP_SPARSE_MMAP_FDS: `VFIO sparse mmap fds cap header`_
 
 The ``twin_socket`` capability object holds these name/value pairs:
 
@@ -568,6 +572,8 @@ Reply
 The same message format is used in the server's reply with the semantics
 described above.
 
+.. _twin_socket_mode:
+
 If and only if the client has indicated support for twin-socket mode by setting
 ``twin_socket.supported`` to true in its capabilities, the server may optionally
 set up a separate command channel for server-to-client commands and their
@@ -600,6 +606,8 @@ The twin-socket feature is optional, so some servers may not support it.
 However, for server implementations that do send server-to-client commands it is
 strongly recommended to implement twin-socket support.
 
+.. _VFIO_USER_DMA_MAP:
+
 ``VFIO_USER_DMA_MAP``
 ---------------------
 
@@ -1579,6 +1587,8 @@ is a client-side choice; servers should be prepared to handle both cases.
 This command message is sent from the client to the server to reset the device.
 Neither the request or reply have a payload.
 
+.. _VFIO_USER_REGION_WRITE_MULTI:
+
 ``VFIO_USER_REGION_WRITE_MULTI``
 --------------------------------
 
-- 
2.56.1


