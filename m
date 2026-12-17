Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F871606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 05:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZUh8M++I
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe3t8-0007WE-8C; Thu, 17 Dec 2026 00:18:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <3VGQjawsKCgs3z52l60lyolrzzrwp.nzx1px5-op6pwyzyry5.z2r@flex--souravpanda.bounces.google.com>)
 id 1xe344-0001ia-Un
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 23:26:00 -0500
Received: from mail-oi1-x246.google.com ([2607:f8b0:4864:20::246])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from
 <3VGQjawsKCgs3z52l60lyolrzzrwp.nzx1px5-op6pwyzyry5.z2r@flex--souravpanda.bounces.google.com>)
 id 1xe342-0001EW-Dj
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 23:26:00 -0500
Received: by mail-oi1-x246.google.com with SMTP id
 5614622812f47-4dc57e2a3f2so482141b6e.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 20:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797481557; x=1798086357; darn=nongnu.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=sN3DlCmuI8rOd6by2t7BlyrJBSKUSiDb9XT4OmcP8mI=;
 b=ZUh8M++ISVi+XXE9UJr57YBJhiKinU54EmdUyp4FwaQWvzhBA5XK7i6x6pj1eFU8nf
 wW03fqc4CackdBHi41fxMMG8pb4YoDrCZeFzH6hOUn6wiRHb4iVQeaE4RkQLcZXLZVna
 3modTrfT+zzmJbG1BhaOeeScmXV49WnjRuUIsrpLCwiRx6my+iTJGiVuE+7JLDe6jWOp
 /IMEyA9Jv5/B1or2iuKXY5ahsXUupbs4IZbIS9YyyTBy3kQUG24jOUBnuHgQLdyNln0a
 Jq/d1w+R33XvokvylhUl4mfObLH27QGqS3S9RbGVodjLhz48wjIthU8rpypHcF0uh4sm
 O0Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797481557; x=1798086357;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sN3DlCmuI8rOd6by2t7BlyrJBSKUSiDb9XT4OmcP8mI=;
 b=Fz+ScUrUujMo7iqPcz6IEZYlO048AARQxKW0r4OPpJKMvoPRogc00XhYDpGtoswohv
 nTyNQG7zTn6oq/ifs40sjGaNWynVvVBZE7MXQ03tRMsL0dzAicLsVuMTvOv6/B/hxfiy
 qIPlyTAkRvfkcSXEdVkIJO2e2ufTgshaW91isYsp2FNYRMXO87lRc+iTLX7gg+LMtbKH
 lal5uxeVPJleZxH9E+Et0DcysRva99H6MZ2Qfp+H5VAAr7lGEcS8VUPm2RgzePg/oVUL
 pSAPYADyPx9VFfQQsnmm/Tlpmdn/IVMvjL3064G5xQZ/9fY2h37Km/rGwvENPGW+Mgxk
 O9tw==
X-Gm-Message-State: AB4q+uGDafk+k5nGvD03XBTBmj84D6Y/4ROYwWL4thCh9+8szUlDB67w
 A9YYphWL6oNxGTOf4K2nEoZBmFgI06Wue7nCmVI+suxHNETtmGYzoBlzUBJt/nX4BYAXQk7woOR
 px2GFoISf0n/Q6cw97lZpjrhGLhQ+V/Aru7E51YPK9jd8a5/+V13PnUkKiM2QOcOvL2p2hv4YsN
 xwH0QE1NXinVQDbISWzEX/CRd/AwJFbgD+LiEIWrCMiHjTDqpMI5YJ7XSFbTzyFg==
X-Received: from jaqh17.prod.google.com ([2002:a02:cd31:0:b0:624:4ffb:fe80])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:3026:b0:4d6:9153:295c with SMTP id
 5614622812f47-582737e7cdbmr394782b6e.45.1797481556355; 
 Wed, 16 Dec 2026 20:25:56 -0800 (PST)
Date: Thu, 17 Dec 2026 04:25:51 +0000
In-Reply-To: <20261217042552.1929711-1-souravpanda@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217042552.1929711-1-souravpanda@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217042552.1929711-3-souravpanda@google.com>
Subject: [RFC PATCH 2/3] virtio-pmem: add a discard property
From: Sourav Panda <souravpanda@google.com>
To: qemu-devel@nongnu.org
Cc: mst@redhat.com, pankaj.gupta.linux@gmail.com, david@kernel.org, 
 cohuck@redhat.com, pbonzini@redhat.com, pierrick.bouvier@oss.qualcomm.com, 
 souravpanda@google.com
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::246;
 envelope-from=3VGQjawsKCgs3z52l60lyolrzzrwp.nzx1px5-op6pwyzyry5.z2r@flex--souravpanda.bounces.google.com;
 helo=mail-oi1-x246.google.com
