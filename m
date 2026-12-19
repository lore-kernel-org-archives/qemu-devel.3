Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41DA2606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OebZdnnm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeuKC-00015z-MN; Sat, 19 Dec 2026 08:18:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuK6-000155-CU
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuK4-0008Jb-4C
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797686283;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=4T/+XQqWA4HKpdf2Rk2G2mIZ6my81vrRP5eK1f/F94E=;
 b=OebZdnnmzEpy83pVqIIxAvkyEAUF7fZz7nbSZ1RgOcFjgsGCGrT5nTo8DIDWKxoHJzL/MC
 mt8haEMyD60T/yuvlmu8iSbzvP4kyR54/bu0hcd61DUWqTj23OzP5v6Y8w7Zlg09IvVAoU
 3HEIXe5u3Ld+QiW/Suu3JOvQ9zeAnME=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-450-lJ1KMbB4NTub9LLj3xfVEw-1; Sat,
 19 Dec 2026 13:18:01 +0000
X-MC-Unique: lJ1KMbB4NTub9LLj3xfVEw-1
X-Mimecast-MFC-AGG-ID: lJ1KMbB4NTub9LLj3xfVEw_1797686280
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id E7D7D195608E; Sat, 19 Dec 2026 13:17:59 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 0222D18001FD; Sat, 19 Dec 2026 13:17:58 +0000 (UTC)
From: marcandre.lureau@redhat.com
Date: Sat, 19 Dec 2026 17:17:39 +0400
Subject: [PATCH 04/23] ui/vnc: unref clipboard info on disconnect
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-vdagent-v1-4-16c0418cff2d@redhat.com>
References: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
In-Reply-To: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Fiona Ebner <f.ebner@proxmox.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1922;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=e2pkhQYOqW4L81l6xkLqCD9EOEpzs6DauwGpC0fdVoA=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJoP2Llc3ejWG1Q2xXqxwA7t5YHou0Ai32pXiF
 TZPKllJz+yJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayaD9gAKCRDa6OEJdZac
 5T/ED/9fjDMuqE+uny/EuIupNGEBUJOB5tczgeosXdGd1OtFSLeKp57q1UFffIIKKHwQxPyksVp
 gV2GoZuaaoTBFuvninjkieGzlXekm0aPE3hRTYvmFrFFuj++2IdJLAvxz+q0olZ45onkssc9Z/z
 95qqHJ71ldmJA8K3ose62HRLe1A5+r/IltgLc2jwi6pTQXTcKY88Vhh+hgDCNxxuXskybVciOV1
 vZbJX+FtZBPMMc1ush0Rjwhv8KzSHwQaBrq/hWdg68JBDX40SLDSuD0zPiLsfAOZVjH3jnvG1X1
 +NFO0hRoO0CqnbleNoukk1vOtc/+XFBmBNOVfqyfvgKJmGvmlJwylESapbMolqKvt71NYLBT/sk
 NwUijaGDxyWzTno+1lU+gTRvi0tVmuFR+ALRi1I0ZA0dJ50U27AsgKtlc5nN9VVzTkEtd5CsYC+
 S7wvyy7GcSehRXq/iSbf1Muhtb6w/kyxio70/pxW/BWwr691XbuT/HC/rr67l+W/QeABiQ6MMEP
 Vy2+x48FXiypg3mfPNJ11FYCkfQnIyR1r8EpghH/4PDlLJDmclhN/TztAMKsFHn/iuvs5U+7oqj
 is1gupkvlT/MDFMJeQ2mGubZ+qqa5Mx4DleGJVQjDNdg2zidshjRRDxq1xs1R521Q8i/hZnusrc
 QNxxXYjX8GrY6Xg==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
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

From: Fiona Ebner <f.ebner@proxmox.com>

The only place where vs->cbinfo is assigned is in
vnc_clipboard_update_info() and there, a reference to the info is
taken. That reference is only dropped before a subsequent assignment,
it also needs to happen during disconnect when the VncState is freed.

Signed-off-by: Fiona Ebner <f.ebner@proxmox.com>
Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 ui/vnc-clipboard.c | 6 ++++++
 ui/vnc.c           | 2 +-
 ui/vnc.h           | 1 +
 3 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/ui/vnc-clipboard.c b/ui/vnc-clipboard.c
index bf9f71ee4f2c..7231e99f067e 100644
--- a/ui/vnc-clipboard.c
+++ b/ui/vnc-clipboard.c
@@ -378,6 +378,12 @@ void vnc_clipboard_peer_register(VncState *vs)
     }
 }
 
+void vnc_clipboard_peer_unregister(VncState *vs)
+{
+    qemu_clipboard_peer_unregister(&vs->cbpeer);
+    g_clear_pointer(&vs->cbinfo, qemu_clipboard_info_unref);
+}
+
 void vnc_server_cut_text_caps(VncState *vs)
 {
     uint32_t caps[2];
diff --git a/ui/vnc.c b/ui/vnc.c
index 10acb3e1e64b..ee99430d72af 100644
--- a/ui/vnc.c
+++ b/ui/vnc.c
@@ -1342,7 +1342,7 @@ static void vnc_disconnect_finish(VncState *vs)
     vnc_unlock_output(vs);
 
     if (vs->cbpeer.notifier.notify) {
-        qemu_clipboard_peer_unregister(&vs->cbpeer);
+        vnc_clipboard_peer_unregister(vs);
     }
 
     qemu_mutex_destroy(&vs->output_mutex);
diff --git a/ui/vnc.h b/ui/vnc.h
index 8eae550c96d6..cf1f74c19305 100644
--- a/ui/vnc.h
+++ b/ui/vnc.h
@@ -644,6 +644,7 @@ void vnc_zrle_clear(VncWorker *worker);
 
 /* vnc-clipboard.c */
 void vnc_clipboard_peer_register(VncState *vs);
+void vnc_clipboard_peer_unregister(VncState *vs);
 void vnc_clipboard_availability_send(VncState *vs, bool available);
 void vnc_server_cut_text_caps(VncState *vs);
 void vnc_client_cut_text(VncState *vs, size_t len, uint8_t *text);

-- 
2.56.1.663.g77904e546de3


