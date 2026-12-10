Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FBB606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aLHxmDSY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdnW-0006oX-Sc; Thu, 10 Dec 2026 08:02:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdlG-0004sd-E6
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 08:00:54 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdlC-0005wg-QQ
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 08:00:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796907634;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=to0ztQY3tvhoghPj5tYs3pQueFXmALdjOwDmAGwgHY8=;
 b=aLHxmDSYWF2l2rTzjmBb5CZ6evkcNF2vOG0UrVS0bYT7bZ0eRMuWGGptvvfLUCYdRkfL9m
 CALhd6/cjKkZL/MGyrhbOtOUqPKGEmaSwWvZYEhw/WNSXuKxFIsvtJQFmCipygZr3DqpZB
 YPgy/gQVcLydc9OBrLfLotIO9pYA+Ko=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-189-n0_40j6uN6KtKhZ23rypAg-1; Thu,
 10 Dec 2026 13:00:28 +0000
X-MC-Unique: n0_40j6uN6KtKhZ23rypAg-1
X-Mimecast-MFC-AGG-ID: n0_40j6uN6KtKhZ23rypAg_1796907627
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A626318732B2; Thu, 10 Dec 2026 13:00:27 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id F060518009AF; Thu, 10 Dec 2026 13:00:26 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Thu, 10 Dec 2026 16:59:17 +0400
Subject: [PATCH v8 21/22] hw/display/vhost-user-gpu: honor the dmabuf
 scanout origin
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-issue-4848-v8-21-a95201970bb0@redhat.com>
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
In-Reply-To: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=950;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=Ayyoaxou0H9sRAp0DJPBfeeIUjrV93Oqiyx5xKRcdss=;
 b=kA0DAAoB2ujhCXWWnOUByyZiAGsaoiSja0A/y+AxIpwTQR9PTtRTxfY3GDy27y4UmRIiFtra1
 IkCMwQAAQoAHRYhBIepvZM/h8YG0nb2Ldro4Ql1lpzlBQJrGqIkAAoJENro4Ql1lpzllwcQAI5o
 CQVVEdptMBNQb1t3RuJvXz24mWNeJETL66ehyYOU2kBYHT9WK45gFcUyQoYzbsuT6simRBSxWjZ
 MMAd+btMzIPra+8/guJIFFvnnE/kTlJwlc/17KzjDTiCPc7HhHiRfsAg9OwPL7aaw1rjPTPVMxZ
 BoHL1N7Exd20dx3zqqjevNMCBOe2DNnKMyCZ50uZYkR/VmtxwX74G8mn/vK6JqLExXS36aNYYAL
 m+ZCL4Jx5GQMGFtixRKXWLwZx/SCcevvdtNvd4WVSTUIGf10ArgeCOfMld+3Q1lEn9sHEXobzsZ
 vwDgVKhRfmUZfsm31haaBriE/cj7aLzWYMoXHWiWHZqTbpsghyHuRCxSbgJyGQuNrc+/P9mu6Pt
 0YgcrpRnbsnQgMjIejxR7U8rdiCMI02T86cSEtxLD9ExSXkVcYkI4+BuUGgQPdTFOaSh8ZOn3sf
 JjLncTXKqaceRQwGG1CF3NgzUQlZ0sqqaxouOmDpd+DZ4SoIaA+7kxdwjXr8Qkm1kRHl9bcWRxR
 5t8Io3PAsbwprGnoF11M/T5bcOc9tso9OOdEzjmuZhZa0Lxu4OnW1PnUHINjTlgwVOTRmDnGBK9
 wdWQqRE4sJrV7SPnfOvEEe5HNIZIgNB1u4922PoU83MupZL0rA8V8pp1EezCPLnkpnLjsf5HaZ4
 GtAfP
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 0b7c05406190..70be0494671a 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -355,7 +355,7 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
         vhost_user_gpu_clear_scanout_ds(s);
 
         dmabuf = qemu_dmabuf_new(m->width, m->height,
-                                 &offset, &stride, 0, 0,
+                                 &offset, &stride, m->x, m->y,
                                  m->fd_width, m->fd_height,
                                  m->fd_drm_fourcc, modifier,
                                  &fd, 1, false, m->fd_flags &

-- 
2.56.1.663.g77904e546de3


