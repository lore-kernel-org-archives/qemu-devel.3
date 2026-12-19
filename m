Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EB38606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AbSuj5Vk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeuKE-00016e-MT; Sat, 19 Dec 2026 08:18:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKB-00015u-6O
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:12 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuK7-0008Nv-4S
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797686286;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=IepSWf2qUmk2q8uNOUEkkZPjSA5RGrfLJjrssk1NWYs=;
 b=AbSuj5VkWubFVdrw+JB5KWqxytMR+Dd4AJNxYp+OtkQcWQ3X3MjMFCX+0KNpC7On/KX+6Z
 lSF3HZqW1Y1IsWngt0VVP7RfT721Eh496K7Rvo+8SrNJejgJwMcL+w1vGGTcJK0yEfyfTj
 4kA5310/T6k5Ob/uD+vSab46mJi8AA0=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-673-TiFWfCfeMZy4Kk4HC-8emA-1; Sat,
 19 Dec 2026 13:18:04 +0000
X-MC-Unique: TiFWfCfeMZy4Kk4HC-8emA-1
X-Mimecast-MFC-AGG-ID: TiFWfCfeMZy4Kk4HC-8emA_1797686283
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 3484B1800351
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 13:18:03 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 1B6F3421; Sat, 19 Dec 2026 13:18:01 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 19 Dec 2026 17:17:40 +0400
Subject: [PATCH 05/23] ui/vdagent: limit recv message size
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-vdagent-v1-5-16c0418cff2d@redhat.com>
References: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
In-Reply-To: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=9399;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=tVQT48ehLVmkAftEu7TwRIXRhtP3rZKM2ssvKvjigts=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJoP2jVAPcJwr3lsn6DPhMPEeoIAzFLjDYiw+W
 hwVcfeqoYqJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayaD9gAKCRDa6OEJdZac
 5UZ4EACphn44r1rqRMD5BzuynUs/NsAglhV5ZnMutjKosA2tNC0jmc3FndkMIViitq4YHQkcRhA
 3tOBy3Lvv/kuADxFT7Kc+qSUpDmm7Nykd6rPeISt2Qsd7Nup0/SF37OSha/uTEpkv7oxs4HTciq
 4GUuev8rMFqfj84QIAdA0rDQMVuV2/bPGAwJbl7T9uNax5fc9X9DHSOugmgNzQD3gkHF4hLtNq1
 dwpbfyS3ebfUHQcVGUArQM9g0A5wemKcUXSh8MlXQC3a5b/uw+OKooNTsEvF1sRIJYDYN7fTLfG
 urlP3hv11qR41duvo3DW5TeTtTiHosmvZ9xi/WA+hPek/+9fztNT1tX1FvIqrr4bOCcOZXjHIqo
 JuwcTzkEOl5vNGEAdq7QWGwD6XIKgH1lrf548TyzpZpnvcC2ZAjCa225A44+cJ8BLbPGQoVRy8o
 504byTR2zJzTFu+4odySwBtIuQCwe7GDv8hkN11PwTqkJE3tU3+VvE6eldarDwYobTTwX2Rnth4
 g0SwNETNvw64kKpWLrxJrE52kJFe9nyEKagPYNV2DQrcgJTxJjuEq4BsTPt7hZcMG6+tXR1U0V8
 8j62hn7AVCN4wNDVCpCvkaMXyeHvRRJVjw/L+QA8uuJjQa33rv+Q2/R4eanwYmtIEeJdEUyNRJ1
 ZMojAGX83cwAgfQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.272,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

The declared vdagent message size, which sizes the reassembly buffer, is
guest-controlled and unbounded: a 20-byte header can make QEMU allocate
~4GiB before any payload is even sent.

Reject messages above VDAGENT_BUFFER_LIMIT (1 MiB), the limit already
used on the send side. The agent splits messages into chunks of at most
VD_AGENT_MAX_DATA_SIZE, but a message such as a large clipboard can still
exceed the limit.

The remaining chunks of a rejected message would be parsed as new
messages. Treat it as a protocol error instead: close the port, so that
the guest agent reconnects and starts over, as is already done to reset
the clipboard serial.

Closing the port releases the virtio-serial element being written, and
qemu_chr_write_buffer() still logs the buffer after vdagent_chr_write()
returns. Close it from a bottom half and drop the input until then. The
bottom half is cancelled if the guest closes the port first.

The close is only sent while the VM runs, and scheduled again on resume.
A close still pending is migrated in a subsection, sent only when set,
so that the destination closes the port instead of parsing the rest of
the rejected message. Deferring it until the VM runs also keeps it away
from the virtio-serial queues while their state is being loaded.

