Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20387606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fjqALvaF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeuKm-0001Jl-Qk; Sat, 19 Dec 2026 08:18:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKl-0001JM-Tl
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:47 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKk-00035K-Bs
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797686325;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=/VPedvYFQKRGRaeUutnJQy264vvBgl/lfbcg1qS7ucQ=;
 b=fjqALvaFxkdPzhBK5Zed8WOfEa4JODK7VbpZkWr8LupQtm+biMTk1cWB4R1oxgsDgQrDUT
 PBAHXx9djQsenOo0QhIhiwETpeyMF68etIz65mWpKfcs/6B+GYDHyun3Pr6M6JNeyjJcv5
 ReU/NyRUU8151V/OAhTIK0wtDGvVyw4=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-561-OLktgYdrNESaGzBjPpyAqg-1; Sat,
 19 Dec 2026 13:18:43 +0000
X-MC-Unique: OLktgYdrNESaGzBjPpyAqg-1
X-Mimecast-MFC-AGG-ID: OLktgYdrNESaGzBjPpyAqg_1797686322
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 9DAE3195609F
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 13:18:42 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id EB01F18004F9; Sat, 19 Dec 2026 13:18:41 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 19 Dec 2026 17:17:53 +0400
Subject: [PATCH 18/23] ui/vdagent: update mouse and clipboard state on load
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-vdagent-v1-18-16c0418cff2d@redhat.com>
References: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
In-Reply-To: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1482;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=pTx/c+6aHT9mxlw1K9Fzy4Jp+yiKyWYFY+mCy6Az+F0=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJoP3jDWFq8pFXD9qLnpi6PrrJATZ1AKecfhfk
 09obY2+MYeJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayaD9wAKCRDa6OEJdZac
 5QWCD/9bHyCBaKnOXiLwcu9YYhtW5zbvqssbYdBENLH1MsG5FVQ0K8xwvRWklYdxQJCyh52jefw
 PpBe6SFsXpaD5cjjH6exzymvSaCdSI2Wq/db+5k6bypHFBbrgLZ2EevfBmsZ272KgCGP4a8jP1f
 J+a2QhNvgTsIRiLDIgrHpoXHWcS2z/nPBv/D/aPbofqg3H4cVJZTVTMxm5aooXE80GV2PfSK1tL
 UcVTLS1/pyRX9VAxMzHcz6cFE/45FqavjjXlrRd1Ohr/OSfqC9iv5CJgXWenGHc8lZBz06t+a7s
 a2a6Y/LTgA8CjBWXRXEsnvYxIFq8i98lTNaWEkMghPwmMahjH5AxHcDQ2e3yIvNfGaCiJb78Utz
 dNSPZLlWtsJ86+tdeO0klsJyf55DqVqb0ILceLJkP0H5Xsf0ABp4UiYDVjU73TvtQHp0nS8Vquv
 Rhqz4Oakq4DOUpbGCloy06QIt3JqsFQ1S/hxsPNdjky14Ts9Tkqha5x3RTBjTJuUJQKwEbom3Fw
 tqcxk6EW5hlggg05kCA9AoLN6CHArtfQhuCVIcq0ATkjq3IgwfeINOvdgihOtXKVigyerA22WVG
 mWn/61uuWR4dvBM8Ie1Am5Vh2VP7zQmm8dAYCMBm+V3ofF6JfFhVL+Fhh2j1S8yN9U2rcp9smXS
 q0zkKfky1w/X2Ug==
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

post_load() only activated the mouse handler and registered the
clipboard peer. When the restored snapshot has different capabilities,
the previous state stays behind. Use the shared state helpers, so the
loaded capabilities decide both directions.

AI-used-for: code
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 ui/vdagent.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/ui/vdagent.c b/ui/vdagent.c
index 5eb545018470..4df9f94ccc9b 100644
--- a/ui/vdagent.c
+++ b/ui/vdagent.c
@@ -748,7 +748,11 @@ static void vdagent_update_clipboard_peer(VDAgentChardev *vd)
 {
     if (have_clipboard(vd)) {
         vdagent_clipboard_peer_register(vd);
-    } else if (vd->cbpeer.notifier.notify) {
+        return;
+    }
+
+    memset(vd->cbpending, 0, sizeof(vd->cbpending));
+    if (vd->cbpeer.notifier.notify) {
         qemu_clipboard_peer_unregister(&vd->cbpeer);
         memset(&vd->cbpeer, 0, sizeof(vd->cbpeer));
     }
@@ -1074,13 +1078,8 @@ static int post_load(void *opaque, int version_id)
         vd->msgbuf = g_realloc(vd->msgbuf, vd->chunk.size);
     }
 
-    if (have_mouse(vd) && vd->mouse_hs) {
-        qemu_input_handler_activate(vd->mouse_hs);
-    }
-
-    if (have_clipboard(vd)) {
-        vdagent_clipboard_peer_register(vd);
-    }
+    vdagent_update_mouse(vd);
+    vdagent_update_clipboard_peer(vd);
 
     return 0;
 }

-- 
2.56.1.663.g77904e546de3


