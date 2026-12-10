Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6007606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RjTMYog2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdnY-0006uN-BW; Thu, 10 Dec 2026 08:03:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdl5-0004hf-EH
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 08:00:31 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdl2-0005Na-Le
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 08:00:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796907624;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=wAgVF46lsoxau+3DJc8LB5DR8DIjyhiWILMenid3izY=;
 b=RjTMYog2MUdHwxS6SkpJrdPxH3TNJTL/6SOTXbjlSzIhDcRhgfy3KR+9VcoF7oDwm8xBd0
 beugd1AcQXCs5QN87Gg9NiCexV00mzu49umRAE467sUPspaiyxk4CPmSn0gRgCpOvrbafW
 prrX/TYH55VytjaSeRIwp3eMBoRzRh8=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-74-BPJleR1oP-OQoM1ydHH2sg-1; Thu,
 10 Dec 2026 13:00:19 +0000
X-MC-Unique: BPJleR1oP-OQoM1ydHH2sg-1
X-Mimecast-MFC-AGG-ID: BPJleR1oP-OQoM1ydHH2sg_1796907618
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 9A9DB188990E; Thu, 10 Dec 2026 13:00:18 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id E4CBE18046E3; Thu, 10 Dec 2026 13:00:17 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Thu, 10 Dec 2026 16:59:14 +0400
Subject: [PATCH v8 18/22] hw/display/vhost-user-gpu: release the dmabuf on
 a 2D scanout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-issue-4848-v8-18-a95201970bb0@redhat.com>
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
In-Reply-To: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1194;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=hZKIU5SbqRpiJtnyEn40hpb/Ldj4TmxXbA3kPjRYVAU=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGqIkl6z/h9vTAe8xbhPLefjaCe/o7bEpAIVIR
 9xXeRZCt7mJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxqiJAAKCRDa6OEJdZac
 5cOUD/4mxzWWNdsXsxxCQuc1D7hUsEvzO1QaJJeRqsA3k0Mi0uwL5qH5ABV5SXdXqRB6DHVwmVr
 0NYxzSV1AiPkM7BTsbIxmbp0U/rb8Fx3FfWiFIQxc30juNGiK+lllC9tTBX/Yu4sa4puOYgJ1Wb
 vh9U1nk9hMK9cyKNhUH/GtvNaWt+V9Ty+jRq6XB60U9TUfDQwV4YIdXqy6LSNdVustpZjYFOvr1
 bBggr8xF1rgZn05QZGpKL4XAzLPZfciHurhdV/JnuGfUhGxKLW0W+QbOl8+1aUzdk9IttTgfG9W
 qMXre15XPeUysjgllwKTMJhHySEKsWXrIEFH9mlpkM1wRn1JZNNCHFJlNa5ubM+Yv5jcLbLFKxQ
 pu12WIz5cC1Z/UBcuZ8ArzdSRPBTBmbQiii7Q6TXAytUvH9qo9pISKLROQCcRPUMOj3+lbqpgVA
 laPp2uEOsvUfUY/ipMvi0Bp6FtsPu7tOWKqrB2FbfpVxIqAkaMNrxhVqo3LX4z1J0x15B7xKVgv
 H1zTVEoJq/arqbJ2l3GOu00jjolaCC6ajRfnsF3ArA86BtWXlQO3elfmY6W753KXhV/FEwHUlt7
 lWlULy+TQx6ODPBll39pu1zA8ohp4Dar0qusQGvy3nHN5avj5xItG+h4oXVQx3xpL2ILQUnZpfg
 dJ+jLFm8KiSAaEg==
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
index 9d8139913992..6e3eb496278e 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -285,6 +285,11 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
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


