Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93872606A334
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=gJ0mm9JJ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=SJPgsJgT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xawfM-00033X-Ry; Tue, 08 Dec 2026 09:59:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <francesco@valla.it>)
 id 1xawfI-000330-F3
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:59:37 -0500
Received: from delivery.antispam.mailspamprotection.com ([185.56.87.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <francesco@valla.it>)
 id 1xawfF-0006xO-DN
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:59:36 -0500
ARC-Seal: i=1; cv=none; a=rsa-sha256;
 d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com;
 s=arckey; t=1796741972; 
 b=a+sWRDRXZWcvS5M2Nqu+pzgAkE082IIs/yJQb7mMtv7oGk8S3AeFjP+VyjPOrVaOS7X6eLwDMQ
 ytevdNiVyJQPHC2aR/36HKspjx6pQS9F75jT3O0hs4QdTy8w3mPNdVfykyLH7R2Z+HQy975xax
 zjEZkv5Ia8bHiHpRpcGXnaGgMwTZx27Bf7nY/q9jesVYWHgAh8Geh6qOHjevoYxbrNXk2dRr7E
 /tkv4/AH96WGx6TAzHC1mBZPWI6p5ufrT2RDLMN85/yeaw6TTWNtl1l6lTYLFAxx06cgIOeNjw
 69nX0TPeizxfVt9h7N3LA4lAB1LF569NW9voy2no+Y+MdQ==;
ARC-Authentication-Results: i=1;
 outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com;
 smtp.remote-ip=35.214.173.214; 
 iprev=pass (214.173.214.35.bc.googleusercontent.com)
 smtp.remote-ip=35.214.173.214; 
 auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
 dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
 arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed;
 d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com;
 s=arckey; t=1796741972; 
 bh=faJxdWGBsXlIrl84b8KBdc7xHzTg+gQbA0gKRVLOHRI=;
 h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
 Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
 b=WKkmjH4i6Ktf5p0bI5t4FtgTyAW/q+ZbAZnWezsEDeLVBiKlzB1j8eTf4/vqogg/qphEZ+poSS
 +4JE9Nv30w+7Go1HiYyBlj+ZkEOiRAcsI9jotm/pCNnxzrEaPaIX4BemOtMkeEgVq89LULLkWS
 EeVGRRVgegzqcRJTDxWkE61U386pdmO1/fVo7GgWv648NSRF3xtrKV0EcoQvzq0X19D04/LtfJ
 pFBp5iD9jTK6EVXWTa5vCGswuTlxmHZBo/YGigJRGKYTGLR4C5EZFB1XaxM0QWh4XmqUXU06hf
 poHNoCUpVVyx53KNaDivVY7N+T61sWyve7jZ5OBYvPYMDg==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
 :Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
 :Date:From:Reply-To:List-Unsubscribe;
 bh=5DXuhARYYlznM/LAHFpcJrhnBGlg3C/2TWZUPT1Ghkw=; b=gJ0mm9JJqtOpiaruRSrmh/ungx
 UueoSGBtvQOxnN0oJcCJJIfYnlW4iImWyND8dY8ZGCUG9I77RxHGiVWDKSTZArHJhU7A8sl8WQPnG
 oXyOh52jLg8g+XcPSy1voh6/6AcLjZQcX40hJ2yjRne5QqcJViUWv4+VzyZtsSGTQOH4=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214]
 helo=esm19.siteground.biz)
 by instance-europe-west4-dx93.prod.antispam.mailspamprotection.com with
 esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384 (Exim 4.100.3)
 (envelope-from <francesco@valla.it>) id 1xawfB-00000009ktg-47Yu
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 14:59:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
 s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
 list-subscribe:list-post:list-owner:list-archive;
 bh=5DXuhARYYlznM/LAHFpcJrhnBGlg3C/2TWZUPT1Ghkw=; b=SJPgsJgTPvIlotIwJiUY8+5jEg
 BOfWTB1VAFWUmoA7kF5o3bpbBDuz5yfCefTMH0ANFZt6F12zyKQ/67G8vYc2eEaGVID2Pvclusent
 TUR9SR2ook/VKfmH466Dl1M/bviTepGRdoH8vZwSM4piD4Lyn21Ma2dPpVJGhjtmpRhY=;
Received: from [79.28.115.6] (port=61843 helo=[192.168.178.175])
 by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.100.3) (envelope-from <francesco@valla.it>)
 id 1xawf2-000000001sy-3odZ; Tue, 08 Dec 2026 14:59:20 +0000
