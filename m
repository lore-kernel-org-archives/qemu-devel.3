Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35733606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 03:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wfh7ZJ2h
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf83x-0000rm-Ks; Sat, 19 Dec 2026 22:58:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xf83v-0000qI-H6
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:58:19 -0500
Received: from tor.source.kernel.org ([172.105.4.254])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xf83s-00066n-DW
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:58:19 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BEF1860D23;
 Sun, 20 Dec 2026 03:58:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 977371F000D9;
 Sun, 20 Dec 2026 03:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797739094;
 bh=Nj573jjrlUSzPdY9ITUFyK6zTioXuDCcMsPXpiYrF0Q=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Wfh7ZJ2hgGBCLsoOv2XyXB7BL9uscS0U0uILuJgaH4G955RTD3wOtiDEvALPfgJdx
 +SOvJzU9X305VOylAfAObnd442l+pN7DSLUBkmK/pnVpI5ax2+zQ017rAHLiwPLC9R
 GHt27nDD5K5rQoQjUb0KAOwXi7oruA4J1PXoZGEI40JO9z1nPToZHbo2J5//4MbHRN
 eJv5gqSKzIW/xklPVjXziEkYL0/79As79zisERyv+RkSuWoUJ4WLHKHbOSbHhE8vOR
 Plj1rxkWnoRCR6cB/8tTDLSBCpsO0F+o7WkTbAxdXJoZffcC4m9oS34aNVejFFAqek
 t/y9k5yk/qU1g==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@gmx.de>
Subject: [PULL v2 02/18] linux-user/x86_64: fix modify_ldt ABI and lm handling
Date: Sun, 20 Dec 2026 04:57:52 +0100
Message-ID: <20261220035808.3555-3-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220035808.3555-1-deller@kernel.org>
References: <20261220035808.3555-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.105.4.254; envelope-from=deller@kernel.org;
 helo=tor.source.kernel.org
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.272,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-25.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Artemii Mashanov <ralerrdirsardx@gmail.com>

Linux uses a 16-byte user_desc on x86_64, with a 32-bit base_addr.
QEMU expects 24 bytes instead and rejects valid modify_ldt writes.

Use a 32-bit base_addr and swap it accordingly. Ignore lm when
building LDT entries, matching Linux. Add a shared i386/x86_64
regression test for the ABI size and descriptor contents.

