Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9658606A31F
	for <qemu-devel@archiver.kernel.org>; Sun,  6 Dec 2026 18:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeNRuVAR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaH9E-0007g3-PQ; Sun, 06 Dec 2026 13:39:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ralerrdirsardx@gmail.com>)
 id 1xaH94-0007fe-IH
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 13:39:36 -0500
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ralerrdirsardx@gmail.com>)
 id 1xaH92-0001OH-6t
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 13:39:34 -0500
Received: by mail-ed1-x533.google.com with SMTP id
 4fb4d7f45d1cf-6b4bd3d98bfso3194465a12.1
 for <qemu-devel@nongnu.org>; Sun, 06 Dec 2026 10:39:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796582370; x=1797187170; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=IYsR2OgHC82+4Tz+VqH33sckgMeOb2W97R8nqYkZwh8=;
 b=eeNRuVARc2JUHp2jpo7nZyhw9IUlR2OwSyQqJ1NuR4BgrtNYr9wWxjWe/yMxYcS8nm
 QTn2VL7j0La0JAz0oSn0TT5al4ABPPRbrU+T9tMW3l6qNZhaook6uOlyu/ZKT9SaIZ1b
 /ne+uirfyHT+2JJiPX80TBEpBSEsYWMPd7GkGZcmNkTogAPznWiJvrnvMZ5Tl+rFqiaO
 N5q/ATsUzqjBB1PzW78QgE2A88Zz9aiZEw8wbtFb9QrXD9S4kZqcVg2JtiIj/7hD6n1J
 rMtx09ExigYi/+LFg1kH8GEVsG2zmAmHGh7pEE8ehDWQf4L5q3YnyGERSOmwBB38/RWc
 3wVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796582370; x=1797187170;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IYsR2OgHC82+4Tz+VqH33sckgMeOb2W97R8nqYkZwh8=;
 b=ZCAqSsWMJtqMkoioie7U4pIl9JeejVmnDklbk/ptuxI5sPByIEf3/h2ZOxrC4G/+y2
 3jzy7nfB6H0YDe1iIw+7MUUksiFSkrDdGGTNOZbvM2M4ajUTsT0A+I/t2PN0QcQRyQRo
 T+gPKaiuO1srpRTx2Ypm31szFpRqH+hTWctuiP8fU1WnpFpsQ6mGT6AmhFpNc34vnzys
 9MVYLZnPXQedLzqicYSBTQoDSXOGs18uSr4JlUDb2x54CH1E4kTN1YfLtj/6aFYce3Kn
 Zs3EtcKalfchMBo/4JLTvjPIJGkG0yLA0M64DL5Lz9OwMeksU4QkTPAtD6pQ1XBUapYD
 2Pcg==
X-Gm-Message-State: AB4q+uEL5HxBCAZX2BoaeHg1c1bjdljq408sWa0lB/DN1yLuQPx/2X6T
 W8QluyY2D+pXwICAj8Br4ynnuUyLvsNZqaXi5w0KPOdwo7NfT16LFxLQBU/nklk4
X-Gm-Gg: AZFdTZfQ381AiHuQ0C3xty0MaOfUw/p4I2FkPahjo8Ki+7TahZDJUV2u9yJi14Yq/Wr
 yBdk4EOpox5h8fUFwwQ3cXaUXtubqI+IQLGqEgdZSj3IIGJmmfRe40xJSafrIg4QqwkkdIGC/Xt
 32xe5Z2kefTuIL+B8zkga5j+xQdTcmElPf8Z9Y/I6oXbQ0xsjrzHeuC3Gv/UonMSonljAXHviRw
 dUHfx7W42rxHTni7o4FBboLIBEeaNaccvBKH1GGWudg9Nvtovnp57f7eDpXr8RnN6uL5kjIsnLX
 3gaMABac4nC+guQTr3CfMFoEojdX9//aG4yXz76t23mglxGinlT3dQ39IHIGqWP2f/bBwXUqkiw
 JlczfhRWmQtW7h9kJVbCXRJICZYd3T7zXEorMqwIUJB3cXJjNv8GBhx6sLqE/cWsFXxbU97awBv
 b4Tny3zqkJblc4ysdugDA4vZ0sOdOQ+Xm9Q1aRuaicTJQbANDmT1pIQxk67M1Q3SdZct2u9eVcc
 DoEVtV8t20qrctw86jzxdneB2AIdKvIrJctOxSc3YoIPnWCgRoDGF5NGQcpHWUgFjzdAOWvvvx7
 H+/rXZOBOrXkYIYQbHwI20ml6lApZ0QQAB0aPxoDuJ2mBr9MtTmWZdYRuWYWKkF1Echcv/uvZoz
 Y2AxuENIxSMZfMi8U7B8=
