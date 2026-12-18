Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5619E606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 22:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=frKiPLUs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeglP-0005cu-PA; Fri, 18 Dec 2026 17:49:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xegks-0005Il-M7
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:48:52 -0500
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xegkp-0004LU-Ej
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:48:50 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D836460D50;
 Fri, 18 Dec 2026 22:48:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02E781F000D9;
 Fri, 18 Dec 2026 22:48:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797634126;
 bh=FqaQe+uFZ6lAdGdCwP0pc+LD6aB8mI34pH+k8UdXRjU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=frKiPLUsK8oelvQP++4rSSGH2OoDOVw5HYlzNmZsMu58FGQhBT+Yzippc1X2rcOoi
 p954ldVE32mXe4KDi53e/hR+8YR6pcRnsTbFSp/d6gL8x7SFVMlpSJg91tZuLdGWaj
 cFbzbyhRMG2dTg+u2NtKbStBobnZiWFjz97rF9fqohH8EyAKeloBu++YoM79kaPFEL
 fv2sAwwRJ23SKrebUBStwxYiSDAzIFz3W1DCV6cCveAN1Pu+0wnXIDUC2gRfHq3d1K
 A4+By4T6rjw3DOgL8k4y/zmnGjNA9ChUeZHNe3Ajz8dKjZ2gFyOQwR0R2nAjo2QAhw
 /8acWoXOFo5PA==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>,
 Matt Turner <mattst88@gmail.com>
Subject: [PULL 05/19] linux-user: add QEMU_MMAP_TOP for a kernel-like top-down
 layout
Date: Fri, 18 Dec 2026 23:48:18 +0100
Message-ID: <20261218224833.3097-6-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218224833.3097-1-deller@kernel.org>
References: <20261218224833.3097-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2600:3c04:e001:324:0:1991:8:25;
 envelope-from=deller@kernel.org; helo=tor.source.kernel.org
X-Spam_score_int: -52
X-Spam_score: -5.3
X-Spam_bar: -----
X-Spam_report: (-5.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matt Turner <mattst88@gmail.com>

With QEMU_MMAP_TOP=address, an mmap without a hint takes the highest
free range below the address, and an upward-growing stack is mapped at
the address. A parisc kernel places its mmaps below mmap_upper_limit()
and its stack at the same address: 0xfff00000 less the hard stack
limit, or less 100 MiB (CONFIG_STACK_MAX_DEFAULT_SIZE_MB) when that
limit is unlimited.

On a c8000 under setarch -R, a static glibc program gets its stack at
0xf9b00000, the vdso at 0xf9aff000, glibc's function descriptor page at
0xf9afe000, and its mmap'd mallocs below that. QEMU_MMAP_TOP=0xf9b00000
reproduces those addresses, so a plugin that models virtually indexed
caches sees the machine's sets.

Signed-off-by: Matt Turner <mattst88@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 accel/tcg/user-exec.c          | 29 +++++++++++++++++++++++++++++
 docs/user/main.rst             | 11 +++++++++++
 include/user/mmap.h            |  6 ++++++
 include/user/page-protection.h |  8 ++++++++
 linux-user/elfload.c           | 17 +++++++++++++----
 linux-user/main.c              | 20 ++++++++++++++++++++
 linux-user/mmap.c              | 11 +++++++++++
 7 files changed, 98 insertions(+), 4 deletions(-)

diff --git a/accel/tcg/user-exec.c b/accel/tcg/user-exec.c
index a35aca7889..6062a50584 100644
--- a/accel/tcg/user-exec.c
+++ b/accel/tcg/user-exec.c
@@ -580,6 +580,35 @@ bool page_check_range_empty(vaddr start, vaddr last)
     return pageflags_find(start, last) == NULL;
 }
 
