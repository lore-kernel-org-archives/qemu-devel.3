Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88104606A323
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RDM8NnHr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYjnx-0006eU-HP; Wed, 02 Dec 2026 07:51:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjmw-000549-77
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:50:31 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjmt-000449-Un
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:50:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796215819;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=BiMwgucL0lgA76TXWZaArFTpXIWWWW/0pv8Wx6aytGM=;
 b=RDM8NnHrB56YbifXBTXUNmL8KRuDekiXAlBgS+bg2f7jT2d/fo23LOLtofEFtHxum8DW4i
 1qwCxYOoVDXnucMQbM1QwFUK8qV0a6FE3GjehxQDmgXBF1ljamAMFUPrekhGCIUKqopVP8
 peQWE7srNM/3Z96V19CmKwNiLH4y5B8=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-467-mRk28Z8RPeS9d3_Y7-B_PQ-1; Wed,
 2 Dec 2026 12:50:17 +0000
X-MC-Unique: mRk28Z8RPeS9d3_Y7-B_PQ-1
X-Mimecast-MFC-AGG-ID: mRk28Z8RPeS9d3_Y7-B_PQ_1796215816
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 76B3819C95C5; Wed,  2 Dec 2026 12:50:16 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id AB67C1801419; Wed,  2 Dec 2026 12:50:15 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 02 Dec 2026 16:49:23 +0400
Subject: [PATCH v6 14/17] hw/display/vhost-user-gpu: free the pending
 scanout surface on reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-issue-4848-v6-14-c08563fa3dba@redhat.com>
References: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
In-Reply-To: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1005;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=Y4Osh3z8DqsjDCKdUXSC1rwVcI015ouWjW/7moznj8k=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrEBPRyQY4HOyk1NQ4Ko7O8KV6i+qut5GZ4Us4w
 KYt2lgiYm+JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxAT0QAKCRDa6OEJdZac
 5Z4MD/4owJfkKwt3lwPG2rsye7z+2+8YtkHXlYfd295PyssKhNYquZRYsU2nwptWzhvNbhifTuy
 gB1L9V8RGv/0ylQ92wbceH+h6hkT+ls+o5sx6LIQic5PVRiVSgVrD5bWMDhafDJYFx/bBIDq9H/
 7arolEvNpznxcg46A+nRfP6G5QuxkXr2t/DmsqcP6JCwYbTXbvC3+YHFF5K7Iqlr13I20aEUJlQ
 hrZao7MPmE7Yc/9AY6EcVbShsQBnWRQzeOap0s5uZVdfiRtB6TFMnJzKabAQPOMmEs9A5JzR8ba
 riVeReV4mwM8++SD2xqKuoTMFNlyqwyjUyqmUGLoLTTnZgLv193z+xAZRyFWN3rJSgzhKiEd/gL
 vgTdBBqbxdZgABSyon8NdTURS5C0KgXUb0oaX/8A2sRO/KDSjVpbUuFDqEgV5l8FqLH/zoJRLng
 yOTgFFRKDoOyA/MM/87iA02m9N7upfoLFPaRGb237EfMyXshMn+FkAUDtGsCdGVhUKst9mgpE5g
 CmoZyQRHl1eNZOeTk1cOv9D6z97oFwNSE3BuKSSzq09hbeJpj300D7cIb+vb9TyUPWoGGOrE0A0
 6UTjX6XS/wvJKLYF10Dlj9j6zIQPqN+G5pANgp3MHO867bN3hsZA+Etwil0OMATzaq/YjgOuvqM
 W7XpSlUbDlDhBPA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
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

virtio_gpu_base_reset() clears virtio_gpu_scanout::ds without freeing
it. A surface created by VHOST_USER_GPU_SCANOUT and not yet installed on
the console by an update is leaked on device reset.

Fixes: 267f664658fe ("hw/display: add vhost-user-vga & gpu-pci")
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index 1661c862709d..63c8fc135d49 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -716,7 +716,11 @@ static void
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


