Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A11606A330
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VIniElBn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc5wE-0007FX-Vi; Fri, 11 Dec 2026 14:05:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xc5w4-0007DG-U0
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 14:05:41 -0500
Received: from mail-vs1-xe30.google.com ([2607:f8b0:4864:20::e30])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xc5w0-0001cY-09
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 14:05:39 -0500
Received: by mail-vs1-xe30.google.com with SMTP id
 ada2fe7eead31-7cc0ccc2fddso432683137.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 11:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797015934; x=1797620734; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BJXhEDIHvZGIRE3jKTbznUtt4EQQzJ8lE1UVH0/aRjo=;
 b=VIniElBnSA04rFUG8ZvuTR8diXQsMYcCiEQ/jXJrwYez2+Aj4jvUQaXme36yZOhJct
 yFWB+FrvZ70yQLg+PMRgQgqEX3ULs9Su2Pae4DO6R8BZlYUN68+bb6t5A8s3Pw9B0yPg
 buHRJHMFwEf9za+rLty+SN/wBtYGwtOoX4/QRF2bjIoNZyLo0VUTkkOlLkmWR1Ptrpat
 E4JbsnplWFT/9Yzmow6LNlCGNJJJ1eki6h23s+fM3S/sXlIlsZmJznAfsffe2LGTstmn
 Rqs7ixR3VURO7vPP/zLXyQTec8uUgxYzVutFMR/JjvypMImAr0bCGuvfLNw3i8o9aiOM
 pQJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797015934; x=1797620734;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BJXhEDIHvZGIRE3jKTbznUtt4EQQzJ8lE1UVH0/aRjo=;
 b=Uad8000VVMj4o7xoUFMrupSW4WpyCx0cv+RDJ51lLIMdxd3vxPdieRAlpGQCi//Rwj
 hrFybeN0a9WioxIO4KUDzNQNFygiCp4yXXjxaGZs/jYMtBcMXrC0mG2yNqthl15AWucM
 KwVV5N9njvvd7/HUAkpDSJX964i8ObPgFlZZGKA6mR19XEc2XGFrGk+uBKcymV8XIt/C
 axl2crejuIK2pYebY2HUQMySnQcZEk3tZofhoRn3tPD0ynVNqDcKUe80Yq7rxGZHWMBW
 2zm6dtROZMReKSz58kraQOvDTA2Y6Gie3BZ+JtJM7eanKFVBBsVVQXjckTyuNyy6PVz2
 Gokw==
X-Gm-Message-State: AB4q+uHYsSp3K+ISMAMtXD/dH0tZtwuV7nyX2RcoB4/7fZR/PejiYOBI
 TfWWQfRNWPvA0a3eYfoQFHaRyGgRNRIgE9qKC3kaEaq61RyYHvapLZTVWTY61/ec/6Q=
X-Gm-Gg: AZFdTZfIQT2gk+KZ9ZKWQpK+eZEUeBBobSI0bffHrXFkha0Zmz4AKGti99Q3jZJhFfw
 dAK2JyTO7rHaU1DXKp7irU1bXtvxGPbECJg6X+j40ka+wHy4rmclowYYo/I5p1MUZDi10qjO2gL
 LYj2a2+jF3+wTn7Aegy7ORJpXMN7EokQcE63z+TTPu/ZI5pJ342dK0MoVSfK8G7PFinibatSmVK
 tmd9kdxhPI6OvYOrrMbwxqsZkPAYITOzuQ4jmZi2uhdIMQUB8BytnI04Ci7WsG/AVCjXj/4qoW6
 /CapJvMyXZcNO7INY5ba9zildE2ShEwF3oxz1G6Nl81CEo89LduE08dwg5W8aEv8rZuyoHZLDZA
 MHRlV5R1vEpt7PgIwF4OBKMqLFhTqjmjyyNLJVJtHelPWUIz8Ans4Jh2PISlmXOQB73SHhIo0qr
 pd3lNLtnjsGYDbm+01F1a5Vt4+3Y6Z5nkZgEUlQ+7OjWSc4H6WG6agaPbr6gsDyfGJuioZvCSFZ
 NjRzh/nMBG8wtYuuaUQrrMkLet5O6c8BJvBZJ0sRpETxeLpvDNgOoOFZXaioAAc9ACtHW5DWlAQ
 DSa0LFqn/t4vPVE6Dle4TFVjzNoFAnSN4iHT7R9IrgskNzsg3nMUhsQMol7yI5jz6bFMVbg=
