Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F53606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 22:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Gg8UeuVW;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=C3K4U/zm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb3jA-0005T0-Eb; Tue, 08 Dec 2026 17:32:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xb3j5-0005SD-AJ
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:32:00 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xb3iz-0002US-BW
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:31:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796769111;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=A/jnTt7F/Fq1b81F3G+9UYU4DQ3n+EDYJKbX92lswZI=;
 b=Gg8UeuVWkVrm8Soh6W6/HhxJf8DNEuMTM4lXRK3as7ZK0xYhBDXaGLOcrrgwwJMj5gbRN+
 kny1AatHHlCP8cskqk0A7OjMyMnpHS33p42JCCfXnNKv8q1gALu74TyDmsW7z4eAP93N8Z
 PMG9SXJLQyweToFvuNidnaVhGZ3htag=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-631-n89Q6x2sOXeb1gf98TXTIQ-1; Tue, 8 Dec 2026 22:31:49 +0000
X-MC-Unique: n89Q6x2sOXeb1gf98TXTIQ-1
X-Mimecast-MFC-AGG-ID: n89Q6x2sOXeb1gf98TXTIQ_1796769108
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4bb6bac1e84so1690465e9.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 14:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796769108; x=1797373908; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=A/jnTt7F/Fq1b81F3G+9UYU4DQ3n+EDYJKbX92lswZI=;
 b=C3K4U/zmT0z6J2k79Zf8smO9IDai9kb4opIhoLbXL4JUP+PF65BBlo9zkVhMfLXgpW
 pfI/3a7Io61PzN+UHW3vQevm3Hj/KA88kpLWQAoRjr5rG5FpKIqokFwkf3gZLv/h1/Uf
 rSieT/cboLSHFdbNjEOgl+C2qaOdk9VMRiVn211aPFIyeRv5OStu6vyL5t2stSOmh9IN
 Yj0wfVparswvTGbKabK0+sTZhZm5SVe7+Hx+DkcSz7WaMAhfzjsCkHP3Fga+HVi1CqdO
 yoR2WwEMjVE2GmyT5OQBC9NkhFwyXEf8//q3UJSaVHC/HhLt/8vE1pFcOzSvziHyHRbF
 EGew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796769108; x=1797373908;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=A/jnTt7F/Fq1b81F3G+9UYU4DQ3n+EDYJKbX92lswZI=;
 b=xBhhOCr/xAKlfgnMu6wXkMy1kFk7QOxVBdAe3HstYvXJWDLmv+/GoM46GJSclw7y44
 7MY6MfVHbjqkA8EPu/NyctPvKl5WY38gRFMGA9qxoHGdVxpGzfVjvMnYnbpPfilZTe//
 K76l8lTeqWDUDHlVMP70P7ItiVLX37yWReFIbjlA2eDg0PK0DZy4QnGgK3u1uQpUzXD9
 WJvawkuc+Qqx9UKLR2UremVrFJEj3Oz7p04fH/94HVKBclh7xdjxNKKsQRmUk9eV9SFh
 qRrq3uKpJEv1iEgXI/5VsmkopufnQVZZJ3MRQ9TX8QctT71F3x1W/qwDS/PIqfnOQ5W4
 WlOw==
X-Gm-Message-State: APuU4Z89ZU2riG5VkD3xMsTTvM5L4TwY7GQPSfZfE0x+jxRGzKtlU38U
 5enqa/HbG7QnEVnCdUcyGXocv3AASBYGKsXludQJU0KLNGYEOQ8gOmgfX6baichpT3RtHjSph1r
 uh7Rbz9PS24OwO6tDA0PxVSAzNKZrBdMnI7hKWAv+QzM5Agm62lBUI2s9N3+ogJeqQBb1cQuYzr
 p1RTu7glQmhgPERiMpP9VeTlrG4YNEc5lMtg==
