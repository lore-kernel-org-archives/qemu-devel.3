Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3873C606A32F
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 20:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=P8o24s78;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=bqD6dDGc;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=P8o24s78;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=bqD6dDGc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeeqY-0003nO-Jd; Fri, 18 Dec 2026 15:46:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xeeqU-0003mm-Pf
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 15:46:30 -0500
Received: from smtp-out1.suse.de ([2a07:de40:b251:101:10:150:64:1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xeeqS-00035u-UM
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 15:46:30 -0500
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 1E0E42258B;
 Fri, 18 Dec 2026 20:46:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797626787; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=jGe1g3z7GEhMy1MmUeHL4/GdPZNToCTyl0cJLUJoqlQ=;
 b=P8o24s78rDzvwTDYc6x7tg2lRRZ3X//hqwqSI/cq1CY3+xZTBQHPGflDuwJD1U/sq5S40d
 J6G3kEFMqHXWMyJL7UPm6HrpCwabqUbDJRnOm+PXQ/Y1NYrRdHHoF5JVwFcDDpjbOpZQ7f
 iLnVLfTVbocmbLIQixCFa5rnKT13lR4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797626787;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=jGe1g3z7GEhMy1MmUeHL4/GdPZNToCTyl0cJLUJoqlQ=;
 b=bqD6dDGcXc5E1C3slzSOx7lfnDNrojI6lqlFgihDAa/umaCynrvKLmADL1Siymp3FjXsuv
 C9alMjrE82TSQDBw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797626787; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=jGe1g3z7GEhMy1MmUeHL4/GdPZNToCTyl0cJLUJoqlQ=;
 b=P8o24s78rDzvwTDYc6x7tg2lRRZ3X//hqwqSI/cq1CY3+xZTBQHPGflDuwJD1U/sq5S40d
 J6G3kEFMqHXWMyJL7UPm6HrpCwabqUbDJRnOm+PXQ/Y1NYrRdHHoF5JVwFcDDpjbOpZQ7f
 iLnVLfTVbocmbLIQixCFa5rnKT13lR4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797626787;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=jGe1g3z7GEhMy1MmUeHL4/GdPZNToCTyl0cJLUJoqlQ=;
 b=bqD6dDGcXc5E1C3slzSOx7lfnDNrojI6lqlFgihDAa/umaCynrvKLmADL1Siymp3FjXsuv
 C9alMjrE82TSQDBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 13938134F4;
 Fri, 18 Dec 2026 20:46:25 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id BqDsNJ2bJWswZgAAD6G6ig:T4
 (envelope-from <farosas@suse.de>); Fri, 18 Dec 2026 20:46:25 +0000
From: Fabiano Rosas <farosas@suse.de>
To: qemu-devel@nongnu.org
Cc: Zixin Wang <w1355457260@gmail.com>
Subject: [PULL 3/3] tests/qtest/virtio-serial: exercise console data path
Date: Fri, 18 Dec 2026 17:46:15 -0300
Message-ID: <20261218204615.1113572-4-farosas@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218204615.1113572-1-farosas@suse.de>
References: <20261218204615.1113572-1-farosas@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Score: -11.80
X-Spamd-Result: default: False [-11.80 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_CONTAINS_FROM(1.00)[]; R_MISSING_CHARSET(0.50)[];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo];
 RCVD_VIA_SMTP_AUTH(0.00)[]; FROM_HAS_DN(0.00)[];
 ARC_NA(0.00)[]; MIME_TRACE(0.00)[0:+];
 FREEMAIL_CC(0.00)[gmail.com]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 RCVD_TLS_ALL(0.00)[]; RCPT_COUNT_TWO(0.00)[2];
 RCVD_COUNT_TWO(0.00)[2]; FROM_EQ_ENVFROM(0.00)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 TO_DN_SOME(0.00)[]; FREEMAIL_ENVRCPT(0.00)[gmail.com]
Received-SPF: pass client-ip=2a07:de40:b251:101:10:150:64:1;
 envelope-from=farosas@suse.de; helo=smtp-out1.suse.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zixin Wang <w1355457260@gmail.com>

Send a small buffer through port 0 transmit virtqueue and verify that
the host chardev receives the expected bytes.  This covers the
non-multiport backward-compatible path and the guest-to-host data path.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
Link: https://lore.kernel.org/qemu-devel/20261128125326.1087986-3-w1355457260@gmail.com
[fix vq leak]
Signed-off-by: Fabiano Rosas <farosas@suse.de>
---
 tests/qtest/virtio-serial-test.c | 83 ++++++++++++++++++++++++++++++--
 1 file changed, 80 insertions(+), 3 deletions(-)

diff --git a/tests/qtest/virtio-serial-test.c b/tests/qtest/virtio-serial-test.c
index 4cc4ea3eaeb..53790521a33 100644
--- a/tests/qtest/virtio-serial-test.c
+++ b/tests/qtest/virtio-serial-test.c
@@ -8,9 +8,11 @@
  */
 
 #include "qemu/osdep.h"
+#include <glib/gstdio.h>
 #include "libqtest-single.h"
 #include "qemu/module.h"
 #include "standard-headers/linux/virtio_console.h"
+#include "standard-headers/linux/virtio_ring.h"
 #include "libqos/virtio-serial.h"
 
 static QVirtioDevice *virtio_serial_get_vdev(void *obj)
@@ -20,6 +22,29 @@ static QVirtioDevice *virtio_serial_get_vdev(void *obj)
     return vser->vdev;
 }
 
+static void cleanup_chardev_path(gpointer path)
+{
+    g_unlink(path);
+    g_free(path);
+}
+
+static void *virtio_serial_console_before(GString *cmd_line, void *arg)
+{
+    static unsigned int chardev_id;
+    char *chardev_path = g_strdup_printf("%s/qtest-virtio-serial-%u-%u",
+                                         g_get_tmp_dir(), getpid(),
+                                         chardev_id++);
+
+    g_unlink(chardev_path);
+    g_string_append_printf(cmd_line,
+                           " -chardev file,id=vser-char0,path=%s "
+                           "-device virtconsole,bus=vser0.0,"
+                           "chardev=vser-char0",
+                           chardev_path);
+    g_test_queue_destroy(cleanup_chardev_path, chardev_path);
+    return chardev_path;
+}
+
 static void virtio_serial_config(void *obj, void *data, QGuestAllocator *alloc)
 {
     QVirtioDevice *vdev = virtio_serial_get_vdev(obj);
@@ -41,6 +66,55 @@ static void virtio_serial_config(void *obj, void *data, QGuestAllocator *alloc)
     }
 }
 