X-Spam_score_int: -95
X-Spam_score: -9.6
X-Spam_bar: ---------
X-Spam_report: (-9.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 USER_IN_DEF_DKIM_WL=-7.5 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 17 Dec 2026 00:18:41 -0500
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With discard=on the device offers VIRTIO_PMEM_F_DISCARD.  A discard
request carries a list of extents.  The device checks all of them and
then releases each with ram_block_discard_range(), which punches the
hole in the backing file; the ranges read as zeroes afterwards.

A discard is handled in the virtqueue handler, like the other users of
ram_block_discard_range(), and not in the thread pool like a flush.
The region of a virtio-pmem device is not migrated, so migration does
not need to know about a discard.

The property needs a shared, writable, file-backed memdev and a host
with fallocate(FALLOC_FL_PUNCH_HOLE).  The granularity defaults to the
page size of the memdev and can be raised with discard-granularity, for
a guest with a larger page size than the host.  A request can carry up
to 64 extents.  The config space only grows when the property is set.

A discard request without the feature negotiated is failed with
VIRTIO_PMEM_RESP_TYPE_ENOTSUP.  Every other request type is still
handled as a flush, as before.

The device calls ram_block_discard_require(), so it cannot be combined
with users of ram_block_discard_disable() such as VFIO.

AI-used-for: code, docs
Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 docs/system/devices/virtio/virtio-pmem.rst |  23 +++
 hw/virtio/trace-events                     |   1 +
 hw/virtio/virtio-pmem.c                    | 172 ++++++++++++++++++++-
 include/hw/virtio/virtio-pmem.h            |   6 +
 4 files changed, 200 insertions(+), 2 deletions(-)

diff --git a/docs/system/devices/virtio/virtio-pmem.rst b/docs/system/devices/virtio/virtio-pmem.rst
index 0c24de8..1bdd9ac 100644
--- a/docs/system/devices/virtio/virtio-pmem.rst
+++ b/docs/system/devices/virtio/virtio-pmem.rst
@@ -65,6 +65,29 @@ risk of losing the data in case of power failure.
 With virtio pmem device, MAP_SYNC mmap flag is not supported. This provides
 a hint to application to perform fsync for write persistence.
 
+Discard
+-------
+
+With ``discard=on`` the device offers VIRTIO_PMEM_F_DISCARD. The guest can
+then ask the device to release parts of the region, and QEMU punches the
+corresponding holes in the backing file. A discarded range reads as zeroes::
+
+    -object memory-backend-file,id=mem1,share=on,mem-path=./virtio_pmem.img,size=4G
+    -device virtio-pmem-pci,memdev=mem1,id=nv1,discard=on
+
+The memory backend has to be file-backed, shared and writable, and its file
+system has to support hole punching. The option is off by default.
+
+Offsets and lengths of a discard have to be multiples of the discard
+granularity. It defaults to the page size of the memory backend and can be
+raised with ``discard-granularity``, for example for a guest that uses a
+larger page size than the host::
+
+    -device virtio-pmem-pci,memdev=mem1,id=nv1,discard=on,discard-granularity=64k
+
+``discard=on`` cannot be combined with anything that disables discarding of
+RAM, such as VFIO device assignment.
+
 Limitations
 -----------
 
diff --git a/hw/virtio/trace-events b/hw/virtio/trace-events
index 2a57edc..85afff1 100644
--- a/hw/virtio/trace-events
+++ b/hw/virtio/trace-events
@@ -160,6 +160,7 @@ virtio_mem_state_response(uint16_t state) "state=%" PRIu16
 virtio_pmem_flush_request(void) "flush request"
 virtio_pmem_response(void) "flush response"
 virtio_pmem_flush_done(int type) "fsync return=%d"
+virtio_pmem_discard(uint32_t status) "status=%u"
 
 # virtio-gpio.c
 virtio_gpio_start(void) "start"
diff --git a/hw/virtio/virtio-pmem.c b/hw/virtio/virtio-pmem.c
index 1a414d7..f6cb36f 100644
--- a/hw/virtio/virtio-pmem.c
+++ b/hw/virtio/virtio-pmem.c
@@ -15,6 +15,7 @@
 #include "qapi/error.h"
 #include "qemu/error-report.h"
 #include "qemu/iov.h"
+#include "qemu/host-utils.h"
 #include "qemu/main-loop.h"
 #include "hw/virtio/virtio-pmem.h"
 #include "hw/core/qdev-properties.h"
@@ -22,10 +23,13 @@
 #include "standard-headers/linux/virtio_ids.h"
 #include "standard-headers/linux/virtio_pmem.h"
 #include "system/hostmem.h"
+#include "system/ramblock.h"
 #include "block/thread-pool.h"
 #include "qemu/aio-wait.h"
 #include "trace.h"
 
+#define VIRTIO_PMEM_MAX_DISCARD_EXTENTS 64
+
 typedef struct VirtIODeviceRequest {
     VirtQueueElement elem;
     int fd;
@@ -44,7 +48,7 @@ static int worker_cb(void *opaque)
     err = fsync(req_data->fd);
     trace_virtio_pmem_flush_done(err);
     if (err != 0) {
-        err = 1;
+        err = VIRTIO_PMEM_RESP_TYPE_EIO;
     }
 
     virtio_stl_p(req_data->vdev, &req_data->resp.ret, err);
@@ -71,11 +75,71 @@ static void done_cb(void *opaque, int ret)
     }
 }
 
