Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED0D606A31C
	for <qemu-devel@archiver.kernel.org>; Sat, 28 Nov 2026 12:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nM5Xypmz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXHw9-0002jZ-HP; Sat, 28 Nov 2026 07:53:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <w1355457260@gmail.com>)
 id 1xXHw7-0002j9-LI
 for qemu-devel@nongnu.org; Sat, 28 Nov 2026 07:53:51 -0500
Received: from mail-pj2-x0b.google.com ([2607:f8b0:4864:39::b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <w1355457260@gmail.com>)
 id 1xXHw5-0005cZ-Vb
 for qemu-devel@nongnu.org; Sat, 28 Nov 2026 07:53:51 -0500
Received: by mail-pj2-x0b.google.com with SMTP id
 98e67ed59e1d1-3b426133d98so2370099a91.1
 for <qemu-devel@nongnu.org>; Sat, 28 Nov 2026 04:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795870428; x=1796475228; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Z9vZoOL6WMQRdjSwsyJja/vcI48Nb3PZP2ShfxQCAAI=;
 b=nM5Xypmztks5eJChP22l4I1t7lRSlspGqos+vbzeGFTRSsP9t8wVb2pXq9IlS6L0DX
 I25k3r5T3qR152Ax9+f7aQWnhffvIYWF8WBEQvMvg9WRGrKOZnrY1kTCa3OB/kiCG54p
 OgaNRYW5Pn5Jsop0AJ7EEX7d9XnXDfjPmmqYbJdWVTcoZbo0iNexo2Oi8EkWEBojsQkD
 7RgGu3dgRUfA/i5xdoiKpEW1mZNtIqxk/5crzB2aGeJbUUgseNxgOzmXSnRD6oq1uqRM
 mh50mkTdr0Kxj/hFKJk2nw9scxkqZCgDS2r0ZISbAbMVzNwsbnIZiKY88Any3zP+YU7m
 SGZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795870428; x=1796475228;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Z9vZoOL6WMQRdjSwsyJja/vcI48Nb3PZP2ShfxQCAAI=;
 b=g6ZHyUWFp2UUJ+eA97TDQa5hQIEhb55kOg5vNmw/TF2iiyUmrQCWX29S+k1yMVzlKd
 bV+4rM4m1NubX+wPXoF5BBHv1MexrhCeh8Gdz5K2uxuToj9/JFZ99dwroYElG8MVRwPM
 CZ+3zFlzUax+PLiaY/2BtGbilYmdpgplaE1qZDv9YInNOtWimBoX9PwijIEXESxpuN1T
 VP5gNiMiFW2Hha0WATk0b13lV9BUmYc0Igx4LuSJMw8oDzPgIm/dOeMn4N6NLNTcosRC
 GWJBejbop5Wk36tGiXQUU+jeK8drzkjmF7NHCaDwsmOnLCTxGqDceKJcJ2nXCvCTq9wO
 S9Zg==
X-Gm-Message-State: APuU4Z9WFvKrx36Zc0bBePojFPiM1Jb6uPw4euQR7EaapRKdzRK57Vcv
 yY/kYQuUvPgFwpp81wfuHnNoBrVQ8uKkHxuVsswT0bHCfLymcB/AumiyfkT4Yj5pJd27oMHc
X-Gm-Gg: AZFdTZdTGWFyXtRmSg2/j4zvc8DuhJZ5weXNsNEuOFSFyKmrONOHtE/nVB8WIBcNvFU
 jQ8giRWIoh00MfFBfF16cUYXL6d1M+HBFvkuuB0LG0ASqCW3SysxuP2fT3+COEBlsjKmDENFd8z
 SkuSvg7CkIs20WatcA22hNY0NPQ8q428KFIAsHpOfVokS1EdbaYslOXIDeqO4UevPx8hNhjQBYc
 k9EkGWE5kx6p/KLJE9H6kpDzdkldRGF8KIs+OlhSh88zMipQ6SOhk0URp+wa79mawWRXuyWu7rC
 bMLTEVP89z53wQW4SuMm0hL/3fvy2XVmbuj+RuYQ0Q+NsFS1h4yEF/eHzUFTdVgGq/m0TbIJYNr
 CWCM/1ZwlvT0mMlLhrPtjHLWa6UW3ulYiG7c0JZGpMUacywmFOWaq8WbouCiqHaWDstTC/zgtGA
 APBKf0JmpLD4RKBZlAh5vepCntvs0gL0AdXGL6PX/WEaPxehIp/YKZ4TbPIJmeO/w167n1g5inj
 6KQNq9WFyMbGDeQgKNpeCpOQLvACJxXcX7qOurpgSr7LrhNxER/UOXy1XBwNbCsvxd7M98P1fP4
 Hcd+KbGcZERSSoV17FWJSOF9Dg==
X-Received: by 2002:a17:90b:2c84:b0:3b3:c3b9:7de6 with SMTP id
 98e67ed59e1d1-3b41c8fe20emr25571559a91.13.1795870428415; 
 Sat, 28 Nov 2026 04:53:48 -0800 (PST)
Received: from nixos ([2409:8a28:ae4:7f20:c549:2fb1:e189:bced])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41abb1b66sm44682766a91.1.2026.11.28.04.53.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 04:53:47 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: qemu-devel@nongnu.org
Cc: Laurent Vivier <lvivier@redhat.com>, Amit Shah <amit@kernel.org>,
 Fabiano Rosas <farosas@suse.de>, Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH 1/2] tests/qtest/virtio-serial: check config space and features
Date: Sat, 28 Nov 2026 12:53:25 +0000
Message-ID: <20261128125326.1087986-2-w1355457260@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261128125326.1087986-1-w1355457260@gmail.com>
References: <20261128125326.1087986-1-w1355457260@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:39::b;
 envelope-from=w1355457260@gmail.com; helo=mail-pj2-x0b.google.com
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

The current virtio-serial qtests only verify that the device can be
instantiated.  Add checks for the maximum number of ports and the
advertised console feature bits so that regressions in the config
space are caught by the test suite.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
 tests/qtest/virtio-serial-test.c | 35 +++++++++++++++++++++++++++-----
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/tests/qtest/virtio-serial-test.c b/tests/qtest/virtio-serial-test.c
index 2541034822..4cc4ea3eae 100644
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
2.54.0


