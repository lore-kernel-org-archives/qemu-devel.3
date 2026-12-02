Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454D4606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QjBzutEd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYjmS-0004vY-77; Wed, 02 Dec 2026 07:49:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjmH-0004uV-Kx
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:49:42 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjmG-0006bU-1Z
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:49:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796215780;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=h4R6wt2NdibN+z+GVVcGYq9WNBzxAopaujTbTm9r1WU=;
 b=QjBzutEdQX81qMbeL9xkvXyTDaasssMc1R8+PanTArDO4w+Y6c6/mqxntdSiocKSfQbnJS
 PG2OxZoddWhE7YK/HIP6qPgvgI/f0QOCaA1qOJX1jVNIV9GMNpFJvuNn+iDTlQ8eu2W8IX
 oPfELjjo+h3yJ2Y6aB7Fmc/gsrJL1gE=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-462-gq3PVbd4MGiv0A1sM2VKWQ-1; Wed,
 2 Dec 2026 12:49:38 +0000
X-MC-Unique: gq3PVbd4MGiv0A1sM2VKWQ-1
X-Mimecast-MFC-AGG-ID: gq3PVbd4MGiv0A1sM2VKWQ_1796215777
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id D8939192E24E; Wed,  2 Dec 2026 12:49:36 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id C52FC18088B6; Wed,  2 Dec 2026 12:49:35 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 02 Dec 2026 16:49:12 +0400
Subject: [PATCH v6 03/17] contrib/vhost-user-gpu: don't raise SIGPIPE when
 the frontend goes away
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-issue-4848-v6-3-c08563fa3dba@redhat.com>
References: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
In-Reply-To: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1017;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=D2BC3Zz5JP4LpgxeIcCEhTCKrarRIc9l9vQyrE0ZL78=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrEBPPDpUOCTeoWfwxqgjvkXskUQNzZwfuTdpwn
 lsL0Qr8SiOJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxATzwAKCRDa6OEJdZac
 5dq1D/wPFKFvPaQdmDBvio4UzJ2vdITwzTA/giP/iwQJkBLGfM1UccZmc4Smb8pYcgje+OzhbXv
 U66I7nI681Gm4SfXASSVE/tpwYd8Pk5t/PbBJ39I8wO63QYWK7kc9rlDV+px3aO1VS90EFf62u/
 SQpHAXBKX9bhc5Q7z79HZB8Zlm5mOipDb3AInRnn7SSNZ7tJ9Ccea+/ZRL+h3bi6r2TBOlxE9GW
 xgCI4X9gTjMYbydZ8f5kvRAoCGaNJj76i4JCQ5x8+ggLGzYiT3NwO04A3i67ibvaX9+JvROK0pp
 HAwzXvoG2XTRt58mnKFSQnbbfMBjMThIsy4Bkm3RPINV4ly2vFNZmH8LcYS5Ifs2ueNhp6Lf87C
 rDQHSmaYTZ6BbLHboUdjI7wuMpOxpdkpxnNgmalafciDZi3uhriIwl9VM9AfDohbUzLQ8xq5oLq
 IyVq0tdCexiWXBfdwHGZXi1KkKHVPaSNjKlTgM2WdCJJ6YdchmYiZ+dVtxv4DErsd8nLjOKJT8S
 R8vCvGyt8402rWOfBvHj5ZZaNvhprGog1lIYfYm0v88dtyynwrWoNI1UvC9X8b9+HXzTusj56rg
 DXjHxwB6mu+Qc4BWG3jS+w9M6QaKFLRA/jMtS4IaP1c565gAWpBVWxtMMWHqLVAAYLLwjSrX1+/
 X6TEJPSxtEdTR4w==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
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