+/*
+ * A discard is done in the virtqueue handler and not in a worker like a
+ * flush, as other users of ram_block_discard_range() do.  The region is
+ * not migrated (the backing file is the state), so there is nothing to
+ * tell migration about.
+ */
+static uint32_t virtio_pmem_discard(VirtIOPMEM *pmem, VirtQueueElement *elem)
+{
+    struct virtio_pmem_discard_extent extents[VIRTIO_PMEM_MAX_DISCARD_EXTENTS];
+    VirtIODevice *vdev = VIRTIO_DEVICE(pmem);
+    MemoryRegion *mr = &pmem->memdev->mr;
+    uint64_t size = memory_region_size(mr);
+    uint64_t gran = pmem->discard_granularity;
+    struct virtio_pmem_discard_req hdr;
+    uint16_t count;
+    size_t len;
+    int i;
+
+    if (!virtio_vdev_has_feature(vdev, VIRTIO_PMEM_F_DISCARD)) {
+        return VIRTIO_PMEM_RESP_TYPE_ENOTSUP;
+    }
+
+    len = iov_to_buf(elem->out_sg, elem->out_num, 0, &hdr, sizeof(hdr));
+    if (len != sizeof(hdr) || virtio_lduw_p(vdev, &hdr.flags)) {
+        return VIRTIO_PMEM_RESP_TYPE_EINVAL;
+    }
+    count = virtio_lduw_p(vdev, &hdr.count);
+    if (!count || count > VIRTIO_PMEM_MAX_DISCARD_EXTENTS) {
+        return VIRTIO_PMEM_RESP_TYPE_EINVAL;
+    }
+    len = iov_to_buf(elem->out_sg, elem->out_num, sizeof(hdr), extents,
+                     count * sizeof(extents[0]));
+    if (len != count * sizeof(extents[0])) {
+        return VIRTIO_PMEM_RESP_TYPE_EINVAL;
+    }
+
+    /* Check every extent before releasing any of them. */
+    for (i = 0; i < count; i++) {
+        uint64_t offset = virtio_ldq_p(vdev, &extents[i].offset);
+        uint64_t length = virtio_ldq_p(vdev, &extents[i].len);
+
+        if (!length || !QEMU_IS_ALIGNED(offset | length, gran) ||
+            offset > size || length > size - offset) {
+            return VIRTIO_PMEM_RESP_TYPE_EINVAL;
+        }
+    }
+
+    for (i = 0; i < count; i++) {
+        uint64_t offset = virtio_ldq_p(vdev, &extents[i].offset);
+        uint64_t length = virtio_ldq_p(vdev, &extents[i].len);
+
+        if (ram_block_discard_range(mr->ram_block, offset, length)) {
+            return VIRTIO_PMEM_RESP_TYPE_EIO;
+        }
+    }
+    return VIRTIO_PMEM_RESP_TYPE_OK;
+}
+
 static void virtio_pmem_flush(VirtIODevice *vdev, VirtQueue *vq)
 {
     VirtIODeviceRequest *req_data;
     VirtIOPMEM *pmem = VIRTIO_PMEM(vdev);
     HostMemoryBackend *backend = MEMORY_BACKEND(pmem->memdev);
+    uint32_t type = VIRTIO_PMEM_REQ_TYPE_FLUSH;
+    uint32_t raw_type;
 
     trace_virtio_pmem_flush_request();
     req_data = virtqueue_pop(vq, sizeof(VirtIODeviceRequest));
@@ -89,6 +153,29 @@ static void virtio_pmem_flush(VirtIODevice *vdev, VirtQueue *vq)
         g_free(req_data);
         return;
     }
