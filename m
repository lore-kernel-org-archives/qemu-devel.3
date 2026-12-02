Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493F4606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:41:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a4TZe/Hj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYjdp-0007b2-Nd; Wed, 02 Dec 2026 07:41:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xYjdY-0007Ye-SQ
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:40:46 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xYjdT-0002I1-KK
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:40:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796215235;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=O7RSXoSE8sY6N2obcho8WVwuJPNhVg+R9UwyTRTZrp4=;
 b=a4TZe/Hjawfi8L/ssMrBM7Nk/Zt/7R4I6Bp6ojgLBH3EqxsgaK+Z4AGxBk9sfKReAUiiY6
 gLV6wcoeFI4X2IxrwfjRk5HV/FWHrMGwSc7u4YvpmKWKiQEglyylbPywhSdXBSFyxlGRKs
 a5p1ZEMvEhUzzUQr/+9fCs/winrGWEA=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-132-8GaB5bPfOFO5rhY-cf-EnA-1; Wed,
 2 Dec 2026 12:40:32 +0000
X-MC-Unique: 8GaB5bPfOFO5rhY-cf-EnA-1
X-Mimecast-MFC-AGG-ID: 8GaB5bPfOFO5rhY-cf-EnA_1796215231
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A50881830364
 for <qemu-devel@nongnu.org>; Wed,  2 Dec 2026 12:40:31 +0000 (UTC)
Received: from berrange.csb (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 63CC91977592; Wed,  2 Dec 2026 12:40:30 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: Eric Blake <eblake@redhat.com>, marcandre.lureau@redhat.com,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH for-11.2 v2] io: fix EOF check in websocket decoding code
Date: Wed,  2 Dec 2026 12:40:29 +0000
Message-ID: <20261202124029.3452169-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

qio_channel_websock_read_wire() will only mark the channel as
having hit EOF if the underlying channel reports EOF, and there
is no encoded data pending.

This is incorrect behaviour because 'encinput' may contain
cached data from a previous read off the wire, which is none the
less too short to allow a new websocket frame to be decoded
into 'rawinput'.

In this situation, if there is a watch on G_IO_IN, the code will
busy-wait repeatedly getting EOF from the underlying channel but
not reporting EOF upwards due to undecoded 'encinput'

To correctly handle this, when seeing EOF from the underlying
stream, only bubble it upwards if we failed to decode any
additional frames.

Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/5030
Fixes: CVE-2026-141286
Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 io/channel-websock.c | 50 +++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 45 insertions(+), 5 deletions(-)

diff --git a/io/channel-websock.c b/io/channel-websock.c
index 646cd45be2a..5f672c5899c 100644
--- a/io/channel-websock.c
+++ b/io/channel-websock.c
@@ -965,10 +965,28 @@ static void qio_channel_websock_finalize(Object *obj)
 }
 
 
+/*
+ * Called when either:
+ *   - rawinput is empty and an read operation wants
+ *     to decode more data
+ *   - something has a watch on G_IO_IN and wants
+ *     to know if decoded data is available
+ *
+ * At start of the call encinput may contain data
+ * previously read off the wire during the handshake
+ * that can be immediately decoded without reading
+ * more data, or incomplete frames that could not
+ * be decoded by a previous call.
+ *
+ * Returns: 1 if bytes were read, 0 on eof, -1 on error,
+ *   QIO_CHANNEL_ERR_BLOCK on blocking
+ */
 static ssize_t qio_channel_websock_read_wire(QIOChannelWebsock *ioc,
                                              Error **errp)
 {
+    ssize_t avail;
     ssize_t ret;
+    bool eof = false;
 
     if (ioc->encinput.offset < 4096 &&
         ioc->rawinput.offset < QIO_CHANNEL_WEBSOCK_MAX_BUFFER) {
@@ -980,29 +998,51 @@ static ssize_t qio_channel_websock_read_wire(QIOChannelWebsock *ioc,
                                ioc->encinput.offset,
                                want,
                                errp);
-        if (ret < 0) {
+        if (ret == -1) {
             return ret;
         }
-        if (ret == 0 && ioc->encinput.offset == 0) {
-            ioc->io_eof = TRUE;
-            return 0;
+        if (ret == 0) {
+            eof = true;
+        }
+        if (ret != QIO_CHANNEL_ERR_BLOCK) {
+            ioc->encinput.offset += ret;
         }
-        ioc->encinput.offset += ret;
     }
 
+    avail = ioc->rawinput.offset;
     while (ioc->encinput.offset != 0) {
         if (ioc->payload_remain == 0) {
             ret = qio_channel_websock_decode_header(ioc, errp);
+            if (ret == QIO_CHANNEL_ERR_BLOCK) {
+                break;
+            }
             if (ret < 0) {
                 return ret;
             }
         }
 
         ret = qio_channel_websock_decode_payload(ioc, errp);
+        if (ret == QIO_CHANNEL_ERR_BLOCK) {
+            break;
+        }
         if (ret < 0) {
             return ret;
         }
     }
+
+    /*
+     * If we didn't make progress, then we either have
+     * to report EOF, or indicate the read would block
+     */
+    if (ioc->rawinput.offset == avail) {
+        if (eof) {
+            ioc->io_eof = TRUE;
+            return 0;
+        } else {
+            return QIO_CHANNEL_ERR_BLOCK;
+        }
+    }
+
     return 1;
 }
 
-- 
2.56.1


