Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 324BD606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ojtRsRwo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbOWs-0002ps-Q6; Wed, 09 Dec 2026 15:44:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbOWi-0002ln-Sy
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:44:38 -0500
Received: from mail-yw1-x1129.google.com ([2607:f8b0:4864:20::1129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbOWg-0008Vi-PM
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:44:36 -0500
Received: by mail-yw1-x1129.google.com with SMTP id
 00721157ae682-8b724a664ebso13234237b3.2
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 12:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796849073; x=1797453873; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fxvulLFQiZyU/hTU/h3Yqr6+xX7T9Wrqs0MWh+NvIQo=;
 b=ojtRsRwoTmYP94vV1UYbumr6Tj6MXEFxuimZzQ3995sCzBrz3FvcDFIHTR+R9d/CcA
 p3E47Zgjy7+9NFxNIbvDSrCSA3ZnxIG/j3flF16FerMDrU5dRwTpl//Yoje9bZbGMq4J
 jVJRn2GhfFggg+2F2y9ivdVMFBgoh/0pLcUoOtwIunScAOhiHm8nihnKc/ANMki1AoSC
 MdR3u7sORg4LiSrZGksYaHcvwxIF0MlCZZ5rl8G7ihIstNHlJDEFfkrx/fXxJpb7Fo4u
 67WhblNTLq6euDPS5zShb2xDDqNET/kQ3Na4uqk6N6qpOmc1+97YiljX447rAx4fTY0+
 we/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796849073; x=1797453873;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fxvulLFQiZyU/hTU/h3Yqr6+xX7T9Wrqs0MWh+NvIQo=;
 b=eFe/yNps6aBGPG5MBXSyrq/6LkWhH5uiCgMTxjcp7r6oHjzjKeTA+P/u/Mw/QIN0US
 ky8HwfYdqGoEdIrBnLAkLOfRmElmcibeKhL2IC0uIONyxhToMF6pf9/5nULrP8b3ObNb
 INuObMFPX4pTgLk8U+4C/ODkL8Zw8FBgF5qqKRzG47cSeIyjgsaT3UmZ0rj61wGBqImQ
 7jmJd3mp15xLZ/8yQKyPPT57OLIWCzfKGuN5iQ8T8bX3gDzo1SctkUKZ4EXPQbQe+DjC
 0jFQzDYKyTMhcY5qVkYPsIXrqoNHOUf6t6RoOGhyupT5mpsmAKPIg60sZRzO2hrin9l0
 c31w==
X-Gm-Message-State: APuU4Z/ox3J1UOe64f3SgTJbjutjGmn7K+fKz/NYxS13apYPfO0BT/GJ
 plFTcR45fidSuzYtp1yLgfN5dnPXuiqbh/hv+QLwac4UP9zppMo8mtP6
X-Gm-Gg: AZFdTZcrAbQG6xf3TK5CHq40dc3U/w7dUnEr3KNvY2EkL0UNk5xWmu2MbFi9Ez+xefq
 YdMRB5aS9kxIVnvrKXwjk5evnQGQT2We7qvcr75VsEY31IvsU/bUrKVxCdM65uFVA0gjuYsJeOy
 /4G3o2Ds6uRMXKbqV7C+/kDz2Nsmzk6i2HYXnCqcD1q7+cs7t9REVo9jRDJWQcoxXllzWdc9oG4
 n7Aha+EoXwcepWIY5pWhL+eEPQoh56J0wPDbRGA9XTs4A1LIl5xB0spEWEhoJ4kIwnSIXwEJCOh
 GGUqFJssL5hbjIG+s+BPwLPsnztmdKjOTw33/VP5VGYjqfPsr82OeWIJ6t5GZZcIjJpYbisJvTt
 1b/tJaxD11S5QThWOsgt3Kufv2YtZH5dk5m2MQqTo8nzPn5YzsMMmxDbDZiKKluuKtpswudpPJ1
 Rj64dkWt+pYQPbacVC+blJMPFJgJorMHKrmzc95CZSsImB6wfhFU6ZThyP4kw/pYSo4ALlbzDV5
 kumiUtl8HeEkpGLtkNtJmY6HtW0gCozNirGZwCSkWUwfbKyq67DibDMC27shCxjDEUxysSjup3l
 wapWvazcmIkshaEvtI8mJ9DBztPzk7eLnwOv1KZtd/o/PdFM+r9WL9+CRvVbUHNqUpAapAp19sI
 V1OfFj0ICzGHobviAmlDSDPP6Qw2alMZjyDN/e+4kqg==
X-Received: by 2002:a05:690c:113:b0:8b3:47ec:b206 with SMTP id
 00721157ae682-8b735aa1373mr14805647b3.32.1796849073369; 
 Wed, 09 Dec 2026 12:44:33 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7366ae312sm15107157b3.25.2026.12.09.12.44.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:44:32 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 09 Dec 2026 15:44:30 -0500
Subject: [PATCH 3/3] linux-user: add QEMU_MMAP_TOP for a kernel-like
 top-down layout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-hppa-user-stack-v1-3-63dc65238620@gmail.com>
References: <20261209-hppa-user-stack-v1-0-63dc65238620@gmail.com>
In-Reply-To: <20261209-hppa-user-stack-v1-0-63dc65238620@gmail.com>
To: qemu-devel@nongnu.org
Cc: Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Paolo Bonzini <pbonzini@redhat.com>, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8941; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=WRJFnPsUjR2GHUCJl+OHjaehT6PTeSNGYDUGl5g/h40=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIl966eEvz/UorViQ8WGV/sbpus/3IgOn33rNzVbE+3F
 1RfvPHKpuMjC4MYF8NMMUWWuPWKLLPadiz1OS39C2YOKxPIEGmRBgYgYGHgy03MKzXSMdIz1TbU
 MwQydIziIXJ6DBqZxcWlqUW6aQVFDnn5JYklmfl5xXr5Bal5BekFemmZaSUZGflFxalAI/TyUkt
 MXR3djAwNTCwdLcycLBxNTZydnQyd3BwdnV2djCzNTQycLR1NXC3NGbg4BWCu6a5h+B+ZmZeZu+
 VY5V/X7DkZVtzVahbCTO5KYZM4X61se2VS6s/IcMJ9b2yq70adLp0v80SW6y9fdPJ/9vNP8ltuz
 haNDb+wgwkA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::1129;
 envelope-from=mattst88@gmail.com; helo=mail-yw1-x1129.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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
2.56.1