A first chunk can also carry more bytes than the message it declares.
The reassembly buffer is sized from the declared size, and the
continuation bounds check does not cover that first copy, so reject the
chunk as well.

Fixes: de74a22cc82d ("ui/vdagent: core infrastructure")
AI-used-for: code
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 ui/vdagent.c | 122 +++++++++++++++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 107 insertions(+), 15 deletions(-)

diff --git a/ui/vdagent.c b/ui/vdagent.c
index dd29973d9701..f38f78893f78 100644
--- a/ui/vdagent.c
+++ b/ui/vdagent.c
@@ -3,6 +3,7 @@
 #include "chardev/char.h"
 #include "qemu/buffer.h"
 #include "qemu/error-report.h"
+#include "qemu/main-loop.h"
 #include "qemu/option.h"
 #include "qemu/units.h"
 #include "qom/compat-properties.h"
@@ -13,6 +14,7 @@
 #include "ui/console.h"
 #include "ui/input.h"
 #include "migration/vmstate.h"
+#include "system/runstate.h"
 #include "trace.h"
 
 #include "qapi/qapi-types-char.h"
@@ -45,6 +47,9 @@ struct VDAgentChardev {
     uint8_t *xbuf;
     uint32_t xoff, xsize;
     GByteArray *outbuf;
+    bool protocol_error;
+    QEMUBH *protocol_error_bh;
+    VMChangeStateEntry *vmse;
 
     /* mouse */
     DeviceState mouse_dev;
@@ -761,44 +766,55 @@ static void vdagent_reset_xbuf(VDAgentChardev *vd)
     vd->xsize = 0;
 }
 
-static void vdagent_chr_recv_chunk(VDAgentChardev *vd)
+/* Returns false on a protocol error, the connection must then be reset */
+static bool vdagent_chr_recv_chunk(VDAgentChardev *vd)
 {
     VDAgentMessage *msg = (void *)vd->msgbuf;
 
     if (!vd->xsize) {
+        uint64_t msgsize;
+
         if (vd->msgsize < sizeof(*msg)) {
             error_report("%s: message too small: %d < %zd", __func__,
                          vd->msgsize, sizeof(*msg));
-            return;
+            return true;
         }
-        if (vd->msgsize == msg->size + sizeof(*msg)) {
+        msgsize = (uint64_t)msg->size + sizeof(*msg);
+        if (msgsize > VDAGENT_BUFFER_LIMIT) {
+            error_report("%s: message too large: %" PRIu64 " > %u",
+                         __func__, msgsize,
+                         (uint32_t)VDAGENT_BUFFER_LIMIT);
+            return false;
+        }
+        if (vd->msgsize == msgsize) {
             vdagent_chr_recv_msg(vd, msg);
-            return;
+            return true;
         }
-    }
-
-    if (!vd->xsize) {
-        vd->xsize = msg->size + sizeof(*msg);
+        if (vd->msgsize > msgsize) {
+            error_report("%s: chunk larger than message: %u > %" PRIu64,
+                         __func__, vd->msgsize, msgsize);
+            return true;
+        }
+        vd->xsize = msgsize;
         vd->xbuf = g_malloc0(vd->xsize);
-    }
-
-    if (vd->msgsize > vd->xsize ||
-        vd->xoff > vd->xsize - vd->msgsize) {
+    } else if (vd->msgsize > vd->xsize ||
+               vd->xoff > vd->xsize - vd->msgsize) {
         error_report("%s: Oops: %u+%u > %u", __func__,
                      vd->xoff, vd->msgsize, vd->xsize);
         vdagent_reset_xbuf(vd);
-        return;
+        return true;
     }
 
     memcpy(vd->xbuf + vd->xoff, vd->msgbuf, vd->msgsize);
     vd->xoff += vd->msgsize;
     if (vd->xoff < vd->xsize) {
-        return;
+        return true;
     }
 
     msg = (void *)vd->xbuf;
     vdagent_chr_recv_msg(vd, msg);
     vdagent_reset_xbuf(vd);
+    return true;
 }
 
 static void vdagent_reset_bufs(VDAgentChardev *vd)
@@ -810,11 +826,40 @@ static void vdagent_reset_bufs(VDAgentChardev *vd)
     vd->msgsize = 0;
 }
 
