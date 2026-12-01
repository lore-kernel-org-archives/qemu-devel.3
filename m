Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 499EF606A329
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dP0cSkZN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYMtO-0004hN-LS; Tue, 01 Dec 2026 07:23:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYMtD-0004YB-2u
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:23:19 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYMt7-0001Hj-5j
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:23:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796127793;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=uP81ovFvFmh8kAXjp4zWjRnq6Iknmwtf2nUvRmjHVmg=;
 b=dP0cSkZNldBS3DMsaglQNOb3ygPkU6U03wTaV1Y/nHWTqSM85VBQQLyI7kDgVqDPExS1md
 Ml8jz1Hk1VJeC5chzAKUsT3I2DmMRPr6ThrADqy1YG9/fe0PFOTUihe0qDhu7PNHPPXOYp
 ZEWXFfSV7BTlEnSL5b44trUUN1nloD0=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-608-GMJf-cLNNF2-avLQUqOpgA-1; Tue,
 1 Dec 2026 12:22:59 +0000
X-MC-Unique: GMJf-cLNNF2-avLQUqOpgA-1
X-Mimecast-MFC-AGG-ID: GMJf-cLNNF2-avLQUqOpgA_1796127778
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 435121935332; Tue,  1 Dec 2026 12:22:58 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id DD1CB30002EC; Tue,  1 Dec 2026 12:22:56 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Tue, 01 Dec 2026 16:22:08 +0400
Subject: [PATCH v5 13/16] hw/display/vhost-user-gpu: release the dmabuf on
 a 2D scanout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-issue-4848-v5-13-b7e477b83881@redhat.com>
References: <20261201-issue-4848-v5-0-b7e477b83881@redhat.com>
In-Reply-To: <20261201-issue-4848-v5-0-b7e477b83881@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1194;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=IIVpLsfGNl6scqeyebQ4gnav3idq+ZpMONxZ+dKKWb0=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrDrvvqifwEsDTLytkVbRkO+bXPa7YcxIpbY60F
 YjpVYw7rV2JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaw677wAKCRDa6OEJdZac
 5du5D/9OtK6N1BFnuxnCwkdtPP2AD6ywZdZ/ae/63yTra8RTQWHAC2cdl68sHhgMYoPtgXUfyWt
 ScRNpfeAwGYbpxgaiHGwkjmEC163SnvStDHVqBJgorCj2kBXcUO6E905Q5JGNNa7/lpPcIsMU5+
 kIucr/Qs3HrzGRgRycfvKp0MEo9FZQVr/LrMKfo0ebdvqy8bkQiafLAQaJ0/Prkl39rFx6zEvDf
 +5idmlTTwly4UrKxcOIFVQCzvpV4FAKeDHkyFWm/uJIrZKdSq3r4OH7Yh693DkC1u4knALDt6tU
 d9zjNfqLCNquhr4lq57ZnjBNfLAEFgd8MsYNy7wowOVAFfM672hyPxKI1ky9u+Rab0/efNai0/N
 8K/h+bkBFoRIBGtxRrZ0eBsqtNBfeUH8tUs68mlZf7l1DIC69QOM9ySqBzlkwZIZaFyaDGdyULV
 aYsAJsMg3W/nJ3Ly1sTaLwBXIG2yP62Mzwjodsx0QmY7EfkGmiS59cZ8E01F2SQD9TRSYJ9bUm6
 TCiSODvO022VyAFipG9HNYjfVbod5yLqDgPFX0wt5yW/opIcl/94hAm3rhmVgElA/5TsgN8ovzn
 oS531Koh8f3A3A0DnkVAX95WRHhufGSIBqll+rxrMZq1tRReSsCtWFLoNs4F7hGnJOI+d2vvk00
 +lP0fn1gfEemRTg==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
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

The dmabuf of a scanout is only released by the next
VHOST_USER_GPU_DMABUF_SCANOUT. When the scanout switches to 2D with
VHOST_USER_GPU_SCANOUT, the previous dmabuf stays in g->dmabuf[], still
installed on the console, until a later dmabuf scanout, if any.

Release it when the 2D scanout is set.

Fixes: 267f664658fe ("hw/display: add vhost-user-vga & gpu-pci")
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index a49267c23b2e..f453486c9a45 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -287,6 +287,11 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
         s = &g->parent_obj.scanout[m->scanout_id];
         con = s->con;
 
+        if (g->dmabuf[m->scanout_id]) {
+            qemu_console_gl_release_dmabuf(con, g->dmabuf[m->scanout_id]);
+            g_clear_pointer(&g->dmabuf[m->scanout_id], qemu_dmabuf_free);
+        }
+
         vhost_user_gpu_clear_scanout_ds(s);
 
         if (m->width == 0) {

-- 
2.56.1.663.g77904e546de3


