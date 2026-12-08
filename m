Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2107E606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OEQEmGgo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaw9m-0007LQ-FN; Tue, 08 Dec 2026 09:27:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xaw9h-0007Jp-Bn
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:26:57 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xaw9f-0006hV-NI
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:26:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796740015;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=li5e2T2ufBJK044d6A3pckm4E9mU1PP6n4oVBS22+jY=;
 b=OEQEmGgoIQA98s6o9o+eDX8m91FqPaWdyn328r56MwTNdNjpRLAfsT47Wcty3P5pgoGhGw
 ePQKuGnKFQbwxs/lwpd7wx7Fm/i6gllcgYNJRgAy5eHNXixfbSt3Inj0wruAZrhGgOsWx0
 Be8WLD16/aN4gUf3dV5+dcZSIuMjMD8=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-62-eVnJPznhNbWbRteWDT1cWg-1; Tue,
 8 Dec 2026 14:26:53 +0000
X-MC-Unique: eVnJPznhNbWbRteWDT1cWg-1
X-Mimecast-MFC-AGG-ID: eVnJPznhNbWbRteWDT1cWg_1796740012
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 08919183424C; Tue,  8 Dec 2026 14:26:52 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id D816919560BC; Tue,  8 Dec 2026 14:26:50 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Tue, 08 Dec 2026 18:26:15 +0400
Subject: [PATCH v7 09/17] hw/display/vhost-user-gpu: keep the display
 socket while running
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261208-issue-4848-v7-9-9b49b13a721b@redhat.com>
References: <20261208-issue-4848-v7-0-9b49b13a721b@redhat.com>
In-Reply-To: <20261208-issue-4848-v7-0-9b49b13a721b@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1354;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=o0xWTcfn0qmjNF/k6th77tdNo0r+lNsayLAZehXouv4=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGBOKuQh8jLUzTH2qCSqmsVrkq2RbhlH9jleHl
 8/6dJbvxsmJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxgTigAKCRDa6OEJdZac
 5X3rEACawxA7yBQJW4al5Frbfg+jD9oA2Lpjgdah4az+lxlTDOLqAtAfLikEoQ6genQ0S3yqdTG
 E2BRslbW01TTwJhAWfCoV1PVk0MH3/c3zzRcWdMlONsYODI6JRE/sjiqPOtjRXY4MHYLnCyKo6d
 LPYxVhRb/MPqcOf+4ujD6ZuIYQokpFlHALKnLeWyjLx8lLZ5ZVSw4isPlfQGFwG6qalGHL7IzRj
 Ukh/YTBamJpBJ+nC00E8ZNYo2k1scGv75f/KJ1wTFjz4AYPPlMTH3IaCUZcYs3S4b4lAFOO/EcF
 hDg0NH/MRiQIoGFFdA4hVtIi9kEQcdPp7bsP8op7DR4Tw/D+D/AGMbON9g/pdlr71GVkJaJdjDY
 WUkIvhmiR+ID6bhyhcZQL/boJBgR/n82lIF2L+ggJuHnGXfpzrR/YrB4nsR38RH7QKi4YNGCUaz
 /kaTPc0svfQS+R4Rxsotb1+M56wduox9oYVvazxHwPqLXcccZDaBFoHh5gaPlZZAgESY5iLQgdo
 Yzu3vXkuRSxn/yesWjM2p9Km/i7csD8cCJsV2a62Dap/ca/ZewIWxWGB3ucjnQLE4kHb3BHpbwJ
 ZgBnRNRF6FANXIPS+HhKflWAYjBK3goM2K/RyIY9nTyjdIwFARzOWQ/Tx/DXCC1stYveZCjaAvm
 t6kDHcWhVo+ev4A==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vhost_user_gpu_set_status() creates a new display socket each time the
status is written with DRIVER_OK set and the VM running, including when
the device is already started. qemu_chr_fe_init() then overwrites
vhost_chr without releasing the previous chardev, which leaks along with
its socket, and the fd handler stays installed on the previous fd while
vhost_user_gpu_chr_read() reads from the new chardev.

Only create the socket when the device has none.
vhost_user_backend_start() already returns early when started.

Fixes: 267f664658fe ("hw/display: add vhost-user-vga & gpu-pci")
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index 89392fce00b0..40523e161a0b 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -565,7 +565,7 @@ vhost_user_gpu_set_status(VirtIODevice *vdev, uint8_t val)
     Error *err = NULL;
 
     if (val & VIRTIO_CONFIG_S_DRIVER_OK && vdev->vm_running) {
-        if (!vhost_user_gpu_do_set_socket(g, &err)) {
+        if (g->vhost_gpu_fd == -1 && !vhost_user_gpu_do_set_socket(g, &err)) {
             error_report_err(err);
             return 0;
         }

-- 
2.56.1.663.g77904e546de3