+static void virtio_serial_console_write(void *obj, void *data,
+                                        QGuestAllocator *alloc)
+{
+    QVirtioDevice *vdev = virtio_serial_get_vdev(obj);
+    QTestState *qts = global_qtest;
+    const char *chardev_path = data;
+    const char *msg = "qtest-virtio-serial";
+    size_t msg_len = strlen(msg);
+    g_autofree char *contents = NULL;
+    gsize contents_len = 0;
+    QVirtQueue *vq;
+    uint64_t features;
+    uint64_t addr;
+    uint32_t free_head;
+    int i;
+
+    features = qvirtio_get_features(vdev);
+    features &= ~(QVIRTIO_F_BAD_FEATURE |
+                  (1ull << VIRTIO_CONSOLE_F_MULTIPORT) |
+                  (1ull << VIRTIO_RING_F_INDIRECT_DESC) |
+                  (1ull << VIRTIO_RING_F_EVENT_IDX));
+    qvirtio_set_features(vdev, features);
+
+    vq = qvirtqueue_setup(vdev, alloc, 1);
+    qvirtio_set_driver_ok(vdev);
+
+    addr = guest_alloc(alloc, msg_len);
+    qtest_memwrite(qts, addr, msg, msg_len);
+    free_head = qvirtqueue_add(qts, vq, addr, msg_len, false, false);
+    qvirtqueue_kick(qts, vdev, vq, free_head);
+
+    for (i = 0; i < 200; i++) {
+        g_free(contents);
+        contents = NULL;
+        contents_len = 0;
+        if (g_file_get_contents(chardev_path, &contents, &contents_len, NULL) &&
+            contents_len >= msg_len) {
+            break;
+        }
+        g_usleep(10000);
+    }
+    g_assert_nonnull(contents);
+    g_assert_cmpuint(contents_len, ==, msg_len);
+    g_assert_cmpmem(contents, contents_len, msg, msg_len);
+
+    guest_free(alloc, addr);
+    qvirtqueue_cleanup(vdev->bus, vq, alloc);
+}
+
 static void serial_hotplug(void *obj, void *data, QGuestAllocator *alloc)
 {
     qtest_qmp_device_add(global_qtest, "virtserialport", "hp-port", "{}");
@@ -50,14 +124,17 @@ static void serial_hotplug(void *obj, void *data, QGuestAllocator *alloc)
 static void register_virtio_serial_test(void)
 {
     QOSGraphTestOptions opts = { };
+    QOSGraphTestOptions serial_opts = { };
 
-    opts.edge.before_cmd_line = "-device virtconsole,bus=vser0.0";
+    opts.before = virtio_serial_console_before;
     qos_add_test("console-config", "virtio-serial", virtio_serial_config,
                  &opts);
+    qos_add_test("console-write", "virtio-serial", virtio_serial_console_write,
+                 &opts);
 
-    opts.edge.before_cmd_line = "-device virtserialport,bus=vser0.0";
+    serial_opts.edge.before_cmd_line = "-device virtserialport,bus=vser0.0";
     qos_add_test("serialport-config", "virtio-serial", virtio_serial_config,
-                 &opts);
+                 &serial_opts);
 
     qos_add_test("hotplug", "virtio-serial", serial_hotplug, NULL);
 }
-- 
2.53.0


