Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D971C606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f7HQEcN1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYjoT-0007BJ-Oh; Wed, 02 Dec 2026 07:52:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjn7-0005Ee-W2
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:50:40 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjn5-0005n8-M4
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:50:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796215831;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=uo03scADLc3AyjBLmxvt+AC4ZSmQFZ6MVeNnHrbVrTo=;
 b=f7HQEcN1o2wVAh3qe/kAI1pG2kSjoKWqSFpNr1VUVlm/ifHUuSIXWLE3gYGvaTDnFUbbU/
 IPQfsciMZSMOPSGhaQQebNqEzps4F75/yE3T/k7zMiWWdjHjaB9QiDc3Cw+u/GlYVtwU0g
 kVf4jniK9qwDPpJubE7rmmtrd6LxfmI=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-659-g9sQyOPINrOyaXpZiSoMog-1; Wed,
 2 Dec 2026 12:50:24 +0000
X-MC-Unique: g9sQyOPINrOyaXpZiSoMog-1
X-Mimecast-MFC-AGG-ID: g9sQyOPINrOyaXpZiSoMog_1796215823
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 6B7E118DA5DC; Wed,  2 Dec 2026 12:50:23 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 9F4FA1801A6D; Wed,  2 Dec 2026 12:50:22 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 02 Dec 2026 16:49:25 +0400
Subject: [PATCH v6 16/17] hw/display/vhost-user-gpu: honor the dmabuf
 scanout origin
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-issue-4848-v6-16-c08563fa3dba@redhat.com>
References: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
In-Reply-To: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=950;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=cZCmOPv+9k60CYWf893bo2uo6tlI83aq5nosvoLYFok=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrEBPR9GX/lYHHbS5WBqOJTUFuH5MEjuhpPl1hI
 nbP+s4auYCJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxAT0QAKCRDa6OEJdZac
 5RJtD/sF+R7I+tBPKoj0rww+vdAlLdO0yM2yjhjf1mhjc7JXjI47Z65/63LNaIEkEa3t352xB94
 d+6MH3QfRdRGCIMxajlXKjchVJG9cJHZad+F8iQ10M2e6+eV5HczAYlS7rKgTDWRelk/wOPMZVH
 A8kbAw0XTyUsTpwGnJJBLLEPZPFSZ0iiW2RoRT6adZtjLXKaQgeGtph7oThkSzrP8Jx9sTbCNDa
 kwPxnUiik0IVN2Tfg9cf7pbXxykCN2njBmzO1NI4pIdMFCLV0DyKQYrE7qLouniPe+y4fWpklF9
 77e6gH9rp+AKqcLME6lS08cwhZCiuF8CEUxhMgnVOOGFeLljCttlB8OjDvAOsTn3JxodnrVBgm2
 76k+557n8r0EZ9sZElfl6vEyNrUoErELVP4i+eUn/82WdqYa7qy0qi3VZ7Jvxr+pAWhKAcZRwRx
 Jz1RIMiGPQFgKfThewqJYcDsV09lNCjn5XbJUVy/AoQT7xen5AOQo2ufioMyHCa91Qf5ThJSfH5
 kLRt27+heMpuIPemILF8ztaPc+eB1zXMUs9fsyRi11hCrymKsxjz7t8Wl2rD0UeY/tceoXb1ZlU
 k8TT5rqmv/hrKdv8B12UiCgBdOpAURL/bsEP1R1WJdu+2YKDLfoAdS5rWF9SdMzsQBM4NrgerHF
 CJScE+2Zm6YlCeQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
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

The scanout location within the dmabuf were previously discarded.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index 9a38cba36e85..1a3e12221669 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -372,7 +372,7 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
         vhost_user_gpu_clear_scanout_ds(s);
 
         dmabuf = qemu_dmabuf_new(m->width, m->height,
-                                 &offset, &stride, 0, 0,
+                                 &offset, &stride, m->x, m->y,
                                  m->fd_width, m->fd_height,
                                  m->fd_drm_fourcc, modifier,
                                  &fd, 1, false, m->fd_flags &

-- 
2.56.1.663.g77904e546de3


