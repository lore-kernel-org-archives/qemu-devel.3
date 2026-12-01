Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3982A606A339
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 19:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=AXsR5Krr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYTnh-0005Da-4W; Tue, 01 Dec 2026 14:46:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <9839b240a9b4def9514be15375133ae739979408@kylie.crudebyte.com>)
 id 1xYTnQ-00059E-Tz
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 14:45:49 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <9839b240a9b4def9514be15375133ae739979408@kylie.crudebyte.com>)
 id 1xYTnP-0004ZB-7e
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 14:45:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Cc:To:Subject:Date:From:References:In-Reply-To:
 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Content-ID:
 Content-Description; bh=7/d35ljR3rtM4m7luDp8hYqbGejtjup2oC/3X18e+Cw=; b=AXsR5
 KrrDi3vjCqSw83Imhk6kSGf2k5Rm4KjvNeovdo3bX2xjC9uAIV0vmpLWP9so7g2NX/wXzt8RHOuyr
 4QuVOKJUU0E9kEk0OSZBxy6eO8B3jJzefu6hQtFMzQFlyEg/EXvrhhhEAww3gFK4zYJOlnDsNeDBw
 z32u82TQBt5iw5c7jWm0zKPRuHKR3QuoY9rTEvRyHpXPByS1dXWNl2wPh50yYgoIVb9dfNSEDGSRj
 N7RddRd38W70Bjz5sP+JP4T4bTu8kGcH684gToAhoC2/dqTMLju+WvNRry58/i4VPPNdMPe8QdebD
 LPnEj+bZmU7TkO5nmuvbFzB+Ai+1qH0OFpI8hOOqcgBLJL8qiOXqyepEx+cNW5Uh3dwOI7mLCBx8b
 7xvhruY5dwwzIKNqhRz89JAKj1G4bkwrFfSa16VEOZ9Us7bAWxY2thuYOpz5ctQTNPxxWEO9ut3hz
 d3T0rZb1F920yN9iPCec3r1JBLYn0tEStoxzVxT27kNbpAVFuavjeQmbjkDlLX45hLiFTL/TWfVre
 afMY2BrcZ18w7hTIKWgNi7SfN7d/n1B4w8hgqD1RcGSyGSwZuVroGNNlZQFIp8BqgRb1sSgct9J7D
 sgm8tI2K+S24/eNeIr96UgiQU64pPZAlxft5ZewatiLV81Uk1EDCiX5CrjiPV4=;
Message-ID: <9839b240a9b4def9514be15375133ae739979408.1796153898.git.qemu_oss@crudebyte.com>
In-Reply-To: <cover.1796153898.git.qemu_oss@crudebyte.com>
References: <cover.1796153898.git.qemu_oss@crudebyte.com>
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Tue, 1 Dec 2026 20:36:23 +0100
Subject: [PATCH v2 6/7] tests/9p-client: add v9fs_resp_pop_next_hdr()
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=9839b240a9b4def9514be15375133ae739979408@kylie.crudebyte.com;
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

Add function v9fs_resp_pop_next_hdr() to pop the next response header.

It waits for and consumes the next response that 9p server makes
available on the client's virtqueue, whatever request it belongs to,
and returns a copy of that response's 9p header (size, id, tag).

This is a preparatory patch. This new function will be used by the
subsequently added 9p test case, which handles two pending responses
and must not make any assumption about their order of arrival, as
the exact order is 9p server internal implementation detail that the
test case should be agnostic about.

Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
---
 tests/qtest/libqos/virtio-9p-client.c | 46 +++++++++++++++++++++++++++
 tests/qtest/libqos/virtio-9p-client.h |  1 +
 2 files changed, 47 insertions(+)

diff --git a/tests/qtest/libqos/virtio-9p-client.c b/tests/qtest/libqos/virtio-9p-client.c
index 6fad275c96..2089ec9206 100644
--- a/tests/qtest/libqos/virtio-9p-client.c
+++ b/tests/qtest/libqos/virtio-9p-client.c
@@ -264,6 +264,52 @@ void v9fs_req_wait_for_reply(P9Req *req, uint32_t *len)
                            QVIRTIO_9P_TIMEOUT_US);
 }
 
+/*
+ * Consume the next response that the 9p server makes available on
+ * this client's virtqueue, regardless of the order in which the
+ * related requests were sent or completed.
+ *
+ * Returns a copy of the response's 9p header (size, id, tag).
+ *
+ * Only the response's header is read here, not the entire response body.
+ */
+P9Hdr v9fs_resp_pop_next_hdr(QVirtio9P *v9p)
+{
+    QTestState *qts = global_qtest;
+    uint64_t desc, resp;
+    uint32_t head;
+    uint16_t next, flags;
+    P9Hdr hdr;
+
+    qvirtqueue_wait_next_used(qts, v9p->vq, &head, NULL,
+                              QVIRTIO_9P_TIMEOUT_US);
+
+    /*
+     * Resolve the chain's response buffer: this client always passes
+     * requests as two chained, non-indirect descriptors, of which the
+     * second is the device-writable one (see v9fs_req_enqueue())
+     */
+    desc = v9p->vq->desc + (sizeof(struct vring_desc) * head);
+    flags = qtest_readw(qts, desc + offsetof(struct vring_desc, flags));
+    g_assert(flags & VRING_DESC_F_NEXT);
+    g_assert(!(flags & (VRING_DESC_F_WRITE | VRING_DESC_F_INDIRECT)));
+    next = qtest_readw(qts, desc + offsetof(struct vring_desc, next));
+
+    desc = v9p->vq->desc + (sizeof(struct vring_desc) * next);
+    flags = qtest_readw(qts, desc + offsetof(struct vring_desc, flags));
+    g_assert(flags & VRING_DESC_F_WRITE);
+    g_assert(!(flags & VRING_DESC_F_INDIRECT));
+    resp = qtest_readq(qts, desc);
+
+    qtest_memread(qts, resp, &hdr, sizeof(hdr));
+    hdr.size = ldl_le_p(&hdr.size);
+    hdr.tag = lduw_le_p(&hdr.tag);
+    g_assert_cmpuint(hdr.size, >=, sizeof(hdr));
+    g_assert_cmpuint(hdr.size, <=, P9_MAX_SIZE);
+
+    return hdr;
+}
+
 void v9fs_req_recv(P9Req *req, uint8_t id)
 {
     P9Hdr hdr;
diff --git a/tests/qtest/libqos/virtio-9p-client.h b/tests/qtest/libqos/virtio-9p-client.h
index 28dec08d85..8236c11ec4 100644
--- a/tests/qtest/libqos/virtio-9p-client.h
+++ b/tests/qtest/libqos/virtio-9p-client.h
@@ -705,6 +705,7 @@ P9Req *v9fs_req_init(QVirtio9P *v9p, uint32_t size, uint8_t id,
                      uint16_t tag);
 void v9fs_req_send(P9Req *req);
 void v9fs_req_wait_for_reply(P9Req *req, uint32_t *len);
+P9Hdr v9fs_resp_pop_next_hdr(QVirtio9P *v9p);
 void v9fs_req_recv(P9Req *req, uint8_t id);
 void v9fs_req_free(P9Req *req);
 void v9fs_rerror(P9Req *req, uint32_t *err);
-- 
2.47.3


