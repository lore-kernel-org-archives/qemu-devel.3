Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E2BF606A697
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 19:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=v73dUbXh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYTn5-00054X-5Q; Tue, 01 Dec 2026 14:45:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <b5545df59ae20fb4a4542ced661f3b5207548c17@kylie.crudebyte.com>)
 id 1xYTmz-00053U-Cn
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 14:45:23 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <b5545df59ae20fb4a4542ced661f3b5207548c17@kylie.crudebyte.com>)
 id 1xYTmx-0002Bm-NS
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 14:45:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Cc:To:Subject:Date:From:References:In-Reply-To:
 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Content-ID:
 Content-Description; bh=Y8VxfC93Y8nXnD7UQAOEBRs+gFmpjOgDhTWxhc9GuBQ=; b=v73dU
 bXhGsG02ozt4EgEwlgFYD6mE4Ah2q63JprpYZxcdzaaBQUwbEnHLn3kJ7F1YJpe8JRtGCb7SraM+Z
 +J9zvvYk4MscasE8ZpehKjWBx9+9YrUGafrVE9T6CxFHlKIia/SL7+gth5EoYJGNLdVVxgRPXwS4X
 dDgfDt26PGImQwji3VGf3JXJ1P40D96Klk8vIGfIu57SogTfooOPZbdY894tSiJRhzNVj5aregM7L
 /lFsGs7Jd+LXdUdK5Y4iMGYyt37HpVAb4R7+RSiDdHLel1vtKhCvu/1cpVtEichEtSAkf6I5iedJO
 7Okuh3bjbu8/aFV/w+WSC9AvlSp7oE11oX0RJkN4s/D77GQuZpfWBOtWF86m3iTs2fdasT6ND/Gzt
 U2VDnDRzx9yIfAsL5VSWBiRxyHWGuBU+xDvyhcI5SYDPsPcqZIx5Gul4DQQudJy9GDkB1SLAbjJ58
 b3KY5P4NGLvJAzpoHEF57aWGYwjPpYRNVrGM4nBNg2ofaYw+3rR01+pS6taMZBAvRtQNGKuuB68XV
 muGK5FsE0B3uT9/hmDRX3o5GKUFGxZUTLQX++3hKetsaNtODYVWB6EDvHjCOJz2TM8zZNltU7wgDO
 DlE3399GIPukV7hbvtlGYpbWmSWKuRMreEZ2feiFSNOWt8gtKdtratFYXQWbdU=;
Message-ID: <b5545df59ae20fb4a4542ced661f3b5207548c17.1796153898.git.qemu_oss@crudebyte.com>
In-Reply-To: <cover.1796153898.git.qemu_oss@crudebyte.com>
References: <cover.1796153898.git.qemu_oss@crudebyte.com>
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Tue, 1 Dec 2026 20:36:17 +0100
Subject: [PATCH v2 2/7] libqos/virtio: split qvirtqueue_kick into enqueue and
 notify
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=b5545df59ae20fb4a4542ced661f3b5207548c17@kylie.crudebyte.com;
 helo=kylie.crudebyte.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Split qvirtqueue_kick() into two functions:

  1. qvirtqueue_enqueue(): add the descriptor chain to the
     virtqueue's available ring, making it visible to the device,
     but without notifying it yet.

  2. qvirtqueue_notify(): notify the device that there are pending
     descriptors for it to receive.

qvirtqueue_kick() itself simply becomes a combination of calling
both of these two new functions, its actual behavior remains
unchanged.

This is a preparatory patch, the split functions will be used by the
subsequently added 9p test case, which needs to submit multiple
requests simultaneously to the 9p server within one single
virtqueue notification.

Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
---
 tests/qtest/libqos/virtio.c | 42 ++++++++++++++++++++++++++++++-------
 tests/qtest/libqos/virtio.h |  3 +++
 2 files changed, 38 insertions(+), 7 deletions(-)

