Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2ABE606A332
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A1kbufiI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeuKG-000171-VE; Sat, 19 Dec 2026 08:18:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuK2-00014t-Um
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuK0-0008JL-EC
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797686279;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=FJiaBW13h6pzim/yHBR/fmz2ion8fKN5LeeSUVHV1r4=;
 b=A1kbufiImgav367tlg3ELE8oA1eGAQ39UIC81MnamSx2SyGivqgQNiwXD4+CImnWyUHeco
 1ux+BPf8vSdmo/QuyG7QKztbVeU8Y4GzsbKs6MtKlzjMmELHcIcgcwTIviGSKCaqui9eRm
 7d9QMfg+Ccs+EIVFcYusrgn4UJBqS4c=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-264-jdQRPzaTOK6SMTTd78GnpQ-1; Sat,
 19 Dec 2026 13:17:57 +0000
X-MC-Unique: jdQRPzaTOK6SMTTd78GnpQ-1
X-Mimecast-MFC-AGG-ID: jdQRPzaTOK6SMTTd78GnpQ_1797686276
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A94E3195608F; Sat, 19 Dec 2026 13:17:56 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id D931D1956086; Sat, 19 Dec 2026 13:17:55 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 19 Dec 2026 17:17:38 +0400
Subject: [PATCH 03/23] ui/vnc-clipboard: clear stale info when its owner
 unregisters
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-vdagent-v1-3-16c0418cff2d@redhat.com>
References: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
In-Reply-To: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Dr Philip O'Malley <pomalley@aware-soft.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1944;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=FcNte7MzwK+FFrNgRScpY1a+d6AaJSaTrTeRcjfcG8w=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJoP2jn2wl0Dxr5sYLda7eKH4DK38SdMU61YPX
 025vFlRwUOJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayaD9gAKCRDa6OEJdZac
 5Z3BD/9KsPFrW0jTJ8DtKGviY11JUK446pNOOFSs7z03jXee6fqYIrv1FILGUQOuKtAA9nIRn7Q
 Vz/3QP9tstrhVGytvtVaij7/Z3/WRyuWWbb3JKrHYGmu9vTj7zYyqhbMIBoxcLNnecItTVN92lB
 ORkz/vnfxXhq+WEGtZ6DHvpwK08/eej0p3xJaoeDlwJ4ZRMLoyx5X+jigb7H6J7lXCY73gkpllA
 HO73NGbf41i3VBbn82ZDBvu3MUsb3v9WkgEKKyx57A1hNAk2FiUFeekPLD15fZtdq9qLQS0HkSn
 GKCKHR4apyFVDUNBZGuIhQe5yMXxfx2nLcHahSyO6ZCKJk/LuH7RilcKwCTnogQxIQD9YgPY2MX
 GavsMqOXZLWk9t9Pns3uUCDF1G1J6IjbX29cii1uoh7OV1ZyNYIa9zG9ndzImrofEUm/rEnV3CN
 QMxGo2MALGOenTu/HK0gcOaLqtsNz7tHz/1usTIpHCPY3sYvHO09/jlIjI7uCLs+gEva24iwrtC
 fvCTanPMKkcZ/quXMUL8pKfvAFcFtyqLfX/xzzUbQEy3JuiCu9t/5rGsd0e9qqX7Ojs0XchBa2f
 jGweICNgxWWf9s8UQWM6jS/7Ojooa80ncvCsJDkRU2YHRO3eYYZ1rMPCI8Qa05AWUYLHRN/GMAJ
 o6w5pKZ4xjAN5yg==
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Clipboard updates are deferred while the VM is not running. If the peer
owning the clipboard unregisters in that state, its release is not
relayed, but peers still receive the unregister notification. Another
VNC client can then keep a reference to a QemuClipboardInfo whose owner
is a freed VncState, and dereference it when the client requests the
clipboard.

Drop the cached info when its owner unregisters. The notification is
delivered in every run state, so this also covers the shutdown and
migration states where updates are not sent.

Fixes: CVE-2026-154336
Fixes: c967ff606b99 ("ui/clipboard: delay clipboard update when not running")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5194
Reported-by: Dr Philip O'Malley <pomalley@aware-soft.com>
AI-used-for: code
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 ui/vnc-clipboard.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/ui/vnc-clipboard.c b/ui/vnc-clipboard.c
index 7c5bd94cb62d..bf9f71ee4f2c 100644
--- a/ui/vnc-clipboard.c
+++ b/ui/vnc-clipboard.c
@@ -263,6 +263,17 @@ static void vnc_clipboard_notify(Notifier *notifier, void *data)
         /* ignore */
         return;
     case QEMU_CLIPBOARD_PEER_UPDATE:
+        if (!notify->peer_update.registered &&
+            vs->cbinfo && vs->cbinfo->owner == notify->peer_update.peer) {
+            /*
+             * The owner is going away. Clipboard updates are deferred
+             * while the VM is not running, so we may still hold the
+             * last info without having been notified about its release.
+             */
+            g_clear_pointer(&vs->cbinfo, qemu_clipboard_info_unref);
+            vs->cbpending = 0;
+        }
+
         /* only guest side peers affect the status we relay to the client */
         if (!notify->peer_update.peer->guest) {
             return;

-- 
2.56.1.663.g77904e546de3


