Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA9F5606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=enGBfCiZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeuL1-0001g0-So; Sat, 19 Dec 2026 08:19:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKz-0001U0-6N
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:19:01 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKw-00045U-VO
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:19:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797686338;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=NnKkWXp85u1fb1yj38C7axi4d4Fj5bOSJCi0bwDGLjE=;
 b=enGBfCiZO0PW/T419iQCZaqKgOFdkB8Lbxmtb/if7k0tx/5TkkAS4WZjLPoEHarewqSFN0
 vEzkZAnVIEfE+1N5ecfO9FgEOluGhnjBSnN8JqMT+UN+4PwoNsnx623CELOJfI8Q3zCG70
 LXI4ibZdo0W/pPBeCtOy7kV59BMdMV4=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-671-5M51All2O0mJ0lNzdo0rWA-1; Sat,
 19 Dec 2026 13:18:56 +0000
X-MC-Unique: 5M51All2O0mJ0lNzdo0rWA-1
X-Mimecast-MFC-AGG-ID: 5M51All2O0mJ0lNzdo0rWA_1797686335
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 4E82519560AA
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 13:18:55 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 3796330000E7; Sat, 19 Dec 2026 13:18:53 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 19 Dec 2026 17:17:57 +0400
Subject: [PATCH 22/23] ui/vdagent: add max-clipboard option
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-vdagent-v1-22-16c0418cff2d@redhat.com>
References: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
In-Reply-To: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Eric Blake <eblake@redhat.com>, 
 Markus Armbruster <armbru@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=6724;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=5JVP3modnty1VHsLsW/XO7GHR2+Hj+mFonFMCs1FjBA=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJoP4EHs6OnJsYghK+6hi7+ky8JxmaCNxP4jAt
 whTiy3boy6JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayaD+AAKCRDa6OEJdZac
 5Y7eD/oChA/Wik8B39+/x1O5X8WcIX7Uy0lvhwh4YF/2DiV8xavqsoSSoLrcOQBtfHgwygRgIRy
 fPNRiw1Yn4ARlaGw8Y/eldh/VBUzbBjqZKIJbIArjYWyfWp7pcosiBjoq8H33+g6aDh9jFGfzWE
 /e5e0giUtL5opQWyuJb2tLJ1uCICPrjTKVAluilVyhfdtm+lx7iv4veTsuRfJgez/GGMjsO9U8G
 wMZGzHx6XPiTwj2CMkWtXKWuObP3A6oqcB/Sowu60V81WyevbHlDjB9bQvDGO+rU5Ib4U1neXn+
 Nds4VDGnaVp1YT3zMp5oE5EOSV9UhaUqiG62ksBI8OA1dO2lznmxn/Gqmnaj0V+aP0oXdYRc1B7
 0UbC6EucOOthzLpptaK4KjmraDbOqYMZP11JhvkPKi4ZPlU0ZdvFu22nDrytyrtnrjt6iaRskjG
 Tx8Yzuu1PRlBIlhqbfPI5Ux3h+JHEIOZvbGb2pDtMXF2UOSKZqha3kXeEM6QUVDe7Sc1XDszUaX
 c+vbN8Ha1ldl5IlMvb7D2spiXEIpA8gfzl0iJ9jGTTP8Yu6Kw5CoG3dhaFlhu2H+ZXTKd2cl7QK
 JaahSVvgdvXHyHUa3bK5Bf1wn2MlCySns6QnH7Nduy4qPjOjRDtQfLa76NBBJjLNibTZ8/jacde
 rJpqJx1oRSWW+yw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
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

Allow host clipboard data up to max-clipboard instead of the 1 MiB
message limit. The whole message is queued in outbuf, so leave room for
one such message, including its chunk headers, on top of the 1 MiB used
by the other messages.

The option is 100 MiB by default, like spice-gtk. The protocol carries
the limit as an int32_t, so reject larger values.

Clipboard data received from the guest keeps the 1 MiB message limit for
now.

