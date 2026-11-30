Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1005D606A32C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:51:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prt11nVb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYACq-0008B5-CT; Mon, 30 Nov 2026 17:50:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ralerrdirsardx@gmail.com>)
 id 1xYACo-00089m-AR
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 17:50:42 -0500
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ralerrdirsardx@gmail.com>)
 id 1xYACl-0004KU-Nl
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 17:50:41 -0500
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c4d28f75d62so1837997366b.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 14:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796079038; x=1796683838; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=u0x71e3xBOw37NfmbQjBFJeZtGhXoREpXqzL6JUojF8=;
 b=prt11nVbF3EIw9RN4APqAI9dMXmUU4OKls2fHDG8UYvja8P9lUEEFPK3pqAjVa270i
 ZfOlRmYVq99ILhLvf7Gnp1V0r7/2ESXwM0NYRm9QkLiUvmSKqREnG0X2eOryC4lyyErw
 O0anSMh3TXIyMOQd7e8wDirJfVctfGiCpTa1Laf0BdCdv4nZ7bPXCm7xDJqGFAdiN1ud
 kJoc9tgy1BT8SqMk8rV4E8An0dUSjMru18pE6KkZYkNj9VFwDlUOwfkOUvmnM7UUaSVg
 ElpNx5ehOVz9PUYxaMRRcBzFl+Zc0rreDVk4bg9iRmpfL4JMQF2gdZ57nPUDA0WKFOhy
 ZgQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796079038; x=1796683838;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=u0x71e3xBOw37NfmbQjBFJeZtGhXoREpXqzL6JUojF8=;
 b=IzjQjcdMBViWWtT+nQKK1CiQUPPKJAf+lUowyKjNYIIOWIV0ak/t287r97nySQIiax
 cbLogyw0N0io4bPhb3S2aySkR4Ag5VGRdeWYreffjQwXrH2wHwdL3jGTVCWIewUuaIul
 VX4purTDxZsz3IjRDVxkzGcYCps6ldjhaeqhLi8x/EhgjAskETb9p3pSLO1Lxvd46Vul
 GM3HPU+F3rjOjtTcq3HU4Ids/2zO7SvI4HAqQdrI5jCKVIoc4Gw6f2XrK43IzXbdkor7
 7elozo0m+/H1n9jBSwAbXWdQBKPluC8CLEqdE1v8fgGpfbGvKgpnNfzUkhEPTTWUALvs
 0Nzw==
X-Gm-Message-State: APuU4Z84IZtn9+UiYzAbWqnEWM1nu0LdhBXywilgLB0IgO6nhkIqYygW
 1nPTgMycwgJY0h51jVjBBoRQwE9khOaivI8ymbRKCzvczBg2PPLFxNLBQ3U8Tw==
X-Gm-Gg: AZFdTZfBx6bLZDv18Do5GrZgx3/X4h127rLyqKyhinHZeulRR5rzV1HxXkhQGAplJM1
 5FfCUSbTsOAHW8NlKwXJxQbC157Z99QJt1oHgL5BDMGP6ABJPMdpev5lHNvTO5B2KSI3eqaA2Lq
 LLycDsBiauzdeeVxMo5k7eMGdvtMp36/yEUhus964N4/nJPF5Fkkd3ViAJNG78EXzC2as7fmdsm
 lSOQg0CYId/owuQbsiAn4r3WQao8LT8L4kPlUriUJm+P59CIDE79B4kMNQhhylKgjh1BgN+TNod
 xDupep/ovCmJuaufrFq7eEKe9qKmBfo4GOKJJXFk1n8C375VBIRmY4z6FcPWTRzK9WpJN+M/yNx
 WWCGf9odmCqtIa5ljKZqO8R/2W9b8CC2gyN88TsWG2FQXzH+fg2YLj0ElJjnM7peNN3MTwE0uxn
 LBpMA8Jfq7+vOg/c0y/ygJ/U12+xdXpWLaXfz6N5upHg7hEpIrdq4YMGhVPl4tiT+vHei4uMoS7
 +lTu474SFIrYWf9m1fbOfTA6glViJiusbo43aBNqyXoD5Szgvbw9VR/rfkWCDsCRKnbrOiNtSxx
 i2nyNPs1kcLQT0kDzrlXtEUssJml9lbpwefIeHmQmDfTkOJeQ9FJmDVqoXIiY3rygjucFrMXcJn
 D3hXLAPakSRWMP5Cbvfx8p3krXBO0whra6fcEPw==
