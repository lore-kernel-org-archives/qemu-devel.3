Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C16CF606A329
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=POfyu0Zu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYMt1-0004Db-Gl; Tue, 01 Dec 2026 07:23:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYMso-000455-99
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:22:54 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYMsm-0008B8-OE
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:22:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796127772;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=54nlcVES0PxgjkKtRLOMHsiMiRNdRYwG1WdeD/B6Ldc=;
 b=POfyu0ZuFW20Me3js/OVsBMiomy6HrL00gNEjlfWmS2AICZ4WJdMYwqGAj05eaxbA9LLwC
 y+JLNDeZZgLE0oVSKzXqCsv+6NGNLwQ8Oe0bEqw9Q60NmvF7w/eRqFQzGV/78RDiL8GuMK
 dbKBsV+0NLoIgNwvNKyx6V9y49X0pDM=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-418-Rdf9cH0jOvaFORXjnrfufA-1; Tue,
 1 Dec 2026 12:22:41 +0000
X-MC-Unique: Rdf9cH0jOvaFORXjnrfufA-1
X-Mimecast-MFC-AGG-ID: Rdf9cH0jOvaFORXjnrfufA_1796127760
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 82C421944B0C; Tue,  1 Dec 2026 12:22:40 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id B4DC430002EC; Tue,  1 Dec 2026 12:22:39 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Tue, 01 Dec 2026 16:22:03 +0400
Subject: [PATCH v5 08/16] hw/display/vhost-user-gpu: don't reply to a
 DMABUF update after a stop
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-issue-4848-v5-8-b7e477b83881@redhat.com>
References: <20261201-issue-4848-v5-0-b7e477b83881@redhat.com>
In-Reply-To: <20261201-issue-4848-v5-0-b7e477b83881@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1201;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=LqjoEylG24hJGaXJc4H5xKEyGqemtzQPJX4bY7x5gKY=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrDrvuUcgngVNmf3UkUx5x0T96vkpyy6hT0ojev
 Ws57OnGHQSJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaw677gAKCRDa6OEJdZac
 5Q+pEACe97xnG5uUrCVPt7xZH4YgUW7gB5PnNHDpvFdgaD2dH/sVAeTQNabGp34ue8vIjIJIPlP
 WCYNgr68aZUYCj0cbhCIZ5COddYKsmUfMBLItH/EK33DA9vaxQXPm87VOFJdYrChI1LIKSK8Icv
 b3zIdniziUdPmD/adbPRPQpKQhHkOjkA734pa1C9Ssbnk+blYkycmuHZj6FlcvHh/7HW7a53DTw
 2v2xgwNgwYTIDSL4zY3JzU/lZg8BdECCV1z1gkLiNLWOuZmTPyU2gHoD5w5GQ6KzG4jpaacTxrf
 PoHlyNVuzzDMxTWnPtNF56meXwRPdd6uh3dRvAsV7sU+JUAobH7dA9DfqFx9OZX09xAq0dwQ+He
 ep0Xma70lm2C0igxTVzG4iZBQ8kUK5FF3Xn6DjGMckkKq+lzpdyEqCc2cYxSoQAsj6qSSHr4MbE
 lBgEx0gQumKjurrRwjHY2sQmONNsc4NVxpUBsVjFOcm3CSyKmlwDRZ0ULzS069gAt+Nv2sg4UF8
 yDK7FXbKzNYeYZYsGjmlN3vmlXZWKLpaazrgySX5/HuVMv1tlb1adkwrxINgo8uAV4bANuMjJBE
 6OowL62huyCyaA6RKRX33rZWbsMd2eWx0LEBTttHhSSjKtNZWiHXeHoo+dWKk7866Ok2Flv/uqL
 AQMWej3jweblvBQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 5
X-Spam_score: 0.5
X-Spam_bar: /
X-Spam_report: (0.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the display is busy, VHOST_USER_GPU_DMABUF_UPDATE sets
backend_blocked, and the reply is sent once the display is flushed.
backend_blocked is not cleared when the device stops, so if the flush
completes after a restart, the reply goes to the new socket, where the
backend does not expect it and treats it as a protocol error.

Clear backend_blocked when the device stops.

Fixes: 267f664658fe ("hw/display: add vhost-user-vga & gpu-pci")
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index 526a04d31b4d..89392fce00b0 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -579,6 +579,8 @@ vhost_user_gpu_set_status(VirtIODevice *vdev, uint8_t val)
             qemu_chr_fe_deinit(&g->vhost_chr, true);
             g->vhost_gpu_fd = -1;
         }
+        /* a pending DMABUF_UPDATE must not go to next socket */
+        g->backend_blocked = false;
         ret = vhost_user_backend_stop(g->vhost);
         if (ret < 0) {
             return ret;

-- 
2.56.1.663.g77904e546de3


