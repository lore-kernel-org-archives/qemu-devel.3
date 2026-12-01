Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3710F606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 19:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=INJaAvSN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYTCU-0005yG-9I; Tue, 01 Dec 2026 14:07:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <c3c7445e164f3130419348237fcaa0ff72e39b1b@kylie.crudebyte.com>)
 id 1xYTBm-0005Sh-AR
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 14:06:57 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <c3c7445e164f3130419348237fcaa0ff72e39b1b@kylie.crudebyte.com>)
 id 1xYTBi-0006CP-At
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 14:06:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Message-Id:Cc:To:Subject:Date:From:Content-Type:
 Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Content-ID:
 Content-Description; bh=SaKaZnSIss+ub3Y8WZPBroBWFktX7xPOyGpCqfC5j6I=; b=INJaA
 vSN/CBv0aeMalfgjeC+cPxnq7NS+xju4Kkh1vBW65QQ/W4A+wGoy/L3W7EC3/8RdloojuYFvM0+FI
 3IPGyHyXHvLuyBDaxJEEOulYRWs7w+iO75agBezPxp0K7bT4tpkgFGDAPTKcMZ/W3pBsB3L/kySS3
 Mdf66iPYorE4YGmDr7oHJsiZFqqb56Y6o+4iEqV01dEKFRLEhLw8Pdox5L8J0NQzeVSaBzdwLI16N
 gvCqY92y5++xHtBMQfcRrwEL7ZEmpI9pVp2w3/lk6NncLf0HyhD6xKuqr+Dk8s+DUGsyKdTooUfR9
 AWIfYhcNCJs/hXvBDyoDDPSbh1omrvU0T3VoB5R4zmu20Jh27ltMshNc9AXbkJjCFseXwDe++Ypgo
 QI+uq7bMRzfedT2Vp9oehWqcrcqAyBySSlzrCbvi4h/eS1z7JkbfaNEnUuQRYeEjyNOAHcT6Vt98V
 nrEym2VLrGiqujg5eN90qCMsKO9cq1YQJPkhVGnjk+ZFm3nYvY/EUTeM/dI3qkFOC5cR7t8kiCftw
 UNW069hTDvMHYemAykQfDCDACd8rrj7mx07YbUwNjIYq1zkY7w4oeet7nNcMrF2Lld2Ka+AmO8LPj
 7rXdh/ue4GpHR5qt1HmMwZl7r/plv9UMLwf3YqlxYfKc20eJ9oKznwEm3/NHeQ=;
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Tue, 1 Dec 2026 19:43:21 +0100
Subject: [PATCH 4/7] tests/9p-client: add ability to schedule requests without
 notifying
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>
Message-Id: <E1xYTBa-00000000oVl-3GqN@kylie.crudebyte.com>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=c3c7445e164f3130419348237fcaa0ff72e39b1b@kylie.crudebyte.com;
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

Add a 'noSend' field to TLOpenOpt and TXattrCreateOpt: if set, such
9p requests are written into the virtqueue's available ring as usual,
which makes them available to the device, however the device (i.e.
9p server) is not notified about the new virtio descriptors (new 9p
requests) yet.

This change allows to send multiple 9p requests simultaneously,
needed by the subsequently added 9p test case.

Since .noSend implies that server did not process the 9p request yet,
it therefore behaves similar to .requestOnly by returning immediately
without waiting for a reply.

Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
---
 tests/qtest/libqos/virtio-9p-client.c | 37 ++++++++++++++++++++++-----
 tests/qtest/libqos/virtio-9p-client.h | 10 ++++++++
 2 files changed, 41 insertions(+), 6 deletions(-)

diff --git a/tests/qtest/libqos/virtio-9p-client.c b/tests/qtest/libqos/virtio-9p-client.c
index 20c7af91bd..6a8c442da6 100644
--- a/tests/qtest/libqos/virtio-9p-client.c
+++ b/tests/qtest/libqos/virtio-9p-client.c
@@ -212,7 +212,14 @@ P9Req *v9fs_req_init(QVirtio9P *v9p, uint32_t size, uint8_t id,
     return req;
 }
 
