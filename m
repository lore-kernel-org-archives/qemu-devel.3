Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 491CC606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 17:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FAUAbWrM;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VhNeCOtc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeEib-0002vk-Nu; Thu, 17 Dec 2026 11:53:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sgarzare@redhat.com>)
 id 1xeE0x-0006oY-Pw
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:07:39 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sgarzare@redhat.com>)
 id 1xeE0t-0001NL-Of
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:07:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797523637;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=FF8YZpRcx7mPKRjM3G8oetD+S+e4F6q9HkJkXwCy/yo=;
 b=FAUAbWrMFvHw/eTVjotQxi4ypQxDI/JbTp6HnH16krgVSf1saPvPNN9R+B5DCRtVsY5jc1
 +VYYiUGRc0GKcBJZPNljRjkkUoxLSPzQlwGiZWweWQuXefTobWL2m3uF91iq5nutY7Iblo
 t4g1L3wgp3myz3RGoQ7SDsCLQqqhrpQ=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-530-OL_6TXI4NNW_pvPM9N4nMw-1; Thu, 17 Dec 2026 15:28:09 +0000
X-MC-Unique: OL_6TXI4NNW_pvPM9N4nMw-1
X-Mimecast-MFC-AGG-ID: OL_6TXI4NNW_pvPM9N4nMw_1797521288
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4ec819f6442so375984f8f.1
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 07:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797521288; x=1798126088; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FF8YZpRcx7mPKRjM3G8oetD+S+e4F6q9HkJkXwCy/yo=;
 b=VhNeCOtctCRG16UYZvj3wEaQBQf3dIytSnoxLyYB7798ROnMACjUye7rEHikh8jRaG
 jpke5aO6p6wf4JyFxsf66xsy8AvWn0iErmczLEtZneQgHSx3MQaXrULrOnl5uO0BRw42
 6R5S4ZqNXwoz/11zaTWTKttCf/cl+eWP1lidItwadfaPVKPH2hAMUfAjIG5volcIP1VP
 U6JBTmcm6+aM/5TSDrGIwMjE7Km06nr5Of7stw9Y1QlYb9y0f5ymRbLVEPp1v3fU8j2q
 1KkYc8IaX4VtDBID5L/KGKGoEpmDzR7xnWwb7IsvaE7DG4973H7BNTxJLIRcN1YcJMQE
 KRoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797521288; x=1798126088;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FF8YZpRcx7mPKRjM3G8oetD+S+e4F6q9HkJkXwCy/yo=;
 b=xw+c5Ts1EDCyOXhLz7xJkJ+idnmWbzwqOJMqtPAnOS1cfknyUcv934dTcOnIcz5dMw
 fvqtTA+SQxQCtZK+dxPFD+zCfr7hfsXqulhYVIJirvoopR3bBsO+jL25edR+4jWrKgmh
 8lEI2DfQkNmLDsZiWYRB9T0/DTbzDAVoK34gU9cGXijojro1pn4u1eaSVhiuIfwPuJ3d
 bM41P/lVQsDsXWtgPOSIpIwaLHMgt0bnn8ZSEHQx7zhIQVJlWIZmzCK633PHNuaKUoB8
 K4a5LNVmkbn0nmvx/x1guYllan5I5krF5ZgEUzJJAEn/n98JNDn/PMEU5Zl5FJa6esXn
 2LEQ==
X-Gm-Message-State: AB4q+uF6kTyFQZgf8Dzd7HqNI3svxwKJYEBRS33Ghj+pY90opWwJ2mLt
 q2z8OuSh4rdtW7AtbPI79bniqZId4ny8hZY2KsnEnAR+RFTOXpSur5YgD73Q8AzF4ScOBXFK0WA
 Ki3ExCrVnFEE185V/98TVjJAQWfKMlrcS6IGk0nnMYGopxwfJUC07tTIcA0+CuP1o8nQV3PrQtD
 CsufVhPI1oZJ1+JpAufDr7a1TpBdLyzUrg7r1L2MeY
X-Gm-Gg: AZFdTZchS0OAMdW8ECHwwNa+fosOKo5OiuGQsZeSPJSqvTtAtMj0oHUM/2Y3neWb4PN
 iYodQV0/6dcahRIiGE6WvPmkO2Slcxf+kZLQQ4sdyrkZZ5bamB5pThiEGU2jx6XB+xbIdRvMZwy
 7ulEfpFw5MxEeJzRkBGuG3sdf0nsTdN5b0dSQ3dd1xIDRrKzofpOZn2/717BVqGN7UlANHWUbYY
 2GQaNYZ9cKr7DP+YNL4XW6HVK67qNZDE8dLtK1rmzrOCOLgdsEgAD7Bhc+UJp3ppzz7D6bXVwgr
 keKzHqc1L/ZqtGoiPUS/URZJH1MX6ZlK3imCe53aBUMQvuySS8R6tAq5N+t8jhKXhmoYxs9Qvbz
 74kD5+OHxbfCG6wokW9qgSd9QxzVQeqLae8HE8PsidBCWogwXjd0=
