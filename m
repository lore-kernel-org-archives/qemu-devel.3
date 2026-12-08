Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E13D606A32F
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fTXqddax
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaw9f-0007IS-4X; Tue, 08 Dec 2026 09:26:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xaw9O-0007Gk-6l
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:26:40 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xaw9M-00051R-6a
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:26:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796739996;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=AXnMGXjnrVmW0bYahG+d2O7qAJ/nL7Cd0CMvc2UztJ0=;
 b=fTXqddaxOC8ZHDaz0mVwA1jBmA4axl9uQ8rs+CGEoKJn6cqnB3MDj0fTs1utBmHmCEKdYM
 YHS7SwSUHWVyF4sgYQbvmfT7GSyIiXcDMPE8g/rJaakjW/7J7X5rypfZPssgexgKLGk4mt
 ARRMXeO/CP0l5z4qH3xEhnLvxaP3YEU=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-459-CAeKZGzaPpGssAgYf8VOLw-1; Tue,
 8 Dec 2026 14:26:31 +0000
X-MC-Unique: CAeKZGzaPpGssAgYf8VOLw-1
X-Mimecast-MFC-AGG-ID: CAeKZGzaPpGssAgYf8VOLw_1796739990
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 9CBD0191AF24; Tue,  8 Dec 2026 14:26:29 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 40ED97D8; Tue,  8 Dec 2026 14:26:27 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Tue, 08 Dec 2026 18:26:08 +0400
Subject: [PATCH v7 02/17] hw/display/vhost-user-gpu: don't set an fd
 handler without a socket
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261208-issue-4848-v7-2-9b49b13a721b@redhat.com>
References: <20261208-issue-4848-v7-0-9b49b13a721b@redhat.com>
In-Reply-To: <20261208-issue-4848-v7-0-9b49b13a721b@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1483;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=+XQoR9V3alSdURtEm10P+l55KD3efAod9Vodz6jEBK0=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGBOJYczs7Z9SIguicqVBSW01gY3QS4+eEU2t5
 2wR6X4Ezr2JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxgTiQAKCRDa6OEJdZac
 5dS6EACMk73K0+8igc7pI6YGCN67OPQ0cLsaRC/YeEVqa4WtZ10O8BVXbfnGviV56fDOav9DU6g
 eV7VWgExK5Hrx2EJDK7IrRWJKkWgjgOIIJGY79ll6WEl/4WKDjMZXq0agDm6gq9ecGsMelue+Kt
 V/saIZtSmfGqSm1pVavd13iaeChO8Mf+Hlltorq6z3FxWkUR0oUkIOm/wR/Snl64QO0l/QUhoYi
 GsGOQ/jX5SDjRISlyWMx6JUjvESY0a+ZMg4OiRRRQT9vcXlVrFpw1+EzNgllBFMwWyPDnh4wHxE
 Z77tRiRJELLudQ5I1yJ5qFOWGm5DZimqahIaMhd4nHV6sSeXcbE3mDzAOQTJIheRYFHJOOr82zF
 B6oFfSkxf61wINP3IBfq5C/x6xAbmFpO0OsW6hbvKVtKgTKKhLmb75yR11kWRJGksSspcOtUuge
 rqdnrLs2iiW7ckxh7I091opwvozmX7p2B67lERbllhm2ts/HFQQGRIL6HcK4xBTEF/5SLeYTsda
 b/RGGSX+sl0X8dTn1cAnziUd0Rig1qv+Ld3BXNUGmEbqXvRAjS+JoQjZo81zksa5BVtLtqAOyXa
 J47c/hQftStzeEX1HKCsB/6B4ZwkJcFLTm/Kqw0TOy8UMAlUI4725eglS2J3Xn44wvrqiGCpUWN
 +DS3PvUKDzqfCvQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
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
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A D-Bus display client that stays attached across a device stop can
unblock the console after vhost_gpu_fd has been reset to -1: when the
UpdateDMABUF call completes, with a reply or after its one-second
timeout, dbus_update_gl_cb() unblocks the console, which reaches
vhost_user_gpu_gl_flushed() and installs the display socket handler on
fd -1. With the io_uring fd monitor, the failed poll of fd -1 is
reported as readiness, so the handler runs and is re-armed forever.

Only set the handler when the device has a display socket.

Fixes: 267f664658fe ("hw/display: add vhost-user-vga & gpu-pci")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4847
Reported-by: Dmitry R <rdmitry@taktcycles.com>
Tested-by: Dmitry R <rdmitry@taktcycles.com>
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index 32e7d9638f68..526a04d31b4d 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -448,6 +448,11 @@ end:
 static void
 vhost_user_gpu_update_blocked(VhostUserGPU *g, bool blocked)
 {
+    /* no display socket while the device is stopped */
+    if (g->vhost_gpu_fd == -1) {
+        return;
+    }
+
     qemu_set_fd_handler(g->vhost_gpu_fd,
                         blocked ? NULL : vhost_user_gpu_chr_read, NULL, g);
 }

-- 
2.56.1.663.g77904e546de3