+
+    /*
+     * Only a complete discard header selects the discard path.  Any other
+     * request is a flush, as it was before VIRTIO_PMEM_F_DISCARD.
+     */
+    if (iov_to_buf(req_data->elem.out_sg, req_data->elem.out_num, 0,
+                   &raw_type, sizeof(raw_type)) == sizeof(raw_type)) {
+        type = virtio_ldl_p(vdev, &raw_type);
+    }
+    if (type == VIRTIO_PMEM_REQ_TYPE_DISCARD) {
+        uint32_t status = virtio_pmem_discard(pmem, &req_data->elem);
+        size_t len;
+
+        trace_virtio_pmem_discard(status);
+        virtio_stl_p(vdev, &req_data->resp.ret, status);
+        len = iov_from_buf(req_data->elem.in_sg, req_data->elem.in_num, 0,
+                           &req_data->resp, sizeof(req_data->resp));
+        virtqueue_push(vq, &req_data->elem, len);
+        virtio_notify(vdev, vq);
+        g_free(req_data);
+        return;
+    }
+
     req_data->fd   = memory_region_get_fd(&backend->mr);
     req_data->pmem = pmem;
     req_data->vdev = vdev;
@@ -103,14 +190,82 @@ static void virtio_pmem_get_config(VirtIODevice *vdev, uint8_t *config)
 
     virtio_stq_p(vdev, &pmemcfg->start, pmem->start);
     virtio_stq_p(vdev, &pmemcfg->size, memory_region_size(&pmem->memdev->mr));
+    if (pmem->discard) {
+        virtio_stq_p(vdev, &pmemcfg->discard_granularity,
+                     pmem->discard_granularity);
+        virtio_stl_p(vdev, &pmemcfg->max_discard_extents,
+                     VIRTIO_PMEM_MAX_DISCARD_EXTENTS);
+        virtio_stl_p(vdev, &pmemcfg->reserved, 0);
+    }
 }
 
 static uint64_t virtio_pmem_get_features(VirtIODevice *vdev, uint64_t features,
                                         Error **errp)
 {
+    VirtIOPMEM *pmem = VIRTIO_PMEM(vdev);
+
+    if (pmem->discard) {
+        virtio_add_feature(&features, VIRTIO_PMEM_F_DISCARD);
+    }
     return features;
 }
 
+/* Check the discard properties and reserve the right to discard RAM. */
+static bool virtio_pmem_discard_realize(VirtIOPMEM *pmem, Error **errp)
+{
+    MemoryRegion *mr = &pmem->memdev->mr;
+    RAMBlock *rb = mr->ram_block;
+    uint64_t page_size = qemu_ram_pagesize(rb);
+
+    if (!pmem->discard) {
+        if (pmem->discard_granularity) {
+            error_setg(errp, "'%s' requires '%s'",
+                       VIRTIO_PMEM_DISCARD_GRANULARITY_PROP,
+                       VIRTIO_PMEM_DISCARD_PROP);
+            return false;
+        }
+        return true;
+    }
+
+#ifndef CONFIG_FALLOCATE_PUNCH_HOLE
+    error_setg(errp, "'%s' is not supported on this host",
+               VIRTIO_PMEM_DISCARD_PROP);
+    return false;
+#endif
+    /*
+     * Releasing a range has to change what the guest and every other user
+     * of the file sees, which takes a writable, shared file mapping.
+     */
+    if (memory_region_get_fd(mr) < 0 || !qemu_ram_is_shared(rb)) {
+        error_setg(errp, "'%s' requires a shared, file-backed memdev",
+                   VIRTIO_PMEM_DISCARD_PROP);
+        return false;
+    }
+    if (memory_region_is_rom(mr) || (rb->flags & RAM_READONLY_FD)) {
+        error_setg(errp, "'%s' requires a writable memdev",
+                   VIRTIO_PMEM_DISCARD_PROP);
+        return false;
+    }
+
+    if (!pmem->discard_granularity) {
+        pmem->discard_granularity = page_size;
+    } else if (!is_power_of_2(pmem->discard_granularity) ||
+               pmem->discard_granularity < page_size) {
+        error_setg(errp, "'%s' has to be a power of two and at least the page"
+                   " size of the memdev (0x%" PRIx64 ")",
+                   VIRTIO_PMEM_DISCARD_GRANULARITY_PROP, page_size);
+        return false;
+    }
+
+    /* The guest decides what is discarded, so nothing may rely on pins. */
+    if (ram_block_discard_require(true)) {
+        error_setg(errp, "'%s' cannot be used: discarding of RAM is disabled",
+                   VIRTIO_PMEM_DISCARD_PROP);
+        return false;
+    }
+    return true;
+}
+
 static void virtio_pmem_realize(DeviceState *dev, Error **errp)
 {
     VirtIODevice *vdev = VIRTIO_DEVICE(dev);
@@ -127,8 +282,15 @@ static void virtio_pmem_realize(DeviceState *dev, Error **errp)
         return;
     }
 
