Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14468606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DnZcy73u
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdl0-0004YQ-No; Thu, 10 Dec 2026 08:00:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdks-000442-Cy
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 08:00:14 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdkq-0004kV-6N
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 08:00:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796907612;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=5QHQPcj+dwcOCIPs6oRdEVp28lMHSzQpaVyEZo3Kso4=;
 b=DnZcy73uABeeDSIPK2iA3DQTStGUISfH1heoMzkPjPi6WCWCL4+Cid0eoXc+kJQ0G49jKR
 p5lCOpak2CCVzS50d4c98f2xbgfMVfR9FeO1ebfTVp0dvstD+4vhLV4Wd6cDreIU9whIVc
 pn+1QO0iTZXtW0pKKvakeZthWgNqReg=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-658-cms2IXpWNcakkQRV0nnARA-1; Thu,
 10 Dec 2026 13:00:07 +0000
X-MC-Unique: cms2IXpWNcakkQRV0nnARA-1
X-Mimecast-MFC-AGG-ID: cms2IXpWNcakkQRV0nnARA_1796907606
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 4703F1882ED9; Thu, 10 Dec 2026 13:00:06 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 842AB1955F68; Thu, 10 Dec 2026 13:00:05 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Thu, 10 Dec 2026 16:59:10 +0400
Subject: [PATCH v8 14/22] hw/display/vhost-user-gpu: keep the display
 socket while running
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-issue-4848-v8-14-a95201970bb0@redhat.com>
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
In-Reply-To: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1354;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=MAGJ92BPjwmwMxvBYfoxNOQoQuPEg2Skrzxtybhe9o8=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGqIkt8169e4VYugEVj8UPQ0KnUMF/ZbFI8OkN
 dQwl204r9GJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxqiJAAKCRDa6OEJdZac
 5XaWD/9yi6cnNfFO4Bu/V8uH7BsWOYHvw4u081I0GXbxj9whFdPPc7ExvoKc2GElEaOmszkyoNv
 saXSW9pZmkyKwwNWq7u1LxTr78AkBA0G7KPAXVVDUjw67WCNcHTeQlf5Qvytk/gFaN0C8pG1/gp
 YwmLJ7WU9Wf/c/2cd1sXxHDSTMVPIwswbM1f4Fr5mOe8EUAhHYp1sSi3om/rokOfC5wKoqV7N4O
 VBfOVFnQKT7J53kz5ZvwsZPvIMAjHq1YJNg+o85YqRxAAi0EdMRZqA4ej88BtgDrR1/lVDtq84z
 ib+PAPmWUEA+TCTCGftdgJQe0gqOHmBELP7D/3vHrEppRIYKAlSzog/K8PtYLsPkXLpiMRWLTJg
 Fr/nn1e800WtMfvzfaDcECAdSv9cwp0VkKdrAmdqXUPbvp/ZC2el1DhH/hTzub8yDax0G5m6B0f
 /IBT447LkXvYU4OGnV1JjVgwZ9MtOYN40xYaJDueeTl2csG6ST2U8jwmevMNMYhHCi6zmF179+/
 mh0OHvmQ+dqu6SEEm57B0oF6m2cVOMvbCSrwMPt2K0Bu9WzRYEOD8m6lDz1o2yRE9dnn7SSOUjI
 wyf2yU5QmNVrVqEtvvgyxLD8ji6n9AM9dZSJsWKGwcnZ74Pf/Xu+gT+afWvLnAPZrTfMAgpKPG4
 ZNzjkV9lLG/Qerw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index a079e75ae4fa..e4ea959726f4 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -566,7 +566,7 @@ vhost_user_gpu_set_status(VirtIODevice *vdev, uint8_t val)
     Error *err = NULL;
 
     if (val & VIRTIO_CONFIG_S_DRIVER_OK && vdev->vm_running) {
-        if (!vhost_user_gpu_do_set_socket(g, &err)) {
+        if (g->vhost_gpu_fd == -1 && !vhost_user_gpu_do_set_socket(g, &err)) {
             error_report_err(err);
             return 0;
         }

-- 
2.56.1.663.g77904e546de3


