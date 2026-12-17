Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0A6606A329
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 23:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gVBnwkMG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKnx-00045o-PU; Thu, 17 Dec 2026 18:22:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeKni-0003xS-HD
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 18:22:20 -0500
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeKnb-00009T-1m
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 18:22:18 -0500
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso862239f8f.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 15:22:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797549729; x=1798154529; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IUVrPuCtvkTMlIKkI5iLDCPc2LVkP+rX6j197fNLKzk=;
 b=gVBnwkMGQz8yHHw8BceCvi/jpraplwEsdQIx8nq6sFjNAkpglIu88zd2eTfXEMUyNF
 Y0+EDxXtY8DSxPkPspsIsWMvXes7TzbPsKr5m7LY+uwA/5qJ5APsgENUbOmNKxk3E2++
 MpekzBcEoUc6d8CdlFc0TLddj3CLpSSVs7FTzNqlkFHv4mJuOBElRhjlNf836mHEOHy+
 ztHpj3Ng124JSK49OZ0hh2GJMkcjpUaSRDmYpYCXbijrXQxp8VGLwuy8inzghvtdXkfs
 fL/7ymOjX8McUQi9BVpPtcta36Du3TFFbiO2z8YRyDZr8372yKyOaT7yBPKbAS9uJL8L
 3Rlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797549729; x=1798154529;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IUVrPuCtvkTMlIKkI5iLDCPc2LVkP+rX6j197fNLKzk=;
 b=Kyzf28aUyM9XFcI3n9JN/yvx3ipykobEPbTbvPkbM8izJ7cW7XC+QQ6KPH4XuA+ga7
 vq0zlHSNpYDWMLTIREPGWWFxlZE53mbJs3KvpeJJu4dxk+8vv3vyklakisldjjGQoAbJ
 Ani9ao6I8ttj4Exg7uAhyAMv7khNCyAl7CisLnQRQCnT8XNuZTv38ma4CMR5Iq2b+RVZ
 jUjrb3u3BT7rMglPAhWDPaospdOBcKUuNAoRUqjmgpmcrwOQeabz+ZyjWXh/9NDfQqs5
 XrTYSTFQ4gwRDRYtJH3XeWpMjf+VCeZ2TsFg+SbhxA4TvjTOl4bSSImebPpSovqJ9oO6
 d0/g==
X-Gm-Message-State: AB4q+uH423kFkw1zDzLdDznAer3st5kKDq4xkzhi+Cpd6vVSru+i6O/n
 bT8S7mh0TOLSMkhXSi+wOps387o0XlFlFH6HvitG6ddGfyZRPEYCfVhw1V24DWGbuCs=
X-Gm-Gg: AZFdTZcYFMr5VmzVifV1Ifl+xhGefkDK7QTkoBux4FUcKHKLD7ejFEh0ZIpNTClYta8
 KI44RraXoPrbP/oeERb80a0THpiGiQI4BCZIsIiAuNsKuq4OS73CKpnmLNqJqz7GzJoEDbmXzxF
 EdVmI5ol8vpnzFpALqLxKhp1VGW8fKhvu6GQTMAhTSOaaG6ELIjLVPBXWXjNCVYZLfwJY17PWzx
 3hn9xZDBGeuix2cjpnQtNtKhZoj7zaiBhrZENZD3zVwg3opbPgbthGxzlbQg2d4pSL03hGdshpl
 9EMB448/Nzqv6mjj16UpM1xcwscKsbOpF4b74m5t4EEeqpWWUGjyrZdPDrI5OqNb4gThru4galA
 MPH7/liGUB8Xf5+GmUJxErT4UVjQmepk2gQz7r5I6ZiOaTHjVsX6Od/G3o2inDK7kMP3jBo24K+
 2MoPfCUERbBPqqdVqGe9y+5dtCNav3fLHoHeEVUXK6NPo9DBxg5ZFrtZoIUIwWM4bFpehkXT8/+
 RihnbstI3FDJWz/+xP/pRpL1BKDzYVQbcIm885ehnCW/0y0CBUMl/0P0GhgKXY2juT9zOBHExqS
 qWjM66a0NZSTGt3vyJYD2HZbF0me6VEyDcDFTWJmTp7avgrneQ==