X-Received: by 2002:a05:6102:5814:b0:7db:19e5:ca04 with SMTP id
 ada2fe7eead31-7db72ef2327mr2510121137.1.1797015934318; 
 Fri, 11 Dec 2026 11:05:34 -0800 (PST)
Received: from [100.86.14.21] ([2001:1970:3847:e000:1977:be2f:4a71:2892])
 by smtp.gmail.com with ESMTPSA id
 ada2fe7eead31-7db72d5b798sm1406329137.3.2026.12.11.11.05.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 11:05:33 -0800 (PST)
From: Trevor Gamblin <tgamblin@baylibre.com>
Date: Fri, 11 Dec 2026 14:05:13 -0500
Subject: [PATCH v3 1/3] target/riscv: return leaf size from
 get_physical_address()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-riscv_tlb_page_flush-v3-1-1b9a6475d9ad@baylibre.com>
References: <20261211-riscv_tlb_page_flush-v3-0-1b9a6475d9ad@baylibre.com>
In-Reply-To: <20261211-riscv_tlb_page_flush-v3-0-1b9a6475d9ad@baylibre.com>
To: qemu-devel@nongnu.org
Cc: Trevor Gamblin <tgamblin@baylibre.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Wang Yechao <wang.yechao255@zte.com.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797015919; l=9978;
 i=tgamblin@baylibre.com; h=from:subject:message-id;
 bh=nriHZlhmlgMiNIaJfyb7nB6FcvlrXlfRZCQNH2+ycQk=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgUcqXz03EQCLmeMcFWHJ02d0VYeV6z
 Ttk+yGZStDiR14AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QK8rt68phggnQKSewJfocB/UZlraGGy+LLOTMCq/HK/Soh8oGp89XrAlCXV5/SQE3TcX8VFT9TT
 Bq5p6NIX0Zwg=
X-Developer-Key: i=tgamblin@baylibre.com; a=openssh;
 fpr=SHA256:s+VaJcD7eTAm/Hi9cl2BGATus4b9m4IlclRWXnHE1xI
Received-SPF: pass client-ip=2607:f8b0:4864:20::e30;
 envelope-from=tgamblin@baylibre.com; helo=mail-vs1-xe30.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RISC-V TLB fill always passes a page size of TARGET_PAGE_SIZE or
smaller to tlb_set_page(), even for superpages and Svnapot pages. This
means that large pages aren't properly tracked by cputlb. If sfence.vma
with rs1 flushed a single page, stale entries would remain because
cputlb doesn't know the real leaf size. Do the following to fix this:

1. Add a new parameter, ret_lg_page_size, to get_physical_address() to
   return the leaf size.
2. Pass the leaf size to tlb_set_page().
3. Use the VS-stage leaf size for the two-stage case, since guest
   sfence.vma covers only the VS stage, while hfence.gvma flushes fully.
4. Keep PMP sub-page behaviour.

This change is preparation for the addition of page-level flushing,
based on an issue pointed out by Wang Yechao, who found the same
problem in a similar patch[1].

[1]: https://lore.kernel.org/qemu-devel/20261008070029.20239-1-wang.yechao255@zte.com.cn/

