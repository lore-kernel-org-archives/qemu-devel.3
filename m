Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 358BC606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=K+RC0ehl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeuL4-0001vm-P2; Sat, 19 Dec 2026 08:19:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuL2-0001lt-Mr
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:19:04 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuL0-0004SG-AT
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:19:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797686341;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=L69hSjq9ptI0gRxpul7eVWf9v3jmechByauOVGMXfjM=;
 b=K+RC0ehlU4SYVNd0Pn5A23UMARS3HDMHNdY9hbWTVw3fgf/tz6mD92vConRbja+ov4Qi+q
 UQS4GOVrDeot73bID1oafyrbNzHYc4KvpELMzb6X7qLHNMyhNZzzccTqAtHn9UV1sKpE31
 FDyX0NMO497PjUyWmQ2XFxRjr7p2slw=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-98-jst2hZcROcKlsdJsoAkVnQ-1; Sat,
 19 Dec 2026 13:18:59 +0000
X-MC-Unique: jst2hZcROcKlsdJsoAkVnQ-1
X-Mimecast-MFC-AGG-ID: jst2hZcROcKlsdJsoAkVnQ_1797686338
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 5F6B1180047A
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 13:18:58 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 6A4661956086; Sat, 19 Dec 2026 13:18:57 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 19 Dec 2026 17:17:58 +0400
Subject: [PATCH 23/23] ui/vdagent: accept guest clipboard data up to
 max-clipboard
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-vdagent-v1-23-16c0418cff2d@redhat.com>
References: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
In-Reply-To: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=6355;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=5S4u0HQHDTLivU7ztGajJW0IH31t9cWUxcOBl4YPDuA=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJoP4STg/fxTQah3N79XUrUchX1F5WnvVcLwIM
 cwbnwkfS/qJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayaD+AAKCRDa6OEJdZac
 5bCuD/0Z2st4if9Op/j8iWvHjLRpZJrSiacwsvYBGnDrhAIIxI9W2ndobZK9iuhu/ByAenS7JAJ
 zJXGaaB47KCeo6caOvh8+ubMRLwNQpv/byuNEbfiHuNjFd+jT/MmTpbxvNPN28mKr3DHEuxCJ7T
 A7op8l4XhBGtWSUljzF9lWm+sdS10RDp0QiN3MdQfxxgDGEs1SVoUywElrnPJRbOjLwdVkj+y76
 Bfe/YGwbNfVpXyerEyFVk7Zs9Sn8i0szYDy4+40PBpiIk692xBNUJuGNOTDAbEUnGViUtwSnhhI
 Rh+pd5EcpK6FwSZ2QjvrLW1cppkjRODFjD8IEem/zHFkjJwfa4fQN3uRbv0d0JNTZy4ysmb4D9U
 xpnGVHXDwBY68eLdfKM6Rw7EehoMjLXD1b6JGNoUsrTx068ExjxXbOsZn8/lL8YhA3eEERoupBq
 o6hSx92hJS4+2v/5D8pHcxExHGhwUv/TxhzPVZvdyveIQo1nreikCDf2mWci+5QKgkUSsQ0mjEX
 sOn1jDNtSTZiRior9dA332dZnTHtxXAmcGyDsMOxKVRkwflwZ35nloq57OVKDvPHZt/HcBZf8oE
 8tw6WqR+RwQN0QzDV9SRaRJ43V5H2NAyIFFocDiDgPpaHU04E0DWmyDiG3Cux3G0KnZQRKE1CdT
 klNO5ajPYaVynFA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.272,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the max-clipboard option as the receive limit for VD_AGENT_CLIPBOARD
messages when the clipboard is enabled, other messages keep the 1 MiB
limit. A larger message used to reset the connection.

The chunk size check has to be relaxed too: spice-vdagent sends a
clipboard message as a single virtio chunk instead of splitting it in
VD_AGENT_MAX_DATA_SIZE chunks, so a larger chunk was rejected before the
message size check could apply. Bound the chunk by the largest accepted
message, and warn once that the agent should split its messages.

Agents announcing VD_AGENT_CAP_MAX_CLIPBOARD are told the limit, and the
Linux and Windows agents then reply with empty data instead of sending a
larger clipboard. An agent without the capability still gets the
connection reset.

AI-used-for: code
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 ui/vdagent.c | 62 +++++++++++++++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 53 insertions(+), 9 deletions(-)

diff --git a/ui/vdagent.c b/ui/vdagent.c
index 3428e87fd87f..ebb99c1e7706 100644
--- a/ui/vdagent.c
+++ b/ui/vdagent.c
@@ -52,6 +52,7 @@ struct VDAgentChardev {
     GByteArray *outbuf;
     uint32_t outoff; /* bytes of outbuf already written */
     bool protocol_error;
+    bool chunk_warned;
     QEMUBH *protocol_error_bh;
     VMChangeStateEntry *vmse;
 
@@ -407,6 +408,18 @@ static void vdagent_send_clipboard_grab(VDAgentChardev *vd,
     vdagent_send_msg(vd, msg);
 }
 
+static void vdagent_send_max_clipboard(VDAgentChardev *vd)
+{
+    g_autofree VDAgentMessage *msg = g_malloc0(sizeof(VDAgentMessage) +
+                                               sizeof(VDAgentMaxClipboard));
+    VDAgentMaxClipboard *max = (void *)msg->data;
+
+    max->max = vd->max_clipboard;
+    msg->size = sizeof(VDAgentMaxClipboard);
+    msg->type = VD_AGENT_MAX_CLIPBOARD;
+    vdagent_send_msg(vd, msg);
+}
+
 static void vdagent_send_clipboard_release(VDAgentChardev *vd,
                                            QemuClipboardInfo *info)
 {
@@ -834,6 +847,9 @@ static void vdagent_chr_recv_caps(VDAgentChardev *vd, VDAgentMessage *msg)
         vd->resetting_serial = true;
         qemu_clipboard_reset_serial();
         vd->resetting_serial = false;
+        if (vd->caps & (1 << VD_AGENT_CAP_MAX_CLIPBOARD)) {
+            vdagent_send_max_clipboard(vd);
+        }
     }
     vdagent_update_clipboard_peer(vd);
 }
