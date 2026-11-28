Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13835606A321
	for <qemu-devel@archiver.kernel.org>; Sat, 28 Nov 2026 22:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQjnlS8k
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXR3d-0000ow-NP; Sat, 28 Nov 2026 17:38:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ralerrdirsardx@gmail.com>)
 id 1xXR3c-0000oO-0W
 for qemu-devel@nongnu.org; Sat, 28 Nov 2026 17:38:12 -0500
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ralerrdirsardx@gmail.com>)
 id 1xXR3Z-0000qy-UZ
 for qemu-devel@nongnu.org; Sat, 28 Nov 2026 17:38:11 -0500
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-c511c0e2826so1057192766b.0
 for <qemu-devel@nongnu.org>; Sat, 28 Nov 2026 14:38:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795905487; x=1796510287; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=573weiyl1f9e6lLf77mly0WBESZq53mRWviZvrQ2tLg=;
 b=tQjnlS8kqGxNtKqa3r9A4DtDbacdLZv0kjm5xOFXHJyZmZqT59kDP9NP8qvuDabsDY
 OGTJlqsYxuibMxEW88QFOLTNJZgEgDLadu7O78KxS97umthJ6M5c8gSPyThnYHn7Fzsv
 wV4MSOPEQdUUazbh7oqy365Wk78/VY8X/xe6lm124HlIWb1bTm89FnGg68sl3jVXH7jf
 3aiyh3EyhqRYtfaHtVC5Q9TYyGZzEzdgcRScHm55xAxdNrZtjO2k/tj89D5GV3p5HD2z
 gaAu4CU2JhokpLL4Emzuc2bx/F82LLhKKSojkZXbuI/g5QTx7D/m5q4U7NidOEjdQz1I
 I4nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795905487; x=1796510287;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=573weiyl1f9e6lLf77mly0WBESZq53mRWviZvrQ2tLg=;
 b=GNC/KZl8ZsIajiYyGWhVv4WTZrjaPIumcIaSKdJHmrK6mbabfLUr0US4xfwosvNJe6
 95+0gEoJ6Hinin7O7tqXNfNhVTiReVhnW+amfaiZaiwtr8wo3Ych1IYa/NBs32kE0qHO
 DPUD2CHzxEQJ8OIhH+aTF/TDyDE1t0CkGboLYCa26K+10D6t340pC4HBBmobiZzWGfdO
 CD36QT10m+5dM+yrXHq6y9jkJJnJTss3mht9uGtrmaVTBxaBMhjS0zv1WxZjBuHyPu/T
 7z0X7P8Km9ADR5hiKOTpKbfZkEY/1UgeAC4WvWNJmXe28l7lO9MdW51SO3r1yvViCuq5
 H3Qw==
X-Gm-Message-State: APuU4Z9TjcxDuHGDxvrAWjFTcrTO2GOmpqjxtvtp98l402n5LTgNh1m9
 l5qv9KirmF5P83lJAwHpyI4wOJQGKA/mHWc5dR4wFlS/WazlcEI4+5PC4AQPhg==
X-Gm-Gg: AZFdTZdUheewubjIp0I7VBCCA9yr2gOShbTz4gBJfQx5M9XDn8tuHv8hWkyRqdzFNdl
 FzGjpUYYonS2rK3lqjJJOVFaex8IsIcvkom/Y2+dBgA2WvwlKdR4hCYXbMH4chDEjDAuq11VYAE
 TKlFEEq4u6zl4iNfTRefZjhs3sEq6Laa6jl3TmNDwXyO/sjMYpdXX4ayzl7xWCrtIpZD8A2VagV
 RqJfDzEjelun011zE2fk8Un5pVRF2sGs5Pa7vkxh/yTZ73y7O5T330itfNTd4xaJRKFyn2ht0vV
 I8kIv2/9U9SfNtOuA3Q7xEPy/R42BKNBmP7QGNNOj1ob2netv1Jtnq0WDisy/3IYJuf3TlDC0fL
 TsqfHjgg8RUJcfTQChTLpagVQbkun9FuMMunP9Juz+aVKu0+s2C9xBhb6RJ1EvOOOOqJS3MfITV
 jZEZ1iIj0Heo2BDgnHncfk85eV//YFAv7q7+q07aEV2CXyLRizl4G4n1Om1VD+Ay5fODu9wEd9Q
 nH202O1jePjUTBAyOzOVEgyz/pTpZ9tFrdxj9DwSP0N1X7y0LE1LSWsvuWVK0C+CyFTcPPj/+Yq
 nzBn0dYP1H7hZmcR/0W7G+6NqZq7zhCqXyX8UgORJjSNQYVtQHPTIihtk8BgZMdvnFerYOtmW70
 u4z6/F66139ZZWvkj