AI-used-for: code
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 chardev/char.c |  3 +++
 qapi/char.json |  7 ++++++-
 ui/vdagent.c   | 50 ++++++++++++++++++++++++++++++++++++++++----------
 3 files changed, 49 insertions(+), 11 deletions(-)

diff --git a/chardev/char.c b/chardev/char.c
index 972550ba1f80..0cd3145b645a 100644
--- a/chardev/char.c
+++ b/chardev/char.c
@@ -1058,6 +1058,9 @@ QemuOptsList qemu_chardev_opts = {
         },{
             .name = "clipboard",
             .type = QEMU_OPT_BOOL,
+        },{
+            .name = "max-clipboard",
+            .type = QEMU_OPT_SIZE,
 #ifdef CONFIG_LINUX
         },{
             .name = "tight",
diff --git a/qapi/char.json b/qapi/char.json
index 4d083986fe05..828e1b60bdeb 100644
--- a/qapi/char.json
+++ b/qapi/char.json
@@ -443,11 +443,16 @@
 #
 # @clipboard: enable/disable clipboard, default is disabled.
 #
+# @max-clipboard: maximum clipboard data size in bytes, default is
+#     100 MiB.  The limit is sent to the agent, which drops larger
+#     clipboard data.  (since 12.0)
+#
 # Since: 6.1
 ##
 { 'struct': 'ChardevQemuVDAgent',
   'data': { '*mouse': 'bool',
-            '*clipboard': 'bool' },
+            '*clipboard': 'bool',
+            '*max-clipboard': 'size' },
   'base': 'ChardevCommon',
   'if': 'CONFIG_SPICE_PROTOCOL' }
 
diff --git a/ui/vdagent.c b/ui/vdagent.c
index 5a57cea527ec..3428e87fd87f 100644
--- a/ui/vdagent.c
+++ b/ui/vdagent.c
@@ -23,10 +23,10 @@
 #include "spice/vd_agent.h"
 
 #define VDAGENT_BUFFER_LIMIT (1 * MiB)
+#define VDAGENT_SEND_CHUNK_SIZE 1024
 #define VDAGENT_MOUSE_DEFAULT true
 #define VDAGENT_CLIPBOARD_DEFAULT false
