Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838AE606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SE/bqiz+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaw9j-0007KX-0d; Tue, 08 Dec 2026 09:26:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xaw9Q-0007H3-L4
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:26:40 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xaw9N-00059J-Vq
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:26:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796739998;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=h4R6wt2NdibN+z+GVVcGYq9WNBzxAopaujTbTm9r1WU=;
 b=SE/bqiz+jN9pDmkU6VLSlk0139YLolV7v89DHkf+vwuzGFCissNcXeT+yvxpPDi8mBcFwI
 TuazyJ8bHCyUAlYLGjYDT2cu8XlkEy+hHk80VpoWkBcdZAh8tssrGZR2+9VEaV31E0ylw0
 GcyEv0PGDJEi3gEDp7oGj1F5fQ8P0XE=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-119-605zhNn9OIOR3Rtj7Whhig-1; Tue,
 8 Dec 2026 14:26:33 +0000
X-MC-Unique: 605zhNn9OIOR3Rtj7Whhig-1
X-Mimecast-MFC-AGG-ID: 605zhNn9OIOR3Rtj7Whhig_1796739992
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 88EB5188C39E; Tue,  8 Dec 2026 14:26:32 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id A646A195608B; Tue,  8 Dec 2026 14:26:31 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Tue, 08 Dec 2026 18:26:09 +0400
Subject: [PATCH v7 03/17] contrib/vhost-user-gpu: don't raise SIGPIPE when
 the frontend goes away
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261208-issue-4848-v7-3-9b49b13a721b@redhat.com>
References: <20261208-issue-4848-v7-0-9b49b13a721b@redhat.com>
In-Reply-To: <20261208-issue-4848-v7-0-9b49b13a721b@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1017;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=D2BC3Zz5JP4LpgxeIcCEhTCKrarRIc9l9vQyrE0ZL78=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGBOJ2JZ9zrvoiJd2Dr3trJCGB15EV+xDlJmrz
 lKmmt1tH16JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxgTiQAKCRDa6OEJdZac
 5XwSD/4+09Y9rRj3spCxjezS4mrGi+wn4WcbR6dQPEaMMabTXtXVa9/zaMNM0NhhF2CehcIoWuC
 QPUe6ukPWy7aE6nr5pWc/je0DJaTUMtMRjgqc4hYVfWDxMQra9yfif1fQ8yMS39zMENyjufhmeP
 q5s9duNCmvx9naof6jWhYbtCoW4kW7RNQObKuA+01P4gKPofH25wE+5wvNBVV9tbVRI+D8ulbmX
 ZEWYcgcDxjxsJCq3++DJ1W17TilR9Vburdwv1R8KUfjtOMwT9Pru//uVby4r87UPG/qv2AI+Smk
 Q3eAPjUKyhjv6guurc6nS7TPAw/QXM/oB0WlluQKGD7kIg4gsZhS3R6zp5XbkGy/GaMBAbD5j14
 DvG5IIMI7paOcwP7ZnwsAC5eI4o17IaHOgqjM88zqaIDFLBhRO5HABSYc63UbDkXqLeSEiBwG1z
 tbm+7sUOBbm4BogfL2H8z7Vlhs49FuuIm/KbEWPK5H+WUY42zqPEWEo9zIAilhTLL4Ma10Cj3l+
 v+J1vFfcZDO3x/zhtFtdCyxjn0GHZT4iudxUZGZgjvkcEzY7kYpQq7+oTVsCLnEDAgtw0flL9We
 0dzgwRha2Co/56KEfSL0VbKyC4D4BUvo4yqI7eBGN0xblZwM42/l05w2LuwN9J+r8gvGDjE7GyB
 noc8DzftahzcHew==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