X-Received: by 2002:a05:6402:4598:b0:6b8:8146:a115 with SMTP id
 4fb4d7f45d1cf-6bcc06136a1mr4115256a12.2.1796582369766; 
 Sun, 06 Dec 2026 10:39:29 -0800 (PST)
Received: from qblck ([138.249.199.206]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6bcbbff8f96sm2566417a12.27.2026.12.06.10.39.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 10:39:28 -0800 (PST)
From: Artemii Mashanov <ralerrdirsardx@gmail.com>
To: qemu-devel@nongnu.org
Cc: richard.henderson@linaro.org, qemu-arm@nongnu.org, laurent@vivier.eu,
 deller@gmx.de, pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 alex.bennee@linaro.org
Subject: [PATCH v4] linux-user: choose PIE load hints with room for brk growth
Date: Sun,  6 Dec 2026 21:39:11 +0300
Message-ID: <20261206183911.58189-1-ralerrdirsardx@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::533;
 envelope-from=ralerrdirsardx@gmail.com; helo=mail-ed1-x533.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When an x86_64 host cannot honor the preferred AArch64 PIE load
address, the kernel may place the main image just below an existing
mapping. The guest heap can then fail to grow by even 64 KiB.

For a main ET_DYN image without reserved guest address space, choose
the hint before calling target_mmap(). Reuse the guest-base probe to
look for a range away from the host brk with 16 MiB free above the
image. Keep a usable prelink address even if less space is available
above it.

Allow TCG tests to request static PIE linking. Add an AArch64 test
that grows the heap, writes and reads back a pattern, and restores
the original break.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4645
Signed-off-by: Artemii Mashanov <ralerrdirsardx@gmail.com>
---

Notes (qemu-4645-v4):
    Changes since v3
    
    - Remove the retry loop and choose the load hint before calling
      target_mmap().
    - Reuse the guest-base probe to avoid the host brk and find room
      for the guest heap to grow.

 common-user/probe-guest-base.c  | 110 ++++++++++++++++++++++++--------
 include/user/probe-guest-base.h |   3 +
 linux-user/elfload.c            |   3 +
 tests/tcg/aarch64/brk-pie.c     |  28 ++++++++
 tests/tcg/aarch64/meson.build   |   1 +
 tests/tcg/meson.build           |   8 ++-
 6 files changed, 124 insertions(+), 29 deletions(-)
 create mode 100644 tests/tcg/aarch64/brk-pie.c

diff --git a/common-user/probe-guest-base.c b/common-user/probe-guest-base.c
index 6f1247c..bdbba5a 100644
--- a/common-user/probe-guest-base.c
+++ b/common-user/probe-guest-base.c
@@ -19,6 +19,8 @@
 #define MAP_FIXED_NOREPLACE  (MAP_FIXED | MAP_EXCL)
 #endif
 
+#define BRK_GAP (16 * MiB)
+
 uintptr_t guest_base;
 bool have_guest_base;
 
@@ -50,6 +52,16 @@ static int pgb_try_mmap(uintptr_t addr, uintptr_t addr_last, bool keep)
     return ret;
 }
 
+static uintptr_t pgb_brk_last(uintptr_t brk)
+{
+    return brk + MIN(UINTPTR_MAX - brk, (uintptr_t)BRK_GAP - 1);
+}
+
+static bool pgb_near_brk(uintptr_t addr, uintptr_t last, uintptr_t brk)
+{
+    return addr <= pgb_brk_last(brk) && brk <= last;
+}
+
 /**
  * pgb_try_mmap_skip_brk(uintptr_t addr, uintptr_t size, uintptr_t brk)
  * @addr: host address
@@ -61,10 +73,8 @@ static int pgb_try_mmap(uintptr_t addr, uintptr_t addr_last, bool keep)
 static int pgb_try_mmap_skip_brk(uintptr_t addr, uintptr_t addr_last,
                                  uintptr_t brk, bool keep)
 {
-    uintptr_t brk_last = brk + 16 * MiB - 1;
-
     /* Do not map anything close to the host brk. */
