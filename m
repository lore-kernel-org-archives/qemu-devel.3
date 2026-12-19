Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2527A606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WsbHO+dE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeuKb-0001AY-69; Sat, 19 Dec 2026 08:18:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKO-00018d-OR
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:26 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKM-0001Bt-AF
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797686301;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=IcuAyPn+Hbcxhv58/RXyUrOeh2QFxTMRib56I8gE0OY=;
 b=WsbHO+dEunWfMuPHg/dmMyuORbvRhneiAtb87q1Rr0x0jVTTVSpjWeiYIbMkVWoX88SAfI
 BSj5h/B+tCjz6aSRDaOo1wwoAwPQZa+QUVqt9HEViFmjshOXmU9ukwthDiDrm0/YnQtVx9
 kEBKNNTLQH2k5mRD4/ovXNLcSG5FZH4=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-325-ROiIx72dNpC8oeU1tzpYBw-1; Sat,
 19 Dec 2026 13:18:19 +0000
X-MC-Unique: ROiIx72dNpC8oeU1tzpYBw-1
X-Mimecast-MFC-AGG-ID: ROiIx72dNpC8oeU1tzpYBw_1797686298
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 9C99119560A2
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 13:18:18 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id D35901956086; Sat, 19 Dec 2026 13:18:17 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 19 Dec 2026 17:17:45 +0400
Subject: [PATCH 10/23] ui/vdagent: drop stale handlers on capability
 re-announcement
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-vdagent-v1-10-16c0418cff2d@redhat.com>
References: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
In-Reply-To: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2196;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=uNx87SqF8L/arsrBsdSY3MhkfzzNczl1x5wbIzXD8bw=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJoP34uuPzXDEhm82AuaR4U3s+zTN8/DVVkq1C
 6A1l2RQJCaJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayaD9wAKCRDa6OEJdZac
 5cbAD/9BmpFPNWDT9l5OZ8G7YxVZzrDk+eV4LmxkEPjaeUIN6ZqcnIkgoDoDgtC8SZEz52AlKPs
 bSFdedQTd6JjRNPdJJ7ItP1Um7Ktrydyy2Qssz2cVX8wq9rG9Gg3Ntql90iRdPCRwbCtB7gs/td
 3CHy+j2Zv9yLX7k59RowHPEnkgrdWhXNLaSYWEuMe30GY0s6buSP299irURoN1nrlp/KewZScSB
 LMeL+Y8tlPnx8BPVZqhVrFy2vw/lThmn3Tzpqzoxv122cQxNSby0n3u3Hh+YEsRaPzSkMnMvE2w
 83bDEgEQ4aFsQn4jduq5crirR7xcztS/bp1krDuTMwdLJkmpNdbxDnsyz7DdSkn008rnxFBzvrs
 fsIrUkgz6gKe5gDfKc87Lm4GiYYMOFdwuSqWTyynW9tYeD7iAJqzKf6W3gn/0Dno2Wvg2MoQFK5
 QjumZZVh32gJ213Qcs8v9TpltqfE8zhx8hC/Ytl7yvT389o7RdIBo5mFFw6Y2k+YeOOjeq3ZbDi
 PUAYbTVVLGAXJ88SNzy84gnRMlLjMTITaaVNPIJQ1nCpIUVujvBpbLs6tcLStuop/ADzvHP+1rp
 8nmwDTDc8tBS0Xvb4rkKpi65RRqbk8MnnFYcKEK4FL3SlT8Qw5LIdFdt5+ePjj+M1nfmfPIdb0E
 6sJYziCobUYd6WQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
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

vdagent_chr_recv_caps() only enables the mouse input handler and the
clipboard peer. A guest may announce its capabilities again and drop
VD_AGENT_CAP_MOUSE_STATE or VD_AGENT_CAP_CLIPBOARD_BY_DEMAND; the
handler and the peer then stay active, so QEMU keeps consuming input
and sending clipboard messages to a guest that no longer supports them.

Deactivate the mouse handler and unregister the clipboard peer when the
new capabilities drop them.

Fixes: 56081919801f ("ui/vdagent: add mouse support")
Fixes: de74a22cc82d ("ui/vdagent: core infrastructure")
AI-used-for: code
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 ui/vdagent.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/ui/vdagent.c b/ui/vdagent.c
index f205f5f42cbf..b37775e90cef 100644
--- a/ui/vdagent.c
+++ b/ui/vdagent.c
@@ -709,6 +709,7 @@ static void vdagent_clipboard_peer_register(VDAgentChardev *vd)
 static void vdagent_chr_recv_caps(VDAgentChardev *vd, VDAgentMessage *msg)
 {
     VDAgentAnnounceCapabilities *caps = (void *)msg->data;
+    bool had_mouse = have_mouse(vd);
     int i;
 
     if (msg->size < (sizeof(VDAgentAnnounceCapabilities) +
@@ -726,8 +727,12 @@ static void vdagent_chr_recv_caps(VDAgentChardev *vd, VDAgentMessage *msg)
     if (caps->request) {
         vdagent_send_caps(vd, false);
     }
-    if (have_mouse(vd) && vd->mouse_hs) {
-        qemu_input_handler_activate(vd->mouse_hs);
+    if (have_mouse(vd)) {
+        if (vd->mouse_hs) {
+            qemu_input_handler_activate(vd->mouse_hs);
+        }
+    } else if (had_mouse && vd->mouse_hs) {
+        qemu_input_handler_deactivate(vd->mouse_hs);
     }
 
     memset(vd->last_serial, 0, sizeof(vd->last_serial));
@@ -735,6 +740,9 @@ static void vdagent_chr_recv_caps(VDAgentChardev *vd, VDAgentMessage *msg)
     if (have_clipboard(vd)) {
         qemu_clipboard_reset_serial();
         vdagent_clipboard_peer_register(vd);
+    } else if (vd->cbpeer.notifier.notify) {
+        qemu_clipboard_peer_unregister(&vd->cbpeer);
+        memset(&vd->cbpeer, 0, sizeof(vd->cbpeer));
     }
 }
 

-- 
2.56.1.663.g77904e546de3


