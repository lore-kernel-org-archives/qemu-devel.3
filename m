Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F19606A325
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LbCCVxBa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYkf7-0001a0-Tk; Wed, 02 Dec 2026 08:46:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYkeQ-0001MD-A4
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 08:45:43 -0500
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYkeN-0005k4-S3
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 08:45:37 -0500
Received: by mail-dl1-x122b.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so21160356c88.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 05:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796219134; x=1796823934; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pMDyU/9s21HtT6kPcBFoaQBwWo7VtxGmKdD+DSyAFfY=;
 b=LbCCVxBa5amt8jVasDA74rzh6sd99WDo3KRdo1XYvcE3WgsjC7G5Rkv3yP4m9lcMpN
 zu0NRvibePu/I5p+0XxwICbsGf0Sn7YA4rnBNrN2JKakTcMbnEN/DK5JnWs+rb0m3sUP
 eauSeVe69+NKt94MVZr+XwBvLJXxy7kHyjCmnfQ59EiHwTunCnovEw6oPADItpDL4n4M
 ZnpwCXd66YsdvU3VWKXL12H+Qh8C691VYDJjReLp/fHmSOFz6d0KvVoaPLSBgixGvhIS
 Lxlt3dgDg1htclBxOvnFow9aIXAvktgu5jPCW9lc+T73+6L2YTEJb4F/rdUzQUHrnjnZ
 Gj0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796219134; x=1796823934;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pMDyU/9s21HtT6kPcBFoaQBwWo7VtxGmKdD+DSyAFfY=;
 b=CysLEurVCIo0+J6jcdeq5DvK47XDl44aq8NCjKDZW7SNl2dc8BpSj0tPFZP6aB8oZ0
 TQgvS964cA7GNPXV6deb3ipFvCGhzZdhSSTwcdbuwRg6I1IaaIw2jEtjcxcL6QMmkLPn
 CUiGNXIAPA7DaSnkQLi7Kl7WouD00tz3f8ZmhX1TANNkaNnwA+xV7VJT86RnkIDhA5l+
 QoGKFbaxqrlmcOO+eJvgLhusnF1uXGcYBbCxSKg8ZfrYSXtZgcQ0NOTaAsqbB4iV5eXK
 RY8SlEE0LDDuahlS39oAyv6mWojv6Fo0uVH0iwFAlbwxkz0zeS6PGQnBsCeDwM1plRNc
 pzyA==
X-Gm-Message-State: APuU4Z8qnUkGJ5vy7woz2gWlQmyrkzG6Ff9R0FGpk3nkfphUWz7wbMQ7
 4ZEcdjQDsAGFZKwHG6J7GqA1SvQ/GP7WqLrQ5c3crBnHaiqHozzo+Gb0mwgaUykBb/xSFQ==
X-Gm-Gg: AZFdTZdoVxGTmwXfP08APbidaoDEQDSewDNr2a8lFagT6y7UK4dXEdJIbJMNGIjweTM
 skoD+cHn7KOUy9DJKCQu4pkF79v3m4F3XFOI4+Tfl5NtNdn6CXJzXV8KnCcEFiSh4AeI9Qs02lG
 I++uKPU3lwaYewONX/IAGoJzQ7xkO+8zyJubeV/KUnXjvZ/JEgDD7dyUWICfXc88LMVQEUU3cAy
 dnKLVtiTdYI+FRQ3ZfBdYhB4slX8EPCMc9ERV77oLTdgUVnfAtzB/+7Pj7To8srTlxIlxEap94k
 FpdymBlOVw72llnRVWOj0DxUcjaz0M80gomccSpRFEmgUjvIp7Yi/dGW4x3E7rKJrNX04FyaLOy
 Yb2uJ0+g+jvvba05Ce24CEtxbGao0/Up9IEyaQO92flMP9YksJrflpuFTzT1YCQMru3P6Ng6q5T
 OfoqHUn5AKkjMHA6QMlvByW4qS65DOwzbh4cqPNb8ML/hCHkUzS4jt1yqWITxbVAlfCPxwKBG3X
 3YhAkMhj0bEk+rAvpzacB8WW+LaaIlpxsdonstMIFMFNh9m9ZEvWgtwlCOy6XD/kvsGgLuK+jCW
 dB8IxRl9HCpQCZU/Sa8kpxuBFg7P3Xwog0/dGmVv9TTI/k5av4N2RW/B7x/JmT71505UExZCLMN
 khA==
X-Received: by 2002:a05:701b:204f:10b0:1b3:a05f:892d with SMTP id
 a92af1059eb24-1b556903388mr38975435c88.40.1796219134340; 
 Wed, 02 Dec 2026 05:45:34 -0800 (PST)
Received: from debian-zde-02.taild3f7fd.ts.net (45.62.118.35.16clouds.com.
 [45.62.118.35]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5566c3052sm92145389c88.1.2026.12.02.05.45.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 05:45:33 -0800 (PST)
From: Daoen Zeng <daoen.zeng@gmail.com>
To: qemu-devel@nongnu.org
Cc: kraxel@redhat.com, marcandre.lureau@redhat.com, farosas@suse.de,
 lvivier@redhat.com, pbonzini@redhat.com, daoen.zeng@gmail.com
Subject: [PATCH v3 2/2] tests/qtest: add test for audio cleanup on exit
Date: Wed,  2 Dec 2026 08:44:46 -0500
Message-ID: <20261202134446.2060496-3-daoen.zeng@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202134446.2060496-1-daoen.zeng@gmail.com>
References: <20261202134446.2060496-1-daoen.zeng@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122b;
 envelope-from=daoen.zeng@gmail.com; helo=mail-dl1-x122b.google.com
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

Add a qtest verifying that quitting QEMU with an active WAV audiodev
and an AC97 device flushes a valid WAV header on exit: the file must
be exactly 44 bytes, with a RIFF chunk size of 36 and an empty data
chunk.  Without the exit-time flush the RIFF size is still 0.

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
index 6e2938d913..95316bcf4e 100644
--- a/tests/qtest/meson.build
+++ b/tests/qtest/meson.build
@@ -103,6 +103,7 @@ qtests_i386 = \
   (config_all_devices.has_key('CONFIG_VIRTIO_BALLOON') ? ['virtio-balloon-test'] : []) + \
   (config_all_devices.has_key('CONFIG_Q35') ? ['q35-test'] : []) +                          \
   (config_all_devices.has_key('CONFIG_SB16') ? ['fuzz-sb16-test'] : []) +                   \
+  (config_all_devices.has_key('CONFIG_AC97') ? ['audio-cleanup-test'] : []) +               \
   (config_all_devices.has_key('CONFIG_SDHCI_PCI') ? ['fuzz-sdcard-test'] : []) +            \
   (config_all_devices.has_key('CONFIG_ESP_PCI') ? ['am53c974-test'] : []) +                 \
   (config_all_devices.has_key('CONFIG_AMD_IOMMU') ? ['amd-iommu-test'] : []) +             \
-- 
2.47.3


