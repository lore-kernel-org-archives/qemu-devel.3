Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FEC8606A689
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=c5h9CfoY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeuKg-0001C3-2a; Sat, 19 Dec 2026 08:18:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKa-0001Ag-2a
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:36 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKY-0002D1-51
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797686313;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=VUP8WOFfiOWONEihugmNJtOzDqWDvorqWCxGkHlKV3Y=;
 b=c5h9CfoYtZ/ZEPpqK13ZZeDB5aIC+CqBzhHLNYCSNUnRXJlGSdxB6uwoov/T9Zla8qw/DW
 lDkjvgJZYKGpmEIwPnrNgnqg6JbXX7da0O1vS19hjnkFi+2eGeA3A02XH/IdxLUbx+Eh6f
 IxhEm3BT3HMx54SxEoJsnSY0lcKZmpE=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-587-gzI_h1PfPPq7QNRp3qIk4Q-1; Sat,
 19 Dec 2026 13:18:31 +0000
X-MC-Unique: gzI_h1PfPPq7QNRp3qIk4Q-1
X-Mimecast-MFC-AGG-ID: gzI_h1PfPPq7QNRp3qIk4Q_1797686310
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A376F19560B4
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 13:18:30 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id CFD9918004F9; Sat, 19 Dec 2026 13:18:29 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 19 Dec 2026 17:17:49 +0400
Subject: [PATCH 14/23] ui/vdagent: avoid memcpy from NULL on empty
 clipboard
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-vdagent-v1-14-16c0418cff2d@redhat.com>
References: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
In-Reply-To: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=992;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=634/vdqC4xcwJ0AuasBTZVYUGAQYrOe/538W+3UwLi8=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJoP3A68uqI+fKBOvxbw0gWxQVQWxJzuzC2daJ
 wqXrjPcAoaJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayaD9wAKCRDa6OEJdZac
 5bh1D/9R6VkCXIEq3jHyD7M/vYFyE1HaLYmRlJZL+5kNm3adYw4Ey8SAbhGvfvisxVVg26btiks
 vji/q47Ds7hNtj2efzEy8s9ZDKNyNVMgX1Y5/ite1pkbT+uNDDH4Sbn+fkMShHn1weTZt6RRUb1
 HWZ1UzqWC0Mt/J8/XGkjEMwa8D32IJgHH1kvuF/nYdxvnApnM1VRSeUR9XAptX2VBvZPLi2qmDu
 xKvlgKMfERvImrIF6FKheRMpnEZJbg71NcHGkUlFaHvcCXDQJdYjgJQArtrdQuDTK6Uphkjvp3z
 n2S05gxUf/M3LQosbYjLuaeQG0LlT+mIbIA+WdZ0iUoFCV+QzRHaoR38vLn3onASp2fLi5ihuHF
 AbqEPB08kuaaCpMLZbr5bCIKxCCRwU5tgNdkqFoVD+HLFdlmRozihCBubTxVIIr9CavJj24ZEbx
 NtvW702y0qa8Oq1mTN6qRvIO9vGSYFPP1WZXc9LVdu+2Yl2TFbHIfL9Kit9CNOD9t/gDezQSK5p
 3hZ+lSkcYzxIBMGrSac+V8dLbxoEVhd/eJtL/8aovFPk4oaSYlpKawjw9iZyb7eGojxqRfIg0ls
 DOrf64OkCeLTnJr/AALJbIFirOraPTDPrIw5S2+rNMfZtJ5jsRaYYO2KG5pOR3uMpYbKOWBYtbT
 TCGdvKcsb7ecggw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -6
X-Spam_score: -0.7
X-Spam_bar: /
X-Spam_report: (-0.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.272,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vdagent_send_empty_clipboard_data() passes a zeroed QemuClipboardInfo
to vdagent_send_clipboard_data(), so types[type].data is NULL. The
unconditional memcpy(data, NULL, 0) is undefined behaviour even though
no bytes are copied.

Only copy when there is data.

Fixes: 3d3f0bc3f7d5 ("ui/vdagent: send empty clipboard when unhandled")
AI-used-for: code
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 ui/vdagent.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/ui/vdagent.c b/ui/vdagent.c
index 42a8ea477c34..0bfb0f151e2f 100644
--- a/ui/vdagent.c
+++ b/ui/vdagent.c
@@ -424,7 +424,9 @@ static void vdagent_send_clipboard_data(VDAgentChardev *vd,
     data++;
     msg->size += sizeof(uint32_t);
 
-    memcpy(data, info->types[type].data, size);
+    if (size) {
+        memcpy(data, info->types[type].data, size);
+    }
     msg->size += size;
 
     msg->type = VD_AGENT_CLIPBOARD;

-- 
2.56.1.663.g77904e546de3


