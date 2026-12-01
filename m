Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0894606A33A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YJqtGBm/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYMt7-0004Pu-T7; Tue, 01 Dec 2026 07:23:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYMsq-00045X-89
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:22:56 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYMsm-0000Qx-PI
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:22:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796127772;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=6iqMJAma/lYSgsa0edUmua62PN/T+tup2WyDeUyG/T8=;
 b=YJqtGBm/YQKvinSJc/QJhbGcy4d4kzZX5zobcEnki78lXf6xq8Ot2iM807fU3FFz1QGUkj
 MtJeAS18USFYuJnnPUa3W3jzkj9gLjN9s8UIGoruni59VWB5pxMuVfoEJpVBrn5epPoIeM
 Itea9QJY2Fq/Rg3htsQ3aHPa30Sp5U4=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-163-XbgQwYzSObyi6D2GkXZQfA-1; Tue,
 1 Dec 2026 12:22:48 +0000
X-MC-Unique: XbgQwYzSObyi6D2GkXZQfA-1
X-Mimecast-MFC-AGG-ID: XbgQwYzSObyi6D2GkXZQfA_1796127767
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 37D50193532C; Tue,  1 Dec 2026 12:22:47 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 6B498410; Tue,  1 Dec 2026 12:22:46 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Tue, 01 Dec 2026 16:22:05 +0400
Subject: [PATCH v5 10/16] contrib/vhost-user-gpu: accept a new frontend socket
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-issue-4848-v5-10-b7e477b83881@redhat.com>
References: <20261201-issue-4848-v5-0-b7e477b83881@redhat.com>
In-Reply-To: <20261201-issue-4848-v5-0-b7e477b83881@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1037;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=2y0Jo9PhYtDibuCEmTN2gdzNQHG1T/m0c/54TWEZr8c=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrDrvvybJbZrzVedaIlXqi3wTZAd2RGhCfbi0Te
 3YaODIyOkaJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaw677wAKCRDa6OEJdZac
 5SJcD/4owGi6wohEqSTGfYhvDe7fiS4pvoYrDiXRMUzU6LOjtkp8DKh0Ri4cK0uW5s+ILJuRgid
 roHZZrs9/I1L7O4+ugmrKPBk9i9i/fE1SSggIhE8OWmQNT5cpUNTbC6PV9CLyC8xQebuWcyISpT
 /ls+INm1FyiLNPG19CMFfS9COI2TI8ghH4Pl2u4k6U2k6AD8F2v7DkfYiDoXnhnFYqT/RfIIYvc
 wReCY5ez/jsBmhO1jhRjZZJOAZ+ipoZ2sJXm9CwkgVlrWOE2zASLyCRor+n/EAczkiqL9fjMqtG
 GV0DGFnl3szhSB4GkmofQFWj98wiZ/ypWDEYc+5p8Vij88JXX/XkCTlCXfYlivHBFxXholpoJVS
 aRVxp1Qy3MXsbGaLbNziaRn1/EZIqdmEv9C71461na7Is1IWRn8FXoibhbwPujowY0j6kfqdKjL
 1UZaqN2px7chHPo2T/oBmDH3haRy2HtxdohiSOKhEBkkUb0NAOefchys4tNFSMQbqQVm/SQnGoA
 ch6/aUSpsiFYaNXEjOJNielqEU/dazby1HaVyRfyPjuj887Tpi0pVAEQydNMDY0Zp88atLj2B/0
 VWXLTsAv9XDi/uHJlX+2mUnYEzruZzJDQd+qy7F44W0kbGDCvs9IBAvxCiZTvB3u1EzIKFZmdOJ
 RcqqzugAizpsf8Q==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 5
X-Spam_score: 0.5
X-Spam_bar: /
X-Spam_report: (0.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Close the previous socket, and cancel any wait on it, when the frontend
sends a new one.

Fixes: d52c454aadcd ("contrib: add vhost-user-gpu")
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 contrib/vhost-user-gpu/vhost-user-gpu.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-user-gpu/vhost-user-gpu.c
index 5e7d58ee7a71..ab29ef3329fa 100644
--- a/contrib/vhost-user-gpu/vhost-user-gpu.c
+++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
@@ -1261,7 +1261,8 @@ vg_process_msg(VuDev *dev, VhostUserMsg *msg, int *do_reply)
     switch (msg->request) {
     case VHOST_USER_GPU_SET_SOCKET: {
         g_return_val_if_fail(msg->fd_num == 1, 1);
-        g_return_val_if_fail(g->sock_fd == -1, 1);
+        /* the frontend sends a new socket on each device start */
+        vg_sock_fd_close(g);
         g->sock_fd = msg->fds[0];
         set_gpu_protocol_features(g);
         return 1;

-- 
2.56.1.663.g77904e546de3


