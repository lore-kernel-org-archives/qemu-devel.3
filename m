Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327B3606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzwBIcd1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYgVG-0001m4-VA; Wed, 02 Dec 2026 04:19:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYgUy-0001hp-Ch
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:19:37 -0500
Received: from mail-dl1-x1230.google.com ([2607:f8b0:4864:20::1230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYgUw-0005HR-CO
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:19:36 -0500
Received: by mail-dl1-x1230.google.com with SMTP id
 a92af1059eb24-1b5bbedcdbeso2834403c88.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 01:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796203173; x=1796807973; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pMDyU/9s21HtT6kPcBFoaQBwWo7VtxGmKdD+DSyAFfY=;
 b=mzwBIcd1ihsGEt5E5eN2o1pF+C+f/kqUuUd0t2KQt2b3BJElilrKUxpYyjdmkPDrLl
 QLINSSxA8V0NoSBHbXcrqWhrx3LsWMZ5PzrRONoeMQWoXzJ6DqA+/1d+Q+m9b29FnGGo
 4BI+if0zcKRn711ajmjJ1rYv4U5g4+ybKvHSbcxgPF7qUMUe8RnmV7DPvntM3opOAUTR
 +k1TV8dhKz5zd7Iwr5Zt1dkGEANAO1KgUc/draaETSEc6xTxnE5wM2uO0Nt5OtHhXxnu
 7Le2roRxi6O1dyujrCXgnwY4Yet2uqwcF3d5+UeE11tLKyiKZ/I5E2HYTEW5CHlJ5TVF
 OY+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796203173; x=1796807973;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pMDyU/9s21HtT6kPcBFoaQBwWo7VtxGmKdD+DSyAFfY=;
 b=ipD61qCSyRMz7TfIMsDdoC87AXwBGKG0KVit2dyHXkH2VLuzdZbFXUvzwuyAKFQgTO
 NjaxeSaCeWh03vM/9xEZLvxjS6CUWZy392ek3bKzRNS0AS7feHwihtH5mWXcuL209w16
 yLTA+ubuvQ3GbDgj1KjA3cfRAxO2dDNyfupz1dioLVhUJsKWnamAnJpYt8KYfq4GwvSb
 Nb/w0XM49Mcqv69G7HK0GiCGZq/mRcfeEPckjhLhRAB7mmuizcA021hU2HJpY7I7Z86e
 GrZiWntccxc/b7xkkpY5fABlhoVsf9a+7RjzifDfvC2ehqfqxbKvtBTbhlaJJcx7JPab
 7Qrw==
X-Gm-Message-State: APuU4Z/+LFi3/7q119Qi34h2Cl/hUj464azBeAlkoP3QRx+EWfXyUKv9
 EJA9suObZtdyrPumc+pp60sAZG4XAMZjyltilYXDwwAGMHbjKNPppbc9MGGPt2cZIcteSw==
X-Gm-Gg: AZFdTZdjTWu2Q1GMhOH8SiE/6dpNDJkg4gWJ3Fk/u3VObMgzvJXSWPqa4kqFipnkcDi
 4GLsrdAAuhEDPAmIdpPiBspg3AZm4AyXj5WGJF4n1CqX0djDLUDkDwrn9LEmpOUodinmFRz7K7n
 Ow0zTnyua3jyhINlg801UxoPiP9gxXWp36z3WdS4iiC0GLt6MRPE9QlzoXfuiFoxcEU4guJHbTz
 FJLZIfoI54VMYjke7eD/G/jQ+azlY7mOFCGvFGWAaY7YpdFvPr+evzHds3LyUnSRu4u5VAId5SM
 8ooBXx6yvcCUSMhGYPczc78VQDTQR/9NuLL78RJKvo4nxS8rBj1Fud/8J/AZyeHH3bTiVfQeWMY
 w+W97Q1NVgvxBjZ+ArM28xEkgHjhUPqXbiSnKzJBWWxlJP1Q+cJNGaLcy42YWncjw7RH60nh9Bd
 cnhM4tpGMHinOvLM/qj1kDldwySgrbwSvEUA0eV68bNjv5SupP80AOb2wiJSN0SuKbEDV6v52kM
 g5VWJj1YkJ/WJE9a79gogzfoJIULEGjs9+jmPm3bud2rxdFM/xc+6tNooaNv0ZgUvf7CK5awaXJ
 JhdqT4JHwtvBKze/j9JrSDP95KgCZ+MQuYQMgvKFNkgHz5RKKsJM4v248n9q5IhUnzGJGIqQ/Xe
 dRg==
X-Received: by 2002:a05:701b:4502:20b0:152:9e88:daaa with SMTP id
 a92af1059eb24-1b55690040amr38369831c88.36.1796203172530; 
 Wed, 02 Dec 2026 01:19:32 -0800 (PST)
Received: from debian-zde-02.taild3f7fd.ts.net (45.62.118.35.16clouds.com.
 [45.62.118.35]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386aa203267sm78055110eec.0.2026.12.02.01.19.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:19:32 -0800 (PST)
From: Daoen Zeng <daoen.zeng@gmail.com>
To: qemu-devel@nongnu.org
Cc: kraxel@redhat.com, marcandre.lureau@redhat.com, farosas@suse.de,
 lvivier@redhat.com, pbonzini@redhat.com, daoen.zeng@gmail.com
Subject: [PATCH v2 2/2] tests/qtest: add test for audio cleanup on exit
Date: Wed,  2 Dec 2026 04:18:42 -0500
Message-ID: <20261202091842.1469600-3-daoen.zeng@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202091842.1469600-1-daoen.zeng@gmail.com>
References: <20261202091842.1469600-1-daoen.zeng@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1230;
 envelope-from=daoen.zeng@gmail.com; helo=mail-dl1-x1230.google.com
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


