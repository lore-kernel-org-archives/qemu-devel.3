Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D23B6606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KecLvUaV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeuKC-000160-Ln; Sat, 19 Dec 2026 08:18:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuJz-00014k-EV
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuJw-0008J0-Ju
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:17:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797686275;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=DbHZUgZgFvHxoGA1YJOV6mb5c6JCBglTryz1SAADQxU=;
 b=KecLvUaVaRAsJFMe0ex8DQOuDWWW5S19OMOt4qZ0XHEA7RCFJKEBdbN52dd57nfLQb0d3p
 Gq8CbuNzVWJ19rNVyO0LT+X7lu54aO5PVyV+DlGD/vst3EklLs6RjgjeNcPT8xJj5vFeFc
 EczHC5pQwNpMTss1mO8MmX0qp0dYuVA=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-625-MusKf5yGPeaJPP4jzTDFyA-1; Sat,
 19 Dec 2026 13:17:51 +0000
X-MC-Unique: MusKf5yGPeaJPP4jzTDFyA-1
X-Mimecast-MFC-AGG-ID: MusKf5yGPeaJPP4jzTDFyA_1797686271
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id BD67E1956089; Sat, 19 Dec 2026 13:17:50 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id C9AE61956086; Sat, 19 Dec 2026 13:17:49 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 19 Dec 2026 17:17:36 +0400
Subject: [PATCH 01/23] ui/vdagent: fix u32 overflow in chunk reassembly
 bounds check
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-vdagent-v1-1-16c0418cff2d@redhat.com>
References: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
In-Reply-To: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Alexey Zhuchkov <zer0divisi1@gmail.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1452;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=4/T57wbureV8VGipFApcAExfADTrYyIkdrKMxqUFbaA=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJoP2tq1YVUDYHQw2k+BbuHJMzbdVDRQlIIFhb
 Wk/wmrcm3WJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayaD9gAKCRDa6OEJdZac
 5biFD/9FqEUOH5QStvRhjukKS2656n3xZhnlRVU3dshLmJqjCHtMD5TjICj17pNP8N8cxjGE4WN
 8r1TNaoZzHwchY95gwumAE+2TlF5BrPfL2IGaTWojTE0ySFqz4kJP/DDIzF9jJa/zkMBw7AV9n/
 p/WgGVA/xM4b6IgODSHLSc6QpFoV2qMDSMv3rrnc94AgJDhg0fuz21PqM2fwKtgSpMxSioLmnxG
 8HWxUWpTfE+DBuSqDqstMB7hYll+BidsjPWU3QdLfwkwtb4Ryjf6lHAhsfflpspV5rGsmcY+mcX
 YNIH1zF+2P1ZfLRfrvloLLKYn7PXKsheBAROcbN57OMK+6j4tEGEUw4XE45Zb1871uKsuLxtZ+3
 c+uaZoOkYF9JjnAZONuRkUxCqqFi3xMSyr4K6pYZGrw/zCJCxDh4Zb7n9bf3DTz6chVO3cW6pte
 2A1tM4sASgDh1dKLjaXQKzdSVO9wGtRB2qk17BlQqvponw1OJ3n3DF1kZeS46EbzCb7zk0PhjMW
 yIBctbblUvqx5Q3p/97NsE9r29SmVcvWkBY9aa8aXch3+HCAmTzgJCtgFVthVt92JljZnDub5m6
 hvvz7C2BbeD1mdGMh9KUQ/JcNGWZcbwNmf24rBK0XTA1WK2zUH/DYj6//rmJ+ZvT8Rg3Cb/+FEt
 aU7ZIv5yHMGzJQw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The reassembly bounds check

    if (vd->xoff + vd->msgsize > vd->xsize)

is evaluated in uint32_t arithmetic. A guest can declare a ~4GiB message
to size the reassembly buffer, stream data until xoff sits just below
2^32, and then send a chunk whose size wraps the sum around. The check
passes, and the memcpy below writes past the end of the buffer with
guest-controlled data.

Compare with overflow-safe subtractions instead.

Fixes: CVE-2026-152196
Fixes: de74a22cc82d ("ui/vdagent: core infrastructure")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5176
AI-used-for: code
Reported-by: Alexey Zhuchkov <zer0divisi1@gmail.com>
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 ui/vdagent.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/ui/vdagent.c b/ui/vdagent.c
index cdd4cedad2c1..38361df2061e 100644
--- a/ui/vdagent.c
+++ b/ui/vdagent.c
@@ -782,8 +782,9 @@ static void vdagent_chr_recv_chunk(VDAgentChardev *vd)
         vd->xbuf = g_malloc0(vd->xsize);
     }
 
-    if (vd->xoff + vd->msgsize > vd->xsize) {
-        error_report("%s: Oops: %d+%d > %d", __func__,
+    if (vd->msgsize > vd->xsize ||
+        vd->xoff > vd->xsize - vd->msgsize) {
+        error_report("%s: Oops: %u+%u > %u", __func__,
                      vd->xoff, vd->msgsize, vd->xsize);
         vdagent_reset_xbuf(vd);
         return;

-- 
2.56.1.663.g77904e546de3