X-Received: by 2002:a05:600c:3ba2:b0:4bd:8fea:5795 with SMTP id
 5b1f17b1804b1-4bda5ee1f50mr3061005e9.4.1797549729385; 
 Thu, 17 Dec 2026 15:22:09 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c327725sm15747652f8f.33.2026.12.17.15.22.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 15:22:07 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 169265FA0D;
 Thu, 17 Dec 2026 23:22:04 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Farman <farman@linux.ibm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, Bibo Mao <maobibo@loongson.cn>,
 Palmer Dabbelt <palmer@dabbelt.com>, Cornelia Huck <cohuck@redhat.com>,
 Weiwei Li <liwei1518@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-s390x@nongnu.org,
 qemu-riscv@nongnu.org, Matthew Rosato <mjrosato@linux.ibm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Xudong Zhang <boxzxd@gmail.com>,
 =?UTF-8?q?Ole=20Andr=C3=A9=20Vadla=20Ravn=C3=A5s?= <oleavr@frida.re>,
 David Hildenbrand <david@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Song Gao <17746591750@163.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Alistair Francis <alistair.francis@wdc.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH 5/9] accel/tcg: introduce STORE_GUARD and use in cputlb
Date: Thu, 17 Dec 2026 23:21:58 +0000
Message-ID: <20261217232203.679653-6-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217232203.679653-1-alex.bennee@linaro.org>
References: <20261217232203.679653-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x431.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There is a race between when we invalidate TB's and the actual store
occurs. The result is a new re-translation of the "old" code state can
sneak in before the store completes. This translation should have been
prevented by the page_lock() but currently it is released in the
invalidation code hence the race.

The solution is to hold onto the page_lock for the duration of the
store slow-path. Because locking is hard we introduce STORE_GUARD and
WITH_STORE_GUARD helpers which take advantage of the same autofree
logic as our "proper" locks. The store guard depth (and optional debug
tracking) is tracked via thread local storage to make things easier.
It is also nestable which will become important later when the guest
helpers are annotated.

For now we just apply the store guard to the cputlb helpers but these
will eventually need to be applied to the guest helpers which combine
probe calls with eventual stores. These helpers are usually
vector/bulk operations which do a probe which can invalidate before
the actual stores. While it's unlikely they are used for
self-modifying-code we should ensure the locks for correctness.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4669
Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
---
 include/exec/cputlb.h |  51 +++++++++++++++++++
 accel/tcg/cpu-exec.c  |   3 ++
 accel/tcg/cputlb.c    |  14 +++++-
 accel/tcg/tb-maint.c  | 112 +++++++++++++++++++++++++++++++++++++++---
 4 files changed, 172 insertions(+), 8 deletions(-)

diff --git a/include/exec/cputlb.h b/include/exec/cputlb.h
index f7f7020382d..70d81777487 100644
--- a/include/exec/cputlb.h
+++ b/include/exec/cputlb.h
@@ -32,6 +32,57 @@ void tlb_reset_dirty(CPUState *cpu, uintptr_t start, uintptr_t length);
 void tlb_reset_dirty_range_all(ram_addr_t start, ram_addr_t length);
 #endif
 