X-Received: by 2002:a17:907:fd15:b0:c50:f1c5:f815 with SMTP id
 a640c23a62f3a-c513ab49777mr2798866066b.31.1796079037611; 
 Mon, 30 Nov 2026 14:50:37 -0800 (PST)
Received: from qblck ([163.245.50.18]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513ae9dc7asm1211677866b.41.2026.11.30.14.50.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 14:50:37 -0800 (PST)
From: raaller <ralerrdirsardx@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, laurent@vivier.eu, deller@gmx.de,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 alex.bennee@linaro.org, Artemii Mashanov <ralerrdirsardx@gmail.com>
Subject: [PATCH v2] linux-user: retry ignored ELF load hints for PIE
 executables
Date: Tue,  1 Dec 2026 01:50:27 +0300
Message-ID: <20261130225027.115785-1-ralerrdirsardx@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261128223749.347734-1-ralerrdirsardx@gmail.com>
References: <20261128223749.347734-1-ralerrdirsardx@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::62d;
 envelope-from=ralerrdirsardx@gmail.com; helo=mail-ej1-x62d.google.com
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

From: Artemii Mashanov <ralerrdirsardx@gmail.com>

On x86_64 hosts that cannot map the preferred AArch64 ET_DYN base,
mmap() may place the main image near QEMU's host mappings, causing
subsequent brk growth to fail.

Retry with lower page-aligned hints for main ET_DYN images without
reserved guest address space. Add an AArch64 static PIE regression
for heap growth, memory access and restoration of the original break.
Allow individual TCG tests to select static PIE linking.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4645
Signed-off-by: Artemii Mashanov <ralerrdirsardx@gmail.com>
---
 linux-user/elfload.c                | 24 +++++++++++++++++-------
 tests/tcg/aarch64/meson.build       |  1 +
 tests/tcg/meson.build               |  8 +++++---
 tests/tcg/multiarch/linux/brk-pie.c | 28 ++++++++++++++++++++++++++++
 4 files changed, 51 insertions(+), 10 deletions(-)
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
index 2033356..e3aeb81 100644
--- a/tests/tcg/aarch64/meson.build
+++ b/tests/tcg/aarch64/meson.build
@@ -8,6 +8,7 @@ tests += tcg_tests['multiarch-linux-user']['tests']
 # Base architecture tests
 tests += {
   '../arm/fcvt.c': {'cflags': '-lm', 'expected_output': 'fcvt.ref'},
+  '../multiarch/linux/brk-pie.c': {'pie': true},
   'pcalign-a64.c': {},
   'lse2-fault.c': {},
   'test-2248.c': {},
diff --git a/tests/tcg/meson.build b/tests/tcg/meson.build
index 01c0aaf..32e09a1 100644
--- a/tests/tcg/meson.build
+++ b/tests/tcg/meson.build
@@ -35,6 +35,7 @@ tcg_tests = {}
 #           'exe_name': ['provide an alternative binary name'],
 #           'test_name': ['provide an alternative test name'],
 #           'cflags': ['additional cflags to compile test', ...],
+#           'pie': bool,  # compile executable as PIE, default to false
 #           'depends': [meson_dependency, ...],
 #           'cc_feat': 'feature name, must be present in cc_feat_cflags',
 #           'qemu_args': ['qemu command line flags', ...],
@@ -324,8 +325,8 @@ foreach target, plan: tcg_tests
       # return a clear error if user misspell a setup entry
       foreach key, _ : setup
         allowed = ['exe_name', 'env_var', 'expected_output', 'cc_feat', 'cflags',
-                   'depends', 'gdb_feat', 'gdb_test', 'plugin_test', 'protocol',
-                   'qemu_args', 'test_name', 'wrapper']
+                   'depends', 'gdb_feat', 'gdb_test', 'pie', 'plugin_test',
+                   'protocol', 'qemu_args', 'test_name', 'wrapper']
         if key not in allowed
           error('unknown tcg setup entry \'' + key + '\' for test ' + src +
                 ' (possible: [' + ', '.join(allowed) + '])')
@@ -438,10 +439,11 @@ foreach target, plan: tcg_tests
 
       # build executable if needed
       if exe_name not in built_tests
+        static_flag = setup.get('pie', false) ? '-static-pie' : '-static'
         exe = custom_target(exe_name + '.test',
                             input: file,
                             command: [cc, '@INPUT@',
-                                      '-o', '@OUTPUT@', '-static',
+                                      '-o', '@OUTPUT@', static_flag,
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

Interdiff against v1:
  diff --git a/tests/tcg/aarch64/meson.build b/tests/tcg/aarch64/meson.build
  index 14e9d78..e3aeb81 100644
  --- a/tests/tcg/aarch64/meson.build
  +++ b/tests/tcg/aarch64/meson.build
  @@ -8,7 +8,7 @@ tests += tcg_tests['multiarch-linux-user']['tests']
   # Base architecture tests
   tests += {
     '../arm/fcvt.c': {'cflags': '-lm', 'expected_output': 'fcvt.ref'},
  -  '../multiarch/linux/brk-pie.c': {'static_pie': true},
  +  '../multiarch/linux/brk-pie.c': {'pie': true},
     'pcalign-a64.c': {},
     'lse2-fault.c': {},
     'test-2248.c': {},
  diff --git a/tests/tcg/meson.build b/tests/tcg/meson.build
  index 9c9698e..32e09a1 100644
  --- a/tests/tcg/meson.build
  +++ b/tests/tcg/meson.build
  @@ -35,7 +35,7 @@ tcg_tests = {}
   #           'exe_name': ['provide an alternative binary name'],
   #           'test_name': ['provide an alternative test name'],
   #           'cflags': ['additional cflags to compile test', ...],
  -#           'static_pie': false,
  +#           'pie': bool,  # compile executable as PIE, default to false
   #           'depends': [meson_dependency, ...],
   #           'cc_feat': 'feature name, must be present in cc_feat_cflags',
   #           'qemu_args': ['qemu command line flags', ...],
  @@ -325,8 +325,8 @@ foreach target, plan: tcg_tests
         # return a clear error if user misspell a setup entry
         foreach key, _ : setup
           allowed = ['exe_name', 'env_var', 'expected_output', 'cc_feat', 'cflags',
  -                   'depends', 'gdb_feat', 'gdb_test', 'plugin_test', 'protocol',
  -                   'qemu_args', 'static_pie', 'test_name', 'wrapper']
  +                   'depends', 'gdb_feat', 'gdb_test', 'pie', 'plugin_test',
  +                   'protocol', 'qemu_args', 'test_name', 'wrapper']
           if key not in allowed
             error('unknown tcg setup entry \'' + key + '\' for test ' + src +
                   ' (possible: [' + ', '.join(allowed) + '])')
  @@ -439,11 +439,11 @@ foreach target, plan: tcg_tests
   
         # build executable if needed
         if exe_name not in built_tests
  -        link_flag = setup.get('static_pie', false) ? '-static-pie' : '-static'
  +        static_flag = setup.get('pie', false) ? '-static-pie' : '-static'
           exe = custom_target(exe_name + '.test',
                               input: file,
                               command: [cc, '@INPUT@',
  -                                      '-o', '@OUTPUT@', link_flag,
  +                                      '-o', '@OUTPUT@', static_flag,
                                         '-MMD', '-MF', '@DEPFILE@',
                                         '-Wall', '-Werror',
                                         '-O0', '-g', '-fno-strict-aliasing',
-- 
2.56.0


