Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D35D606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cAeBOzE2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYMt4-0004LC-LS; Tue, 01 Dec 2026 07:23:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYMsq-00045W-7M
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:22:56 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYMsm-00080P-Nq
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:22:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796127772;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=01I7tDiYQWTY36NbCDzAZ3MGQe0WU/pqdJn2IRuCeFY=;
 b=cAeBOzE2fehKyg9nkijnP+TAsBAudelAzIpAuQP9XJ3RZbqZMi9WyXJXtLQ21JCWkfG6UQ
 grJflRPDp06iam9sAjTTvVND222Ot6sT0tVKxTF9b4IKS7Gz3ViXLhdJHG93hfF6NcCoIi
 eMPEKqshEdLQq3diHkCIL80y23wFHNw=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-250-ovhgFWRRO_24VO5MTTjm-A-1; Tue,
 1 Dec 2026 12:22:38 +0000
X-MC-Unique: ovhgFWRRO_24VO5MTTjm-A-1
X-Mimecast-MFC-AGG-ID: ovhgFWRRO_24VO5MTTjm-A_1796127757
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 158751800742; Tue,  1 Dec 2026 12:22:37 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id CC88D1955F75; Tue,  1 Dec 2026 12:22:35 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Tue, 01 Dec 2026 16:22:02 +0400
Subject: [PATCH v5 07/16] contrib/vhost-user-gpu: cancel the frontend wait
 when the queue stops
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-issue-4848-v5-7-b7e477b83881@redhat.com>
References: <20261201-issue-4848-v5-0-b7e477b83881@redhat.com>
In-Reply-To: <20261201-issue-4848-v5-0-b7e477b83881@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2443;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=xRw2NzL+uN4mC/adSyWxz03m1sESJvCPFqTx/BMu3RY=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrDrvuAm8+pDeoVOKeTlArzbbytVB50+/gODtx3
 slJ9a1UXCaJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaw677gAKCRDa6OEJdZac
 5e1bEACE1Q8TXV9crqvfhmTJCu+R5b9hv1VJ6f1p8dBwf8ODS7jjavXrgCxyU64zvu3CfT5P7LO
 g+VF6BkRJhPCI7TTPwo4GCCOquWm4D6nm4eKEa8LMPJ2vfHz2CEg1xadel7QIiJDbPswXdVJv6P
 5OgqfgMu+1fRZ6p5Z1B9CFvztPKwCo5TdrSHR1c0vRaB+2D8yOxARflVGwYssygax7dXO69PeFk
 19RIbJLkFXZoF8z05i860HGL6d3PHUo/hLluG29WewuqpTCaqwPE6aq0e7T9Ey26YrwJD0eDq9n
 rpxY/ZNKH7jYLL9Ca80lgKxUJOuKNzU36GkABFLYap3lYcD44bUcHe7+mMK/+9wHtsUcB0ZIyQ/
 edwf1uM712hZmAksgKEgiOtxZg5VQ696ctxv/ou9aL5s2merUvY4EWIYmkbq/8rVqpCy1nWQ5w+
 ixQevFsvEd8mW13q/WMs32maw5/rMHvN94ICpFhCdX99gGuNL66Fba1zy0uVDbxMRtARAXFfzp6
 l/nOzviANdju74sBxTGqRLx/S7TP8kjh/3NpBUN8ff5EF1jzTf0cSYzuNwO05SsMG5t+Nv4Ir1B
 q0koi/4M6C8eL8DNzvp4wbuU4rflppah6UulssWZpED9IyTWTjjjbcWglJH0AyACGQ1FltrI7RG
 UpqU1qXq8n5V9jg==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

Complete the pending command and close the GPU socket when the control
queue stops. libvhost-user calls queue_set_started() before the reply
to GET_VRING_BASE, so the ring is still owned by the backend and the
used ring is updated before the frontend reads it. The completion is
explicit since the queue is already marked as stopped at this point.
The frontend has already closed its end of the socket, and sends a new
one on the next start.

Fixes: d52c454aadcd ("contrib: add vhost-user-gpu")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4849
Reported-by: Dmitry R <rdmitry@taktcycles.com>
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 contrib/vhost-user-gpu/vhost-user-gpu.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-user-gpu/vhost-user-gpu.c
index 77e2cee86617..5e7d58ee7a71 100644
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
+             * Called before the GET_VRING_BASE reply: the ring is still
+             * ours, and the frontend reads the used index once it gets
+             * the reply. Complete the pending command now. A new socket
+             * comes on the next start.
+             */
+            vg_wait_cancel(g, true);
+            vg_sock_fd_close(g);
+        }
         break;
     case 1:
         vu_set_queue_handler(dev, vq, started ? vg_handle_cursor : NULL);

-- 
2.56.1.663.g77904e546de3