+/**
+ * STORE_GUARD:
+ *
+ * Mark the scope of a helper which stores to guest memory, whether via
+ * cpu_st*, atomics, or through a host address from a probe for
+ * MMU_DATA_STORE. Any code pages invalidated by those stores stay
+ * locked against new translations until the guard goes out of scope,
+ * so a stale TB can't be generated before the stores have landed.
+ *
+ * Guards nest like rcu_read_lock(); only the outermost releases. A
+ * longjmp out of the scope releases the pages in
+ * cpu_exec_longjmp_cleanup.
+ *
+ * Use STORE_GUARD() for the rest of the enclosing scope, or
+ * WITH_STORE_GUARD() { ... } for a block.
+ */
+#ifdef CONFIG_USER_ONLY
+static inline void store_guard_lock(const char *file, int line) { }
+static inline void store_guard_unlock(void) { }
+#else
+void store_guard_lock(const char *file, int line);
+void store_guard_unlock(void);
+#endif
+
+typedef void StoreGuardAuto;
+static inline StoreGuardAuto *store_guard_auto_lock(const char *file, int line)
+{
+    store_guard_lock(file, line);
+    /* Anything non-NULL causes the cleanup function to be called */
+    return (void *)(uintptr_t)0x1;
+}
+
+static inline void store_guard_auto_unlock(StoreGuardAuto *g)
+{
+    store_guard_unlock();
+}
+
+G_DEFINE_AUTOPTR_CLEANUP_FUNC(StoreGuardAuto, store_guard_auto_unlock)
+
+#define WITH_STORE_GUARD() \
+    WITH_STORE_GUARD_(glue(_store_guard_auto, __COUNTER__))
+
+#define WITH_STORE_GUARD_(var)                                          \
+    for (g_autoptr(StoreGuardAuto) var =                                \
+             store_guard_auto_lock(__FILE__, __LINE__);                 \
+         (var); store_guard_auto_unlock(var), (var) = NULL)
+
+#define STORE_GUARD()                                                   \
+    g_autoptr(StoreGuardAuto) glue(_store_guard_auto, __COUNTER__)      \
+        __attribute__((unused)) = store_guard_auto_lock(__FILE__, __LINE__)
+
 /**
  * tlb_set_page_full:
  * @cpu: CPU context
diff --git a/accel/tcg/cpu-exec.c b/accel/tcg/cpu-exec.c
index 9b9e8d4c619..0c3488e40e8 100644
--- a/accel/tcg/cpu-exec.c
+++ b/accel/tcg/cpu-exec.c
@@ -442,6 +442,8 @@ cpu_tb_exec(CPUState *cpu, TranslationBlock *itb, int *tb_exit)
     ret = tcg_qemu_tb_exec(cpu_env(cpu), tb_ptr);
     cpu->neg.can_do_io = true;
     qemu_plugin_disable_mem_helpers(cpu);
+    /* Exiting with STORE_GUARD held pages would be a bug */
+    assert_no_pages_locked();
     /*
      * TODO: Delay swapping back to the read-write region of the TB
      * until we actually need to modify the TB.  The read-only copy,
@@ -526,6 +528,7 @@ static void cpu_exec_longjmp_cleanup(CPUState *cpu)
     /*
      * For softmmu we need to release any page locks held for:
      *  - a tlb_fill fault during translation
+     *  - an unreleased store guard due to exception
      */
     tb_cleanup_page_locks();
 #endif
diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index a9823b21216..beeef0afd1d 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1295,6 +1295,10 @@ static bool victim_tlb_hit(CPUState *cpu, size_t mmu_idx, size_t index,
     return false;
 }
 