Reported-by: Wang Yechao <wang.yechao255@zte.com.cn>
AI-used-for: code (outlining changes required)
Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
---
 target/riscv/tcg/cpu_helper.c | 65 ++++++++++++++++++++++++++++++++-----------
 1 file changed, 49 insertions(+), 16 deletions(-)

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 58e98e975c..8a2128bd0b 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -1084,6 +1084,8 @@ static bool check_svukte_addr(CPURISCVState *env, vaddr addr)
  * @fault_pte_addr: If not NULL, this will be set to fault pte address
  *                  when a error occurs on pte address translation.
  *                  This will already be shifted to match htval.
+ * @ret_lg_page_size: If not NULL, this will be set to log2 of the page
+ *                    size mapped by the leaf PTE.
  * @access_type: The type of MMU access
  * @mmu_idx: Indicates current privilege level
  * @first_stage: Are we in first stage translation?
@@ -1094,6 +1096,7 @@ static bool check_svukte_addr(CPURISCVState *env, vaddr addr)
 static int get_physical_address(CPURISCVState *env, hwaddr *physical,
                                 int *ret_prot, vaddr addr,
                                 hwaddr *fault_pte_addr,
+                                int *ret_lg_page_size,
                                 int access_type, int mmu_idx,
                                 bool first_stage, bool two_stage,
                                 bool is_debug, bool is_probe)
@@ -1133,6 +1136,9 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
     if (mode == PRV_M || !riscv_cpu_cfg(env)->mmu) {
         *physical = addr;
         *ret_prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
+        if (ret_lg_page_size) {
+            *ret_lg_page_size = TARGET_PAGE_BITS;
+        }
         return TRANSLATE_SUCCESS;
     }
 
@@ -1183,6 +1189,9 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
     case VM_1_10_MBARE:
         *physical = addr;
         *ret_prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
+        if (ret_lg_page_size) {
+            *ret_lg_page_size = TARGET_PAGE_BITS;
+        }
         return TRANSLATE_SUCCESS;
     default:
       g_assert_not_reached();
