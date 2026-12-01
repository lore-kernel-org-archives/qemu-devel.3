Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CFCA606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ruk+kg9G
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPil-0001Ic-6Y; Tue, 01 Dec 2026 10:24:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYPij-0001IM-J6
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:24:42 -0500
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYPih-0004Uc-W3
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:24:41 -0500
Received: by mail-dl1-x122a.google.com with SMTP id
 a92af1059eb24-1aefd1bf74aso7500648c88.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 07:24:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796138678; x=1796743478; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=srhMM9dMK0F2IWe7+E9Ec8enPlj9Ld6RAjRJf+u1BoM=;
 b=ruk+kg9G4bfsWem4NPFmTexiEEcby72B+W/QueQXoilDdqlC/JeJY/xd+7jWXuJyig
 xErDyAG8neaDvTLeAzRYcFtHln2N6/5l7eeC2rg4dFT8V/2fpxTY9X2Db+QKDzhsGClQ
 FKsuarehUT6fuL28JtsRi2is+CSaalOi2l5hsYBKdCjwTVvuh4NOzXf2rL8AQLeHMDXm
 ndsF5u5YbYOvRPxRAOcSKMyj+31w8cRy7AL+gbwS+HokAXdoNhqGXxCGzY9A0wqqxCjs
 A8RiYSNIy1PAo2xbxviX5LQ78/zp9xOwh//y42alsMjpofT8xHk6vDmZ8O+W+xaZjMLV
 teug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796138678; x=1796743478;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=srhMM9dMK0F2IWe7+E9Ec8enPlj9Ld6RAjRJf+u1BoM=;
 b=DG2gtviTqlEVHNOz9np30z6OPFdj4zkFyqwa00pZNFHfSLLkn5FcAieaqufeTv2TGq
 LMtF1OuJCPaI3qY8ftH1YQUTHn5evWQ2okFhFTwscrLGeOCbUS7n3bk2Bt1im2WFZXb/
 n5nR1Bx7cHEn2d6l5hBClFCDBLFDjaxTTFyr7Bhv4zNFHOvLbWKH98MImJ2UL4t7mJZv
 gHjiU2dafZlUAOH20iM3YRFWkSBcgBpZAoofIVBQ74CdOFLEnEUnS+ZRNDfqmArqFPyX
 pnQ51SUnYhHM4Kj3IBh6p62VePe+iFQG5XKCugrBpGwZ15XLR3yPXXt77DtqUqmUEKXH
 6wTA==
X-Gm-Message-State: APuU4Z/2pSlO2LSWfWa5cRS8OeJzfgUhO/SoJzveTK0NJn/YoMYK4F3Z
 /XwYvkGmjL/RReM9CLo5KksSv4/1Xt+ajP05Gpy2Ns/GIs0oDWAN89xLLodBP06o6ZU=
X-Gm-Gg: AZFdTZfiUFq0jUF79oEgoMnb4vc2QcW5+CdZpTalgj6yK+bQr9S2NSvAqpcC8wIH7kf
 rn4qdq5Hy2NeqxMIjLHWgglmN7fPxAd5RziC5a4wlGYpMt79tBaP/8aUdXX1+QTTZBPbi/9drbu
 8hAP2CK7GauoGIpcUmQjZ8bdYSLwswmlIEp/6K5CAsJIEqGRpxbLlruw2QIBtHcaFIHah7MvOdj
 O5dqm8ZTmK/iZwDfCNjwJO+2tBPL09TZL2diTMdCXPJz1OvN+H4r5IFCI7hgZTowWvA5mZ49GCh
 utMqZGk+Ynvj6CoOQtRe1sxjrrFgNPTaT1nPnxfcXJKZKZUHPbHtalxJ6rQzP8A4enloy5NAuCc
 IPLNvtl939Zck8oSpcwnLGHNilVIL/1MRf1KqHTIgG13sPvbmHnBjBS7TMBWcAaIdXIZjQq5nqs
 Zw4vohPBsReGRlP8qfZvNuC4UPTqiVFv1vArDMlaE0WZWez/Ye0kBebEJtqIeTw63mTH5kDONA6
 bNZ+amOfUv2YZSNrwRuxqs6Y644FKeafaHkQ6vl2FnvDFXmBV3QF46qTUZI2cakR7SQOmLaabyP
 6sPEuKk5+DRYHgSrjfhjZWDnntyGYYlrGyf1F0nhtQKYyxehogDtRDnqDVwpBvDDNUSHmh6I2Uw
 rKA==
X-Received: by 2002:a05:7022:299:20b0:1b5:aa3f:5eda with SMTP id
 a92af1059eb24-1b5aa3f5fc4mr8908119c88.13.1796138677964; 
 Tue, 01 Dec 2026 07:24:37 -0800 (PST)
