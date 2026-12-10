Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51931606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:01:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cgfVmAIN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdke-0003Pt-Mo; Thu, 10 Dec 2026 08:00:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdkd-0003LO-9i
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:59:59 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdkb-0003tt-Lx
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:59:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796907597;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=fokGZhdx8odfw8VVe21KXWT9Y5fYFBtWJaDXXMuYMdY=;
 b=cgfVmAINQbbScGmO89P+EAfYL8VJLB7fFGhrF03Kjkdi6vaOfJGxi5aNF5KGcisctVgiao
 lxLfmfDwn0059XKg5AnbEiqC89jk9SKM7MtA+NzZtBZz8zf2y1I7NXbj59xCom1sOnNJpX
 6qmptHwBdXufo/tF7bew8RQhUmfJQg0=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-151-rWkYZ5DFPoqgCpyQJq3mVA-1; Thu,
 10 Dec 2026 12:59:55 +0000
X-MC-Unique: rWkYZ5DFPoqgCpyQJq3mVA-1
X-Mimecast-MFC-AGG-ID: rWkYZ5DFPoqgCpyQJq3mVA_1796907594
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 5971A19100E3; Thu, 10 Dec 2026 12:59:53 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 876E31955F65; Thu, 10 Dec 2026 12:59:52 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Thu, 10 Dec 2026 16:59:06 +0400
Subject: [PATCH v8 10/22] docs/interop/vhost-user-gpu: fix DMABUF scanout
 description
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-issue-4848-v8-10-a95201970bb0@redhat.com>
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
In-Reply-To: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 vhost-user@lists.linux.dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1416;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=h3CEs8pN/FPWW/AxYHyRzaxvU5gfUAxl1YscrEz6cwU=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGqIkb6kxIaEOxeWXJ000AoOk6kbOLe6u3Lbpk
 htTfUTtUqOJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxqiJAAKCRDa6OEJdZac
 5TcfD/wImibSVfybctkOeA573gEP4oj/teHLMdWBJkNM5m4bg+y4NtJ+HCRy081oq4EBsKOSQm/
 UFGtkzql6TijDnSvaPrlfa5u6+n0/yOtw08Oa0VNpiDMrpnareQTQJALEeeCCcgo4fTHhdyz14S
 3joBqyozeTgW0O/sqnqa1V4kxt5jt6HFJGTYsXCypLdj4OQOzjI3nhUVnD3QNNEQ69veo6NFXFE
 +C5dWdSyiu8Dn9HGNr1qqMI943WJAYn4shI8XU/K33T1X5wrWpdLoWge7GizcL32CwlNaPPLPe+
 /2Q7Wli6tbFJaUz03YZDxKGG+Ra6gXxUMWBtwO/W+372W1UzAfixLHHh3ZnTT/aS0b/Xnox/4YO
 /9ufmiPnS1YWXli24kRA5BCQ3wWXe0FiRk6BvUFjQm77pWT+EOLUu/mrRaNOL7hcQsLr6iSupkB
 ir4OkqSHRyBI+bGxmUbhavQUOqeamG95iI26wIyFzI305dwWv2dOPjUH2uhBTqpAi9c3oUU/WFq
 paiXnMEL5EmvdOcclJBCGP36Jm4Vg7YKE1dRnefVz7ksIpa0Jp/+Mo/Ki6+nDIRAXXbBzQD4rQS
 DihF3qu1eHFPNZj5oNeOTvx2Xt0AA3BdOSerjiO/s5k70a55X0VnJvjXR25XTWBMcAwhqOag7w3
 TPmmC/Sveah5M1g==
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

Fix the fdh field name in the VhostUserGpuDMABUFScanout table. Add the
dmabuf_scanout2 member that was missing from the VhostUserGpuMsg
structure.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 docs/interop/vhost-user-gpu.rst | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/docs/interop/vhost-user-gpu.rst b/docs/interop/vhost-user-gpu.rst
index 3035822d05c5..6e65a1b78741 100644
--- a/docs/interop/vhost-user-gpu.rst
+++ b/docs/interop/vhost-user-gpu.rst
@@ -110,7 +110,7 @@ VhostUserGpuDMABUFScanout
 ^^^^^^^^^^^^^^^^^^^^^^^^^
 
 +------------+---+---+---+---+-----+-----+--------+-------+--------+
-| scanout-id | x | y | w | h | fdw | fwh | stride | flags | fourcc |
+| scanout-id | x | y | w | h | fdw | fdh | stride | flags | fourcc |
 +------------+---+---+---+---+-----+-----+--------+-------+--------+
 
 :scanout-id: ``u32``, the scanout configuration to set
@@ -164,6 +164,7 @@ In QEMU the vhost-user-gpu message is implemented with the following struct:
           VhostUserGpuScanout scanout;
           VhostUserGpuUpdate update;
           VhostUserGpuDMABUFScanout dmabuf_scanout;
+          VhostUserGpuDMABUFScanout2 dmabuf_scanout2;
           VhostUserGpuEdidRequest edid_req;
           struct virtio_gpu_resp_edid resp_edid;
           struct virtio_gpu_resp_display_info display_info;

-- 
2.56.1.663.g77904e546de3