+vaddr page_find_range_empty_topdown(vaddr min, vaddr max, vaddr len,
+                                   vaddr align)
+{
+    assert(min <= max);
+    assert(max <= guest_addr_max);
+    assert(len != 0);
+    assert(is_power_of_2(align));
+    assert_memory_lock();
+
+    while (max - min >= len - 1) {
+        vaddr start = (max - (len - 1)) & -align;
+        PageFlagsNode *p;
+
+        if (start < min) {
+            break;
+        }
+        p = pageflags_find(start, start + len - 1);
+        if (!p) {
+            return start;
+        }
+        /* Every window from MIN up to START starts inside P.  */
+        if (p->itree.start <= min) {
+            break;
+        }
+        max = p->itree.start - 1;
+    }
+    return -1;
+}
+
 vaddr page_find_range_empty(vaddr min, vaddr max, vaddr len, vaddr align)
 {
     vaddr len_m1, align_m1;
diff --git a/docs/user/main.rst b/docs/user/main.rst
index aef33bfd9a..3073656222 100644
--- a/docs/user/main.rst
+++ b/docs/user/main.rst
@@ -101,6 +101,17 @@ Command line options
    bytes). \"G\", \"M\", and \"k\" suffixes may be used when specifying
    the size.
 
+``-mmap-top address``
+   Allocate an mmap without an address hint at the highest free range
+   below the address, as Linux does, and map a stack that grows up (on
+   hppa) at the address. The address must lie in the reserved guest
+   address space (``-R``), which is reserved by default for 32-bit
+   guests on 64-bit hosts. To reproduce an hppa process's layout under
+   ``setarch -R``, use 0xfff00000 less the hard stack limit, or less 100
+   MiB if that limit is unlimited: 0xf9b00000. With a finite limit, also
+   pass ``-s`` no larger than 0xfff00000 less the address, because QEMU
+   maps the whole stack up front.
+
 Debug options:
 
 ``-d item1,...``
diff --git a/include/user/mmap.h b/include/user/mmap.h
index 4d5e9aac70..d25bc91357 100644
--- a/include/user/mmap.h
+++ b/include/user/mmap.h
@@ -15,6 +15,12 @@
  */
 extern abi_ulong mmap_next_start;
 
