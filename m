Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE43606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 20:47:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=xcX6nSPM;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qagr/r20;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=xcX6nSPM;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=fRoQ2737
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeeqV-0003mu-IZ; Fri, 18 Dec 2026 15:46:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xeeqS-0003mE-TT
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 15:46:28 -0500
Received: from smtp-out1.suse.de ([2a07:de40:b251:101:10:150:64:1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xeeqR-00035k-A3
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 15:46:28 -0500
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id E26D62258A;
 Fri, 18 Dec 2026 20:46:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797626785; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=u25KhpktfQwieJXTM/yV5LUgneFTG4u05ook0RQfdeg=;
 b=xcX6nSPMqxGfcy7rshFFojZdhznpYXomGl5Emloc/OHiiipMeKAyhtfCYYE9MPl+lSrThA
 hV5S7XjopX1VN8LWptPlAUC+ftasJuD6yFdc9UaulVe6LQL0/lgeNCQAs8gVPGNmUoo6U+
 Lk6jGUdJNLkDRnWJ982+mxaz13aMkw0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797626786;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=u25KhpktfQwieJXTM/yV5LUgneFTG4u05ook0RQfdeg=;
 b=qagr/r208Bxucd2SXp5olYuNI4TQERbGxd6lSnWCKYc2nKoeaLKys7/Hv00QcV3Vd+9MWS
 joisMPQlYlBIXqBQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797626785; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=u25KhpktfQwieJXTM/yV5LUgneFTG4u05ook0RQfdeg=;
 b=xcX6nSPMqxGfcy7rshFFojZdhznpYXomGl5Emloc/OHiiipMeKAyhtfCYYE9MPl+lSrThA
 hV5S7XjopX1VN8LWptPlAUC+ftasJuD6yFdc9UaulVe6LQL0/lgeNCQAs8gVPGNmUoo6U+
 Lk6jGUdJNLkDRnWJ982+mxaz13aMkw0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797626785;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=u25KhpktfQwieJXTM/yV5LUgneFTG4u05ook0RQfdeg=;
 b=fRoQ2737ACx6luG0uUbukOVxPL73uH4/ovHPHbsyVvKHlPjxLSt8cUjfM/zEU40DnFGFtC
 7raYU6rZpR6V7kBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CABBD134F4;
 Fri, 18 Dec 2026 20:46:24 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id BqDsNJ2bJWswZgAAD6G6ig:T3
 (envelope-from <farosas@suse.de>); Fri, 18 Dec 2026 20:46:24 +0000
From: Fabiano Rosas <farosas@suse.de>
To: qemu-devel@nongnu.org
Cc: Zixin Wang <w1355457260@gmail.com>
Subject: [PULL 2/3] tests/qtest/virtio-serial: check config space and features
Date: Fri, 18 Dec 2026 17:46:14 -0300
Message-ID: <20261218204615.1113572-3-farosas@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218204615.1113572-1-farosas@suse.de>
References: <20261218204615.1113572-1-farosas@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Score: -11.80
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

The current virtio-serial qtests only verify that the device can be
instantiated.  Add checks for the maximum number of ports and the
advertised console feature bits so that regressions in the config
space are caught by the test suite.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
Link: https://lore.kernel.org/qemu-devel/20261128125326.1087986-2-w1355457260@gmail.com
Signed-off-by: Fabiano Rosas <farosas@suse.de>
---
 tests/qtest/virtio-serial-test.c | 35 +++++++++++++++++++++++++++-----
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/tests/qtest/virtio-serial-test.c b/tests/qtest/virtio-serial-test.c
index 2541034822d..4cc4ea3eaeb 100644
--- a/tests/qtest/virtio-serial-test.c
+++ b/tests/qtest/virtio-serial-test.c
@@ -10,12 +10,35 @@
 #include "qemu/osdep.h"
 #include "libqtest-single.h"
 #include "qemu/module.h"
+#include "standard-headers/linux/virtio_console.h"
 #include "libqos/virtio-serial.h"
 
-/* Tests only initialization so far. TODO: Replace with functional tests */
-static void virtio_serial_nop(void *obj, void *data, QGuestAllocator *alloc)
+static QVirtioDevice *virtio_serial_get_vdev(void *obj)
 {
-    /* no operation */
+    QVirtioSerial *vser = obj;
+
+    return vser->vdev;
+}
+
+static void virtio_serial_config(void *obj, void *data, QGuestAllocator *alloc)
+{
+    QVirtioDevice *vdev = virtio_serial_get_vdev(obj);
+    uint32_t max_nr_ports;
+    uint64_t features;
+
+    features = qvirtio_get_features(vdev);
+    features &= ~QVIRTIO_F_BAD_FEATURE;
+    qvirtio_set_features(vdev, features);
+
+    max_nr_ports = qvirtio_config_readl(
+        vdev, G_STRUCT_OFFSET(struct virtio_console_config, max_nr_ports));
+
+    g_assert_cmpuint(max_nr_ports, >=, 1);
+    g_assert_cmphex(features & (1ull << VIRTIO_CONSOLE_F_EMERG_WRITE), !=, 0);
+    if (max_nr_ports > 1) {
+        g_assert_cmphex(features & (1ull << VIRTIO_CONSOLE_F_MULTIPORT),
+                        !=, 0);
+    }
 }
 
 static void serial_hotplug(void *obj, void *data, QGuestAllocator *alloc)
@@ -29,10 +52,12 @@ static void register_virtio_serial_test(void)
     QOSGraphTestOptions opts = { };
 
     opts.edge.before_cmd_line = "-device virtconsole,bus=vser0.0";
-    qos_add_test("console-nop", "virtio-serial", virtio_serial_nop, &opts);
+    qos_add_test("console-config", "virtio-serial", virtio_serial_config,
+                 &opts);
 
     opts.edge.before_cmd_line = "-device virtserialport,bus=vser0.0";
-    qos_add_test("serialport-nop", "virtio-serial", virtio_serial_nop, &opts);
+    qos_add_test("serialport-config", "virtio-serial", virtio_serial_config,
+                 &opts);
 
     qos_add_test("hotplug", "virtio-serial", serial_hotplug, NULL);
 }
-- 
2.53.0


