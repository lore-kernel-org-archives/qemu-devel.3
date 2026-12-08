Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B32F606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dNBWgpmg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xawA9-0007Wq-1e; Tue, 08 Dec 2026 09:27:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xawA0-0007Sh-5j
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:27:21 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xaw9x-00088T-7h
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:27:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796740033;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=cQKYFnklx2oWuH0RUDQd1NUCQtxEfgBc43dqR6kgA7g=;
 b=dNBWgpmglybYvmWlA4eZR0HgzdQjkOZi4LFy0wsU9DdIrTWZYEf588A23VdtMYX9V2h8RQ
 VNSStQoS37CCciNkeFFGeor7ofew/ibTEYuE2a2fQ2FZdkhNjWPoaXgG7aD9XrGXRKwVgS
 HmdPz5RWaXZMrnGfZN6WZY23rxw8OxE=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-231-rPQQRiDkNeuzgr3msZemmg-1; Tue,
 8 Dec 2026 14:27:10 +0000
X-MC-Unique: rPQQRiDkNeuzgr3msZemmg-1
X-Mimecast-MFC-AGG-ID: rPQQRiDkNeuzgr3msZemmg_1796740029
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 1A1A7195BDCE; Tue,  8 Dec 2026 14:27:09 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 0881C18011FC; Tue,  8 Dec 2026 14:27:07 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Tue, 08 Dec 2026 18:26:20 +0400
Subject: [PATCH v7 14/17] hw/display/vhost-user-gpu: free the pending
 scanout surface on reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261208-issue-4848-v7-14-9b49b13a721b@redhat.com>
References: <20261208-issue-4848-v7-0-9b49b13a721b@redhat.com>
In-Reply-To: <20261208-issue-4848-v7-0-9b49b13a721b@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1005;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=NItwXFsw/PITboNSppvG2s9DKtJqmmYG0ecLlcW90oc=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGBOKvEDeE3qm5SpMpZArlNdMUEJ31jB2rYerg
 AdCL3vVEvyJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxgTigAKCRDa6OEJdZac
 5QPpD/95NFEqI+Ren8SnJyWFJUUYCg8nghG2vOCv3T/F79o4aFbJlwcwEhOZ9pJi2Et2j8dZn+7
 RNV5VA9wFBDMkkgUKJNqQsbCPnGZXGbt7SafmE5tHi8mmQaDM/ZNBGdsASj6TvHTrnCA2UIP+cX
 svOw/AOwDpI7yDo2sDTTP32A3nn+CSFsfLJt86mKM27hAEFsBI61OM9XKBQb0pIFJLkZQWVtxWW
 1i2fjWsmV6MKmfQ0LIC6spXm1a2NQfa3g54qf4kH8lnnEQdWcxdZ9dZHa/FDCD8Iew+nie1LaDt
 j+LFRvvyOd67EXp3+8YUNk5jtURqLkYvSGxqVCogjGQ7Z8pa4L6JXyQS4OujgRUyeI9PcZ3JdRZ
 T85+os7FuyS3A8bOEBG1N2OSOZBpgIVksgF4paDEUcMXiK7iEeVMnK334ST1wXcnRyUJ+V4XWGs
 LoY9bLK+aqqlX9zxCDEGCaYh/D48YpUKqP3iNJ5a0rmXypEmxWdO79vrV6mAldRnQDP8lX79BTp
 iBhtz4mU4tXYhJ3LyOLJJtZF1XLYAKuQngdStD6hXiCzUtEt6tjLKO7o1VvxIQ+OkhdvPMNt24S
 Pa3xAV7aeXNI81H8gfOJGbkdwBKdb+tZ/A1lbNINj6MabDhA2M546wNgWlk59+TbCXKslsN7Qus
 WuC8c07139u4Fhg==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

virtio_gpu_base_reset() clears virtio_gpu_scanout::ds without freeing
it. A surface created by VHOST_USER_GPU_SCANOUT and not yet installed on
the console by an update is leaked on device reset.

Fixes: 267f664658fe ("hw/display: add vhost-user-vga & gpu-pci")
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index b392a49060cc..43640289cdf5 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -698,7 +698,11 @@ static void
 vhost_user_gpu_reset(VirtIODevice *vdev)
 {
     VhostUserGPU *g = VHOST_USER_GPU(vdev);
+    int i;
 
+    for (i = 0; i < g->parent_obj.conf.max_outputs; i++) {
+        vhost_user_gpu_clear_scanout_ds(&g->parent_obj.scanout[i]);
+    }
     virtio_gpu_base_reset(VIRTIO_GPU_BASE(vdev));
 
     vhost_user_backend_stop(g->vhost);

-- 
2.56.1.663.g77904e546de3