+/*
+ * mmap_top: if nonzero, an mmap without a hint takes the highest free
+ * range below it, and an upward-growing stack is mapped at it.
+ */
+extern abi_ulong mmap_top;
+
 int target_mprotect(abi_ulong start, abi_ulong len, int prot);
 
 abi_long target_mmap(abi_ulong start, abi_ulong len, int prot,
diff --git a/include/user/page-protection.h b/include/user/page-protection.h
index 41b23e72fc..21948f9070 100644
--- a/include/user/page-protection.h
+++ b/include/user/page-protection.h
@@ -77,6 +77,14 @@ bool page_check_range_empty(vaddr start, vaddr last);
  */
 vaddr page_find_range_empty(vaddr min, vaddr max, vaddr len, vaddr align);
 
+/**
+ * page_find_range_empty_topdown
+ *
+ * As page_find_range_empty, but return the highest such x.
+ */
+vaddr page_find_range_empty_topdown(vaddr min, vaddr max, vaddr len,
+                                   vaddr align);
+
 /**
  * page_get_target_data
  * @address: guest virtual address
diff --git a/linux-user/elfload.c b/linux-user/elfload.c
index 477c0c4a5c..3cb9cf3cc7 100644
--- a/linux-user/elfload.c
+++ b/linux-user/elfload.c
@@ -399,8 +399,8 @@ static abi_ulong copy_elf_strings(int argc, char **argv, char *scratch,
 static abi_ulong setup_arg_pages(struct linux_binprm *bprm,
                                  struct image_info *info)
 {
-    abi_ulong size, error, guard;
-    int prot;
+    abi_ulong size, error, guard, start = 0;
+    int prot, flags = MAP_PRIVATE | MAP_ANONYMOUS;
 
     size = guest_stack_size;
     if (size < STACK_LOWER_LIMIT) {
@@ -421,8 +421,17 @@ static abi_ulong setup_arg_pages(struct linux_binprm *bprm,
     if (info->exec_stack) {
         prot |= PROT_EXEC;
     }
-    error = target_mmap(0, size + guard, prot,
-                        MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+    if (!STACK_GROWS_DOWN && mmap_top) {
+        if (size - 1 > guest_addr_max - mmap_top) {
+            fprintf(stderr, "-mmap-top: the " TARGET_ABI_FMT_lu "-byte stack "
+                    "does not fit above the address; reduce it with -s\n",
+                    size);
+            exit(EXIT_FAILURE);
+        }
+        start = mmap_top;
+        flags |= MAP_FIXED_NOREPLACE;
+    }
+    error = target_mmap(start, size + guard, prot, flags, -1, 0);
     if (error == -1) {
         perror("mmap stack");
         exit(-1);
diff --git a/linux-user/main.c b/linux-user/main.c
index 60a695b7ca..66f4e5b625 100644
--- a/linux-user/main.c
+++ b/linux-user/main.c
@@ -317,6 +317,17 @@ static void handle_arg_argv0(const char *arg)
     argv0 = strdup(arg);
 }
 
+static void handle_arg_mmap_top(const char *arg)
+{
+    unsigned long val;
+
+    if (qemu_strtoul(arg, NULL, 0, &val) < 0 || val != (abi_ulong)val) {
+        fprintf(stderr, "Bad -mmap-top address '%s'\n", arg);
+        exit(EXIT_FAILURE);
+    }
+    mmap_top = val & TARGET_PAGE_MASK;
+}
+
 static void handle_arg_stack_size(const char *arg)
 {
     char *p;
@@ -485,6 +496,9 @@ static const struct qemu_argument arg_table[] = {
      "path",       "set the elf interpreter prefix to 'path'"},
     {"s",          "QEMU_STACK_SIZE",  true,  handle_arg_stack_size,
      "size",       "set the stack size to 'size' bytes"},
+    {"mmap-top",   "QEMU_MMAP_TOP",    true,  handle_arg_mmap_top,
+     "address",    "allocate mmaps top-down below 'address', "
+                   "and map an upward-growing stack at it"},
     {"cpu",        "QEMU_CPU",         true,  handle_arg_cpu,
      "model",      "select CPU (-cpu help for list)"},
     {"E",          "QEMU_SET_ENV",     true,  handle_arg_set_env,
@@ -844,6 +858,12 @@ int main(int argc, char **argv, char **envp)
         /* MAX_RESERVED_VA + 1 is a large power of 2, so is aligned. */
         reserved_va = max_reserved_va;
     }
+    if (mmap_top && (!reserved_va || mmap_top > reserved_va ||
+                     mmap_top <= mmap_min_addr)) {
+        fprintf(stderr, "-mmap-top needs an address above mmap_min_addr "
+                "in the reserved guest address space (-R)\n");
+        exit(EXIT_FAILURE);
+    }
     if (reserved_va != 0) {
         guest_addr_max = reserved_va;
     } else if (MIN(TARGET_VIRT_ADDR_SPACE_BITS, TARGET_ABI_BITS) <= 32) {
diff --git a/linux-user/mmap.c b/linux-user/mmap.c
index dd957db55a..61bf46bb67 100644
--- a/linux-user/mmap.c
+++ b/linux-user/mmap.c
@@ -416,6 +416,7 @@ static bool mmap_frag(abi_ulong real_start, abi_ulong start, abi_ulong last,
 abi_ulong task_unmapped_base;
 abi_ulong elf_et_dyn_base;
 abi_ulong mmap_next_start;
+abi_ulong mmap_top;
 
 /*
  * Subroutine of mmap_find_vma, used when we have pre-allocated
@@ -453,6 +454,16 @@ abi_ulong mmap_find_vma(abi_ulong start, abi_ulong size, abi_ulong align)
 
     align = MAX(align, host_page_size);
 
+    /*
+     * With mmap_top set, an mmap without a hint takes the highest free range
+     * below it, as the kernel's top-down layout does.
+     */
+    if (start == 0 && mmap_top) {
+        return page_find_range_empty_topdown(mmap_min_addr, mmap_top - 1,
+                                             ROUND_UP(size, host_page_size),
+                                             align);
+    }
+
     /* If 'start' == 0, then a default start address is used. */
     if (start == 0) {
         start = mmap_next_start;
-- 
2.54.0


