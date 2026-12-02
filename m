Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42387606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V0sLtrHv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYjnt-0006J0-Sf; Wed, 02 Dec 2026 07:51:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjmm-00053D-RI
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:50:20 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjmf-000277-UP
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:50:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796215805;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=li5e2T2ufBJK044d6A3pckm4E9mU1PP6n4oVBS22+jY=;
 b=V0sLtrHvZ8uKGnEpGJzy5ZecczGuK74oB1k80fYt2fIw/JwssndqicETOnYZSqiXHs2Wqa
 20j12w8SeiGEB+ob8mDa2bl2k3SLRgnMHnE9izzjsgJRmXh7dPqNKspmt6hOXUaJ0NHlay
 g05t5mw9d8l2XD869LvIL9j3vbBnl7g=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-262-GgFbWBF3M9-oE-9eldJZxg-1; Wed,
 2 Dec 2026 12:49:59 +0000
X-MC-Unique: GgFbWBF3M9-oE-9eldJZxg-1
X-Mimecast-MFC-AGG-ID: GgFbWBF3M9-oE-9eldJZxg_1796215798
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 13329196F750; Wed,  2 Dec 2026 12:49:58 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 28812B1D; Wed,  2 Dec 2026 12:49:56 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 02 Dec 2026 16:49:18 +0400
Subject: [PATCH v6 09/17] hw/display/vhost-user-gpu: keep the display
 socket while running
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-issue-4848-v6-9-c08563fa3dba@redhat.com>
References: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
In-Reply-To: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1354;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=o0xWTcfn0qmjNF/k6th77tdNo0r+lNsayLAZehXouv4=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrEBPQXXDfl/fEH4uz7jgLr4KIRbQyQkSl+z+sJ
 cKCM6KiHGmJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxAT0AAKCRDa6OEJdZac
 5VdUEACHy9og5Dglscg17swNx3MhkLA6cJweZar5q57ustHT/7bCHzn8kDJuRQxnfu88ek/lm6c
 5K6hQeY2xjVPeGVoer+7UuJzQUieF+xAMIbPMolJBM3ESTCrloTU3EMYUU6A+pFDXI+lw0wtU+H
 Lr+KFkDMUdeJQ/CG/thdiU2PViJlNPJm6pJpkHvF1Z8XwyPALu7P2sDly3lnMk6SuZqulQCk3gF
 hnSARWCCf/7P8U15C1wJPMY3G3EtcS8JJZXjxEog9pVR2UT+DYF9cR1VWbn7pkL41oVp4PpTzHD
 WITtkSk0ZGOByRzlIQRsNvolV17ylVQtdwRB8bG2g1ShENFxCOS35hwnFAG/QCNqoX40j71cdrP
 3C5ZUR+lx09TyCVwysNcW+tOSnwwYHUFqpoxN8A3T2HmnOcL6hC/ziBcjGhoLrZE28oHqEhn/gG
 KBa+vAWzWzcXNbFGp6loNL814/pZYtUjyWXLI9OWRWns805i7a5zQycnRpB+BwkG3HUyOlVWAfF
 ByHLvJU9B76yOW7Hj3Hg6JYPf4Rz3Ni32Indz/nWmyYvaIDRRsOmrkRU5T0z7PnqRyGjgDWQ8/z
 cuDx3QX0x8zPnZwcS2HasPDQn3OSZpnJibSe+wwDdSzKJ4bjqwVwg2yumwfZFaegdoNWch2WGn6
 aehu/2Mg070m4+A==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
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


