Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E52606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QYPyx+qe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdkc-0003I0-Le; Thu, 10 Dec 2026 07:59:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdkZ-00034z-FC
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:59:55 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdkW-0003aR-MM
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:59:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796907592;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=u8cHA/wzOdu/lJQM1NM66F2edDVbsilSPYuKl3a2WNo=;
 b=QYPyx+qe7TpBhIjy26IAfU4a3UCz+4IN8/L/WPAUj0MBLne7rpUV1uCNE1xIrpuM75VObP
 IbdHUFlkTHautKwYfqV493tSEbKnC54YuHXMjgUShH6oTubqKlPmrXqQ3iO/DrZDy7vzwA
 BdFsHxof9VJOAYpo4iQNMyFRHWnRQak=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-265-ug_fcvwuMMaq1yJFWulsUA-1; Thu,
 10 Dec 2026 12:59:48 +0000
X-MC-Unique: ug_fcvwuMMaq1yJFWulsUA-1
X-Mimecast-MFC-AGG-ID: ug_fcvwuMMaq1yJFWulsUA_1796907587
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 4170E1955F74; Thu, 10 Dec 2026 12:59:47 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 3B1E51955F65; Thu, 10 Dec 2026 12:59:45 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Thu, 10 Dec 2026 16:59:04 +0400
Subject: [PATCH v8 08/22] hw/display/vhost-user-gpu: always reply to GET_EDID
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-issue-4848-v8-8-a95201970bb0@redhat.com>
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
In-Reply-To: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1674;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=pM3YGGFDPc8cVryST200lvnfGGSoWKdJWletVes7cUA=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGqIjLRgNlwrK/eI9cRpbCyoBQLxPUDGcX8Lwt
 5JA+tqks0SJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxqiIwAKCRDa6OEJdZac
 5Us8D/4yTJanStI/LAM43CinbgXvTO/9Yl3idM0iYZGp4x8g5KqZR9o/LxpwK2v+awy7z+v7REa
 bUJSdnYLHgMi0fpfuSDCyXP02t9jjNPRsSgHCKksLl+qzBXqr8/K2MpDthSEwwQyW7TJtE1qUfp
 ow/z3r6+akYJ/dHzuWpjDfVswmJcDVh+0pxhtbTANENUDpOiB//kOjq9H7VhbK8g/BCWKy5VhCT
 9ygGNIpI830dZB3fah7tvsKm1Ciqka5bbEo5+No7knxKbP5TVEGhEbZM/SICuQj8vUp+Ts7ATIN
 EauR0uacpwDFPL1QSYEtMy1sVbuDryRKfvQO3PWbVoS3MN3YBphDT4ZB5Pt3U1ANwihjoR9+8CB
 NmuLMc7J/G6RRQSlsdbdr+55niNYuFmqZzq/HypGM7KOk3bYpSMH20mXMjJG/14voAr6eqOH3xv
 /hYhYFWJypxgGNYpDPjRw9pti6exhZjcqYIEGwZKOHPQ3Uph6+M4ysM56nMp7jKjYe8zgCGbQ0K
 ebHNJ/1DrGlywRJuLpIG2TlYy+nBF6wPkHZxOPvqhnrQUDnfgcekPWDAOhQRXRtW94cfNfelhfS
 xLxtB1dVfyM+LZCkdqyfEhgdFdS2nmx3nSnIVkC1w4bi73IzXQK98aPpHHjVPAzXyhUlvogovN2
 FLbKiuQT2WrYrcw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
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

The back-end forwards the guest's GET_EDID scanout id and waits for the
reply before processing further control commands. An invalid scanout id
was only reported, without a reply, leaving the back-end control queue
stuck forever.

Reply with VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER instead, as virtio-gpu
does for an invalid GET_EDID scanout.

Fixes: 31f137e3d6c5 ("vhost-user-gpu: implement get_edid frontend feature")
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index 526a04d31b4d..27c58de8619b 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -241,12 +241,13 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
         };
 
         if (m->scanout_id >= g->parent_obj.conf.max_outputs) {
-            error_report("invalid scanout: %d", m->scanout_id);
-            break;
+            /* the back-end waits for a reply */
+            resp.hdr.type = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
+        } else {
+            resp.hdr.type = VIRTIO_GPU_RESP_OK_EDID;
+            virtio_gpu_base_generate_edid(VIRTIO_GPU_BASE(g), m->scanout_id,
+                                          &resp);
         }
-
-        resp.hdr.type = VIRTIO_GPU_RESP_OK_EDID;
-        virtio_gpu_base_generate_edid(VIRTIO_GPU_BASE(g), m->scanout_id, &resp);
         memcpy(&reply.payload.resp_edid, &resp, sizeof(resp));
         vhost_user_gpu_send_msg(g, &reply);
         break;

-- 
2.56.1.663.g77904e546de3


