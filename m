Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A965606B7FD
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 16:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RidF5HCc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeDyu-0005s6-LT; Thu, 17 Dec 2026 11:05:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xeDxF-0005M7-Qb
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:03:45 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xeDxB-00082T-Mn
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:03:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797523415;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=k6jiZowL5BPpvRDYrIfgt7dGA15Trfm1gr0srPpeglw=;
 b=RidF5HCcKXyfdw7aD5xAuECgg3uPB+irf2hxtPRj61bxZQmcXdRv3wjPMt5ha5YveOWKV/
 Cv9REXD5U4Jyep97Lj3PaRYn8RIFHODv0CmV0y1KaUWYXiwHEkzh7xkV84PRkXvzr6JH5N
 Bi3EVf9lKA2Tu/D4CreNHYKxDh8hm94=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-611-_HCNDoO2O12ScF-ZZWz1aw-1; Thu,
 17 Dec 2026 15:23:06 +0000
X-MC-Unique: _HCNDoO2O12ScF-ZZWz1aw-1
X-Mimecast-MFC-AGG-ID: _HCNDoO2O12ScF-ZZWz1aw_1797520984
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id AB66C19560B9; Thu, 17 Dec 2026 15:23:04 +0000 (UTC)
Received: from circe.redhat.com (unknown [10.44.32.26])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 26CF8180034C; Thu, 17 Dec 2026 15:23:02 +0000 (UTC)
From: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>,
 Mark Cave-Ayland <mark.caveayland@nutanix.com>
Subject: [PULL 06/15] vfio/pci: Rename vfio_sub_page_bar_update_mappings()
 function
Date: Thu, 17 Dec 2026 16:22:32 +0100
Message-ID: <20261217152241.75079-7-clg@redhat.com>
In-Reply-To: <20261217152241.75079-1-clg@redhat.com>
References: <20261217152241.75079-1-clg@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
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

  vfio_sub_page_bar_update_mappings -> vfio_pci_bar_update_sub_page_mappings

No functional change.

Reviewed-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Link: https://lore.kernel.org/qemu-devel/20261214072545.3299178-7-clg@redhat.com
Signed-off-by: Cédric Le Goater <clg@redhat.com>
---
 hw/vfio/pci.h | 2 +-
 hw/vfio/cpr.c | 2 +-
 hw/vfio/pci.c | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/hw/vfio/pci.h b/hw/vfio/pci.h
index 774a6fe63453..5231dfee1da7 100644
--- a/hw/vfio/pci.h
+++ b/hw/vfio/pci.h
@@ -260,7 +260,7 @@ bool vfio_populate_vga(VFIOPCIDevice *vdev, Error **errp);
 
 /* BARs */
 void vfio_pci_bars_exit(VFIOPCIDevice *vdev);
-void vfio_sub_page_bar_update_mappings(VFIOPCIDevice *vdev);
+void vfio_pci_bar_update_sub_page_mappings(VFIOPCIDevice *vdev);
 
 /* Capabilities */
 void vfio_pci_cap_add_emulated_word(VFIOPCIDevice *vdev, int pos,
diff --git a/hw/vfio/cpr.c b/hw/vfio/cpr.c
index 3c1304781d76..152122c558c7 100644
--- a/hw/vfio/cpr.c
+++ b/hw/vfio/cpr.c
@@ -116,7 +116,7 @@ static int vfio_cpr_pci_post_load(void *opaque, int version_id)
     PCIDevice *pdev = PCI_DEVICE(vdev);
     int nr_vectors;
 
-    vfio_sub_page_bar_update_mappings(vdev);
+    vfio_pci_bar_update_sub_page_mappings(vdev);
 
     if (msix_enabled(pdev)) {
         vfio_pci_msix_set_notifiers(vdev);
diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
index 6728b5e017fb..00371bdc5680 100644
--- a/hw/vfio/pci.c
+++ b/hw/vfio/pci.c
@@ -927,7 +927,7 @@ VFIOPCIDevice *vfio_pci_from_vfio_device(VFIODevice *vbasedev)
     return NULL;
 }
 
-void vfio_sub_page_bar_update_mappings(VFIOPCIDevice *vdev)
+void vfio_pci_bar_update_sub_page_mappings(VFIOPCIDevice *vdev)
 {
     PCIDevice *pdev = PCI_DEVICE(vdev);
     int page_size = qemu_real_host_page_size();
-- 
2.56.1