-    if (addr <= brk_last && brk <= addr_last) {
+    if (pgb_near_brk(addr, addr_last, brk)) {
         return 0;
     }
     return pgb_try_mmap(addr, addr_last, keep);
@@ -190,9 +200,10 @@ static void pgb_fixed(const char *image_name, const PGBRange *image_range,
  * if we don't have the benefit of being able to access /proc/self/map.
  * It can potentially take a very long time as we can only dumbly iterate
  * up the host address space seeing if the allocation would work.
+ * For an optional ELF hint, only try the first candidate.
  */
 static uintptr_t pgb_find_fallback(const PGBAddrs *ga, uintptr_t align,
-                                   uintptr_t brk)
+                                   uintptr_t brk, bool exhaustive)
 {
     /* TODO: come up with a better estimate of how much to skip. */
     uintptr_t skip = sizeof(uintptr_t) == 4 ? MiB : GiB;
@@ -202,7 +213,7 @@ static uintptr_t pgb_find_fallback(const PGBAddrs *ga, uintptr_t align,
         if (pgb_try_mmap_set(ga, base, brk)) {
             return base;
         }
-        if (base >= -skip) {
+        if (!exhaustive || base >= -skip) {
             return -1;
         }
     }
@@ -262,27 +273,11 @@ static uintptr_t pgb_find_itree(const PGBAddrs *ga, IntervalTreeRoot *root,
     return pgb_try_mmap_set(ga, base, brk) ? base : -1;
 }
 
-static void pgb_dynamic(const char *image_name, const PGBRange *image_range,
-                        const PGBRange *commpage_range, uintptr_t align)
+static uintptr_t pgb_find_hole(const PGBAddrs *ga, uintptr_t align,
+                               bool exhaustive)
 {
     IntervalTreeRoot *root;
     uintptr_t brk, ret;
-    PGBAddrs ga;
-
-    /* Try the identity map first. */
-    if (pgb_addr_set(&ga, image_range, commpage_range, true)) {
-        brk = (uintptr_t)sbrk(0);
-        if (pgb_try_mmap_set(&ga, 0, brk)) {
-            guest_base = 0;
-            return;
-        }
-    }
-
-    /*
-     * Rebuild the address set for non-identity map.
-     * This differs in the mapping of the guest NULL page.
-     */
-    pgb_addr_set(&ga, image_range, commpage_range, false);
 
     root = read_self_maps();
 
@@ -290,7 +285,7 @@ static void pgb_dynamic(const char *image_name, const PGBRange *image_range,
     brk = (uintptr_t)sbrk(0);
 
     if (!root) {
-        ret = pgb_find_fallback(&ga, align, brk);
+        ret = pgb_find_fallback(ga, align, brk, exhaustive);
     } else {
         /*
          * Reserve the area close to the host brk.
@@ -298,13 +293,76 @@ static void pgb_dynamic(const char *image_name, const PGBRange *image_range,
          */
         IntervalTreeNode *b = g_new0(IntervalTreeNode, 1);
         b->start = brk;
-        b->last = brk + 16 * MiB - 1;
+        b->last = pgb_brk_last(brk);
         interval_tree_insert(b, root);
 
-        ret = pgb_find_itree(&ga, root, align, brk);
+        ret = pgb_find_itree(ga, root, align, brk);
         free_self_maps(root);
     }
 
+    return ret;
+}
+
+vaddr pgb_find_elf_hint(vaddr preferred, size_t size, bool prelinked)
+{
+    PGBAddrs ga = { .nbounds = 1 };
+    uintptr_t limit = MIN(guest_addr_max, UINTPTR_MAX - guest_base);
+    uintptr_t brk = (uintptr_t)sbrk(0);
+    uintptr_t image_last = size - 1, last, preferred_last, hint;
+
+    assert(!reserved_va);
+
+    if (!size || image_last > limit) {
+        return 0;
+    }
+    if (preferred > limit - image_last ||
+        pgb_near_brk(guest_base + preferred,
+                     guest_base + preferred + image_last, brk)) {
+        preferred = 0;
+    }
+    /* Allow room above the image for initial guest brk growth. */
+    if (BRK_GAP > limit - image_last) {
+        return preferred;
+    }
+    last = image_last + BRK_GAP;
+    /* Honour a usable prelink address even if the space above it is tight. */
+    preferred_last = prelinked ? image_last : last;
+    /* PGB adds each candidate guest address to these host bounds. */
+    ga.bounds[0] = (PGBRange){ guest_base, guest_base + preferred_last };
+
+    if (preferred && preferred <= limit - preferred_last &&
+        pgb_try_mmap_set(&ga, preferred, brk)) {
+        return preferred;
+    }
+    ga.bounds[0].hi = guest_base + last;
+    hint = pgb_find_hole(&ga, MAX(qemu_real_host_page_size(), TARGET_PAGE_SIZE),
+                         false);
+    /* With a tight RLIMIT_AS the image alone may still fit at preferred. */
+    return hint <= limit - last ? hint : preferred;
+}
+
+static void pgb_dynamic(const char *image_name, const PGBRange *image_range,
+                        const PGBRange *commpage_range, uintptr_t align)
+{
+    uintptr_t ret;
+    PGBAddrs ga;
+
+    /* Try the identity map first. */
+    if (pgb_addr_set(&ga, image_range, commpage_range, true)) {
+        if (pgb_try_mmap_set(&ga, 0, (uintptr_t)sbrk(0))) {
+            guest_base = 0;
+            return;
+        }
+    }
+
+    /*
+     * Rebuild the address set for non-identity map.
+     * This differs in the mapping of the guest NULL page.
+     */
+    pgb_addr_set(&ga, image_range, commpage_range, false);
+
+    ret = pgb_find_hole(&ga, align, true);
+
     if (ret == -1) {
         int w = target_long_bits() / 4;
 
diff --git a/include/user/probe-guest-base.h b/include/user/probe-guest-base.h
index d7492ef..f331e60 100644
--- a/include/user/probe-guest-base.h
+++ b/include/user/probe-guest-base.h
@@ -34,4 +34,7 @@ typedef struct PGBRange {
 void probe_guest_base(const char *image_name, const PGBRange *image_range,
                       const PGBRange *commpage_range);
 
+/* Select a load hint for a main PIE in an unreserved guest address space. */
+vaddr pgb_find_elf_hint(vaddr preferred, size_t size, bool prelinked);
+
 #endif
diff --git a/linux-user/elfload.c b/linux-user/elfload.c
index c188fa0..fae6ce9 100644
--- a/linux-user/elfload.c
+++ b/linux-user/elfload.c
@@ -1073,6 +1073,9 @@ static void load_elf_image(const char *image_name, const ImageSource *src,
         align_size += align - 1;
     }
 
+    if (ehdr->e_type == ET_DYN && pinterp_name && !reserved_va) {
+        load_addr = pgb_find_elf_hint(load_addr, align_size, range.lo != 0);
+    }
     load_addr = target_mmap(load_addr, align_size, PROT_NONE,
                             MAP_PRIVATE | MAP_ANON | MAP_NORESERVE |
                             (ehdr->e_type == ET_EXEC ? MAP_FIXED_NOREPLACE : 0),
diff --git a/tests/tcg/aarch64/brk-pie.c b/tests/tcg/aarch64/brk-pie.c
new file mode 100644
index 0000000..a3736ad
--- /dev/null
+++ b/tests/tcg/aarch64/brk-pie.c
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
diff --git a/tests/tcg/aarch64/meson.build b/tests/tcg/aarch64/meson.build
index 2033356..a9a21c5 100644
--- a/tests/tcg/aarch64/meson.build
+++ b/tests/tcg/aarch64/meson.build
@@ -8,6 +8,7 @@ tests += tcg_tests['multiarch-linux-user']['tests']
 # Base architecture tests
 tests += {
   '../arm/fcvt.c': {'cflags': '-lm', 'expected_output': 'fcvt.ref'},
+  'brk-pie.c': {'pie': true},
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
-- 
2.56.0


