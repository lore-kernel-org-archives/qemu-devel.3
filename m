Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F5C7606A33B
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XCxsK8yF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xawAC-0007ZP-Fi; Tue, 08 Dec 2026 09:27:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xawA8-0007XA-5S
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:27:24 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xawA6-0000G3-Em
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:27:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796740042;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ETqmT/M2q9i7NB3uULqXdId+IwVJvf8T4a9FX+9Vg0w=;
 b=XCxsK8yFdtLSbTl15Fg+AtYaWy9BjbaKqYkzeTyC6qzWaVITtjatsMBYkg48HmbMSWvdu+
 jxu4QYlcuzd5SHcMoPE8PycofwtJ5+dqR270ElgOiU/ep1MgyomKmEHZrEovd+TTKf9dgo
 UZhi14apw0gKPkmQUCaBD6Fo6fUdNVA=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-611-frGQD7YxN8W_r16qLpnbGA-1; Tue,
 8 Dec 2026 14:27:16 +0000
X-MC-Unique: frGQD7YxN8W_r16qLpnbGA-1
X-Mimecast-MFC-AGG-ID: frGQD7YxN8W_r16qLpnbGA_1796740035
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 5B14419056BE; Tue,  8 Dec 2026 14:27:15 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 4BC0A19560BD; Tue,  8 Dec 2026 14:27:13 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Tue, 08 Dec 2026 18:26:22 +0400
Subject: [PATCH v7 16/17] hw/display/vhost-user-gpu: honor the dmabuf
 scanout origin
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261208-issue-4848-v7-16-9b49b13a721b@redhat.com>
References: <20261208-issue-4848-v7-0-9b49b13a721b@redhat.com>
In-Reply-To: <20261208-issue-4848-v7-0-9b49b13a721b@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=950;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=x6EBtFNdXDTfSO55I+6xGAFbWqq4ko/hl1PiQzEvIrY=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGBOKw2o4EkppL7wBs+fehQz+jfsbq8qM4i7GR
 sYiVF6XQI6JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxgTigAKCRDa6OEJdZac
 5Y5iD/9YAuMm9HEw0ttBKWWpfZ9ddxMAEhEGoh0aWhHG99nwL2tCyu9uq9ap0YBaY+oNrhSII8e
 YxnzJMGac5grpqWWguTa7vuEACTWtZcADq6fiUGlwiaZd1aj/Bc/il9SxxLgJ9XG4yxAjljNBWV
 zXJBGlnRxqJK76K2Ask6ps2s4Faz3NKYMmUdQvQNMQk3Fkj5GrqvFomdNlxL09kQcXDjNquZe1d
 vLZC13VqLXZuLwnXrX1wdFhIGK/l7zXxY+nFvRHKSoX9AtpbIG0NzG61ZM/NAqXa8To6QZu+/pS
 CV4TeXl5KINCDn1A+vZjdg8n8jL8ILRoB43qhtrKAR1JMBIFPg1170fYfyDRaMR/hjv9JKsyCVf
 IzWjkbjzEpWXoIjkkoLeMP6Ddb4SOz/r/Z6frxbdIvw1uNlKYnfiBT65bFyjq8QTqOQtEN/aTo4
 fD15TY7ZAfPnPxF1ZTnmTYbZAn+yBZQfcw6GtvBLQJIgoIXQ3nVfL8ru+I6L7j0EIXLAtnUjBzZ
 PeXTcEZO7AcmliCtd130hZdOdnjQaCzdw0dILdpsd/cgCNW5mVNO6vcTT6VpyjvzkQgY/bhd0ae
 j2tYB/0sByoztRkkeUt2NFEGj/q1hdVKGWUsX1wU+VVpJ7brEddZjTLf1Ss2RVXxTw7FU6p2n9E
 xt3Gv5sQqD4krHA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The scanout location within the dmabuf were previously discarded.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index 2dc0a58355c6..e1f67a872074 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -354,7 +354,7 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
         vhost_user_gpu_clear_scanout_ds(s);
 
         dmabuf = qemu_dmabuf_new(m->width, m->height,
-                                 &offset, &stride, 0, 0,
+                                 &offset, &stride, m->x, m->y,
                                  m->fd_width, m->fd_height,
                                  m->fd_drm_fourcc, modifier,
                                  &fd, 1, false, m->fd_flags &

-- 
2.56.1.663.g77904e546de3


