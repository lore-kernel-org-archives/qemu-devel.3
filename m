Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31277606A329
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QK/TuXyp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYMsv-00047a-4r; Tue, 01 Dec 2026 07:23:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYMsq-00045f-GY
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:22:56 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYMsn-0000CF-50
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:22:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796127773;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=li5e2T2ufBJK044d6A3pckm4E9mU1PP6n4oVBS22+jY=;
 b=QK/TuXypSeoevib4/FRtsislsFH+OXo47TNIBjH6q+WbUZJ39WaN17Id5r+bPQD6TBnxt4
 aI8LkbrWzRIbDLPoKzLll4V/GlttqPGgSI54+WuzS1F/k4MW5YC5ZoML/bl9kSO647qt0J
 T5X7Z8RyWv2WsTqnyTe30wUwzT0m5mI=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-685-tiFG3EPoNyCTtAdmklR1Bg-1; Tue,
 1 Dec 2026 12:22:44 +0000
X-MC-Unique: tiFG3EPoNyCTtAdmklR1Bg-1
X-Mimecast-MFC-AGG-ID: tiFG3EPoNyCTtAdmklR1Bg_1796127763
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A57F51802526; Tue,  1 Dec 2026 12:22:43 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id BBEF0342; Tue,  1 Dec 2026 12:22:42 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Tue, 01 Dec 2026 16:22:04 +0400
Subject: [PATCH v5 09/16] hw/display/vhost-user-gpu: keep the display
 socket while running
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-issue-4848-v5-9-b7e477b83881@redhat.com>
References: <20261201-issue-4848-v5-0-b7e477b83881@redhat.com>
In-Reply-To: <20261201-issue-4848-v5-0-b7e477b83881@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1354;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=o0xWTcfn0qmjNF/k6th77tdNo0r+lNsayLAZehXouv4=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrDrvu/MXLlAkrEBFM/qsUKYtuEMEEzJEC0P9Ns
 gool3slqfmJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaw677gAKCRDa6OEJdZac
 5XkEEACwpRVP25lu3ZScmU64RAnNxWDjprug5QcXTONrGfjvTVLMjVjvMTbn4NRnk3R/HTQjY99
 6Y6/W5DDiilVdV9gI5cv5Dr2IytwWWuBSaQ57mWJJ/XGIRTU7jf7WNgfEKOeU3hga9A5NJg5Wnr
 WdvFUQyCpqdPQozLmSyutAUaYAQsk8WetPBtaFcfgsnZks/jjIKvwk2S1ZmmhigUiAl5O1tqefO
 3b8a5FdEaHashcuKQWnqD/NELiwCTBsHHeClh1Y8GkMLdqL8bFX7AFu1Mon49uOiKKsrtKglq/q
 zalKAByswQ+fLFx6r2WPUP+EXlm5ZjxsMXCUzYukZJfiwC65VrT6Z/G1/6pV+LspAMjPIhfZ48q
 vVe0IRfQv6eomti7+NSRWv7II48CuJtDFZuTIPEs3Q+KfzzvFAi4GSIHDHp4kllulVTAfnAHB+p
 kzyb66Uwmi/Dq0RIB24KYrYF2pfE/qPacukmaqZbOBHc3KyXfjXm1S2mlq7AWpQEI7zpkei8UfF
 QQ9M8K3WUG/+8u+UGAaYjMjVVhoon5q4oKJvLE0izJyMcIfkryhDjpsddjTFAOBuu7oqGlHQQSc
 Of+OswFgPwsvgkJ6mToyXvkgejdpDiTAPdGZsT6YmoTLEEUXXiDmMqowMV/PYki95fwuf/e9+wW
 JWq2W65Az1rP9wQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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


