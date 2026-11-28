Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C19606A32A
	for <qemu-devel@archiver.kernel.org>; Sat, 28 Nov 2026 12:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ebu5BdX8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXHwQ-0002kO-Cz; Sat, 28 Nov 2026 07:54:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <w1355457260@gmail.com>)
 id 1xXHwB-0002js-MO
 for qemu-devel@nongnu.org; Sat, 28 Nov 2026 07:53:57 -0500
Received: from mail-pj2-x05.google.com ([2607:f8b0:4864:39::5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <w1355457260@gmail.com>)
 id 1xXHw9-0005cq-2m
 for qemu-devel@nongnu.org; Sat, 28 Nov 2026 07:53:54 -0500
Received: by mail-pj2-x05.google.com with SMTP id
 98e67ed59e1d1-3b468d0dbf2so1553385a91.0
 for <qemu-devel@nongnu.org>; Sat, 28 Nov 2026 04:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795870431; x=1796475231; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=A0Lup4/+SvOK7YahrvT50z1SElm3oX3oBpJQunSKPzM=;
 b=Ebu5BdX89iik5UgBl9Z05uvepBVQQ+l9K6JXSO0Dm+STr/+OdA0Gb2DLvDIta3yxMn
 teRO1iBC1gsmFmvzlJnL2AMDf9kRWvlvI0piU6roZLQowVX+XeBZqb/0Rgc9Mlw/NhYH
 tnFcVrI2XwnNXHn7nDFanrOf7dXS70t+Op0yi30KxUVuDU4P523BDwz902nWDepgyZeY
 dNgaSlv8pSVcFvblCEOYAxCtBljyikTZJQLfutrt5Paj/B9AZ3kg6D5kQHDBYcIpVWsS
 aDU/h73octmsvm84zE65li7GEvhd3TGTJ6mkOtXmuo1JGgc3jKbtmFLDCJu6rMA2nGJT
 Fr+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795870431; x=1796475231;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=A0Lup4/+SvOK7YahrvT50z1SElm3oX3oBpJQunSKPzM=;
 b=oIzTBVgHHCyQiGuzg2K2e/GApfgJpY+26xxTc84TMASF7sBFVvEaERzvd6PygjIKw6
 5WWc0ZvShY9feZGTU8yLUT6IZ9LgzWCQDx2QQCbjxa6CzMAv6ahZsMKHE7gdmL48Au5s
 zNrFZ4lWNCdIDlUbIWeURqZjTML/44Gkaum8JK7MTD3Hje4BmMwOjI1iGso/5EsxDq0c
 B0sBeAPEavIrw4yfySUpRMalSd196Ctwj8IMBzzJTYGc00kx6NqA0HJWA8HVKepjcThh
 7iJle2MWmfNcuNJ3IuFgxWg6csX8lhbsd3K7DwlD1oC6OpJNU8tnqmwrrUcgtmXu7OxN
 NDfQ==
X-Gm-Message-State: APuU4Z/X5GgzNb5IZ474bxmsIM6HJVaWvEN1W3zF/f/WXff1lpVuKhPO
 siVxAcfNY1qRBl82tGawkmwc82M0IKODcKcefRrRHdXM+fagZpIoqwFgvc+ehxTfDNI6RaSm
X-Gm-Gg: AZFdTZdSn5pLJoBus0Mo1B0SpWdP7tWonkKqdmockAI+Kq4mLXuIf+eIwlIUYlId9Kc
 8RIy2xoatgGUoBTp6x1FsMHG56LyKOYtmXHk0fQl6qClCLNJqEmwMP+pe0dnOvBv5QQdgqbvuBV
 D0vzCwVdTpGuxzk4VHKabmOXRuQWM/ZPRVNsw+VbmVGcDFubTDT6T6R5EPBTPiy/+PQevK9gZL7
 mECntpBjmhrNl1hvy0Y90lo7hefZ1XIkDmjkq8i8vl0I5avtGOontzl9tpbpLvnE8MS3oc2SyQL
 6v/f+ujyc/U3AnJcxXbDUCxxsGd3KU9muHelzvu6ML5sKiCsjApPCPejEGEgdidFJJhlB7W5pkh
 dvao2WW/UsllffqoZjB9DtkKsI8yROY60tAd7UPF5bc6QvRr0TCpUbAxy7JhRTZ+4QxjrsEtHFs
 Ry3N7kwG7KVZ26Q33Af6g7biYkapP6qhhyWuVlWmRMTPMkLoSBRqkgfBeVQgKSSGb/683oNqtrY
 yV3nlcvy6LLeJBMdYfja9DIfkJgqfw8L3WYf4MGgB0YUZ+OtshNxt5m0D8QLXXHzzGdkuAulFDL
 cTqx7T9yF7vNT4Ex7gcPzA+MKQ==
X-Received: by 2002:a17:90b:2e8c:b0:3ad:d4aa:8559 with SMTP id
 98e67ed59e1d1-3b41c8e105bmr24267911a91.17.1795870431420; 
 Sat, 28 Nov 2026 04:53:51 -0800 (PST)
Received: from nixos ([2409:8a28:ae4:7f20:c549:2fb1:e189:bced])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41abb1b66sm44682766a91.1.2026.11.28.04.53.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 04:53:50 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: qemu-devel@nongnu.org
Cc: Laurent Vivier <lvivier@redhat.com>, Amit Shah <amit@kernel.org>,
 Fabiano Rosas <farosas@suse.de>, Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH 2/2] tests/qtest/virtio-serial: exercise console data path
Date: Sat, 28 Nov 2026 12:53:26 +0000
Message-ID: <20261128125326.1087986-3-w1355457260@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261128125326.1087986-1-w1355457260@gmail.com>
References: <20261128125326.1087986-1-w1355457260@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:39::5;
 envelope-from=w1355457260@gmail.com; helo=mail-pj2-x05.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Send a small buffer through port 0 transmit virtqueue and verify that
the host chardev receives the expected bytes.  This covers the
non-multiport backward-compatible path and the guest-to-host data path.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
 tests/qtest/virtio-serial-test.c | 82 ++++++++++++++++++++++++++++++--
 1 file changed, 79 insertions(+), 3 deletions(-)

diff --git a/tests/qtest/virtio-serial-test.c b/tests/qtest/virtio-serial-test.c
index 4cc4ea3eae..da1ede1d46 100644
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
@@ -41,6 +66,54 @@ static void virtio_serial_config(void *obj, void *data, QGuestAllocator *alloc)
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
+}
+
 static void serial_hotplug(void *obj, void *data, QGuestAllocator *alloc)
 {
     qtest_qmp_device_add(global_qtest, "virtserialport", "hp-port", "{}");
@@ -50,14 +123,17 @@ static void serial_hotplug(void *obj, void *data, QGuestAllocator *alloc)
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
2.54.0


