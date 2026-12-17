Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8309B606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:01:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WaTvgLMI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeJUk-0001tv-LW; Thu, 17 Dec 2026 16:58:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xeEMh-0007JK-4O
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:30:10 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xeEMP-0002T6-TI
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:29:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797524943;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=w0lYQBdYphNZuALZb0/lxuXy2F2NlnMzyQcSkLt9hu0=;
 b=WaTvgLMIr6E92ERM/oR6gPNBr77HqHoLkI7IwUswavqEPMab0LwDPqVTKuNKYyCWfB0Y07
 vwrZwO7Fj85SHy6Zk+6+eKm4d+TyzK2BkockgJOcFZ1muA5cgC3wkp8dOgjbciuGYgAw1Y
 4XUxncBzd6tVudm73fs9dr+fyxKQbi4=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-277-f8BDfuKCO_iCATWUnKMStg-1; Thu,
 17 Dec 2026 15:23:19 +0000
X-MC-Unique: f8BDfuKCO_iCATWUnKMStg-1
X-Mimecast-MFC-AGG-ID: f8BDfuKCO_iCATWUnKMStg_1797520999
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id EC3081956051; Thu, 17 Dec 2026 15:23:18 +0000 (UTC)
Received: from circe.redhat.com (unknown [10.44.32.26])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 78F3E180034D; Thu, 17 Dec 2026 15:23:17 +0000 (UTC)
From: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.caveayland@nutanix.com>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
Subject: [PULL 12/15] hw/vfio: use object_dynamic_cast() when iterating over
 AddressSpace containers
Date: Thu, 17 Dec 2026 16:22:38 +0100
Message-ID: <20261217152241.75079-13-clg@redhat.com>
In-Reply-To: <20261217152241.75079-1-clg@redhat.com>
References: <20261217152241.75079-1-clg@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mark Cave-Ayland <mark.caveayland@nutanix.com>

If a vfio-user-pci device is added to machine followed by a legacy vfio-pci device
then an assert() is triggered in vfio_container_connect(). This is because the
vfio-user-pci device is added to the same AddressSpace as the legacy vfio-pci
device causing the VFIO_IOMMU_LEGACY() QOM cast to fail when iterating over all
the containers in the AddressSpace.

Switch to using object_dynamic_cast() for each of the AddressSpace container
iterators in hw/vfio and ensure that the iterator loop only proceeds to use a
static QOM cast if the dynamic cast succeeds.

Fixes: 5947f69b6363 ("hw/vfio/container.c: use QOM casts where appropriate")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4851
Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Reviewed-by: Cédric Le Goater <clg@redhat.com>
Link: https://lore.kernel.org/qemu-devel/20261208125813.1929513-1-mark.caveayland@nutanix.com
Signed-off-by: Cédric Le Goater <clg@redhat.com>
---
 hw/vfio/container-legacy.c | 11 ++++++++++-
 hw/vfio/iommufd.c          | 10 ++++++----
 2 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/hw/vfio/container-legacy.c b/hw/vfio/container-legacy.c
index 50ca5a3a7ea4..586fa50edea2 100644
--- a/hw/vfio/container-legacy.c
+++ b/hw/vfio/container-legacy.c
@@ -622,6 +622,11 @@ static bool vfio_container_connect(VFIOGroup *group, AddressSpace *as,
 
     if (!cpr_is_incoming()) {
         QLIST_FOREACH(bcontainer, &space->containers, next) {
+            if (!object_dynamic_cast(OBJECT(bcontainer),
+                    TYPE_VFIO_IOMMU_LEGACY)) {
+                continue;
+            }
+
             container = VFIO_IOMMU_LEGACY(bcontainer);
             if (!ioctl(group->fd, VFIO_GROUP_SET_CONTAINER, &container->fd)) {
                 return vfio_container_group_add(container, group, errp);
@@ -640,8 +645,12 @@ static bool vfio_container_connect(VFIOGroup *group, AddressSpace *as,
          * create the container struct and group list.
          */
         QLIST_FOREACH(bcontainer, &space->containers, next) {
-            container = VFIO_IOMMU_LEGACY(bcontainer);
+            if (!object_dynamic_cast(OBJECT(bcontainer),
+                    TYPE_VFIO_IOMMU_LEGACY)) {
+                continue;
+            }
 
+            container = VFIO_IOMMU_LEGACY(bcontainer);
             if (vfio_cpr_container_match(container, group, fd)) {
                 return vfio_container_group_add(container, group, errp);
             }
diff --git a/hw/vfio/iommufd.c b/hw/vfio/iommufd.c
index 97f6470643f3..4ac312668e30 100644
--- a/hw/vfio/iommufd.c
+++ b/hw/vfio/iommufd.c
@@ -637,8 +637,6 @@ static bool iommufd_cdev_attach(const char *name, VFIODevice *vbasedev,
     bool res;
     uint32_t ioas_id;
     Error *err = NULL;
-    const VFIOIOMMUClass *iommufd_vioc =
-        VFIO_IOMMU_CLASS(object_class_by_name(TYPE_VFIO_IOMMU_IOMMUFD));
 
     vfio_cpr_load_device(vbasedev);
 
@@ -660,9 +658,13 @@ static bool iommufd_cdev_attach(const char *name, VFIODevice *vbasedev,
 
     /* try to attach to an existing container in this space */
     QLIST_FOREACH(bcontainer, &space->containers, next) {
+        if (!object_dynamic_cast(OBJECT(bcontainer),
+                TYPE_VFIO_IOMMU_IOMMUFD)) {
+            continue;
+        }
+
         container = VFIO_IOMMU_IOMMUFD(bcontainer);
-        if (VFIO_IOMMU_GET_CLASS(bcontainer) != iommufd_vioc ||
-            vbasedev->iommufd != container->be) {
+        if (vbasedev->iommufd != container->be) {
             continue;
         }
 
-- 
2.56.1


