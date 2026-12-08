Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3989C606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bEdSb6Ox
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaw9n-0007M4-5M; Tue, 08 Dec 2026 09:27:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xaw9d-0007Ig-L0
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:26:54 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xaw9c-0006Ph-9D
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:26:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796740012;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=54nlcVES0PxgjkKtRLOMHsiMiRNdRYwG1WdeD/B6Ldc=;
 b=bEdSb6Oxwo0VtqnmR6E+wOatZA/QZzL261jdPdhZ0SWNy2zDiLTYyEHW7mRXR2eq1ekyxB
 BKVZ+AtDXLmrVMf+oi/sr8fQtTdYjnihQ4UahRpQLStSP4WaYXNvpqdcuwevgw3Bz1lM9s
 tzIqY711ZNe+oWU3Kgn2DHjqT6h//R4=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-166-JRsBILKgOiuyHaAteJE6og-1; Tue,
 8 Dec 2026 14:26:49 +0000
X-MC-Unique: JRsBILKgOiuyHaAteJE6og-1
X-Mimecast-MFC-AGG-ID: JRsBILKgOiuyHaAteJE6og_1796740008
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 9414519CC874; Tue,  8 Dec 2026 14:26:48 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id CD5C030003AC; Tue,  8 Dec 2026 14:26:47 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Tue, 08 Dec 2026 18:26:14 +0400
Subject: [PATCH v7 08/17] hw/display/vhost-user-gpu: don't reply to a
 DMABUF update after a stop
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261208-issue-4848-v7-8-9b49b13a721b@redhat.com>
References: <20261208-issue-4848-v7-0-9b49b13a721b@redhat.com>
In-Reply-To: <20261208-issue-4848-v7-0-9b49b13a721b@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1201;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=LqjoEylG24hJGaXJc4H5xKEyGqemtzQPJX4bY7x5gKY=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGBOK7409ra/an1mW2Los09wMuP33whafgXiL0
 /5d0wI/6R2JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxgTigAKCRDa6OEJdZac
 5XeLEACO0qINL4ycrSmoMglUr2hjvyvN+SHMtJDE7Ybe6uDmQwJ2jA7NFzUIc2Xns0h7Xkz8utF
 34LzNtLAP9VZR/LtD4EvHeCFD0Tnpeu9YC14ZoZnAE+D5XXRLqO90gZCNh8enrZsen7KXVREpX3
 jbAEEI+7zPpDNRI5lqKDoLHzHFxUS7e/KxV6LHXnKkn1N6xu92lz8+OJ4/MBH4dTO1L7NPg907D
 IcrgXtc0zQXEDtjrHtr4LocxlZ5JsKYuLRLH0ubzaHkjco/gHwimZNb4NlgLnujkYaepm8fsaTv
 nQcKrsL6ddnKPt7/mrwT0w+xgUsYoW5f2+FiFoXixEY16s3U0pPLdhEFAmSpM+D8Qnhm2hiO/ko
 fCphLf4xARccWZFL0MoANZTOZr/mKu8qxXE7ns1qtMmVAKlsne8j6gMb7Sjxaa+K0vyc3EjU9k3
 +09mwq+9AlJtdr80Y2ZGo6Xf0s0zmo7RZmJT3psGR2y+UQr/P88iduwz+DXj/DCP+nYkKq2jDtY
 fPZiNLqCnOcRrqM7swhSSNpAmjcb0D0FurehANnaMNyTrMguDG8Or9vq5VaoZDBnM5RPspjNXu+
 8Y00zVkeiqS5+47S6idOuacBaRsETWR2nyGWRZ/ImYztma0AAP3B97CmhK0SalSlTQyLzuojM5w
 1FTOo6Kcq4kSOpw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