-/* one pending clipboard message, on top of the other messages */
-#define VDAGENT_CLIPBOARD_LIMIT (1 * MiB)
+#define VDAGENT_MAX_CLIPBOARD_DEFAULT (100 * MiB)
 
 struct VDAgentChardev {
     Chardev parent;
@@ -38,6 +38,7 @@ struct VDAgentChardev {
     /* config */
     bool mouse;
     bool clipboard;
+    uint32_t max_clipboard;
 
     /* guest vdagent */
     bool connected;
@@ -75,6 +76,13 @@ typedef struct VDAgentChardev VDAgentChardev;
 DECLARE_INSTANCE_CHECKER(VDAgentChardev, QEMU_VDAGENT_CHARDEV,
                          TYPE_CHARDEV_QEMU_VDAGENT);
 
+/* VD_AGENT_CLIPBOARD: header, selection, type and max_clipboard of data */
+static uint64_t vdagent_clipboard_msg_limit(VDAgentChardev *vd)
+{
+    return sizeof(VDAgentMessage) + sizeof(uint32_t) * 2 +
+        (uint64_t)vd->max_clipboard;
+}
+
 /* ------------------------------------------------------------------ */
 /* names, for debug logging                                           */
 
@@ -167,10 +175,17 @@ static void vdagent_send_buf(VDAgentChardev *vd)
     vdagent_outbuf_compact(vd, false);
 }
 
+static uint64_t vdagent_wire_size(uint64_t size)
+{
+    return size + DIV_ROUND_UP(size, VDAGENT_SEND_CHUNK_SIZE) *
+        sizeof(VDIChunkHeader);
+}
+
 static void vdagent_send_msg(VDAgentChardev *vd, VDAgentMessage *msg)
 {
     uint8_t *msgbuf = (void *)msg;
     uint64_t msgsize64 = sizeof(VDAgentMessage) + (uint64_t)msg->size;
+    uint64_t limit = VDAGENT_BUFFER_LIMIT;
     uint64_t outbuf_limit = VDAGENT_BUFFER_LIMIT;
     uint32_t msgsize;
     uint32_t msgoff = 0;
@@ -180,12 +195,17 @@ static void vdagent_send_msg(VDAgentChardev *vd, VDAgentMessage *msg)
 
     msg->protocol = VD_AGENT_PROTOCOL;
 
+    /* room for one clipboard message on top of the other messages */
     if (vd->clipboard) {
-        outbuf_limit += VDAGENT_CLIPBOARD_LIMIT;
+        outbuf_limit += vdagent_wire_size(vdagent_clipboard_msg_limit(vd));
+        if (msg->type == VD_AGENT_CLIPBOARD) {
+            limit = vdagent_clipboard_msg_limit(vd);
+        }
     }
 
-    if (msgsize64 > VDAGENT_BUFFER_LIMIT ||
-        vd->outbuf->len - vd->outoff > outbuf_limit - msgsize64) {
+    if (msgsize64 > limit ||
+        vd->outbuf->len - vd->outoff + vdagent_wire_size(msgsize64) >
+        outbuf_limit) {
         error_report("buffer full, dropping message");
         return;
     }
@@ -193,10 +213,7 @@ static void vdagent_send_msg(VDAgentChardev *vd, VDAgentMessage *msg)
 
     while (msgoff < msgsize) {
         chunk.port = VDP_CLIENT_PORT;
-        chunk.size = msgsize - msgoff;
-        if (chunk.size > 1024) {
-            chunk.size = 1024;
-        }
+        chunk.size = MIN(msgsize - msgoff, VDAGENT_SEND_CHUNK_SIZE);
         g_byte_array_append(vd->outbuf, (void *)&chunk, sizeof(chunk));
         g_byte_array_append(vd->outbuf, msgbuf + msgoff, chunk.size);
         msgoff += chunk.size;
@@ -419,7 +436,7 @@ static void vdagent_send_clipboard_data(VDAgentChardev *vd,
     uint8_t *s;
     uint32_t *data;
 
-    if (msgsize > VDAGENT_BUFFER_LIMIT) {
+    if (msgsize > vdagent_clipboard_msg_limit(vd)) {
         error_report("clipboard data too large, sending empty clipboard");
         trace_vdagent_send_empty_clipboard();
         size = 0;
@@ -711,6 +728,16 @@ static bool vdagent_chr_open(Chardev *chr, ChardevBackend *backend,
     return false;
 #endif
 
+    vd->max_clipboard = VDAGENT_MAX_CLIPBOARD_DEFAULT;
+    if (cfg->has_max_clipboard) {
+        /* VDAgentMaxClipboard.max is an int32_t */
+        if (cfg->max_clipboard > INT32_MAX) {
+            error_setg(errp, "max-clipboard must not exceed %d", INT32_MAX);
+            return false;
+        }
+        vd->max_clipboard = cfg->max_clipboard;
+    }
+
     if (vd->migration_blocked) {
         if (migrate_add_blocker(&vd->migration_blocker, errp) != 0) {
             return false;
@@ -1041,6 +1068,9 @@ static void vdagent_chr_parse(QemuOpts *opts, ChardevBackend *backend,
     cfg->mouse = qemu_opt_get_bool(opts, "mouse", VDAGENT_MOUSE_DEFAULT);
     cfg->has_clipboard = true;
     cfg->clipboard = qemu_opt_get_bool(opts, "clipboard", VDAGENT_CLIPBOARD_DEFAULT);
+    cfg->has_max_clipboard = true;
+    cfg->max_clipboard = qemu_opt_get_size(opts, "max-clipboard",
+                                           VDAGENT_MAX_CLIPBOARD_DEFAULT);
 }
 
 /* ------------------------------------------------------------------ */

-- 
2.56.1.663.g77904e546de3