X-Received: by 2002:a17:906:dc91:b0:c40:231:6ea1 with SMTP id
 a640c23a62f3a-c513ac48cd7mr2169873366b.43.1795905487379; 
 Sat, 28 Nov 2026 14:38:07 -0800 (PST)
Received: from qblck ([163.245.50.18]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513b01e242sm973537666b.82.2026.11.28.14.38.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 14:38:06 -0800 (PST)
From: Artemii Mashanov <ralerrdirsardx@gmail.com>
To: qemu-devel@nongnu.org
Cc: Artemii Mashanov <ralerrdirsardx@gmail.com>,
 Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 qemu-arm@nongnu.org
Subject: [PATCH] linux-user: retry ignored ELF load hints for PIE executables
Date: Sun, 29 Nov 2026 01:37:49 +0300
Message-ID: <20261128223749.347734-1-ralerrdirsardx@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::62e;
 envelope-from=ralerrdirsardx@gmail.com; helo=mail-ej1-x62e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On x86_64 hosts that cannot map the preferred AArch64 ET_DYN base,
mmap() may place the main image near qemu's host mappings, causing
subsequent brk growth to fail.

Retry with lower page-aligned hints for main ET_DYN images without
reserved guest address space. Add an AArch64 static pie regression
for heap growth, memory access and restoration of the original break.
Allow individual TCG tests to select static PIE linking.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4645
Signed-off-by: Artemii Mashanov <ralerrdirsardx@gmail.com>
---
 linux-user/elfload.c                | 24 +++++++++++++++++-------
 tests/tcg/aarch64/meson.build       |  1 +
 tests/tcg/meson.build               |  6 ++++--
 tests/tcg/multiarch/linux/brk-pie.c | 28 ++++++++++++++++++++++++++++
 4 files changed, 50 insertions(+), 9 deletions(-)
 create mode 100644 tests/tcg/multiarch/linux/brk-pie.c

diff --git a/linux-user/elfload.c b/linux-user/elfload.c
index c188fa0..f45326a 100644
--- a/linux-user/elfload.c
+++ b/linux-user/elfload.c
@@ -934,7 +934,7 @@ static void load_elf_image(const char *image_name, const ImageSource *src,
 {
     g_autofree struct elf_phdr *phdr = NULL;
     PGBRange range = { -1, 0 };
-    abi_ulong load_addr, load_bias, error, align;
+    abi_ulong load_addr, load_bias, error, align, mmap_hint;
     size_t reserve_size, align_size;
     int i, prot_exec;
     Error *err = NULL;
@@ -1073,12 +1073,22 @@ static void load_elf_image(const char *image_name, const ImageSource *src,
         align_size += align - 1;
     }
 
-    load_addr = target_mmap(load_addr, align_size, PROT_NONE,
-                            MAP_PRIVATE | MAP_ANON | MAP_NORESERVE |
-                            (ehdr->e_type == ET_EXEC ? MAP_FIXED_NOREPLACE : 0),
-                            -1, 0);
-    if (load_addr == -1) {
-        goto exit_mmap;
+    mmap_hint = load_addr;
+    for (;;) {
+        load_addr = target_mmap(mmap_hint, align_size, PROT_NONE,
+                                MAP_PRIVATE | MAP_ANON | MAP_NORESERVE |
+                                (ehdr->e_type == ET_EXEC
+                                 ? MAP_FIXED_NOREPLACE : 0),
+                                -1, 0);
+        if (load_addr == -1) {
+            goto exit_mmap;
+        }
+        if (ehdr->e_type != ET_DYN || pinterp_name == NULL || reserved_va ||
+            load_addr == mmap_hint || mmap_hint == 0) {
+            break;
+        }
+        target_munmap(load_addr, align_size);
+        mmap_hint = (mmap_hint / 2) & TARGET_PAGE_MASK;
     }
 
     if (align_size != reserve_size) {
diff --git a/tests/tcg/aarch64/meson.build b/tests/tcg/aarch64/meson.build
index 2033356..14e9d78 100644
--- a/tests/tcg/aarch64/meson.build
+++ b/tests/tcg/aarch64/meson.build
@@ -8,6 +8,7 @@ tests += tcg_tests['multiarch-linux-user']['tests']
 # Base architecture tests
 tests += {
   '../arm/fcvt.c': {'cflags': '-lm', 'expected_output': 'fcvt.ref'},
+  '../multiarch/linux/brk-pie.c': {'static_pie': true},
   'pcalign-a64.c': {},
   'lse2-fault.c': {},
   'test-2248.c': {},
diff --git a/tests/tcg/meson.build b/tests/tcg/meson.build
index 01c0aaf..9c9698e 100644
--- a/tests/tcg/meson.build
+++ b/tests/tcg/meson.build
@@ -35,6 +35,7 @@ tcg_tests = {}
 #           'exe_name': ['provide an alternative binary name'],
 #           'test_name': ['provide an alternative test name'],
 #           'cflags': ['additional cflags to compile test', ...],
+#           'static_pie': false,
 #           'depends': [meson_dependency, ...],
 #           'cc_feat': 'feature name, must be present in cc_feat_cflags',
 #           'qemu_args': ['qemu command line flags', ...],
@@ -325,7 +326,7 @@ foreach target, plan: tcg_tests
       foreach key, _ : setup
         allowed = ['exe_name', 'env_var', 'expected_output', 'cc_feat', 'cflags',
                    'depends', 'gdb_feat', 'gdb_test', 'plugin_test', 'protocol',
-                   'qemu_args', 'test_name', 'wrapper']
+                   'qemu_args', 'static_pie', 'test_name', 'wrapper']
         if key not in allowed
           error('unknown tcg setup entry \'' + key + '\' for test ' + src +
                 ' (possible: [' + ', '.join(allowed) + '])')
@@ -438,10 +439,11 @@ foreach target, plan: tcg_tests
 
       # build executable if needed
       if exe_name not in built_tests
+        link_flag = setup.get('static_pie', false) ? '-static-pie' : '-static'
         exe = custom_target(exe_name + '.test',
                             input: file,
                             command: [cc, '@INPUT@',
-                                      '-o', '@OUTPUT@', '-static',
+                                      '-o', '@OUTPUT@', link_flag,
                                       '-MMD', '-MF', '@DEPFILE@',
                                       '-Wall', '-Werror',
                                       '-O0', '-g', '-fno-strict-aliasing',
diff --git a/tests/tcg/multiarch/linux/brk-pie.c b/tests/tcg/multiarch/linux/brk-pie.c
new file mode 100644
index 0000000..a3736ad
--- /dev/null
+++ b/tests/tcg/multiarch/linux/brk-pie.c
@@ -0,0 +1,28 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+
+#define _DEFAULT_SOURCE
+#include <assert.h>
+#include <unistd.h>
+
+int main(void)
+{
+    enum { SIZE = 64 * 1024 };
+    void *initial = sbrk(0);
+    /* Keep heap accesses observable to the compiler. */
+    volatile unsigned char *heap = initial;
+
+    assert(initial != (void *)-1);
+    assert(sbrk(SIZE) == initial);
+    assert(sbrk(0) == (char *)initial + SIZE);
+
+    for (unsigned int i = 0; i < SIZE; i++) {
+        heap[i] = i;
+    }
+    for (unsigned int i = 0; i < SIZE; i++) {
+        assert(heap[i] == (unsigned char)i);
+    }
+
+    assert(sbrk(-SIZE) == (char *)initial + SIZE);
+    assert(sbrk(0) == initial);
+    return 0;
+}
-- 
2.56.0


