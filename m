Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2439D606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Di6RQqI4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYjnt-0006Ep-B1; Wed, 02 Dec 2026 07:51:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjmw-000548-6O
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:50:31 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjmt-0003v4-HR
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:50:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796215819;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=LhGt6TCU4OPOTkujN5A5nC1cPkUuHu+fd/nt/CMDyvU=;
 b=Di6RQqI4i9iLsE0NzrcbSyNoDUKMvoTK4xhM5komntGlp+1g+UvZSO3dq24RaHZtsmHjj3
 8xQCqWjBs0tUgd/bBPNsjLXKT9zWs32X9W0Bfe16bY8metAV11k22Qy5hABo+9dan+sop+
 8f7RZBds57MEh5WCkq1oDexcTNOmceg=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-319-4cEzFTrfM0ittJqbjVkN8Q-1; Wed,
 2 Dec 2026 12:50:14 +0000
X-MC-Unique: 4cEzFTrfM0ittJqbjVkN8Q-1
X-Mimecast-MFC-AGG-ID: 4cEzFTrfM0ittJqbjVkN8Q_1796215813
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 0A3B9182A126; Wed,  2 Dec 2026 12:50:13 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id CEC021977590; Wed,  2 Dec 2026 12:50:11 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 02 Dec 2026 16:49:22 +0400
Subject: [PATCH v6 13/17] hw/display/vhost-user-gpu: release the dmabuf on
 a 2D scanout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-issue-4848-v6-13-c08563fa3dba@redhat.com>
References: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
In-Reply-To: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1194;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=ZTE85Q9WTWvD37xnmi625DgbHINAN/WZuc0MBlJgFjs=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrEBPRd5l3Sf1mzz7LRbItPg5PIgzOpgDhHOgh/
 6m4B8NAXGGJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxAT0QAKCRDa6OEJdZac
 5eEMEACjC4/Vt2xaidAjAfMZcRcHzzvAmJ5RN74cYf2lVuAkWN+amJNx5ElQO9ZOZS56XINiFTX
 SEmjEmYlh2UZ9gasdk3W9EfxQTD8Yr3lQqvaXAysSy4CwQCW2TKgt5kSrEigLAJw5KSVJfVU2Ju
 ndmKpm6SIu0lmDQqZlZks8XkaZUMqt0S3Q2HdRgH5MaXT7GdrsfBDZkWyAPdV4Ej5RIrmj3IQjN
 Afy+7OEjHr20FpLeLqggqOS1CaevWv/VWChWTmHKdmKvjh9QrB3B++4axvZJSUfd99jKVuFx/iJ
 YC2VERVbcm9hOS8dgurBWfNCCEGqULPjFxFwPL6gPsOV3GF8W0b//camZ4qLIK/Lw5OQAERBRZW
 v+osIqivimkjYrTyrraaXqs3rJSy8MeEN0VuPAJYjaSd6q2E6pxCjbVJtiIX1iy3fXSi2bRTMO1
 pc64aqqxLLD05ReTp5zr79iOSfLtukiuXUasGAp2Yw0f6Z1i/q8btD8+CgEURCUkgCYYQdXMB5+
 6mn78E3IVJKKzffhNDtqIR2wsfywb6i45lXOUD+d8EUMjbZV+cIn1ux7XurTwbFWBf6QbLaB4Tc
 JuxtEfaaiOm2nshCx/sXgqZ7Yp5H7YrHFfJws88tU6mABZ6NOV3Y8drIgBaY/v5OHo56NwL4VcO
 xWMm5U2Ko523CHg==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
index aa344fe3d983..1661c862709d 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -295,6 +295,11 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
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


