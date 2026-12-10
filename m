Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F3D5606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ADvWWx9X
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdke-0003OO-EH; Thu, 10 Dec 2026 08:00:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdkc-0003Hk-G1
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:59:58 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdka-0003rD-TS
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:59:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796907596;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=oN1XVadAYNj4269MEFzcE+GxcE4QFbIgFKdFL2tqb00=;
 b=ADvWWx9XZt3kMip4Ga+wls7uvD8RX0A5vo2ZJSgMhdwTuyObDudka3/r8zX6QKA0xD4QIs
 hdh/Mq6CDQOLu6v60dLPf8NHCGCQd3NdhiJDxweJoGKMDC6gJ1p+ixogkZvKZblZFoHpn4
 EuWt26pJb5fiBXXBUIpyK15mQl7YQGM=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-412-qjIUekeQOfOY7JsKChZowg-1; Thu,
 10 Dec 2026 12:59:51 +0000
X-MC-Unique: qjIUekeQOfOY7JsKChZowg-1
X-Mimecast-MFC-AGG-ID: qjIUekeQOfOY7JsKChZowg_1796907590
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 1B53F183453B; Thu, 10 Dec 2026 12:59:50 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 5D0E71955F65; Thu, 10 Dec 2026 12:59:48 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Thu, 10 Dec 2026 16:59:05 +0400
Subject: [PATCH v8 09/22] contrib/vhost-user-gpu: validate the GET_EDID
 scanout id
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-issue-4848-v8-9-a95201970bb0@redhat.com>
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
In-Reply-To: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1227;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=RWMJ5RJoPVn5NApDxfqbZxapZYp+y2Id4yDDyThd/ps=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGqIj5O8Wfkh6ROelmG+TWhtCuhyqtSWsiSZCN
 6nEGuutwquJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxqiIwAKCRDa6OEJdZac
 5XllD/9WjwGbPqNv1LrnxNUzl0ls2VD/3X3ZD8Q2FsTPIxfWcfMX6GWUz7MCiLsrNEf4rcJ1Gdu
 lcW9HZD04yAdxZ/4HSNAc8qDFMtomC1QuNv5eoY3qUJgw3Pu5B1Tvl6pYf/RhQfm/jehSHjfuqv
 lOePwC8UI/NtYjsN6s/CmlDJjGZo6vAczoBlsK8F/PiQKJOuTsPf6vX6Ky50KBgnnuuwbq/hhDc
 cJ/tai2zodFv6DHhXzodegt4h+OKl5U2/jJbWnhCqqgUJ5pdcxyBg/ttGDXp7hBEh/T4uTFacqc
 5QSrJxATBeXIKSD/Nto5nu/NMXoQkaVJpqRFwd9x4JFLx+JHn/SAV2A1LyIVXlMbmYJ6+gNxbxR
 3Yk2Q9JAVI7KhuGqFhPnh3nn3yoat0sqygHBoVnRsqyGUxIIIaknvULqRbEytxsAJ3Ro0p2Kzu9
 Pj7PtDkoTdEcNtvlvOE51KHtokk4ni8/kINpRanHKd9Sb8WgWFWONPgpYxHOYeGUZiwlRxjqwHk
 50nrmylff7VN0uGF9F79Xz7HohmtiOKH5JrzvO1/RyYxYqaXm7TXjQrTFTfY1O2VGB2v0LObScl
 RaMDTFMG4b5aybYLWeh0BxJRBkchOB411vsn15o7wu2XV6rigCVwFey8uc/UJ8X4k9daHM1gw/l
 gmEUcQQuKc9opqg==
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

The guest scanout id was forwarded to the front-end unchecked, and a
front-end that does not reply to an invalid id stalls the control queue.
Reject it with VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER before sending the
request, like set_scanout does with VIRTIO_GPU_MAX_SCANOUTS.

Fixes: c06444261e20 ("contrib/vhost-user-gpu: implement get_edid feature")
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 contrib/vhost-user-gpu/vhost-user-gpu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-user-gpu/vhost-user-gpu.c
index 9052215d206d..f1c98b6a39d5 100644
--- a/contrib/vhost-user-gpu/vhost-user-gpu.c
+++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
@@ -481,6 +481,11 @@ vg_get_edid(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd)
     VUGPU_FILL_CMD(get_edid);
     virtio_gpu_bswap_32(&get_edid, sizeof(get_edid));
 
+    if (get_edid.scanout >= VIRTIO_GPU_MAX_SCANOUTS) {
+        cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
+        return;
+    }
+
     VhostUserGpuMsg msg = {
         .request = VHOST_USER_GPU_GET_EDID,
         .size = sizeof(VhostUserGpuEdidRequest),

-- 
2.56.1.663.g77904e546de3