From: Francesco Valla <francesco@valla.it>
Date: Tue, 08 Dec 2026 15:58:57 +0100
Subject: [PATCH 1/4] tests/qtest: track virtqueues instead of queue pairs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-vhost-user-can-v1-1-d9c0399c4cd4@valla.it>
References: <20261208-vhost-user-can-v1-0-d9c0399c4cd4@valla.it>
In-Reply-To: <20261208-vhost-user-can-v1-0-d9c0399c4cd4@valla.it>
To: qemu-devel@nongnu.org
Cc: Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Timos Ampelikiotis <t.ampelikiotis@virtualopensystems.com>, 
 Matias Ezequiel Vara Larsen <mvaralar@redhat.com>, 
 Cornelia Huck <cohuck@redhat.com>, Pavel Pisa <pisa@cmp.felk.cvut.cz>, 
 Francisco Iglesias <francisco.iglesias@amd.com>, 
 Vikram Garhwal <vgarhw@gmail.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6258; i=francesco@valla.it;
 h=from:subject:message-id; bh=faJxdWGBsXlIrl84b8KBdc7xHzTg+gQbA0gKRVLOHRI=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkS0i4yC48e+H9IQ3/2iWSu3bdz8/azlwR7tHamzUiwW
 5vQmlTRUcrCIMbFICumyBKy7sa9PXPNv6VtYHwEM4eVCWQIAxenAEyku5eRodtivoqw1bblTbof
 6zYe3eJz/+QHmb4Vdft5Nt48N9v/owMjw958mdtHWV3ZlNxdbdb+Py1/8O/Gbdyu2ieT0krfZmw
 /yAsA
X-Developer-Key: i=francesco@valla.it; a=openpgp;
 fpr=CC70CBC9AA13257C6CCED8669601767CA07CA0EA
X-AntiAbuse: This header was added to track abuse,
 please include it with any abuse report
X-AntiAbuse: Primary Hostname - esm19.siteground.biz
X-AntiAbuse: Original Domain - nongnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - valla.it
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-SGantispam-id: a9c806e09db735e5a11f4414c9493f46
X-AntiAbuse: ID - a9c806e09db735e5a11f4414c9493f46
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xawfB-00000009ktg-47Yu-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; 
 iprev=pass (214.173.214.35.bc.googleusercontent.com)
 smtp.remote-ip=35.214.173.214; 
 auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
 dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
 arc=none
Received-SPF: pass client-ip=185.56.87.1; envelope-from=francesco@valla.it;
 helo=delivery.antispam.mailspamprotection.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The current test server counts the number of queue pairs and asserts on
it; this is fine for virtio-net, that always uses symmetric pairs of
virtqueues, but other virtio devices employ asymmetric setup, with
an even (e.g.: gpio, scmi), odd (e.g.: can, spi, entropy) or configurable
(e.g.: block) number of queues.

Track the exact number of virtqueues instead of pairs and define it
per-device. Modify the tests accordingly.

An exception is made in VHOST_USER_GET_QUEUE_NUM for virtio-net, to align
to previous behavior: here the number of queue pairs is returned instead
of the number of virtqueues. This is also what DPDK does.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 tests/qtest/vhost-user-test.c | 37 +++++++++++++++++++++++++------------
 1 file changed, 25 insertions(+), 12 deletions(-)