+/*
+ * Within a STORE_GUARD, any code pages invalidated here stay locked
+ * until the guard exits, see tb_invalidate_phys_range_fast.
+ */
 static void notdirty_write(CPUState *cpu, vaddr mem_vaddr, unsigned size,
                            CPUTLBEntryFull *full, uintptr_t retaddr)
 {
@@ -1768,6 +1772,9 @@ static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
 
     tcg_debug_assert(mmu_idx < NB_MMU_MODES);
 
+    /* Hold any code pages until the RMW is done, see ATOMIC_MMU_CLEANUP */
+    store_guard_lock(__FILE__, __LINE__);
+
     /* Adjust the given return address.  */
     retaddr -= GETPC_ADJ;
 
@@ -2649,6 +2656,7 @@ static void do_st_8(CPUState *cpu, MMULookupPageData *p, uint64_t val,
 static void do_st1_mmu(CPUState *cpu, vaddr addr, uint8_t val,
                        MemOpIdx oi, uintptr_t ra)
 {
+    STORE_GUARD();
     MMULookupLocals l;
     bool crosspage;
 
@@ -2662,6 +2670,7 @@ static void do_st1_mmu(CPUState *cpu, vaddr addr, uint8_t val,
 static void do_st2_mmu(CPUState *cpu, vaddr addr, uint16_t val,
                        MemOpIdx oi, uintptr_t ra)
 {
+    STORE_GUARD();
     MMULookupLocals l;
     bool crosspage;
     uint8_t a, b;
@@ -2685,6 +2694,7 @@ static void do_st2_mmu(CPUState *cpu, vaddr addr, uint16_t val,
 static void do_st4_mmu(CPUState *cpu, vaddr addr, uint32_t val,
                        MemOpIdx oi, uintptr_t ra)
 {
+    STORE_GUARD();
     MMULookupLocals l;
     bool crosspage;
 
@@ -2706,6 +2716,7 @@ static void do_st4_mmu(CPUState *cpu, vaddr addr, uint32_t val,
 static void do_st8_mmu(CPUState *cpu, vaddr addr, uint64_t val,
                        MemOpIdx oi, uintptr_t ra)
 {
+    STORE_GUARD();
     MMULookupLocals l;
     bool crosspage;
 
@@ -2727,6 +2738,7 @@ static void do_st8_mmu(CPUState *cpu, vaddr addr, uint64_t val,
 static void do_st16_mmu(CPUState *cpu, vaddr addr, Int128 val,
                         MemOpIdx oi, uintptr_t ra)
 {
+    STORE_GUARD();
     MMULookupLocals l;
     bool crosspage;
     uint64_t a, b;
@@ -2792,7 +2804,7 @@ static void do_st16_mmu(CPUState *cpu, vaddr addr, Int128 val,
 #define ATOMIC_NAME(X) \
     glue(glue(glue(cpu_atomic_ ## X, SUFFIX), END), _mmu)
 
-#define ATOMIC_MMU_CLEANUP
+#define ATOMIC_MMU_CLEANUP store_guard_unlock()
 
 #include "atomic_common.c.inc"
 
diff --git a/accel/tcg/tb-maint.c b/accel/tcg/tb-maint.c
index 316c3f14131..7b0af7b7b21 100644
--- a/accel/tcg/tb-maint.c
+++ b/accel/tcg/tb-maint.c
@@ -321,6 +321,50 @@ typedef int PageForEachNext;
 #define PAGE_FOR_EACH_TB(start, last, pagedesc, tb, n) \
     TB_FOR_EACH_TAGGED((pagedesc)->first_tb, tb, n, page_next)
 
+/*
+ * STORE_GUARD state, see include/exec/cputlb.h.
+ *
+ * Code pages invalidated by a store within a guard are held locked
+ * until the outermost guard exits, so no new translation can be made
+ * from them before the store has landed. Translation protects a page
+ * before reading it, so every store to a page we have translated from
+ * comes through here. Guards nest like rcu_read_lock().
+ */
+typedef struct StoreGuardState {
+    unsigned depth;
+    struct page_collection *held;
+#ifdef CONFIG_DEBUG_TCG
+    /* outermost guard */
+    const char *file;
+    int line;
+#endif
+} StoreGuardState;
+
+static __thread StoreGuardState store_guard;
+
+#ifdef CONFIG_DEBUG_TCG
+static void assert_no_held_pages(void)
+{
+    if (unlikely(store_guard.held)) {
+        error_report("code pages still held by STORE_GUARD @ %s:%d (depth %u)",
+                     store_guard.file, store_guard.line, store_guard.depth);
+        abort();
+    }
+}
+#endif
+
+void store_guard_lock(const char *file, int line)
+{
+    if (store_guard.depth++ > 0) {
+        return;
+    }
+#ifdef CONFIG_DEBUG_TCG
+    assert_no_held_pages();
+    store_guard.file = file;
+    store_guard.line = line;
+#endif
+}
+
 #ifdef CONFIG_DEBUG_TCG
 
 static __thread GHashTable *ht_pages_locked_debug;
@@ -372,6 +416,8 @@ static void do_assert_page_locked(const PageDesc *pd,
 
 void assert_no_pages_locked(void)
 {
+    assert_no_held_pages();
+
     ht_pages_locked_debug_init();
     g_assert(g_hash_table_size(ht_pages_locked_debug) == 0);
 }
@@ -629,10 +675,11 @@ static void page_collection_reset_and_relock(struct page_collection *set)
     q_tree_foreach(set->tree, page_entry_lock, NULL);
 }
 
-static struct page_collection *page_collection_lock(tb_page_addr_t start,
+static struct page_collection *page_collection_lock(struct page_collection *current,
+                                                    tb_page_addr_t start,
                                                     tb_page_addr_t last)
 {
-    struct page_collection *set = alloc_page_collection();
+    struct page_collection *set = current ? current : alloc_page_collection();
     tb_page_addr_t index;
     PageDesc *pd;
 
@@ -673,6 +720,30 @@ static void page_collection_unlock(struct page_collection *set)
     g_free(set);
 }
 
+static void store_guard_release(void)
+{
+    if (store_guard.held) {
+        page_collection_unlock(store_guard.held);
+        store_guard.held = NULL;
+    }
+}
+
+void store_guard_unlock(void)
+{
+    assert(store_guard.depth != 0);
+    if (--store_guard.depth > 0) {
+        return;
+    }
+    store_guard_release();
+}
+
+/* We longjmp'ed out of any guards, skipping their cleanup */
+static void store_guard_reset(void)
+{
+    store_guard.depth = 0;
+    store_guard_release();
+}
+
 /* Set to NULL all the 'first_tb' fields in all PageDescs. */
 static void tb_remove_all_1(int level, void **lp)
 {
@@ -1177,7 +1248,10 @@ tb_invalidate_phys_page_range__locked(CPUState *cpu,
     }
 
     if (unlikely(current_tb_modified)) {
-        page_collection_unlock(pages);
+        /* held pages are released by cpu_exec_longjmp_cleanup */
+        if (pages != store_guard.held) {
+            page_collection_unlock(pages);
+        }
         /* Force execution of one insn next time.  */
         cpu->cflags_next_tb = 1 | CF_NOIRQ | curr_cflags(cpu);
         cpu_loop_exit_noexc(cpu);
@@ -1196,8 +1270,13 @@ void tb_invalidate_phys_range(CPUState *cpu, tb_page_addr_t start,
 {
     struct page_collection *pages;
     tb_page_addr_t index, index_last;
+    bool held = store_guard.held;
 
-    pages = page_collection_lock(start, last);
+    /*
+     * Callers here have already completed their write, so there is
+     * nothing to hold unless we are within a store holding pages.
+     */
+    pages = page_collection_lock(store_guard.held, start, last);
 
     index_last = last >> TARGET_PAGE_BITS;
     for (index = start >> TARGET_PAGE_BITS; index <= index_last; index++) {
@@ -1214,13 +1293,18 @@ void tb_invalidate_phys_range(CPUState *cpu, tb_page_addr_t start,
         tb_invalidate_phys_page_range__locked(cpu, pages, pd,
                                               page_start, page_last, 0);
     }
-    page_collection_unlock(pages);
+    if (!held) {
+        page_collection_unlock(pages);
+    }
 }
 
 /*
  * len must be <= 8 and start must be a multiple of len.
  * Called via softmmu_template.h when code areas are written to with
  * iothread mutex not held.
+ *
+ * Within a STORE_GUARD the pages are held until the guard exits,
+ * otherwise the store is assumed to have no window to protect.
  */
 void tb_invalidate_phys_range_fast(CPUState *cpu, ram_addr_t start,
                                    unsigned len, uintptr_t ra)
@@ -1229,11 +1313,22 @@ void tb_invalidate_phys_range_fast(CPUState *cpu, ram_addr_t start,
 
     if (p) {
         ram_addr_t last = start + len - 1;
-        struct page_collection *pages = page_collection_lock(start, last);
+        struct page_collection *pages;
+
+        if (store_guard.depth) {
+            store_guard.held = page_collection_lock(store_guard.held,
+                                                    start, last);
+            pages = store_guard.held;
+        } else {
+            pages = page_collection_lock(NULL, start, last);
+        }
 
         tb_invalidate_phys_page_range__locked(cpu, pages, p,
                                               start, last, ra);
-        page_collection_unlock(pages);
+
+        if (pages != store_guard.held) {
+            page_collection_unlock(pages);
+        }
     }
 }
 
@@ -1248,6 +1343,9 @@ void tb_cleanup_page_locks(void)
         tb_unlock_pages(tcg_ctx->gen_tb);
         tcg_ctx->gen_tb = NULL;
     }
+
+    store_guard_reset();
+
     assert_no_pages_locked();
 }
 
-- 
2.47.3