@@ -872,7 +888,7 @@ static bool vdagent_chr_recv_chunk(VDAgentChardev *vd)
     VDAgentMessage *msg = (void *)vd->msgbuf;
 
     if (!vd->xsize) {
-        uint64_t msgsize;
+        uint64_t msgsize, limit;
 
         if (vd->msgsize < sizeof(*msg)) {
             error_report("%s: message too small: %u < %zu", __func__,
@@ -880,10 +896,13 @@ static bool vdagent_chr_recv_chunk(VDAgentChardev *vd)
             return true;
         }
         msgsize = (uint64_t)msg->size + sizeof(*msg);
-        if (msgsize > VDAGENT_BUFFER_LIMIT) {
-            error_report("%s: message too large: %" PRIu64 " > %u",
-                         __func__, msgsize,
-                         (uint32_t)VDAGENT_BUFFER_LIMIT);
+        limit = VDAGENT_BUFFER_LIMIT;
+        if (msg->type == VD_AGENT_CLIPBOARD && have_clipboard(vd)) {
+            limit = vdagent_clipboard_msg_limit(vd);
+        }
+        if (msgsize > limit) {
+            error_report("%s: message too large: %" PRIu64 " > %" PRIu64,
+                         __func__, msgsize, limit);
             return false;
         }
         if (vd->msgsize == msgsize) {
@@ -951,10 +970,27 @@ static void vdagent_protocol_error(VDAgentChardev *vd)
     qemu_bh_schedule(vd->protocol_error_bh);
 }
 
+/*
+ * The protocol asks messages to be split in VD_AGENT_MAX_DATA_SIZE chunks,
+ * and spice-vdagent does not split clipboard data: it sends the whole
+ * message as a single chunk. The chunk header comes before the message
+ * type, so the only bound available here is the largest message accepted
+ * when the clipboard is enabled.
+ */
+static uint64_t vdagent_chunk_limit(VDAgentChardev *vd)
+{
+    if (have_clipboard(vd)) {
+        return MAX((uint64_t)VDAGENT_BUFFER_LIMIT,
+                   vdagent_clipboard_msg_limit(vd));
+    }
+    return VDAGENT_BUFFER_LIMIT;
+}
+
 static int vdagent_chr_write(Chardev *chr, const uint8_t *buf, int len)
 {
     VDAgentChardev *vd = QEMU_VDAGENT_CHARDEV(chr);
     uint32_t copy, ret = len;
+    uint64_t limit;
 
     if (vd->protocol_error) {
         return len;
@@ -975,12 +1011,20 @@ static int vdagent_chr_write(Chardev *chr, const uint8_t *buf, int len)
             }
 
             assert(vd->msgbuf == NULL);
-            if (vd->chunk.size > VDAGENT_BUFFER_LIMIT) {
-                error_report("%s: chunk too large: %u > %u", __func__,
-                             vd->chunk.size, (uint32_t)VDAGENT_BUFFER_LIMIT);
+            limit = vdagent_chunk_limit(vd);
+            if (vd->chunk.size > limit) {
+                error_report("%s: chunk too large: %u > %" PRIu64,
+                             __func__, vd->chunk.size, limit);
                 vdagent_protocol_error(vd);
                 break;
             }
+            if (!vd->chunk_warned && vd->chunk.size > VDAGENT_BUFFER_LIMIT) {
+                vd->chunk_warned = true;
+                error_report("%s: guest agent sent a single %u byte chunk, "
+                             "messages should be split in %u byte chunks",
+                             __func__, vd->chunk.size,
+                             VD_AGENT_MAX_DATA_SIZE);
+            }
             /* NULL for an empty chunk */
             vd->msgbuf = g_malloc0(vd->chunk.size);
         }
@@ -1142,7 +1186,7 @@ static int post_load(void *opaque, int version_id)
     if (vd->chunksize > sizeof(vd->chunk) ||
         (vd->chunksize < sizeof(vd->chunk) && vd->msgsize) ||
         (vd->chunksize == sizeof(vd->chunk) &&
-         (vd->chunk.size > VDAGENT_BUFFER_LIMIT ||
+         (vd->chunk.size > vdagent_chunk_limit(vd) ||
           vd->msgsize > vd->chunk.size))) {
         error_report("%s: invalid chunk state: chunksize=%u size=%u "
                      "msgsize=%u", __func__, vd->chunksize,

-- 
2.56.1.663.g77904e546de3


