Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34881606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F193mHZf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdkK-0002Vz-1R; Thu, 10 Dec 2026 07:59:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdkD-0002PA-82
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:59:36 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdkB-000229-Jh
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:59:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796907571;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=AXnMGXjnrVmW0bYahG+d2O7qAJ/nL7Cd0CMvc2UztJ0=;
 b=F193mHZfaWFXxZ/1wpeXwezy6FdLccKxEI092Ht47c/Aw9DJOytIcHMG724yL3F2g5A9jQ
 V5HrO/IcN3UNxBroFynXAeZZWsX1XSpoVlo+HNC8cxuOvUxAjLncwAkZXVMDlz9KRgDClX
 CyfRC0fOvsERFtm7UO238IFIaDZeFPM=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-596-4kR4ZkXoNoukTdGJwK_R3g-1; Thu,
 10 Dec 2026 12:59:29 +0000
X-MC-Unique: 4kR4ZkXoNoukTdGJwK_R3g-1
X-Mimecast-MFC-AGG-ID: 4kR4ZkXoNoukTdGJwK_R3g_1796907568
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id DCF6019CC870; Thu, 10 Dec 2026 12:59:27 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id D0A4F1956056; Thu, 10 Dec 2026 12:59:26 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Thu, 10 Dec 2026 16:58:58 +0400
Subject: [PATCH v8 02/22] hw/display/vhost-user-gpu: don't set an fd
 handler without a socket
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-issue-4848-v8-2-a95201970bb0@redhat.com>
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
In-Reply-To: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1483;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=+XQoR9V3alSdURtEm10P+l55KD3efAod9Vodz6jEBK0=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGqIjV7jKIZOjlCdgXr2+QR5paAKR6K+KQu6Dm
 W8t+mjRrYyJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxqiIwAKCRDa6OEJdZac
 5QbfD/wLfk7p0UrhLFteyNTvQDzaLSYHYzaEvNsEgTnUj5VjyQ3pvjuQnafAZhV8UROixSuduLY
 xGcpkCCrO3wEPfwMpYL/sgI8gWlfzkW/tO1Qbqa5GZzubecPaGHKRPxfMFfvWUrzLhqiwAiESH2
 54/9OitDQy+ymlIOY1ezQZ6L/uzDPdt+v62tcmIx0nVLOoRtjmpyMJjyHYQM/bTN/nw4De0T78z
 98bBFlR+POOJAoBpUVF71ywD9Nzl/mK1bd8u+dovZZ6uxTeEiFL7VAJTbp0oJcOmifEakByQ0f9
 tPYsfG1W+qZn7jEIJaT36CUlR/kpzT+MSPWQv+Qv/K/Gp9TuUBQng6ZyqY3JajEkxWIac/D18Hl
 +x8YRwiboASTXIrqd3p2RzZY72cmuWjHGHkU/6PJW9bplhnvKJzYO/Mhdtq7tkm6CVtWTPzZ/XL
 LyWpVVATetMbUr4Ck3yCED0huIhnQF4oF6u77mpHbZRzv7rg7GurwPyC+IeLlJ6TCQrrA2ZTzLt
 C1q1LBs3I26PZFs/2+owSo6LUdbijRj9KAnDsezLWg5FVrB3VQs2HfR7ngNfGJWCkVi4XjXWuY9
 llZoH7TEBqfZ1b/qipH7kzGJOjcU9aMQNReSuZlHmrunKB7dKRCC6bTg8ziuXeA/bqxgwx3S2bq
 BDRSlSgfDzzNXNw==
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
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


