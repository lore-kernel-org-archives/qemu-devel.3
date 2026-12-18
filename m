Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD5D606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 22:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9XZxnEr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeglC-0005QE-Q1; Fri, 18 Dec 2026 17:49:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xegkw-0005LY-0A
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:48:58 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xegks-0003sn-OH
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:48:53 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A4FBA43BF5;
 Fri, 18 Dec 2026 22:48:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED5FF1F000E7;
 Fri, 18 Dec 2026 22:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797634120;
 bh=Nj573jjrlUSzPdY9ITUFyK6zTioXuDCcMsPXpiYrF0Q=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Z9XZxnErl2H7himK8CFRAM1PoUDb2D2dy4YhxzGVc8FFYqV3BTnUStgkIbUmUWZKe
 mQu2Yl5KeBAUsW1KbmGl52pBmdU9dSTUAjVG5ZIRbNwJ3Khjt8gFkhSNZ1tGt2mvTT
 aJWs7hMBLuo+B44JJnpjThzVtoBGAK/++Dn2twlf4e8R9fjNhgnSJ2bXFkhzWT54PS
 wOCRBxL0tqwOn6yHXo6OgnyzhkVthLY6vMTyVsLZcmtXOKdL6HtKeV4k1TFGVl12zX
 pmDd9ptcMLFfSgyJE5k3nWnpaelmCinujrhQm+obovq9zoL8JXl0KVw1dANSbhrKGC
 UJDb7ypPyFyjw==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>,
 Artemii Mashanov <ralerrdirsardx@gmail.com>
Subject: [PULL 02/19] linux-user/x86_64: fix modify_ldt ABI and lm handling
Date: Fri, 18 Dec 2026 23:48:15 +0100
Message-ID: <20261218224833.3097-3-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218224833.3097-1-deller@kernel.org>
References: <20261218224833.3097-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.234.252.31; envelope-from=deller@kernel.org;
 helo=sea.source.kernel.org
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-25.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