X-Gm-Gg: AZFdTZfHLopdq8b3/hLpRjcln6hpH54hJCkMgq1LI4fxQ8Ur/8jTH2RegdsG+kZGqNi
 H3q7lQn0lV5GOPMoq863bsRWl2hgWOVxisfo620s1Yp/cYm6NgG1nLxDtAagJxbuJmBOE723p1N
 gezGBjd3rTi4A83zq+jaoNNoxcsp6MKd8AG5efE2v7xveWUmrrY8adwz6U9kD9hrIqnaWycerDA
 G6g2OyVKwf1PxRHN+ui41F2D2X05Gu4+FwmWCzC4WBEFaK6awuYA8rvZGTG8oOSdia5rvtqpSbQ
 aemBnOGYxTfEgPZ8cpM3fHAHCldtuV7Et2xvmEct7aBrQ5LMv8+rb4UrBscZPnw8da3qtdFheuD
 iUgZTkvqVgbphN7P7L+uwytR2zH5AREs2iK60DF1L
X-Received: by 2002:a05:600c:8b28:b0:4bb:b6a5:3747 with SMTP id
 5b1f17b1804b1-4bc0ed11509mr14699685e9.18.1796769107991; 
 Tue, 08 Dec 2026 14:31:47 -0800 (PST)
X-Received: by 2002:a05:600c:8b28:b0:4bb:b6a5:3747 with SMTP id
 5b1f17b1804b1-4bc0ed11509mr14699135e9.18.1796769107346; 
 Tue, 08 Dec 2026 14:31:47 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e023ca713dsm1858172f8f.3.2026.12.08.14.31.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:31:46 -0800 (PST)
Date: Tue, 8 Dec 2026 17:31:45 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>,
 Kangjie Xu <kangjie.xu@linux.alibaba.com>,
 Stefano Garzarella <sgarzare@redhat.com>
Subject: [PATCH 1/2] vhost: only consider address 0 special for legacy
Message-ID: <59df57ad6ea3e374b194007c6030f62f12634457.1796769040.git.mst@redhat.com>
References: <cover.1796767683.git.mst@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796767683.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mst@redhat.com;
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
X-Spam-Status: No, score=-24.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vhost considers address 0 special - never starting/stopping a vq
if GPA of descriptor table is 0. It is actually only special
for legacy: with modern guests GPA 0 could be valid, vq enabled
determines whether vq should be started.

The result can range from vqs not processing as they should to
vhost poking at stale memory it was not supposed to access.

Only handle 0 specially for legacy.

Fixes: f19bcdfedd ("virtio-pci: implement queue_enabled method")
Fixes: CVE-2026-137688
Fixes: https://gitlab.com/qemu-project/qemu/-/issues/4940
Cc: Jason Wang <jasowangio@gmail.com>
AI-used-for: code
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
---
 hw/virtio/vhost.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/hw/virtio/vhost.c b/hw/virtio/vhost.c
index 189ac541178..758c6b4beb1 100644
--- a/hw/virtio/vhost.c
+++ b/hw/virtio/vhost.c
@@ -563,7 +563,8 @@ static int vhost_vrings_map(struct vhost_dev *dev,
     vq->used_phys = virtio_queue_get_used_addr(vdev, idx);
     vq->used_user = NULL;
 
-    if (vq->desc_phys == 0) {
+    if (vq->desc_phys == 0 &&
+        !virtio_vdev_has_feature(vdev, VIRTIO_F_VERSION_1)) {
         /* Queue might not be ready for start */
         return 0;
     }
@@ -1561,7 +1562,8 @@ static int do_vhost_virtqueue_stop(struct vhost_dev *dev,
 
     trace_vhost_virtqueue_stop_in(dev, vdev->name, idx);
 
-    if (virtio_queue_get_desc_addr(vdev, idx) == 0) {
+    if (virtio_queue_get_desc_addr(vdev, idx) == 0 &&
+        !virtio_vdev_has_feature(vdev, VIRTIO_F_VERSION_1)) {
         /* Don't stop the virtqueue which might have not been started */
         return 0;
     }
-- 
MST