diff --git a/tests/qtest/vhost-user-test.c b/tests/qtest/vhost-user-test.c
index c8b5f8ff714a..b8575d986019 100644
--- a/tests/qtest/vhost-user-test.c
+++ b/tests/qtest/vhost-user-test.c
@@ -175,6 +175,8 @@ typedef struct TestServer {
 struct vhost_user_ops {
     /* Device types. */
     int type;
+    /* Number of virtqueues exposed by the device. */
+    int queues;
     void (*append_opts)(TestServer *s, GString *cmd_line,
             const char *chr_opts);
 
@@ -443,7 +445,7 @@ static void chr_read(void *opaque, const uint8_t *buf, int size)
         p = (uint8_t *) &msg;
         qemu_chr_fe_write_all(chr, p, VHOST_USER_HDR_SIZE + msg.size);
 
-        assert(msg.payload.state.index < s->queues * 2);
+        assert(msg.payload.state.index < s->queues);
         s->rings &= ~(0x1ULL << msg.payload.state.index);
         g_cond_broadcast(&s->data_cond);
         break;
@@ -488,7 +490,7 @@ static void chr_read(void *opaque, const uint8_t *buf, int size)
         break;
 
     case VHOST_USER_SET_VRING_BASE:
-        assert(msg.payload.state.index < s->queues * 2);
+        assert(msg.payload.state.index < s->queues);
         s->rings |= 0x1ULL << msg.payload.state.index;
         g_cond_broadcast(&s->data_cond);
         break;
@@ -496,7 +498,15 @@ static void chr_read(void *opaque, const uint8_t *buf, int size)
     case VHOST_USER_GET_QUEUE_NUM:
         msg.flags |= VHOST_USER_REPLY_MASK;
         msg.size = sizeof(m.payload.u64);
-        msg.payload.u64 = s->queues;
+        /*
+         * virtio-net reports queue pairs, the other devices report
+         * virtqueues; s->queues always counts virtqueues.
+         */
+        if (s->vu_ops->type == VHOST_USER_NET) {
+            msg.payload.u64 = s->queues / 2;
+        } else {
+            msg.payload.u64 = s->queues;
+        }
         p = (uint8_t *) &msg;
         qemu_chr_fe_write_all(chr, p, VHOST_USER_HDR_SIZE + msg.size);
         break;
@@ -594,7 +604,7 @@ static TestServer *test_server_new(const gchar *name,
     g_cond_init(&server->data_cond);
 
     server->log_fd = -1;
-    server->queues = 1;
+    server->queues = ops->queues;
     server->vu_ops = ops;
 
     return server;
@@ -980,7 +990,7 @@ static void test_reconnect(void *obj, void *arg, QGuestAllocator *alloc)
         return;
     }
 
-    wait_for_rings_started(s, 2);
+    wait_for_rings_started(s, s->queues);
 
     /* reconnect */
     s->fds_num = 0;
@@ -990,7 +1000,7 @@ static void test_reconnect(void *obj, void *arg, QGuestAllocator *alloc)
     g_source_attach(src, s->context);
     g_source_unref(src);
     g_assert(wait_for_fds(s));
-    wait_for_rings_started(s, 2);
+    wait_for_rings_started(s, s->queues);
 }
 
 static void *vhost_user_test_setup_connect_fail(GString *cmd_line, void *arg)
@@ -1032,18 +1042,18 @@ static void test_vhost_user_started(void *obj, void *arg, QGuestAllocator *alloc
     if (!wait_for_fds(s)) {
         return;
     }
-    wait_for_rings_started(s, 2);
+    wait_for_rings_started(s, s->queues);
 }
 
 static void *vhost_user_test_setup_multiqueue(GString *cmd_line, void *arg)
 {
     TestServer *s = vhost_user_test_setup(cmd_line, arg);
 
-    s->queues = 2;
+    s->queues = 4;
     g_string_append_printf(cmd_line,
                            " -set netdev.hs0.queues=%d"
                            " -global virtio-net-pci.vectors=%d",
-                           s->queues, s->queues * 2 + 2);
+                           s->queues / 2, s->queues + 2);
 
     return s;
 }
@@ -1052,7 +1062,7 @@ static void test_multiqueue(void *obj, void *arg, QGuestAllocator *alloc)
 {
     TestServer *s = arg;
 
-    wait_for_rings_started(s, s->queues * 2);
+    wait_for_rings_started(s, s->queues);
 }
 
 
@@ -1062,7 +1072,7 @@ static uint64_t vu_net_get_features(TestServer *s)
         0x1ULL << VHOST_F_LOG_ALL |
         0x1ULL << VHOST_USER_F_PROTOCOL_FEATURES;
 
-    if (s->queues > 1) {
+    if (s->queues > 2) {
         features |= 0x1ULL << VIRTIO_NET_F_MQ;
     }
 
@@ -1087,7 +1097,7 @@ static void vu_net_get_protocol_features(TestServer *s, CharFrontend *chr,
     msg->size = sizeof(m.payload.u64);
     msg->payload.u64 = 1 << VHOST_USER_PROTOCOL_F_LOG_SHMFD;
     msg->payload.u64 |= 1 << VHOST_USER_PROTOCOL_F_CROSS_ENDIAN;
-    if (s->queues > 1) {
+    if (s->queues > 2) {
         msg->payload.u64 |= 1 << VHOST_USER_PROTOCOL_F_MQ;
     }
     qemu_chr_fe_write_all(chr, (uint8_t *)msg, VHOST_USER_HDR_SIZE + msg->size);
@@ -1096,6 +1106,7 @@ static void vu_net_get_protocol_features(TestServer *s, CharFrontend *chr,
 /* Each VHOST-USER device should have its ops structure defined. */
 static struct vhost_user_ops g_vu_net_ops = {
     .type = VHOST_USER_NET,
+    .queues = 2,
 
     .append_opts = append_vhost_net_opts,
 
@@ -1179,6 +1190,7 @@ static void vu_gpio_get_protocol_features(TestServer *s, CharFrontend *chr,
 
 static struct vhost_user_ops g_vu_gpio_ops = {
     .type = VHOST_USER_GPIO,
+    .queues = 2,
 
     .append_opts = append_vhost_gpio_opts,
 
@@ -1221,6 +1233,7 @@ static void vu_scmi_get_protocol_features(TestServer *s, CharFrontend *chr,
 
 static struct vhost_user_ops g_vu_scmi_ops = {
     .type = VHOST_USER_SCMI,
+    .queues = 2,
 
     .append_opts = append_vhost_gpio_opts,
 

-- 
2.56.1