X-Received: by 2002:a05:6000:290d:b0:4a2:edb3:5d45 with SMTP id
 ffacd0b85a97d-4ec1f2a1182mr3420478f8f.41.1797521287886; 
 Thu, 17 Dec 2026 07:28:07 -0800 (PST)
X-Received: by 2002:a05:6000:290d:b0:4a2:edb3:5d45 with SMTP id
 ffacd0b85a97d-4ec1f2a1182mr3420368f8f.41.1797521286860; 
 Thu, 17 Dec 2026 07:28:06 -0800 (PST)
Received: from stex1 ([80.116.143.202]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5d4cdsm13143071f8f.31.2026.12.17.07.28.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 07:28:05 -0800 (PST)
From: Stefano Garzarella <sgarzare@redhat.com>
To: qemu-devel@nongnu.org
Cc: Stefan Hajnoczi <stefanha@redhat.com>,
 Stefano Garzarella <sgarzare@osdev.it>, Ani Sinha <anisinha@redhat.com>,
 "Michael S . Tsirkin" <mst@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Stefano Garzarella <sgarzare@redhat.com>
Subject: [PATCH] MAINTAINERS: Update Stefano Garzarella's email address
Date: Thu, 17 Dec 2026 16:28:01 +0100
Message-ID: <20261217152801.745877-1-sgarzare@redhat.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=sgarzare@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Stefano Garzarella <sgarzare@redhat.com>

Switch to a personal email account.

Signed-off-by: Stefano Garzarella <sgarzare@redhat.com>
---
 MAINTAINERS | 8 ++++----
 .mailmap    | 1 +
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index e35c8d865a..85d6e0c9d6 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2547,7 +2547,7 @@ F: docs/specs/iommu-testdev.rst
 
 vhost
 M: Michael S. Tsirkin <mst@redhat.com>
-R: Stefano Garzarella <sgarzare@redhat.com>
+R: Stefano Garzarella <sgarzare@osdev.it>
 S: Supported
 F: hw/*/*vhost*
 F: docs/system/devices/virtio/vhost-user*
@@ -2563,7 +2563,7 @@ F: tests/functional/x86_64/test_vhost_user_bridge.py
 
 vhost-user protocol
 M: Michael S. Tsirkin <mst@redhat.com>
-R: Stefano Garzarella <sgarzare@redhat.com>
+R: Stefano Garzarella <sgarzare@osdev.it>
 L: vhost-user@lists.linux.dev
 S: Supported
 F: docs/interop/vhost-user*
@@ -4209,7 +4209,7 @@ F: tests/uefi-test-tools/
 
 IGVM Firmware
 M: Gerd Hoffmann <kraxel@redhat.com>
-M: Stefano Garzarella <sgarzare@redhat.com>
+M: Stefano Garzarella <sgarzare@osdev.it>
 M: Ani Sinha <anisinha@redhat.com>
 S: Maintained
 F: backends/igvm*.c
@@ -4527,7 +4527,7 @@ F: block/win32-aio.c
 
 Linux io_uring
 M: Stefan Hajnoczi <stefanha@redhat.com>
-R: Stefano Garzarella <sgarzare@redhat.com>
+R: Stefano Garzarella <sgarzare@osdev.it>
 L: qemu-block@nongnu.org
 S: Maintained
 F: block/io_uring.c
diff --git a/.mailmap b/.mailmap
index c44990fd3d..960bb9f62b 100644
--- a/.mailmap
+++ b/.mailmap
@@ -124,6 +124,7 @@ Roman Bolshakov <rbolshakov@ddn.com> <r.bolshakov@yadro.com>
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com> <sriram.yagnaraman@est.tech>
 Stefan Brankovic <stefan.brankovic@syrmia.com> <stefan.brankovic@rt-rk.com.com>
 Stefan Weil <sw@weilnetz.de> Stefan Weil <stefan@weilnetz.de>
+Stefano Garzarella <sgarzare@osdev.it> Stefano Garzarella <sgarzare@redhat.com>
 Song Gao <17746591750@163.com> <gaosong@loongson.cn>
 Taylor Simpson <ltaylorsimpson@gmail.com> <tsimpson@quicinc.com>
 Yongbok Kim <yongbok.kim@mips.com> <yongbok.kim@imgtec.com>
-- 
2.56.1



