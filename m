Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 980A3606A332
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RiMoDBqR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeuKd-0001BK-5a; Sat, 19 Dec 2026 08:18:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKQ-00018k-0N
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:26 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKO-0001Ox-HK
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797686303;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=CqrJvfYjLrnxQXcgNmNH4NWxqS15lARN1kgOxdFW/Io=;
 b=RiMoDBqRQWSFhVMGwTKHBFAeeSg2ASo90XGqoLf1xGHH+xqg+c5QgM/ZncR44q/QFCM4uV
 1EAXYQp0y6WG2xrBb9a8Ho7Dr8qLJOkNI5l4vd95dNL6kQvZB69ANcAD59c8JTZFP25NdG
 Vjt0HOnVz5PrroWW/LsuR8lxDQATa+c=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-586-yfE7vjEEMOet8mUHZjaWCQ-1; Sat,
 19 Dec 2026 13:18:22 +0000
X-MC-Unique: yfE7vjEEMOet8mUHZjaWCQ-1
X-Mimecast-MFC-AGG-ID: yfE7vjEEMOet8mUHZjaWCQ_1797686301
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 4F223195609D
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 13:18:21 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 9B1A9195609D; Sat, 19 Dec 2026 13:18:20 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 19 Dec 2026 17:17:46 +0400
Subject: [PATCH 11/23] ui/vdagent: avoid self-reconnect on serial reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-vdagent-v1-11-16c0418cff2d@redhat.com>
References: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
In-Reply-To: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2450;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=ePcA+7jPyaMiRSXHaM/nEVJLtzeZbj4YjLPhC7CJqPA=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJoP3Tnd0my0ZfyJWMq7rkZQijiQSZ5TX8pHLD
 d6syddE+mOJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayaD9wAKCRDa6OEJdZac
 5SuCD/0Y3jmEAlM0NnGE5O8AUWByYZaAUXeKb0V13EgOmn/JytJbomdAU9VQFpmeOtCne5zozXM
 dknk8Z/iSMbDmtnwS7gmsE/WDu6ssiTeUKqCj3yrqvScOx4qIsonGRD1e+QuTm3UO3gujFsROsg
 ICCahYAxrTPhTHYEsIXvP6jeiHo8HJzA2U3BXwiuvYijA21UMPMkHS6IxaHsNkeqAgZB+AdjrLr
 vAWZ6JFq7lKRwmL9XhE0jq2LrdIXgwE1pBjJXXfDSoAk/1WRJZS9lA4aOUgu+P0Mq8KfxnoZ0CT
 Vp4Pjxp63oHhQzdD8tqnw/jAb9vi2Py95XxTKQZgieh/bnAQ6bSVjcyH4FSphTA893oxhFjlcTk
 dIaOqgVDyRL+9lgBwrjmmak9ObpXhH+2OsvHpxpaOB3uj2iKjEc7ojeCDtR3HdxLAmUzLkAxO19
 P6WfF9B3YEmlS4Cdpu/RiIwWcj1u0V3xGcV7LsXo2MASyCimAYvq9dxTCh1OHRVtnTQA27Uk0Hv
 PNMxfky+id03bicRLtwgoHVDtuz2qYNDXZjbGkj38/Y8hyVbImlFg79AsJiNkV3PVdLmHlinyAV
 4KhMQBMZw3ZWIAkiEkXbV+f9u5f3oIpz2o6BnjTLHZbOnuiYAqfxhk1v+ibzovRECADYmRXI1J6
 9NA21X6WhPRi7Dw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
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

vdagent_clipboard_reset_serial() emits CHR_EVENT_CLOSED so that the
guest agent reconnects and resyncs the clipboard serials. This is
intentional when a UI client reconnects or the agent restarts.

63a5d4de5893 called qemu_clipboard_reset_serial() from the capability
handler, but only while the clipboard peer was not registered yet.
f626116f9897 removed that guard, so a guest announcing its capabilities
again while connected now resets the serials with its own peer
registered. vdagent is notified as well and disconnects the agent that
just announced its capabilities. 4be62d311791 only avoided this for
agents without VD_AGENT_CAP_CLIPBOARD_GRAB_SERIAL.

Keep resetting the serial for the other peers, but skip the reconnect
when the reset comes from vdagent itself. Resets triggered by GTK, dbus
or VNC still reconnect the agent.

Fixes: f626116f9897 ("ui/vdagent: factor out clipboard peer registration")
AI-used-for: code
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 ui/vdagent.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/ui/vdagent.c b/ui/vdagent.c
index b37775e90cef..82acf27b91c0 100644
--- a/ui/vdagent.c
+++ b/ui/vdagent.c
@@ -63,6 +63,7 @@ struct VDAgentChardev {
     QemuClipboardPeer cbpeer;
     uint32_t last_serial[QEMU_CLIPBOARD_SELECTION__COUNT];
     uint32_t cbpending[QEMU_CLIPBOARD_SELECTION__COUNT];
+    bool resetting_serial;
 };
 typedef struct VDAgentChardev VDAgentChardev;
 
@@ -464,6 +465,10 @@ static void vdagent_clipboard_reset_serial(VDAgentChardev *vd)
     if (!have_clipboard_serial(vd)) {
         return;
     }
+    if (vd->resetting_serial) {
+        /* triggered by our own capability announcement, stay connected */
+        return;
+    }
     /* reopen the agent connection to reset the serial state */
     qemu_chr_be_event(chr, CHR_EVENT_CLOSED);
     /* OPENED again after the guest disconnected, see set_fe_open */
@@ -738,7 +743,9 @@ static void vdagent_chr_recv_caps(VDAgentChardev *vd, VDAgentMessage *msg)
     memset(vd->last_serial, 0, sizeof(vd->last_serial));
 
     if (have_clipboard(vd)) {
+        vd->resetting_serial = true;
         qemu_clipboard_reset_serial();
+        vd->resetting_serial = false;
         vdagent_clipboard_peer_register(vd);
     } else if (vd->cbpeer.notifier.notify) {
         qemu_clipboard_peer_unregister(&vd->cbpeer);

-- 
2.56.1.663.g77904e546de3


