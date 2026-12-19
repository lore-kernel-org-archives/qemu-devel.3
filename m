Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AFC6606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ACk4JmEA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeuKe-0001Bg-0y; Sat, 19 Dec 2026 08:18:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKI-00017R-RZ
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:20 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKG-0000gn-HE
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797686295;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=FIB7Ru2wIir3Hn84TJl5Ixbcd4vOYOBnYQZwVp3p8TU=;
 b=ACk4JmEAby3qli3y4z6O+X7WcwS7eAtJU9JV5VUuzbEi/ldpphFW6KngFQ2+Naq8AN8uW9
 v2MoGfYWTZsbcsOuJG8PHOYU/sSEan5jNiTvNXNmruLjsTh/ObpzLvgB3xP/ZZV7AQeMxV
 UvoxuSuVhWYbuMmNC4gMeQdglMSVjAY=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-590-ziZSAm-QMR-aB3B1hOCIAw-1; Sat,
 19 Dec 2026 13:18:13 +0000
X-MC-Unique: ziZSAm-QMR-aB3B1hOCIAw-1
X-Mimecast-MFC-AGG-ID: ziZSAm-QMR-aB3B1hOCIAw_1797686292
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 35F25195608B
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 13:18:12 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 579B91956086; Sat, 19 Dec 2026 13:18:11 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 19 Dec 2026 17:17:43 +0400
Subject: [PATCH 08/23] ui/vdagent: reset message reassembly buffer on
 disconnect
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-vdagent-v1-8-16c0418cff2d@redhat.com>
References: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
In-Reply-To: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1393;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=1FPicgQJSPF124vekCQ20+yYpZrPlJ5L93173OuV6k4=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJoP2Einxtts9UNG2zsG821LTUtG7QF77+YbJF
 7o50G80ySqJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayaD9gAKCRDa6OEJdZac
 5VNpD/94J+3jWW8J2bzDO4gknvqSPhnOVzBN+rE7+y7VItzAiMZjvOW7fZ0rKBTKX82jFrdijPw
 vZ4xGcw//hLf14Yjx83d1rVcfjOj5d8WUEUy8I9DU9a6LCX9zqNmjCsmg3hoP4hCdnUuu35bJrr
 ss8kGYsZtxlthnbZYrIfONbkpwgJV06wUilfKVNHmpbOikOAU+SAZ0RiWFJZYXbwA27w/HCEONA
 KFb2+K9y1ke2cgoQzqABr+ZlvBAslYRZRrd42yWLmAquO7rtoYqcWKyHXcAfeIaW69T6dGIeOSq
 A4zo7bFzMaDCj0k4+BjH0GzPt00WPDUYJ9tCKU1hnO38ksku9WMnWHzNrv+OsZzizJXU5oXkBc4
 cm4IB96lOtoSBjPO5PU2FrDR9/ZzKa26N3707VA55AJBWBPrsmOq6ZK/UNDW2B0bz/IYmjgneeq
 IFkBzV0ontFVUHde0OStxFa89s1SsGLGLpTfgb9UcXBFrMsrwV8J927ic/iGlgFKVN4hIm3NQDH
 vnhEvIuiW/c8BI+maqRz9KLdMkqanHDgcmwdjuwlPqtHU1oo/5T5j8SKMFo7nRmE4adc6BSrehh
 uLmwT4Rtd/587Su85EIBc4JHgsKKryngJcM+Li17RTqDRAx1P9dSSZr+WJWwEYuIzpwHGrk0GQw
 qwThElf+/pJI+Gw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -6
X-Spam_score: -0.7
X-Spam_bar: /
X-Spam_report: (-0.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.272,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vdagent_disconnect() frees the chunk buffer via vdagent_reset_bufs() but
leaves xbuf, xoff and xsize untouched. A guest disconnecting in the
middle of a multi-chunk message therefore leaves a partially filled
reassembly buffer behind. On the next connection,
vdagent_chr_recv_chunk() sees a non-zero xsize and appends the new chunk
to the stale data, potentially dispatching a message assembled from both
connections. xbuf is also leaked when the chardev is finalized, since
vdagent_chr_fini() relies on vdagent_disconnect() for cleanup.

Reset xbuf from vdagent_disconnect(). Do not fold it into
vdagent_reset_bufs(), which is also called after each complete chunk
while xbuf is intentionally kept for reassembly.

Fixes: de74a22cc82d ("ui/vdagent: core infrastructure")
AI-used-for: code
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 ui/vdagent.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/ui/vdagent.c b/ui/vdagent.c
index 04d75ad82e01..31e694c34ce3 100644
--- a/ui/vdagent.c
+++ b/ui/vdagent.c
@@ -923,6 +923,7 @@ static void vdagent_disconnect(VDAgentChardev *vd)
     vd->connected = false;
     g_byte_array_set_size(vd->outbuf, 0);
     vdagent_reset_bufs(vd);
+    vdagent_reset_xbuf(vd);
     vd->caps = 0;
     if (vd->mouse_hs) {
         qemu_input_handler_deactivate(vd->mouse_hs);

-- 
2.56.1.663.g77904e546de3