@@ -1252,9 +1261,9 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
 
             /* Do the second stage translation on the base PTE address. */
             int vbase_ret = get_physical_address(env, &vbase, &vbase_prot,
-                                                 base, NULL, MMU_DATA_LOAD,
-                                                 MMUIdx_U, false, true,
-                                                 is_debug, false);
+                                                 base, NULL, NULL,
+                                                 MMU_DATA_LOAD, MMUIdx_U,
+                                                 false, true, is_debug, false);
 
             if (vbase_ret != TRANSLATE_SUCCESS) {
                 if (fault_pte_addr) {
@@ -1537,9 +1546,9 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
             int gpa_prot;
             hwaddr gpa_paddr;
             int gpa_ret = get_physical_address(env, &gpa_paddr, &gpa_prot,
-                                               pte_gpa, NULL, MMU_DATA_STORE,
-                                               MMUIdx_U, false, true,
-                                               is_debug, false);
+                                               pte_gpa, NULL, NULL,
+                                               MMU_DATA_STORE, MMUIdx_U, false,
+                                               true, is_debug, false);
             if (gpa_ret != TRANSLATE_SUCCESS) {
                 if (fault_pte_addr) {
                     *fault_pte_addr = pte_gpa >> 2;
@@ -1601,6 +1610,9 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
     *physical = (((ppn & ~napot_mask) | (vpn & napot_mask) |
                   (vpn & (((target_ulong)1 << ptshift) - 1))
                  ) << PGSHIFT) | (addr & ~TARGET_PAGE_MASK);
+    if (ret_lg_page_size) {
+        *ret_lg_page_size = PGSHIFT + ptshift + napot_bits;
+    }
 
     /*
      * Remove write permission unless this is a store, or the page is
@@ -1668,13 +1680,13 @@ bool riscv_cpu_translate_for_debug(CPUState *cs, vaddr addr,
     int prot;
     int mmu_idx = riscv_env_mmu_index(&cpu->env, false);
 
-    if (get_physical_address(env, &phys_addr, &prot, addr, NULL, 0, mmu_idx,
-                             true, env->virt_enabled, true, false)) {
+    if (get_physical_address(env, &phys_addr, &prot, addr, NULL, NULL, 0,
+                             mmu_idx, true, env->virt_enabled, true, false)) {
         return false;
     }
 
     if (env->virt_enabled) {
-        if (get_physical_address(env, &phys_addr, &prot, phys_addr, NULL,
+        if (get_physical_address(env, &phys_addr, &prot, phys_addr, NULL, NULL,
                                  0, MMUIdx_U, false, true, true, false)) {
             return false;
         }
@@ -1775,6 +1787,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     vaddr im_address;
     hwaddr pa = 0;
     int prot, prot2, prot_pmp;
+    int lg_page_size = TARGET_PAGE_BITS;
     bool pmp_pma_violation = false;
     bool first_stage_error = true;
     bool two_stage_lookup = mmuidx_2stage(mmu_idx);
@@ -1793,8 +1806,9 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     if (two_stage_lookup) {
         /* Two stage lookup */
         ret = get_physical_address(env, &pa, &prot, address,
-                                   &env->guest_phys_fault_addr, access_type,
-                                   mmu_idx, true, true, false, probe);
+                                   &env->guest_phys_fault_addr, &lg_page_size,
+                                   access_type, mmu_idx, true, true, false,
+                                   probe);
         /*
          * A G-stage exception may be triggered during two state lookup.
          * And the env->guest_phys_fault_addr has already been set in
@@ -1815,8 +1829,8 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
             im_address = pa;
 
             ret = get_physical_address(env, &pa, &prot2, im_address, NULL,
-                                       access_type, MMUIdx_U, false, true,
-                                       false, probe);
+                                       NULL, access_type, MMUIdx_U, false,
+                                       true, false, probe);
 
             qemu_log_mask(CPU_LOG_MMU,
                           "%s 2nd-stage address=%" VADDR_PRIx
@@ -1853,8 +1867,8 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     } else {
         /* Single stage lookup */
         ret = get_physical_address(env, &pa, &prot, address, NULL,
-                                   access_type, mmu_idx, true, false, false,
-                                   probe);
+                                   &lg_page_size, access_type, mmu_idx, true,
+                                   false, false, probe);
 
         qemu_log_mask(CPU_LOG_MMU,
                       "%s address=%" VADDR_PRIx " ret %d physical "
@@ -1880,8 +1894,27 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     }
 
     if (ret == TRANSLATE_SUCCESS) {
+        /*
+         * Only TARGET_PAGE_SIZE entries are mapped by cputlb, so the leaf size
+         * only influences which range tlb_flush_page() ends up invalidating.
+         * If a large page is mapped, page_size needs to hold the guest
+         * mapping's real size. A later tlb_flush_page() with an address inside
+         * that region flushes the whole mmu_idx. Without the real size, only
+         * the TARGET_PAGE_SIZE entry at the address given to sfence.vma gets
+         * dropped by a page flush, leaving all other entries of the large page
+         * stale.
+         *
+         * A guest's sfence.vma covers the VS stage, so lg_page_size comes from
+         * there. G-stage changes use hfence.gvma for fencing, which flushes
+         * the whole TLB, so ignoring their size won't leave stale entries. PMP
+         * may also split the page into parts smaller than TARGET_PAGE_SIZE, so
+         * tlb_size is passed instead of the leaf size, making cputlb re-check
+         * the entry for every access.
+         */
+        vaddr page_size = tlb_size < TARGET_PAGE_SIZE ?
+                          tlb_size : (vaddr)1 << lg_page_size;
         tlb_set_page(cs, address & ~(tlb_size - 1), pa & ~(tlb_size - 1),
-                     prot, mmu_idx, tlb_size);
+                     prot, mmu_idx, page_size);
         return true;
     } else if (probe) {
         return false;

-- 
2.56.1


