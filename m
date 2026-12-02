Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4565A606A335
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FMg9OumA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYjmf-0004zu-Cc; Wed, 02 Dec 2026 07:50:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjmG-0004uO-9z
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:49:42 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjmD-0006IK-Le
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:49:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796215777;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=AXnMGXjnrVmW0bYahG+d2O7qAJ/nL7Cd0CMvc2UztJ0=;
 b=FMg9OumAsjYSzifeZhCtMx6qQ1xC421xvXNv27Y9BJtK3MOcxAxgYngqb/jWXALFo0X1NG
 Vo+pWbJ6o3DcKpFh7XGEu3lCDJ6JBNPhz2r7RQwqRa+WOihwzYwI2z7RPXf7DDwLLT+Rjc
 roxysxkHjSdrOP2jsMD2McddVXoF5G0=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-96-98D9NngQMhGMry7g7ksC-w-1; Wed,
 2 Dec 2026 12:49:34 +0000
X-MC-Unique: 98D9NngQMhGMry7g7ksC-w-1
X-Mimecast-MFC-AGG-ID: 98D9NngQMhGMry7g7ksC-w_1796215773
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 62C5B182A108; Wed,  2 Dec 2026 12:49:33 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 14A3E195422B; Wed,  2 Dec 2026 12:49:31 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 02 Dec 2026 16:49:11 +0400
Subject: [PATCH v6 02/17] hw/display/vhost-user-gpu: don't set an fd
 handler without a socket
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-issue-4848-v6-2-c08563fa3dba@redhat.com>
References: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
In-Reply-To: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1483;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=+XQoR9V3alSdURtEm10P+l55KD3efAod9Vodz6jEBK0=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrEBPPvMdFQUwwj6Qxdhwpx5YZfVXak0mEKQLfN
 yv9e//wXKCJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxATzwAKCRDa6OEJdZac
 5WuvD/0fdrmNLbd/re6CA2+tq7iWLE2FGFi+CdB83S4xjzUWtV5UaYnuJfTBmVyIUbVh7cnxEe+
 A4fdijSGNocKcHmqLvn8+vn1yeKiBSC53qH3kS06tOFTVLsw62Zcc6vAOQ1dv4CnZboztIvSHWL
 o5aFKy7tu1+lDyKbFlSy2PIcA4qc6Pap8XkOPaU0Fy9I+tbqCzp05VzI6Ewq9EnFZO2mJAjgjJg
 Y7IeeS2wtFdA6ESMsrffsIABXguctlfNYEKfwyu4jM2Y3Dxh5Tb4XW545kisGNBrDDq8W0hH8KG
 Iqus158zJRCGU6i5037k3lyCuRIIarx6sBmEZJf7ceDNrgM7gFYEuE9Dg3GE2SDsjNC/Byu02t5
 UdzxUlC/TeTKx7u/8q02mdAi3NvsAjwvcdXHKVJc3cZRACjdVTwCgl4BR8i9L+TGrjejHk/6R7B
 PYySfBaFbyeETPleAhQ9aYACT4nzSvP5uG1VlM+BddSBUobD0hI4PuaHuKC1O4PrHHoXdw7ukVN
 wpy4ZQnpDh6nKYMmfgFpiqS89xuCTV2fy8Kmh+0k/KJIHHZrcVd/MBtnyVhbqplgfC0XEmbBrrD
 NCpa17I/qB9PlaMrCWq+66j6Qs7QvdT0Ex6Co1SxZDCCgggvu8Zf6vb7wXpWJh6eVlnl8bZ44Sk
 pOemoccQbfl/0Lw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


