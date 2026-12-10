Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC4D606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M/M8+KW2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdnC-000694-0Y; Thu, 10 Dec 2026 08:02:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdl9-0004r6-9e
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 08:00:37 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdl7-0005ch-0d
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 08:00:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796907629;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=+vUkLSyCIsoWBSyya/T+m+2KEEt70U+FT/apIL+7uNM=;
 b=M/M8+KW2Pu7/1eNxd1Wn4AXdpvB+uu+yIe7a46obT+IUUlWpBQqHHu96HVFkFcYi+5DpyO
 3vIjTC7tYFU8LY+hVB+cfgr72uO90ZIEglr/qYFkRllX5TraJ9959+PTxBiPNLcy4jaw9S
 oaY1gvH244dTPagrZDyWSe7X6jQ7BqE=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-435-M4RZjos6Pnun64JLL5zOxA-1; Thu,
 10 Dec 2026 13:00:24 +0000
X-MC-Unique: M4RZjos6Pnun64JLL5zOxA-1
X-Mimecast-MFC-AGG-ID: M4RZjos6Pnun64JLL5zOxA_1796907622
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id F221118F5296; Thu, 10 Dec 2026 13:00:21 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id E47E618009B2; Thu, 10 Dec 2026 13:00:20 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Thu, 10 Dec 2026 16:59:15 +0400
Subject: [PATCH v8 19/22] hw/display/vhost-user-gpu: free the pending
 scanout surface on reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-issue-4848-v8-19-a95201970bb0@redhat.com>
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
In-Reply-To: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1005;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=C1nj0tgHiHcLI46VhaPI2O78vE3s0FUOPSHkW8uymJE=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGqIkvsR+DyPQLW3DDGh99JhuVFf/FZzrHK2L1
 3fwlJ9ENpmJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxqiJAAKCRDa6OEJdZac
 5eZED/9CwymBECnCQwT0FFCGZ1jljtLPYsn4SDmt64KqaHkPtEBuvPRIa6UvJGJ17mBJ42DnK7P
 twwlLZEyNzA1TgWoYvAWSls0hmPEbsk0Is73kEFQTDIvoYzi/z6qEidKNYCkSjpoMyWIPxQJtCy
 eaRTp++icA8PDgCNmKH5PG81UU73+/RwB8yAmkKVBJbktyxTAVKxl1ugYtEpTs7oHf4Pa6kWBJQ
 HVkaCOPSsFDh/JNGF01fzXoUtuLE9EtuHrhTMWnyrxsslP6050OAuyMWEJVKPGpATlyRek+Xryr
 9Z7A9f1GKSM8+LBtlQuMdy2+DzQ7SIlDPbO60ov0Rpx1iHruRBIARqKbBwzrf2x+c3GisuFCS2b
 S4Qb95wuI1x5gGa3A1JrjwUfjFlhYRjoFJFo2zrdOsUolBHpkJIyTT9Ul0XjsY309aaOTvGZfYY
 PByIw/MuQLHQLoKC8auOB9rIUxzBUlC1XA2QgNK3wXdvguPvvclnO5uNn4WLrrNydO/G1TIuApK
 u1KAmDTBf4N8Hz9s3GvHojWQA1DU53LFdoE3yn0YeLN5vYV/rQL+P8W+lYIl8CZkJ+DlYzFuCj7
 4wZXmhqFTn9sKTTo0HAfdpbKLYuJTDIIH2WO20H43QAi8ekRPsIQKKdXiM6jFRu1nxvXYvzKzEm
 2Ft/p+fOZX0NDlQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 6e3eb496278e..723f7147099e 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -699,7 +699,11 @@ static void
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