-void v9fs_req_send(P9Req *req)
+/*
+ * Add the request's virtio descriptors to the virtqueue and make the request
+ * available to the device by writing it into the virtqueue's available
+ * ring, but do not notify the device yet.
+ *
+ * This e.g. allows to schedule multiple 9p requests simultaneously.
+ */
+static void v9fs_req_enqueue(P9Req *req)
 {
     QVirtio9P *v9p = req->v9p;
 
@@ -220,7 +227,15 @@ void v9fs_req_send(P9Req *req)
     req->free_head = qvirtqueue_add(req->qts, v9p->vq, req->t_msg, req->t_size,
                                     false, true);
     qvirtqueue_add(req->qts, v9p->vq, req->r_msg, P9_MAX_SIZE, true, false);
-    qvirtqueue_kick(req->qts, v9p->vdev, v9p->vq, req->free_head);
+    qvirtqueue_enqueue(req->qts, v9p->vdev, v9p->vq, req->free_head);
+}
+
+void v9fs_req_send(P9Req *req)
+{
+    QVirtio9P *v9p = req->v9p;
+
+    v9fs_req_enqueue(req);
+    qvirtqueue_notify(req->qts, v9p->vdev, v9p->vq);
     req->t_off = 0;
 }
 
@@ -757,6 +772,7 @@ TLOpenRes v9fs_tlopen(TLOpenOpt opt)
 {
     P9Req *req;
     uint32_t err;
+    bool wait_for_reply = !opt.requestOnly && !opt.noSend;
 
     g_assert(opt.client);
     /* expecting either Rlopen or Rlerror, but obviously not both */
@@ -765,9 +781,13 @@ TLOpenRes v9fs_tlopen(TLOpenOpt opt)
     req = v9fs_req_init(opt.client,  4 + 4, P9_TLOPEN, opt.tag);
     v9fs_uint32_write(req, opt.fid);
     v9fs_uint32_write(req, opt.flags);
-    v9fs_req_send(req);
+    if (opt.noSend) {
+        v9fs_req_enqueue(req);
+    } else {
+        v9fs_req_send(req);
+    }
 
-    if (!opt.requestOnly) {
+    if (wait_for_reply) {
         v9fs_req_wait_for_reply(req, NULL);
         if (opt.expectErr) {
             v9fs_rlerror(req, &err);
@@ -1240,6 +1260,7 @@ TXattrCreateRes v9fs_txattrcreate(TXattrCreateOpt opt)
 {
     P9Req *req;
     uint32_t err;
+    bool wait_for_reply = !opt.requestOnly && !opt.noSend;
 
     g_assert(opt.client);
     g_assert(opt.name);
@@ -1255,10 +1276,14 @@ TXattrCreateRes v9fs_txattrcreate(TXattrCreateOpt opt)
     v9fs_string_write(req, opt.name);
     v9fs_uint64_write(req, opt.size);
     v9fs_uint32_write(req, opt.flags);
-    v9fs_req_send(req);
+    if (opt.noSend) {
+        v9fs_req_enqueue(req);
+    } else {
+        v9fs_req_send(req);
+    }
 
     err = 0;
-    if (!opt.requestOnly) {
+    if (wait_for_reply) {
         v9fs_req_wait_for_reply(req, NULL);
         if (opt.expectErr) {
             v9fs_rlerror(req, &err);
diff --git a/tests/qtest/libqos/virtio-9p-client.h b/tests/qtest/libqos/virtio-9p-client.h
index 88e0f41ff0..d0725c1915 100644
--- a/tests/qtest/libqos/virtio-9p-client.h
+++ b/tests/qtest/libqos/virtio-9p-client.h
@@ -279,6 +279,11 @@ typedef struct TLOpenOpt {
         v9fs_qid *qid;
         uint32_t *iounit;
     } rlopen;
+    /*
+     * only enqueue Tlopen request, but do not notify 9p server yet
+     * (optional)
+     */
+    bool noSend;
     /* only send Tlopen request but not wait for a reply? (optional) */
     bool requestOnly;
     /* do we expect an Rlerror response, if yes which error code? (optional) */
@@ -606,6 +611,11 @@ typedef struct TXattrCreateOpt {
     uint64_t size;
     /* flags: P9_XATTR_CREATE or P9_XATTR_REPLACE (optional) */
     uint32_t flags;
+    /*
+     * only enqueue Txattrcreate request, but do not notify 9p server yet
+     * (optional)
+     */
+    bool noSend;
     /* only send Txattrcreate request but not wait for a reply? (optional) */
     bool requestOnly;
     /* do we expect an Rlerror response, if yes which error code? (optional) */
-- 
2.47.3