diff --git a/tests/qtest/libqos/virtio.c b/tests/qtest/libqos/virtio.c
index ccbb325222..a2b69c9e92 100644
--- a/tests/qtest/libqos/virtio.c
+++ b/tests/qtest/libqos/virtio.c
@@ -396,22 +396,43 @@ void qvirtqueue_set_avail_idx(QTestState *qts, QVirtioDevice *d,
     qvirtio_writew(d, qts, vq->avail + 2, idx);
 }
 
-void qvirtqueue_kick(QTestState *qts, QVirtioDevice *d, QVirtQueue *vq,
-                     uint32_t free_head)
+/*
+ * qvirtqueue_enqueue:
+ * @free_head: head index of descriptor chain to enqueue
+ *
+ * Add the descriptor chain at @free_head to the virtqueue's available
+ * ring, making it visible to the device, but do not notify the device
+ * about it yet (see qvirtqueue_notify()). This allows simultaneously
+ * scheduling multiple requests to the device within one single notification.
+ */
+void qvirtqueue_enqueue(QTestState *qts, QVirtioDevice *d, QVirtQueue *vq,
+                        uint32_t free_head)
 {
     /* vq->avail->idx */
     uint16_t idx = qvirtio_readw(d, qts, vq->avail + 2);
-    /* vq->used->flags */
-    uint16_t flags;
-    /* vq->used->avail_event */
-    uint16_t avail_event;
 
     /* vq->avail->ring[idx % vq->size] */
     qvirtio_writew(d, qts, vq->avail + 4 + (2 * (idx % vq->size)), free_head);
 
     qvirtqueue_set_avail_idx(qts, d, vq, idx + 1);
+}
 
-    /* Must read after idx is updated */
+/*
+ * qvirtqueue_notify:
+ *
+ * Tell the device about pending requests that were already enqueued on this
+ * virtqueue (see qvirtqueue_enqueue()).
+ */
+void qvirtqueue_notify(QTestState *qts, QVirtioDevice *d, QVirtQueue *vq)
+{
+    /* vq->avail->idx of the last enqueued element */
+    uint16_t idx = qvirtio_readw(d, qts, vq->avail + 2) - 1;
+    /* vq->used->flags */
+    uint16_t flags;
+    /* vq->used->avail_event */
+    uint16_t avail_event;
+
+    /* Must read after avail idx was updated (e.g. by qvirtqueue_enqueue()) */
     flags = qvirtio_readw(d, qts, vq->used);
     avail_event = qvirtio_readw(d, qts, vq->used + 4 +
                                 sizeof(struct vring_used_elem) * vq->size);
@@ -423,6 +444,13 @@ void qvirtqueue_kick(QTestState *qts, QVirtioDevice *d, QVirtQueue *vq,
     }
 }
 
+void qvirtqueue_kick(QTestState *qts, QVirtioDevice *d, QVirtQueue *vq,
+                     uint32_t free_head)
+{
+    qvirtqueue_enqueue(qts, d, vq, free_head);
+    qvirtqueue_notify(qts, d, vq);
+}
+
 /*
  * qvirtqueue_get_buf:
  * @desc_idx: A pointer that is filled with the vq->desc[] index, may be NULL
diff --git a/tests/qtest/libqos/virtio.h b/tests/qtest/libqos/virtio.h
index f17be0b9b6..2299a86802 100644
--- a/tests/qtest/libqos/virtio.h
+++ b/tests/qtest/libqos/virtio.h
@@ -145,6 +145,9 @@ uint32_t qvirtqueue_add_indirect(QTestState *qts, QVirtQueue *vq,
                                  QVRingIndirectDesc *indirect);
 void qvirtqueue_set_avail_idx(QTestState *qts, QVirtioDevice *d,
                               QVirtQueue *vq, uint16_t idx);
+void qvirtqueue_enqueue(QTestState *qts, QVirtioDevice *d, QVirtQueue *vq,
+                        uint32_t free_head);
+void qvirtqueue_notify(QTestState *qts, QVirtioDevice *d, QVirtQueue *vq);
 void qvirtqueue_kick(QTestState *qts, QVirtioDevice *d, QVirtQueue *vq,
                      uint32_t free_head);
 bool qvirtqueue_get_buf(QTestState *qts, QVirtQueue *vq, uint32_t *desc_idx,
-- 
2.47.3


