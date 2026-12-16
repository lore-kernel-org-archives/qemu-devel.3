Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 303DA606A32F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 20:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XW0aR174
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdvsN-0007vh-5c; Wed, 16 Dec 2026 15:45:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xdvsI-0007un-Uo
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 15:45:23 -0500
Received: from mail-qv1-xf2f.google.com ([2607:f8b0:4864:20::f2f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xdvsE-00013z-Fp
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 15:45:22 -0500
Received: by mail-qv1-xf2f.google.com with SMTP id
 6a1803df08f44-921df8ee95bso22090206d6.3
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 12:45:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797453917; x=1798058717; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pKbEKTwSguTCpOqcm0ovtuIFMhT/3sPIaOwW3s2M9XE=;
 b=XW0aR174oyys+dAQE83jWNJdCrcEgN0fk2LA2KGhEGOTf+cmxIpMsFk8OgzoYPbx+U
 oMYSI2wzZ3UJA1rR9UPfkkYMm/bhLTOL3Hzf4PD2hltMnU3KiQ7rhA5f2SCU9UBrVOhI
 IoaGSnHSenGBsXVZg9WsIJJAxqAIZ5TMNQjW7JvHZmHxlp8Cjz28S4NbR6YS1ndpMKlX
 vdvgfU/MVC++ZE5TaoXMKG4EoogqSJpZLdjfKq26L6IcxoiXjrWmFWSqze5yjmEz0RlR
 8iT//UgHhI2F9ZQJTs3Tqhl8XPraJCPXbpTX39HBR8EhL+ivhLwedpc58DQhA6RLJQlI
 AM3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797453917; x=1798058717;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pKbEKTwSguTCpOqcm0ovtuIFMhT/3sPIaOwW3s2M9XE=;
 b=TyI1rJyqiDHtmDV3lwRZpDuSHBylyiFSP9N6ATrJrOvF0igDkU0UnuDwDxHi7ox0U7
 93FdgpaQWfwGxKwwsBS6IH14i6tTsCSoze50FJU7iW/2PD3m+4s2Ay5xvxaJroaKoiKp
 Hd0ishnAV2aD6KqNFVWteHbpl+R3QOcQz6L2aHNl+K9sT2yPdkcsKjgtilTqdQSg8arJ
 FFIA9PjYn6ehjyX81lbJVKiWcjBBUIeoIsNhWwGMW5v8503ThuLXXt9yDh2+sp0Y2iZz
 Hy5NTOafvrZO10t0jiMIVmY/7XLpVq2M5H9FP/ncYR8Y6lCw51EcIQKTN9SAHvBbCIan
 B83w==
X-Gm-Message-State: AB4q+uGTdpY4SUwGzgfJAsngH5PvBF4jAsCSikbkrXqKCb0/kRRy0qQj
 CUtxlX6bZTs1DC30hOjohrxXCQUUTueReatEt7RJuap+PfJgT99iUjyhRPUhE8a7Vgw=
X-Gm-Gg: AZFdTZclQVgWlOXXKGEndBtnJE5+x1GBhb54GMk5AqBnkZ/MKD2aJpwSdrqHGaMTYs0
 JqEV+rx9dug+mmBW0chWZ9JGJz8Wd5E5sZDbwIz79iIZrP+aave+60CimfhHWi0DNXvSSCzl2iU
 NnMhhPFhK/nyS6ghvKapS6iVBGm8uI7bJiwPMzjrYVo8mYOJUsyu2ZnownmAN/8jLUX42tmihsP
 hBDtQhVpMZqrsPRfpx7eB6KG6HpZH9GAEQ7I60yQWAbNSkCZRxxwH7GjTcr7poP6DFKKBQUsFUe
 fqWRgjz2mBSts85Lav0DqUmyP35PUJ/rHhRXDVkIg9+Ss4ziRKo167BhsZpRc/bHpYGEzAmBxEl
 8h/kfk8TYCliE8zuSFdwysgnGDDpYyXyAhvjeqmv3qlnEiqj43EiPS8BtVVWkHTE9hLk5w+ZlrT
 hywSPQ+/X7SUYOqvXMRmo15K2e46c/hJXPJa/UtCEMjr80u6Tk50ERGDT041g8d4AblwUiepfAP
 rAQ7L8n6yy/727x4l+TtOHJ0r4lbt3kWacbXVYXizLSj7Z5W9INxnt/vBVZVlMWdoVcHKOrWt4T
 YGhn6yWmmORMSTeehbqff9xxE34Ux7Ckjou7HdFpF+P0VCo69uuLjYhgaFlqWExrkZ0oy2TlAxc
 UB98418JBWaAbietAWRM=
X-Received: by 2002:a05:6214:3d97:b0:923:c2f9:4620 with SMTP id
 6a1803df08f44-924362631edmr59805436d6.0.1797453917003; 
 Wed, 16 Dec 2026 12:45:17 -0800 (PST)
Received: from [192.168.40.230] ([2001:1970:3847:e000:1977:be2f:4a71:2892])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9243586fee6sm27045136d6.42.2026.12.16.12.45.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:45:16 -0800 (PST)
From: Trevor Gamblin <tgamblin@baylibre.com>
Date: Wed, 16 Dec 2026 15:44:23 -0500
Subject: [PATCH v4 1/3] target/riscv: return leaf size from
 get_physical_address()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-riscv_tlb_page_flush-v4-1-4b5ace4c4658@baylibre.com>
References: <20261216-riscv_tlb_page_flush-v4-0-4b5ace4c4658@baylibre.com>
In-Reply-To: <20261216-riscv_tlb_page_flush-v4-0-4b5ace4c4658@baylibre.com>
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
X-Developer-Signature: v=1; a=openssh-sha256; t=1797453903; l=10017;
 i=tgamblin@baylibre.com; h=from:subject:message-id;
 bh=GSIsEGfEaVXh9WLJHoH7Yj54RfPwX4plp2ZG8FcLt+U=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgUcqXz03EQCLmeMcFWHJ02d0VYeV6z
 Ttk+yGZStDiR14AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QIEBiAiOdk01yuG2u8RwYcD1Mk/KkgVZcmxGED+FYlbEBVEOBn8EOUb7Berfiv5GXZEa2W4VKJI
 VkNIkmBZbqwI=
X-Developer-Key: i=tgamblin@baylibre.com; a=openssh;
 fpr=SHA256:s+VaJcD7eTAm/Hi9cl2BGATus4b9m4IlclRWXnHE1xI
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2f;
 envelope-from=tgamblin@baylibre.com; helo=mail-qv1-xf2f.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RISC-V TLB fill always reports a page size of TARGET_PAGE_SIZE or
smaller in CPUTLBEntryFull's lg_page_size, even for superpages and
Svnapot pages. This means that large pages aren't properly tracked by
cputlb. If sfence.vma with rs1 flushed a single page, stale entries
would remain because cputlb doesn't know the real leaf size. Do the
following to fix this:

1. Add a new parameter, ret_lg_page_size, to get_physical_address() to
   return the leaf size.
2. Set CPUTLBEntryFull's lg_page_size in riscv_cpu_tlb_fill_align()
   to the leaf size.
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
 target/riscv/tcg/cpu_helper.c | 64 ++++++++++++++++++++++++++++++++-----------
 1 file changed, 48 insertions(+), 16 deletions(-)

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 325012517c..3a938ece7b 100644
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
@@ -1776,6 +1788,7 @@ bool riscv_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
     vaddr im_address;
     hwaddr pa = 0;
     int prot, prot2, prot_pmp;
+    int lg_page_size = TARGET_PAGE_BITS;
     bool pmp_pma_violation = false;
     bool first_stage_error = true;
     bool two_stage_lookup = mmuidx_2stage(mmu_idx);
@@ -1802,8 +1815,9 @@ bool riscv_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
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
@@ -1824,8 +1838,8 @@ bool riscv_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
             im_address = pa;
 
             ret = get_physical_address(env, &pa, &prot2, im_address, NULL,
-                                       access_type, MMUIdx_U, false, true,
-                                       false, probe);
+                                       NULL, access_type, MMUIdx_U, false,
+                                       true, false, probe);
 
             qemu_log_mask(CPU_LOG_MMU,
                           "%s 2nd-stage address=%" VADDR_PRIx
@@ -1862,8 +1876,8 @@ bool riscv_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
     } else {
         /* Single stage lookup */
         ret = get_physical_address(env, &pa, &prot, address, NULL,
-                                   access_type, mmu_idx, true, false, false,
-                                   probe);
+                                   &lg_page_size, access_type, mmu_idx, true,
+                                   false, false, probe);
 
         qemu_log_mask(CPU_LOG_MMU,
                       "%s address=%" VADDR_PRIx " ret %d physical "
@@ -1892,7 +1906,25 @@ bool riscv_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
         memset(out, 0, sizeof(*out));
         out->phys_addr = pa;
         out->prot = prot;
-        out->lg_page_size = ctz64(tlb_size);
+        /*
+         * Only TARGET_PAGE_SIZE entries are mapped by cputlb, so the leaf size
+         * only influences which range tlb_flush_page() ends up invalidating.
+         * If a large page is mapped, lg_page_size needs to hold the log2 of the
+         * guest mapping's real size. A later tlb_flush_page() with an address
+         * inside that region flushes the whole mmu_idx. Without the real size,
+         * only the TARGET_PAGE_SIZE entry at the address given to sfence.vma
+         * gets dropped by a page flush, leaving all other entries of the large
+         * page stale.
+         *
+         * A guest's sfence.vma covers the VS stage, so lg_page_size comes from
+         * there. G-stage changes use hfence.gvma for fencing, which flushes
+         * the whole TLB, so ignoring their size won't leave stale entries. PMP
+         * may also split the page into parts smaller than TARGET_PAGE_SIZE, so
+         * tlb_size is used instead of the leaf size, making cputlb re-check
+         * the entry for every access.
+         */
+        out->lg_page_size = tlb_size < TARGET_PAGE_SIZE ?
+                            ctz64(tlb_size) : lg_page_size;
         out->attrs = MEMTXATTRS_UNSPECIFIED;
         return true;
     } else if (probe) {

-- 
2.56.1


