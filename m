Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61ADD606A329
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 07:34:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DUZuy7wR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd0Yy-0007ug-IT; Mon, 14 Dec 2026 02:33:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xd0Yw-0007uF-BH
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 02:33:34 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xd0Yt-00080T-P0
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 02:33:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797233611;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=jjdYa+qi8AS/cHNBMxmhXlcORDGQwZ5L/1MArer2xeI=;
 b=DUZuy7wRf9+bTO1CMFBPFzs6fzYwIZwfrfZbIxx3jnCJYcvk2YJPN0+hED5PWHZNK25Y7m
 wpvQiKpSRlc8CMQplUhOxbhuQBiDvzsNAuDcWbGox9TTQlmqU8cUlSGjm8RPBRjyjMexQa
 RnxkHKGbQGdxxijqUTiqp4nzQnjLaP0=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-563-KGPxSPkvNtuhe2TZSIUDww-1; Mon,
 14 Dec 2026 07:33:26 +0000
X-MC-Unique: KGPxSPkvNtuhe2TZSIUDww-1
X-Mimecast-MFC-AGG-ID: KGPxSPkvNtuhe2TZSIUDww_1797233605
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 450E2180044F; Mon, 14 Dec 2026 07:33:25 +0000 (UTC)
Received: from circe.redhat.com (unknown [10.44.32.4])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id BB4B21956086; Mon, 14 Dec 2026 07:33:23 +0000 (UTC)
From: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
To: qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>,
 Mark Cave-Ayland <mark.caveayland@nutanix.com>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
Subject: [PATCH 2/2] vfio: fix memory leaks during realize failures
Date: Mon, 14 Dec 2026 08:33:16 +0100
Message-ID: <20261214073316.3307800-3-clg@redhat.com>
In-Reply-To: <20261214073316.3307800-1-clg@redhat.com>
References: <20261214073316.3307800-1-clg@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -50
X-Spam_score: -5.1
X-Spam_bar: -----
X-Spam_report: (-5.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.264,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01,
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

Both VFIOBAR and VFIORegion allocate a new MemoryRegion for use with the owner
being the vfio-pci device itself. In the normal case where the vfio-pci device
is finalized, the refcount on these MemoryRegions is decremented as normal
causing them to be removed.

Unfortunately this doesn't work if the vfio-pci device realize() function
itself fails: in this case the vfio-pci device is never finalized leaving
these MemoryRegions still allocated when the QEMU process terminates.

Ensure that these MemoryRegions are always removed by manually unparenting
them in the corresponding vfio_bars_finalize() and vfio_region_finalize()
functions.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Link: https://lore.kernel.org/qemu-devel/20261112094802.2904005-1-mark.caveayland@nutanix.com
[ clg: also unparent region->mmaps[i].mem as in vfio_subregion_unmap() ]
Signed-off-by: Cédric Le Goater <clg@redhat.com>
---
 hw/vfio/pci.c    | 1 +
 hw/vfio/region.c | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
index 182d875baa71..c7795fb02f0d 100644
--- a/hw/vfio/pci.c
+++ b/hw/vfio/pci.c
@@ -419,6 +419,7 @@ static void vfio_bars_finalize(VFIOPCIDevice *vdev)
         vfio_region_finalize(&bar->region);
         if (bar->mr) {
             assert(bar->size);
+            object_unparent(OBJECT(bar->mr));
             g_free(bar->mr);
             bar->mr = NULL;
         }
diff --git a/hw/vfio/region.c b/hw/vfio/region.c
index 8de26f3d9b59..93ea3b11fe1d 100644
--- a/hw/vfio/region.c
+++ b/hw/vfio/region.c
@@ -519,10 +519,12 @@ void vfio_region_finalize(VFIORegion *region)
 
     for (i = 0; i < region->nr_mmaps; i++) {
         if (region->mmaps[i].mmap) {
+            object_unparent(OBJECT(&region->mmaps[i].mem));
             munmap(region->mmaps[i].mmap, region->mmaps[i].size);
         }
     }
 
+    object_unparent(OBJECT(region->mem));
     g_free(region->mem);
     g_free(region->mmaps);
 
-- 
2.56.1


