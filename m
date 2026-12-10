Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B866606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UhvGApXg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdkz-0004Ro-0Q; Thu, 10 Dec 2026 08:00:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdkq-0003yP-DK
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 08:00:12 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdko-0004h7-3h
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 08:00:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796907610;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=I41hcMxSaHHA4UN6xZTB8kQcQRyKr3SAYYERKP5g0/o=;
 b=UhvGApXgDNcOi/pu9i7TEpnkFZmENuwUsgFEgB5cYDR1gXeTjG4xcjuWP8ytR60WKN7RVy
 4PMidktfyBRxCTXn4mxAUCV0wp8uvhzNI9laFviAxBrWj+O5SOgoqxn0Hc2gwRweX6aO+K
 +2/suiNSUojtBPZDYvxaSbGdlXOwPeQ=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-568-ybyr45RUMyuMvMj-E7hkYA-1; Thu,
 10 Dec 2026 13:00:04 +0000
X-MC-Unique: ybyr45RUMyuMvMj-E7hkYA-1
X-Mimecast-MFC-AGG-ID: ybyr45RUMyuMvMj-E7hkYA_1796907603
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 45C23183452D; Thu, 10 Dec 2026 13:00:03 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 44F211955F65; Thu, 10 Dec 2026 13:00:01 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Thu, 10 Dec 2026 16:59:09 +0400
Subject: [PATCH v8 13/22] hw/display/vhost-user-gpu: don't reply to a
 DMABUF update after a stop
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-issue-4848-v8-13-a95201970bb0@redhat.com>
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
In-Reply-To: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1201;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=MbD566PDEkecn4OsLqt6Mt4xHzGnRsWAAa6dmknovAs=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGqIk8N6r5qerXDjfOaB1HPMnNopQh0sFCHTJe
 nOA86nawyaJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxqiJAAKCRDa6OEJdZac
 5baWD/408dhNzS3ocTVmNDoYO0GoVDfFloxqnRccqPK8KgABqIb3TDMrMxn/iIFAqbEcka/2fGm
 5Ipq8KfNDi6NyHeUTUo7h0JR/pnHbF6VIbjMJXPCL9vPB+IX8EcatUPONaXl/vODgohro3MxZM/
 JS1fKS+G9TYslZLMN7FoknhKUi2bQ7Pn2jPIvCahRSByyadxGRjTtI0J5XL4881kQS6ZvZAj69L
 2xlq7psWH3rHaeVjvfGXj0Ldnm5kWmiqSCAHEl4frtfiCcH6pojE/YbbawTNe1MDgwAgstNoJqs
 cXVvNZeKHIK46q2ED6s8JKG10zYlbJtgx5NgpfhvWcYqNzLOgTIAtKb9FFpOdfKaCofBNUHrVXA
 ANxFKPin2vdZThtDmnWy0oDHxBMvjU7lrVkG2ALdlhZrdrXD7KP1OFppnU2SRwDQ80GeAQqTCJz
 s/b7PDZCkMiEX9dKzti7ofNd2MNFT/Yxt3RkcVT2hJpkqdZgGqt3z1md/EN46qnoDEe+wDccisf
 rUWoogi5VyUewajTphtGkMgyk8B95BCyIytMvamHEK47sXNfQtrYZaXTPkZYnRIq+oAG3dSKEUW
 49abDovyMYw/FqHWJJw343TRDpg7dBvwjir5TEj6JlCQhskLoY41D72ldfQ0LB3XPJxJZ/CST/U
 HJEJ6BlxyMxI3NQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the display is busy, VHOST_USER_GPU_DMABUF_UPDATE sets
backend_blocked, and the reply is sent once the display is flushed.
backend_blocked is not cleared when the device stops, so if the flush
completes after a restart, the reply goes to the new socket, where the
backend does not expect it and treats it as a protocol error.

Clear backend_blocked when the device stops.

Fixes: 267f664658fe ("hw/display: add vhost-user-vga & gpu-pci")
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index 27c58de8619b..a079e75ae4fa 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -580,6 +580,8 @@ vhost_user_gpu_set_status(VirtIODevice *vdev, uint8_t val)
             qemu_chr_fe_deinit(&g->vhost_chr, true);
             g->vhost_gpu_fd = -1;
         }
+        /* a pending DMABUF_UPDATE must not go to next socket */
+        g->backend_blocked = false;
         ret = vhost_user_backend_stop(g->vhost);
         if (ret < 0) {
             return ret;

-- 
2.56.1.663.g77904e546de3