+static void vdagent_protocol_error_bh(void *opaque)
+{
+    VDAgentChardev *vd = opaque;
+
+    if (!runstate_is_running()) {
+        /* rescheduled on resume, see vdagent_vm_state_change */
+        return;
+    }
+    vd->protocol_error = false;
+    qemu_chr_be_event(CHARDEV(vd), CHR_EVENT_CLOSED);
+}
+
+/*
+ * Close the port so that the guest agent reconnects, see set_fe_open.
+ * Closing the port releases the virtio-serial buffer being written, so
+ * do it from a bottom half and drop the input until then.
+ */
+static void vdagent_protocol_error(VDAgentChardev *vd)
+{
+    vdagent_reset_bufs(vd);
+    vdagent_reset_xbuf(vd);
+    vd->protocol_error = true;
+    qemu_bh_schedule(vd->protocol_error_bh);
+}
+
 static int vdagent_chr_write(Chardev *chr, const uint8_t *buf, int len)
 {
     VDAgentChardev *vd = QEMU_VDAGENT_CHARDEV(chr);
     uint32_t copy, ret = len;
 
+    if (vd->protocol_error) {
+        return len;
+    }
+
     while (len) {
         if (vd->chunksize < sizeof(vd->chunk)) {
             copy = sizeof(vd->chunk) - vd->chunksize;
@@ -844,7 +889,10 @@ static int vdagent_chr_write(Chardev *chr, const uint8_t *buf, int len)
 
         if (vd->msgsize == vd->chunk.size) {
             trace_vdagent_recv_chunk(vd->chunk.size);
-            vdagent_chr_recv_chunk(vd);
+            if (!vdagent_chr_recv_chunk(vd)) {
+                vdagent_protocol_error(vd);
+                break;
+            }
             vdagent_reset_bufs(vd);
         }
     }
@@ -888,6 +936,9 @@ static void vdagent_chr_set_fe_open(struct Chardev *chr, int fe_open)
 
     if (!fe_open) {
         trace_vdagent_close();
+        /* the guest closed first, no need to close our side anymore */
+        qemu_bh_cancel(vd->protocol_error_bh);
+        vd->protocol_error = false;
         vdagent_disconnect(vd);
         /* To reset_serial, we CLOSED our side. Make sure the other end knows we
          * are ready again. */
@@ -1063,11 +1114,38 @@ static const VMStateInfo vmstate_cbinfos = {
     .put  = put_cbinfo,
 };
 
+static bool protocol_error_needed(void *opaque)
+{
+    VDAgentChardev *vd = QEMU_VDAGENT_CHARDEV(opaque);
+
+    return vd->protocol_error;
+}
+
+/*
+ * A port close still pending on the source. It is sent once the VM
+ * runs, see vdagent_vm_state_change: closing the port during load would
+ * touch the virtio-serial queues before their state is loaded.
+ */
+static const VMStateDescription vmstate_vdagent_protocol_error = {
+    .name = "vdagent/protocol_error",
+    .version_id = 0,
+    .minimum_version_id = 0,
+    .needed = protocol_error_needed,
+    .fields = (const VMStateField[]) {
+        VMSTATE_BOOL(protocol_error, VDAgentChardev),
+        VMSTATE_END_OF_LIST()
+    }
+};
+
 static const VMStateDescription vmstate_vdagent = {
     .name = "vdagent",
     .version_id = 0,
     .minimum_version_id = 0,
     .post_load = post_load,
+    .subsections = (const VMStateDescription * const []) {
+        &vmstate_vdagent_protocol_error,
+        NULL
+    },
     .fields = (const VMStateField[]) {
         VMSTATE_BOOL(connected, VDAgentChardev),
         VMSTATE_UINT32(caps, VDAgentChardev),
@@ -1096,11 +1174,23 @@ static const VMStateDescription vmstate_vdagent = {
     }
 };
 
+static void vdagent_vm_state_change(void *opaque, bool running,
+                                    RunState state)
+{
+    VDAgentChardev *vd = opaque;
+
+    if (running && vd->protocol_error) {
+        qemu_bh_schedule(vd->protocol_error_bh);
+    }
+}
+
 static void vdagent_chr_instance_init(Object *obj)
 {
     VDAgentChardev *vd = QEMU_VDAGENT_CHARDEV(obj);
 
     vd->outbuf = g_byte_array_new();
+    vd->protocol_error_bh = qemu_bh_new(vdagent_protocol_error_bh, vd);
+    vd->vmse = qemu_add_vm_change_state_handler(vdagent_vm_state_change, vd);
     vmstate_register_any(NULL, &vmstate_vdagent, vd);
 }
 
@@ -1129,6 +1219,8 @@ static void vdagent_chr_fini(Object *obj)
         qemu_input_handler_unregister(vd->mouse_hs);
     }
     g_clear_pointer(&vd->outbuf, g_byte_array_unref);
+    g_clear_pointer(&vd->vmse, qemu_del_vm_change_state_handler);
+    g_clear_pointer(&vd->protocol_error_bh, qemu_bh_delete);
 }
 
 static const TypeInfo vdagent_chr_type_info = {

-- 
2.56.1.663.g77904e546de3


