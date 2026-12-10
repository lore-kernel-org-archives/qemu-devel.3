Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA95F606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F04p50zg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdkJ-0002Va-Kw; Thu, 10 Dec 2026 07:59:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdkG-0002Pe-1R
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:59:36 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdkE-0002Gp-Ij
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:59:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796907574;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=h4R6wt2NdibN+z+GVVcGYq9WNBzxAopaujTbTm9r1WU=;
 b=F04p50zgLTkVnIrBvzfMACbtnvVVf/UCUdGyGWU9x5GRxcx5cfrZB52q+O5NMge2ZmJqCs
 T0gZDCTwOFWn3Xi8RGaJh7Eg7RzHMeCf7NgtLvU1XUd8BBf2e/jgGX2HVK2EZIZ7xA59Ly
 jRpBbv00q8FV48SkAhSJcuA2Ym6niVU=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-612-yrKJUlW0P1erIoaSJaMETw-1; Thu,
 10 Dec 2026 12:59:32 +0000
X-MC-Unique: yrKJUlW0P1erIoaSJaMETw-1
X-Mimecast-MFC-AGG-ID: yrKJUlW0P1erIoaSJaMETw_1796907571
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id DD283188FDB9; Thu, 10 Dec 2026 12:59:30 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 06F121803A92; Thu, 10 Dec 2026 12:59:29 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Thu, 10 Dec 2026 16:58:59 +0400
Subject: [PATCH v8 03/22] contrib/vhost-user-gpu: don't raise SIGPIPE when
 the frontend goes away
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-issue-4848-v8-3-a95201970bb0@redhat.com>
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
In-Reply-To: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1017;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=D2BC3Zz5JP4LpgxeIcCEhTCKrarRIc9l9vQyrE0ZL78=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGqIj+nt5EbSBWk+Rhp0SMveBsYDvnkOHcOoIT
 9Sz3yj1xDeJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxqiIwAKCRDa6OEJdZac
 5Xi7D/9Nqn1NHfWZmxMTUMmIdb01u6KEgU5Cuivk7NGNoOBImEq4z87D19YQc0nCNa7ba8Ew47r
 XcOfT0tmiJERlumROx0Z38imbtlNM2w8aZutys8CsmiGGwJgg4BFenP7z6kk4hL1+us8Fe+45Na
 OdXlAH2Qu30KybT+PbNzhP0OpqDd6XyYQmAzTvbd7zAJi/Y6uE2bXuvzNa/quN82qMVvoYBmoYB
 yfrUJas17gMEaDgoiJx6UNyFbUKEQrFkkeglj25sxrvUS9t85tA1ZneS1RtufXgoAGxEJZSvf4b
 sMWkMBa2vhsdaMrw0icllqd65XrEBtInz0XKMSD2wzsjsTI7ojdVpk5Yk+lduuaWW3ztJRHAGrb
 dtyjOM276fKCXxxRGVsjhstB55wOWkNqyo9Uau9ydf+8ihVokMxcA/3PNOgjzOOjwgrkKHA8nlW
 eNdJkQK1yC+2K1rtwY7MpgPwndJmj9oL0K4DUPyatyovd60XliplOMTh6hC565xeNWvbk14dz5c
 97GxHJ0dCux/bDdCfxL53NJrmpVy3GYjDb6SJ8fTH1CgJH2Mn/IWqQR47WueRdaPHP/qealdOgE
 hfLs5TN2rgqOytxbsTSE9YJLQNiUceJLK/o5WNYZ2ZQtgIgprdCqsE/Y1FH/VpE0UfCYfdXc0SN
 d7RBNIafwauZjcA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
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

The frontend closes its end of the GPU socket when the device stops. A
message sent by the backend after that raises SIGPIPE, which kills the
process since the signal is not handled. Pass MSG_NOSIGNAL so that the
write fails with EPIPE and the socket is closed instead.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 contrib/vhost-user-gpu/vhost-user-gpu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-user-gpu/vhost-user-gpu.c
index 5240b171d538..19d6e4eed48e 100644
--- a/contrib/vhost-user-gpu/vhost-user-gpu.c
+++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
@@ -170,7 +170,7 @@ vg_sock_fd_write(int sock, const void *buf, ssize_t buflen, int fd)
     }
 
     do {
-        ret = sendmsg(sock, &msg, 0);
+        ret = sendmsg(sock, &msg, MSG_NOSIGNAL);
     } while (ret == -1 && (errno == EINTR || errno == EAGAIN));
 
     g_warn_if_fail(ret == buflen);

-- 
2.56.1.663.g77904e546de3


