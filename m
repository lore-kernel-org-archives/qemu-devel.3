Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E74606A321
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eH1EJqpT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdEf4-0004pB-W8; Mon, 14 Dec 2026 17:36:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xdEf1-0004ng-QP
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 17:36:48 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xdEez-00056P-85
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 17:36:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797287804;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=p1uXSkmSe7vuXz5QhvzppnaG15Rjkuak8PvhC2Rm99I=;
 b=eH1EJqpTCwXl8VQPye/489IvseuxgQgUXcGBqahkGC7u32uL4Now6/HgVre1L7wEvAOpD5
 ryLJRbLaDFjxJJ3IfuUb2uEBWeRo4z5Kbhqi5w6FFHFDQfFpRXUEYvgJVdlJxToU+V0ySD
 Hqv4Tdkx8Xoqu2+2rm8OYfDCfO77jdk=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-42-RtJH6I_TOIS8tQ06vwSOow-1; Mon,
 14 Dec 2026 22:36:39 +0000
X-MC-Unique: RtJH6I_TOIS8tQ06vwSOow-1
X-Mimecast-MFC-AGG-ID: RtJH6I_TOIS8tQ06vwSOow_1797287798
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C89B11800353; Mon, 14 Dec 2026 22:36:38 +0000 (UTC)
Received: from merkur.fritz.box (unknown [10.44.48.27])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 7D40B195608B; Mon, 14 Dec 2026 22:36:35 +0000 (UTC)
From: Kevin Wolf <kwolf@redhat.com>
To: qemu-block@nongnu.org
Cc: kwolf@redhat.com, hreitz@redhat.com, stefanha@redhat.com, mst@redhat.com,
 cohuck@redhat.com, rjones@redhat.com, afishman@redhat.com,
 atolani@redhat.com, manos.pitsidianakis@linaro.org,
 borntraeger@linux.ibm.com, pkrempa@redhat.com, qemu-devel@nongnu.org
Subject: [RFC PATCH 06/10] virtio-blk: Add device_id and scsi_name properties
Date: Mon, 14 Dec 2026 23:35:56 +0100
Message-ID: <20261214223600.183165-7-kwolf@redhat.com>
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

These are two additional device identifier strings that are exposed to
the guest.

'device_id' is like 'serial' an arbitrary free-form string. Its
envisioned primary use case is when 'long-serial' can't be enabled for
compatibility reasons with existing guest applications, but a longer
identifier is required nonetheless.

'scsi_name' is a SCSI name string as defined by VPD page 83h, descriptor
type 8h, and can communicate a WWID to the guest.

Adding both of these identifiers makes virtio-blk match the LUN-level
identifiers that exist in scsi-hd.

The properties use underscores even though newly added qdev properties
generally prefer hyphens because device_id already exists with the same
spelling in scsi-hd, and scsi_name follows suit for consistency.

Signed-off-by: Kevin Wolf <kwolf@redhat.com>
---
 include/hw/virtio/virtio-blk.h |  2 ++
 hw/block/virtio-blk.c          | 30 ++++++++++++++++++++++++++++++
 2 files changed, 32 insertions(+)

diff --git a/include/hw/virtio/virtio-blk.h b/include/hw/virtio/virtio-blk.h
index f1732463dde..a6826b2ccb0 100644
--- a/include/hw/virtio/virtio-blk.h
+++ b/include/hw/virtio/virtio-blk.h
@@ -40,6 +40,8 @@ struct VirtIOBlkConf
     IOThread *iothread;
     IOThreadVirtQueueMappingList *iothread_vq_mapping_list;
     char *serial;
+    char *device_id;
+    char *scsi_name;
     uint32_t request_merging;
     uint16_t num_queues;
     uint16_t queue_size;
diff --git a/hw/block/virtio-blk.c b/hw/block/virtio-blk.c
index 01bd68022af..af5e706a785 100644
--- a/hw/block/virtio-blk.c
+++ b/hw/block/virtio-blk.c
@@ -922,7 +922,17 @@ static void virtio_blk_handle_get_id(VirtIOBlockReq *req, struct iovec *in_iov,
         case VIRTIO_BLK_ID_SERIAL:
             id_string = s->conf.serial ?: "";
             break;
+        case VIRTIO_BLK_ID_DEVICE_ID:
+            id_string = s->conf.device_id;
+            break;
+        case VIRTIO_BLK_ID_SCSI_NAME:
+            id_string = s->conf.scsi_name;
+            break;
         default:
+            id_string = NULL;
+            break;
+        }
+        if (id_string == NULL) {
             status = VIRTIO_BLK_S_UNSUPP;
             goto out;
         }
@@ -1385,6 +1395,8 @@ static void virtio_blk_update_config(VirtIODevice *vdev, uint8_t *config)
 
     if (virtio_host_has_feature(vdev, VIRTIO_BLK_F_EXT_GET_ID)) {
         blkcfg.serial_len = strlen(s->conf.serial ?: "");
+        blkcfg.device_id_len = strlen(s->conf.device_id ?: "");
+        blkcfg.scsi_name_len = strlen(s->conf.scsi_name ?: "");
     }
 
     if (bs->bl.zoned != BLK_Z_NONE) {
@@ -1936,6 +1948,12 @@ static void virtio_blk_device_realize(DeviceState *dev, Error **errp)
         if (s->long_serial) {
             error_setg(errp, "long-serial=on requires ext-get-id=on");
             return;
+        } else if (conf->device_id) {
+            error_setg(errp, "device_id requires ext-get-id=on");
+            return;
+        } else if (conf->scsi_name) {
+            error_setg(errp, "scsi_name requires ext-get-id=on");
+            return;
         }
     }
     if (conf->serial) {
@@ -1959,6 +1977,16 @@ static void virtio_blk_device_realize(DeviceState *dev, Error **errp)
             return;
         }
     }
+    if (conf->device_id && strlen(conf->device_id) > UINT8_MAX) {
+        error_setg(errp, "device_id must be at most %d characters",
+                   UINT8_MAX);
+        return;
+    }
+    if (conf->scsi_name && strlen(conf->scsi_name) > UINT8_MAX) {
+        error_setg(errp, "scsi_name must be at most %d characters",
+                   UINT8_MAX);
+        return;
+    }
 
     if (!blkconf_apply_backend_options(&conf->conf,
                                        !blk_supports_write_perm(conf->conf.blk),
@@ -2127,6 +2155,8 @@ static const Property virtio_blk_properties[] = {
     DEFINE_BLOCK_CHS_PROPERTIES(VirtIOBlock, conf.conf),
     DEFINE_PROP_STRING("serial", VirtIOBlock, conf.serial),
     DEFINE_PROP_BOOL("long-serial", VirtIOBlock, long_serial, false),
+    DEFINE_PROP_STRING("device_id", VirtIOBlock, conf.device_id),
+    DEFINE_PROP_STRING("scsi_name", VirtIOBlock, conf.scsi_name),
     DEFINE_PROP_BIT64("ext-get-id", VirtIOBlock, host_features,
                       VIRTIO_BLK_F_EXT_GET_ID, true),
     DEFINE_PROP_BIT64("config-wce", VirtIOBlock, host_features,
-- 
2.56.1


