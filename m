Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213E2606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gHlClB8g
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYjnu-0006Qu-QM; Wed, 02 Dec 2026 07:51:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjmW-0004wu-K9
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:49:59 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjmU-0000N6-Ps
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:49:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796215794;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=p764dLnFhQs0B8sY52yFyBKnoO9S3EdLyZdAKJBvyGw=;
 b=gHlClB8gC8i/KoGCF3XLIR767F9bUF/NRs7MWXPkHADpslCHhJWdcplfyZS85BKlMtZ2EY
 ZuruZmuef9OuoWstqwASkjV6VlzkR4+BXbIIQkb4fGMmYdorkbZFRh8X0NyEcBTEaWIDTZ
 UJJlcMMU4KmBLAsdBNsDne7Hygll+fo=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-567-OVuW0F0nNqeexOWgKspZuA-1; Wed,
 2 Dec 2026 12:49:52 +0000
X-MC-Unique: OVuW0F0nNqeexOWgKspZuA-1
X-Mimecast-MFC-AGG-ID: OVuW0F0nNqeexOWgKspZuA_1796215791
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2D07719792D1; Wed,  2 Dec 2026 12:49:51 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 067341977590; Wed,  2 Dec 2026 12:49:49 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 02 Dec 2026 16:49:16 +0400
Subject: [PATCH v6 07/17] contrib/vhost-user-gpu: cancel the frontend wait
 when the queue stops
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-issue-4848-v6-7-c08563fa3dba@redhat.com>
References: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
In-Reply-To: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2959;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=bKmdqg7GEI8zb0+kpnx9U+h1del6kyyKDrb44R2bbho=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrEBPQfw1OmkjdDM9WLEk8S3fhDXwpPchWHsIjz
 MuNzU3w2NWJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxAT0AAKCRDa6OEJdZac
 5TqxEACb88noILEPEQhejOfGluvsFc6sGjB9Hovbqa2QsIjrO8ZUNfnHjcIoPm42jtL/5AFT9FW
 Tt4JXD2tu2TMRLgCXU5Sc52lCC+TWK7eY5L+CbGkwvn7C6B1/BFVJhg3LQAuKjyZ6Wgvttv8fsb
 9GbXjdBxW9qzbckn1tZ4eO2EQrJqGQE0z3zngCuCCC2bfUO6c7wx9KqWMt9Syk3A2KrClP8+uZy
 +inSQejv6PTtIrzyDhOwwIZiGSHwIVFo2oPDrplprbGRMElCfFwN8D/YSNZoyM32Gx5WxygpgIa
 lAVZdiGyvLzEjtE9drqUgnPpczMe9sS0R4vYOOM45bLRaf+sZqJYLCVRzf0tuKtOYfVgtHdEcT7
 WzDXvb7XhIizPUo6K+vNHADGWTcVyF/cwZQ3Wjm1sOznx4c+PNTKPtAlgptHMIGdhd9Hhuwtf9O
 KcItMs9kZU7SG4uDcBD7xRja9nb+lbqFq+WsViKUBKOif1HGtEXOXdrVAM8qkwidIlsoOUYEeg3
 gLI+IqK+ZmAGV+0AMfp2DaV9JSPRQ9f5NaHCT2m0UwTXajjTppYPfc1HvXfAJ1qN0SkHQLFn2HP
 XBZ73RmqgGhHPVW9jTITkWUf6EBdyYJk80FvHlhQT1dz1wRQrAV7NRWdVu6M5oT59txYA1dfTvy
 gXORbg5DXIE9FNw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 5
X-Spam_score: 0.5
X-Spam_bar: /
X-Spam_report: (0.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the device stops, a command waiting for a frontend reply is left
popped from the ring and never completed. On the next start, wait_in is
still set, so the control queue stays blocked, and
set_gpu_protocol_features() trips on assert(g->wait_in == 0). The
backend also keeps the previous GPU socket, and refuses the one the
frontend sends on start, so the guest loses its display.

Complete the pending command when the control queue stops. libvhost-user
calls queue_set_started() before the reply to GET_VRING_BASE, so the
ring is still owned by the backend and the used ring is updated before
the frontend reads it. The completion is explicit since the queue is
already marked as stopped at this point. The frontend has already closed
its end of the socket, and sends a new one on the next start.

Fixes: d52c454aadcd ("contrib: add vhost-user-gpu")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4849
Reported-by: Dmitry R <rdmitry@taktcycles.com>
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 contrib/vhost-user-gpu/vhost-user-gpu.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-user-gpu/vhost-user-gpu.c
index 77e2cee86617..a6f5471d8aa2 100644
--- a/contrib/vhost-user-gpu/vhost-user-gpu.c
+++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
@@ -1171,6 +1171,7 @@ vg_panic(VuDev *dev, const char *msg)
 static void
 vg_queue_set_started(VuDev *dev, int qidx, bool started)
 {
+    VuGpu *g = container_of(dev, VuGpu, dev.parent);
     VuVirtq *vq = vu_get_queue(dev, qidx);
 
     g_debug("queue started %d:%d\n", qidx, started);
@@ -1178,6 +1179,16 @@ vg_queue_set_started(VuDev *dev, int qidx, bool started)
     switch (qidx) {
     case 0:
         vu_set_queue_handler(dev, vq, started ? vg_handle_ctrl : NULL);
+        if (!started) {
+            /*
+             * Called before the GET_VRING_BASE reply: the ring is
+             * still ours, and the frontend reads the used index once
+             * it gets the reply. Complete the pending command now.
+             * The stale display socket is closed when the frontend
+             * sends a new one.
+             */
+            vg_wait_cancel(g, true);
+        }
         break;
     case 1:
         vu_set_queue_handler(dev, vq, started ? vg_handle_cursor : NULL);
@@ -1250,9 +1261,11 @@ vg_process_msg(VuDev *dev, VhostUserMsg *msg, int *do_reply)
     switch (msg->request) {
     case VHOST_USER_GPU_SET_SOCKET: {
         g_return_val_if_fail(msg->fd_num == 1, 1);
-        g_return_val_if_fail(g->sock_fd == -1, 1);
+        /* the frontend sends a new socket on each device start */
+        vg_sock_fd_close(g);
         g->sock_fd = msg->fds[0];
         set_gpu_protocol_features(g);
+        vg_ctrl_resume(g);
         return 1;
     }
     default:

-- 
2.56.1.663.g77904e546de3