+    if (!virtio_pmem_discard_realize(pmem, errp)) {
+        return;
+    }
+
     host_memory_backend_set_mapped(pmem->memdev, true);
-    virtio_init(vdev, VIRTIO_ID_PMEM, sizeof(struct virtio_pmem_config));
+    /* The config space only grows when the feature is offered. */
+    virtio_init(vdev, VIRTIO_ID_PMEM,
+                pmem->discard ? sizeof(struct virtio_pmem_config) :
+                offsetof(struct virtio_pmem_config, discard_granularity));
     pmem->rq_vq = virtio_add_queue(vdev, 128, virtio_pmem_flush);
     pmem->inflight = 1;
 }
@@ -143,6 +305,9 @@ static void virtio_pmem_unrealize(DeviceState *dev)
     AIO_WAIT_WHILE(NULL, pmem->inflight > 0);
 
     host_memory_backend_set_mapped(pmem->memdev, false);
+    if (pmem->discard) {
+        ram_block_discard_require(false);
+    }
     virtio_delete_queue(pmem->rq_vq);
     virtio_cleanup(vdev);
 }
@@ -170,6 +335,9 @@ static const Property virtio_pmem_properties[] = {
     DEFINE_PROP_UINT64(VIRTIO_PMEM_ADDR_PROP, VirtIOPMEM, start, 0),
     DEFINE_PROP_LINK(VIRTIO_PMEM_MEMDEV_PROP, VirtIOPMEM, memdev,
                      TYPE_MEMORY_BACKEND, HostMemoryBackend *),
+    DEFINE_PROP_BOOL(VIRTIO_PMEM_DISCARD_PROP, VirtIOPMEM, discard, false),
+    DEFINE_PROP_SIZE(VIRTIO_PMEM_DISCARD_GRANULARITY_PROP, VirtIOPMEM,
+                     discard_granularity, 0),
 };
 
 static void virtio_pmem_class_init(ObjectClass *klass, const void *data)
diff --git a/include/hw/virtio/virtio-pmem.h b/include/hw/virtio/virtio-pmem.h
index bb959d1..dc0bdda 100644
--- a/include/hw/virtio/virtio-pmem.h
+++ b/include/hw/virtio/virtio-pmem.h
@@ -25,6 +25,8 @@ OBJECT_DECLARE_TYPE(VirtIOPMEM, VirtIOPMEMClass,
 
 #define VIRTIO_PMEM_ADDR_PROP "memaddr"
 #define VIRTIO_PMEM_MEMDEV_PROP "memdev"
+#define VIRTIO_PMEM_DISCARD_PROP "discard"
+#define VIRTIO_PMEM_DISCARD_GRANULARITY_PROP "discard-granularity"
 
 struct VirtIOPMEM {
     VirtIODevice parent_obj;
@@ -33,6 +35,10 @@ struct VirtIOPMEM {
     uint64_t start;
     HostMemoryBackend *memdev;
     unsigned int inflight;
+    /* offer VIRTIO_PMEM_F_DISCARD */
+    bool discard;
+    /* alignment of discards in bytes; 0 selects the page size of the memdev */
+    uint64_t discard_granularity;
 };
 
 struct VirtIOPMEMClass {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