Based on the diagnosis and proposed fix by naehrwert in issue #4691.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4691
Signed-off-by: Artemii Mashanov <ralerrdirsardx@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 linux-user/syscall.c               | 10 +----
 linux-user/x86_64/target_syscall.h |  4 +-
 tests/tcg/i386/meson.build         |  1 +
 tests/tcg/i386/modify-ldt.c        | 72 ++++++++++++++++++++++++++++++
 tests/tcg/x86_64/meson.build       |  1 +
 5 files changed, 78 insertions(+), 10 deletions(-)
 create mode 100644 tests/tcg/i386/modify-ldt.c

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index c4693c43ac..7023ea9f9f 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -6237,7 +6237,7 @@ static abi_long write_ldt(CPUX86State *env,
     struct target_modify_ldt_ldt_s ldt_info;
     struct target_modify_ldt_ldt_s *target_ldt_info;
     int seg_32bit, contents, read_exec_only, limit_in_pages;
-    int seg_not_present, useable, lm;
+    int seg_not_present, useable;
     uint32_t *lp, entry_1, entry_2;
 
     if (bytecount != sizeof(ldt_info))
@@ -6245,7 +6245,7 @@ static abi_long write_ldt(CPUX86State *env,
     if (!lock_user_struct(VERIFY_READ, target_ldt_info, ptr, 1))
         return -TARGET_EFAULT;
     ldt_info.entry_number = tswap32(target_ldt_info->entry_number);
-    ldt_info.base_addr = tswapal(target_ldt_info->base_addr);
+    ldt_info.base_addr = tswap32(target_ldt_info->base_addr);
     ldt_info.limit = tswap32(target_ldt_info->limit);
     ldt_info.flags = tswap32(target_ldt_info->flags);
     unlock_user_struct(target_ldt_info, ptr, 0);
@@ -6258,11 +6258,6 @@ static abi_long write_ldt(CPUX86State *env,
     limit_in_pages = (ldt_info.flags >> 4) & 1;
     seg_not_present = (ldt_info.flags >> 5) & 1;
     useable = (ldt_info.flags >> 6) & 1;
-#ifdef TARGET_ABI32
-    lm = 0;
-#else
-    lm = (ldt_info.flags >> 7) & 1;
-#endif
     if (contents == 3) {
         if (oldmode)
             return -TARGET_EINVAL;
@@ -6309,7 +6304,6 @@ static abi_long write_ldt(CPUX86State *env,
         ((seg_not_present ^ 1) << 15) |
         (seg_32bit << 22) |
         (limit_in_pages << 23) |
-        (lm << 21) |
         0x7000;
     if (!oldmode)
         entry_2 |= (useable << 20);
diff --git a/linux-user/x86_64/target_syscall.h b/linux-user/x86_64/target_syscall.h
index 68f55f8e7b..06f3af5c31 100644
--- a/linux-user/x86_64/target_syscall.h
+++ b/linux-user/x86_64/target_syscall.h
@@ -17,7 +17,7 @@
 #if 0 // Redefine this
 struct target_modify_ldt_ldt_s {
 	unsigned int  entry_number;
-        abi_ulong     base_addr;
+        abi_uint      base_addr;
 	unsigned int  limit;
 	unsigned int  seg_32bit:1;
 	unsigned int  contents:2;
@@ -30,7 +30,7 @@ struct target_modify_ldt_ldt_s {
 #else
 struct target_modify_ldt_ldt_s {
 	unsigned int  entry_number;
-        abi_ulong     base_addr;
+        abi_uint      base_addr;
 	unsigned int  limit;
         unsigned int flags;
 };
diff --git a/tests/tcg/i386/meson.build b/tests/tcg/i386/meson.build
index 02ac2bbd6c..d80522ad34 100644
--- a/tests/tcg/i386/meson.build
+++ b/tests/tcg/i386/meson.build
@@ -8,6 +8,7 @@ tests += {
   'hello-i386.c': {
     'cflags': ['-ffreestanding', '-fno-stack-protector', '-nostdlib'],
   },
+  'modify-ldt.c': {},
   'test-aes.c': {'cflags': ['-O1', '-msse2', '-maes']},
   'test-i386-adcox.c': {'cflags': ['-O2']},
   'test-i386-blendv.c': {'cflags': ['-msse4.1']},
diff --git a/tests/tcg/i386/modify-ldt.c b/tests/tcg/i386/modify-ldt.c
new file mode 100644
index 0000000000..4bfa4eadcb
--- /dev/null
+++ b/tests/tcg/i386/modify-ldt.c
@@ -0,0 +1,72 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+#define _GNU_SOURCE
+#include <asm/ldt.h>
+#include <assert.h>
+#include <errno.h>
+#include <stdint.h>
+#include <sys/syscall.h>
+#include <unistd.h>
+
+static void check_entry(const struct user_desc *desc, int func,
+                        uint64_t expected)
+{
+    uint64_t entries[2];
+
+    assert(syscall(SYS_modify_ldt, func, desc, sizeof(*desc)) == 0);
+    assert(syscall(SYS_modify_ldt, 0, entries, sizeof(entries)) ==
+           sizeof(entries));
+    /* Linux sets the accessed bit when installing a descriptor. */
+    assert((entries[desc->entry_number] & ~(UINT64_C(1) << 40)) == expected);
+}
+
+int main(void)
+{
+    struct user_desc desc = {
+        .entry_number = 1,
+        .base_addr = 0x89abcdef,
+        .limit = 0x54321,
+        .seg_32bit = 1,
+        .limit_in_pages = 1,
+        .useable = 1,
+    };
+    const unsigned int invalid_sizes[] = {0, 15, 17, 24};
+
+    _Static_assert(sizeof(desc) == 16, "modify_ldt user_desc must be 16 bytes");
+    for (unsigned int i = 0;
+         i < sizeof(invalid_sizes) / sizeof(invalid_sizes[0]); i++) {
+        long ret = syscall(SYS_modify_ldt, 0x11, &desc, invalid_sizes[i]);
+
+        /* Linux returns int-sized errors; libc may have translated them. */
+        assert((int)ret == -EINVAL || (ret == -1 && errno == EINVAL));
+    }
+    for (int func = 1; func <= 0x11; func += 0x10) {
+        for (int contents = MODIFY_LDT_CONTENTS_DATA;
+             contents <= MODIFY_LDT_CONTENTS_CODE; contents += 2) {
+            uint64_t expected = UINT64_C(0x89c5f2abcdef4321);
+
+            desc.contents = contents;
+            if (contents == MODIFY_LDT_CONTENTS_CODE) {
+                expected |= UINT64_C(1) << 43;
+            }
+            if (func == 0x11) {
+                expected |= UINT64_C(1) << 52;
+            }
+            check_entry(&desc, func, expected);
+#ifdef __x86_64__
+            desc.lm = 1;
+            check_entry(&desc, func, expected);
+            desc.lm = 0;
+#endif
+        }
+    }
+    desc = (struct user_desc) {
+        .entry_number = 1,
+        .read_exec_only = 1,
+        .seg_not_present = 1,
+    };
+#ifdef __x86_64__
+    desc.lm = 1;
+#endif
+    check_entry(&desc, 0x11, 0);
+    return 0;
+}
diff --git a/tests/tcg/x86_64/meson.build b/tests/tcg/x86_64/meson.build
index 1efb35cf2e..5de946944b 100644
--- a/tests/tcg/x86_64/meson.build
+++ b/tests/tcg/x86_64/meson.build
@@ -25,6 +25,7 @@ test_mmx_h = custom_target('test_mmx_h',
                            output: 'test-mmx.h')
 
 tests += {
+  '../i386/modify-ldt.c': {},
   '../i386/test-i386-ssse3.c': {},
   '../i386/test-3dnow.c': {
     'cflags': ['-I', meson.current_build_dir(),
-- 
2.54.0