Received: from debian-zde-02.taild3f7fd.ts.net (45.62.118.35.16clouds.com.
 [45.62.118.35]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5568592adsm83501587c88.15.2026.12.01.07.24.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:24:37 -0800 (PST)
From: Daoen Zeng <daoen.zeng@gmail.com>
To: qemu-devel@nongnu.org
Cc: kraxel@redhat.com, marcandre.lureau@redhat.com, farosas@suse.de,
 lvivier@redhat.com, pbonzini@redhat.com
Subject: [PATCH 3/3] tests/qtest: add test for audio backend cleanup on exit
Date: Tue,  1 Dec 2026 10:23:48 -0500
Message-ID: <20261201152348.1108407-4-daoen.zeng@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201152348.1108407-1-daoen.zeng@gmail.com>
References: <20261201152348.1108407-1-daoen.zeng@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122a;
 envelope-from=daoen.zeng@gmail.com; helo=mail-dl1-x122a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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

Add a qtest verifying that quitting QEMU with an active WAV
audiodev and AC97 device cleanly tears down the audio backend and
flushes a valid 44-byte WAV header on exit.

Signed-off-by: Daoen Zeng <daoen.zeng@gmail.com>
---
 MAINTAINERS                      |  1 +
 tests/qtest/audio-cleanup-test.c | 50 ++++++++++++++++++++++++++++++++
 tests/qtest/meson.build          |  1 +
 3 files changed, 52 insertions(+)
 create mode 100644 tests/qtest/audio-cleanup-test.c

diff --git a/MAINTAINERS b/MAINTAINERS
index ad9dfc4389..52193a1591 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3247,6 +3247,7 @@ X: audio/spiceaudio.c
 F: include/qemu/audio*.h
 F: qapi/audio.json
 F: tests/audio/
+F: tests/qtest/audio-cleanup-test.c
 
 ALSA Audio backend
 M: Gerd Hoffmann <kraxel@redhat.com>
diff --git a/tests/qtest/audio-cleanup-test.c b/tests/qtest/audio-cleanup-test.c
new file mode 100644
index 0000000000..201a5d79d1
--- /dev/null
+++ b/tests/qtest/audio-cleanup-test.c
@@ -0,0 +1,50 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+
+#include "qemu/osdep.h"
+#include "qemu/bswap.h"
+#include "libqtest.h"
+
+static void test_wav_cleanup_on_quit(void)
+{
+    g_autofree char *path = g_build_filename(g_get_tmp_dir(),
+                                             "qtest-audio-cleanup-XXXXXX",
+                                             NULL);
+    g_autofree char *data = NULL;
+    gsize size = 0;
+    QTestState *qts;
+    int fd;
+
+    fd = g_mkstemp(path);
+    g_assert_cmpint(fd, >=, 0);
+    close(fd);
+
+    qts = qtest_initf("-M pc -nodefaults -S "
+                      "-audiodev wav,id=wav0,path=%s "
+                      "-device AC97,audiodev=wav0",
+                      path);
+    qtest_qmp_assert_success(qts, "{'execute':'quit'}");
+    qtest_wait_qemu(qts);
+    qtest_quit(qts);
+
+    g_assert_true(g_file_get_contents(path, &data, &size, NULL));
+    g_assert_cmpuint(size, ==, 44);
+    g_assert_cmpmem(data, 4, "RIFF", 4);
+    g_assert_cmpuint(ldl_le_p(data + 4), ==, 36);
+    g_assert_cmpmem(data + 8, 4, "WAVE", 4);
+    g_assert_cmpmem(data + 12, 4, "fmt ", 4);
+    g_assert_cmpmem(data + 36, 4, "data", 4);
+    g_assert_cmpuint(ldl_le_p(data + 40), ==, 0);
+
+    g_assert_cmpint(g_unlink(path), ==, 0);
+}
+
+int main(int argc, char **argv)
+{
+    g_test_init(&argc, &argv, NULL);
+
+    if (qtest_has_machine("pc") && qtest_has_device("AC97")) {
+        qtest_add_func("/audio-cleanup/wav-quit", test_wav_cleanup_on_quit);
+    }
+
+    return g_test_run();
+}
diff --git a/tests/qtest/meson.build b/tests/qtest/meson.build
index 6e2938d913..222c228a75 100644
--- a/tests/qtest/meson.build
+++ b/tests/qtest/meson.build
@@ -103,6 +103,7 @@ qtests_i386 = \
   (config_all_devices.has_key('CONFIG_VIRTIO_BALLOON') ? ['virtio-balloon-test'] : []) + \
   (config_all_devices.has_key('CONFIG_Q35') ? ['q35-test'] : []) +                          \
   (config_all_devices.has_key('CONFIG_SB16') ? ['fuzz-sb16-test'] : []) +                   \
+  (config_all_devices.has_key('CONFIG_AC97') ? ['audio-cleanup-test'] : []) +                \
   (config_all_devices.has_key('CONFIG_SDHCI_PCI') ? ['fuzz-sdcard-test'] : []) +            \
   (config_all_devices.has_key('CONFIG_ESP_PCI') ? ['am53c974-test'] : []) +                 \
   (config_all_devices.has_key('CONFIG_AMD_IOMMU') ? ['amd-iommu-test'] : []) +             \
-- 
2.47.3


