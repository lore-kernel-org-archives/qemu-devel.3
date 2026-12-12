Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BDB5606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 01:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7iI+l+K
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcC3V-0004mq-Am; Fri, 11 Dec 2026 20:37:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <christopher.elwood2024@gmail.com>)
 id 1xcC3S-0004mG-Ce
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 20:37:42 -0500
Received: from mail-oo1-xc33.google.com ([2607:f8b0:4864:20::c33])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <christopher.elwood2024@gmail.com>)
 id 1xcC3P-0002ws-Qm
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 20:37:42 -0500
Received: by mail-oo1-xc33.google.com with SMTP id
 006d021491bc7-71bf012f440so990901eaf.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 17:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797039458; x=1797644258; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=w7wEAMxlH+oXlM7QiwGbuQC9RcjXfOcY/KlbS1HDrfo=;
 b=H7iI+l+KL9j7CJOOB8xWuBrjl1e+aIj5mlCki1lX03G4LV4Pv9dhfGRBmplNDB2j+X
 N0FQcyrsQQwG92lp2IbmJDCL/qluAIonSAW+vV6Vn4ak0gBOykMAKDDumy1ot67a+J0H
 Xyz6+ESDjze23DphEFng6fZXbnK2lPUTO4D/HvwUCbM0G8qiDiHKS35gn+cFMDFbCsaP
 +q/SnGg4bMWxPQinM2mkhvpvzhnBQ8P4sB1pNENpF49YPfYrNxsFpKwnb5SxHjHKsPxq
 UE3bOQjN3KiTwjEUmYp1XeGtqUaGpSN84ADfHY1kRlunn8uLjiPgSr8hKB9Af7czRGPO
 CZvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797039458; x=1797644258;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=w7wEAMxlH+oXlM7QiwGbuQC9RcjXfOcY/KlbS1HDrfo=;
 b=aolYnOLWDszIPpS8eMICfQHx9dDUcSJFJRrR5IdOlYacS29kEp7EozKwOHQglX4RHG
 Oiu6uTFFBLeC2Kr8WgYl4wdoaWDgo/Sqj66f20VI56HiLPUEf56vvse4VrLsIWc+q3Rn
 bX8XVTatqN8CR1aeKHAyhhI6OLpGV+3Ima+T3vKrpWuAJVl5j1SOuqq5Z/7zM2A8PHdw
 l7yBSUQAOYeIo0ODbCmzkIxHy3xYFbCIwvRkOB7wdcQFXIFnE1cjQAwQFaR/jFNmGR/U
 PkrRWAwWC4Qvt0u4u+8j/qMKnDeMDSM5Qnq2wPqd23WCeTwlDZqilnzdMuA6WxYRGGq7
 L8/A==
X-Gm-Message-State: APuU4Z/QLnZ2zBlPHtJrKXspu12EdkoLGSW80ZPQJZ1GGSyla9JmdiXv
 +nOtbSDJZ3OLhsXtXYP5GY+r1KTvCCUFQdXjFj1Zg/WBjLif86tvUWCSfdDaFw2o
X-Gm-Gg: AZFdTZdCnZnHE14rzLSYeiYgRzj+4KXmrTJkJ7buJnkp7NGTiDRzI7o2EKCQPO0FHcj
 SsRoZfMc7L8Ha1dK8kwYJCzzZtQKl/s635NFEX/GO9ol/eyMcIAr9fdQeJ5Dw/7VuHaDrYzAKa7
 Y/gi4ex8X//6XMfEZqPeOrzFnuSZvUUz6Zz43rjwhJnBYHSsKLzgoJrj/UVHfknGz4UWPdaINgd
 HuNtvnLrdgzkVnMQYjRql8yTdThejpIUhpvGXm1C57rl2pyrjZSHXErPhNscg241m/vR7zLNflj
 c0Uowr1ppPv9HCC+OmAw4oLIXTP/LFQAnRO9ddEyYBNyk6XMJpzd9W7R+f18Jj+n9VelG55em5K
 Z4D8xdMx3XDwHBhVYG+JP6d3Anp+fj0sBkVwFbEe4Unqs3J8aMNnWTkKMZRyLrgqybNwhe6yZZl
 lKYOU6U1/wBVcSD0sjSoRJkBJa4E5N1YspS6tQOv3lUpo8V4R/7VWUt/fYTTZIGfqGJIPyL/4Pv
 jRlSX/xdHY24wsysOpvzgUATQNWTTsY2APgjKdiVJghc38seEN2pn0WINiFJtHPguNdTlxVwGuH
 DXGIojayVZZ60w9jvFdp/tCZIvlbz537bwj83RwZ3TWvgcDtQwB6B081Ajn5FfNllTVcsvvhX1j
 ObmZvE++dLuklkMXuvXkNGgnbkRk0PyM=
X-Received: by 2002:a05:6820:f035:b0:716:b936:7cfb with SMTP id
 006d021491bc7-71c4cf1bb75mr3937401eaf.26.1797039457836; 
 Fri, 11 Dec 2026 17:37:37 -0800 (PST)
Received: from localhost.localdomain (nat-128-62-97-247.public.utexas.edu.
 [128.62.97.247]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4fc27cde274sm2395652fac.14.2026.12.11.17.37.37
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 11 Dec 2026 17:37:37 -0800 (PST)
From: Christopher Elwood <christopher.elwood2024@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Christopher Elwood <christopher.elwood2024@gmail.com>,
 Tarun Patanjali <tarun.patanjali@utexas.edu>,
 Rishab Pradeep <rishab@rispop.dev>
Subject: [PATCH v3] target/riscv: raise access fault for shadow stack accesses
 to non-SS pages
Date: Fri, 11 Dec 2026 19:36:55 -0600
Message-Id: <20261212013655.11974-1-christopher.elwood2024@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::c33;
 envelope-from=christopher.elwood2024@gmail.com; helo=mail-oo1-xc33.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Section 15.1.2.3 ("Shadow Stack Memory Protection") of the RISC-V
privileged specification says:

    "Shadow stack instructions are restricted to accessing shadow stack
    (pte.xwr=010b) pages. Should a shadow stack instruction access a
    page that is not designated as a shadow stack page and is not
    marked as read-only (pte.xwr=001), a store/AMO access-fault
    exception will be invoked."

QEMU does not implement this. For sspush and ssamoswap.d in S-mode:

 - RW (xwr=011) and RWX (xwr=111) pages are written with no trap.
 - X (xwr=100) and RX (xwr=101) pages raise a store page fault
   (cause 15) instead of an access fault (cause 7).

SSPOPCHK loads through the same MMU index, so it is affected too: on RW,
RWX and RX pages it raised a software-check exception (cause 18) when
the loaded value mismatched, and on X pages a page fault.  It now raises
a store/AMO access fault on all four, which takes priority over the
software check.

Handle these types of pages in the leaf PTE switch of get_physical_address().
For a first-stage shadow stack access, if accessing a page that is
neither a shadow stack page nor a read-only page, set ss_non_ss_page
to true. Once the U/SUM and A/D checks have passed, return the new TRANSLATE_SS_ACCESS_FAULT
result, because those page faults take precedence over this access fault.
riscv_cpu_tlb_fill() reports it as a store/AMO access fault.  Read-only
pages keep raising a store page fault, and G-stage leaves are
unaffected.

Tested: unpatched master vs. this patch on riscv64-softmmu, same base
and configure flags.  Reproducer from #4622: exit status 255 before, 0
after, all eight cases raising cause 7.  Scenario 3 from #4379
(sspopchk with a mismatching value on an RW page): cause 18 before,
cause 7 after; scenario 1 (unmapped page) stays at cause 15.  sspopchk
on RW/RWX/X/RX pages now raises cause 7, and sspush, sspopchk and
ssamoswap.d on SS, read-only and unmapped pages are unchanged.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4622

Co-developed-by: Tarun Patanjali <tarun.patanjali@utexas.edu>
Signed-off-by: Tarun Patanjali <tarun.patanjali@utexas.edu>
Co-developed-by: Rishab Pradeep <rishab@rispop.dev>
Signed-off-by: Rishab Pradeep <rishab@rispop.dev>
Signed-off-by: Christopher Elwood <christopher.elwood2024@gmail.com>
---
Changes since the second patch:
  - Replaced the Zicfiss assembly mnemonics in test-ss-non-ss-page.S
    with raw instruction opcodes so the test builds with cross-compilers
    that do not support Zicfiss.

 target/riscv/cpu.h                      |   1 +
 target/riscv/tcg/cpu_helper.c           |  36 +++-
 tests/tcg/riscv64/system/meson.build    |   7 +
 tests/tcg/riscv64/test-ss-non-ss-page.S | 239 ++++++++++++++++++++++++
 4 files changed, 281 insertions(+), 2 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-ss-non-ss-page.S

diff --git a/target/riscv/cpu.h b/target/riscv/cpu.h
index 49a1186bdbb..2dd76837a7e 100644
--- a/target/riscv/cpu.h
+++ b/target/riscv/cpu.h
@@ -139,6 +139,7 @@ enum {
     TRANSLATE_PMP_FAIL,
     TRANSLATE_G_STAGE_FAIL,
     TRANSLATE_PMA_FAIL,
+    TRANSLATE_SS_ACCESS_FAULT,
 };
 
 /* Extension context status */
diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 58e98e975c2..efedaac6016 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -1113,6 +1113,7 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
     target_ulong napot_mask;
     bool is_sstack_idx = ((mmu_idx & MMU_IDX_SS_WRITE) == MMU_IDX_SS_WRITE);
     bool sstack_page = false;
+    bool ss_non_ss_page = false;
 
     if (do_svukte_check(env, first_stage, mode, virt) &&
         !check_svukte_addr(env, addr)) {
@@ -1438,6 +1439,20 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
             return TRANSLATE_FAIL;
         }
         break;
+    case PTE_R | PTE_W:
+    case PTE_R | PTE_W | PTE_X:
+    case PTE_X:
+    case PTE_R | PTE_X:
+        /*
+         * Zicfiss: a shadow stack access may only target a shadow stack
+         * page (xwr=010) or a read-only page (handled above as a store
+         * page fault). Any other leaf is a store/AMO access fault, but
+         * only after the U/SUM and A/D page fault checks.
+         */
+        if (is_sstack_idx && first_stage) {
+            ss_non_ss_page = true;
+        }
+        break;
     }
 
     int prot = 0;
@@ -1490,7 +1505,7 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
         return TRANSLATE_FAIL;
     }
 
-    if (!((prot >> access_type) & 1)) {
+    if (!ss_non_ss_page && !((prot >> access_type) & 1)) {
         /*
          * Access check failed, access check failures for shadow stack are
          * access faults.
@@ -1518,6 +1533,15 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
         return TRANSLATE_FAIL;
     }
 
+    /*
+     * A shadow stack access to a page that is not a shadow stack
+     * page or a read-only page results in an access fault, but the
+     * U/SUM and A/D page fault checks take precedence over this.
+     */
+    if (ss_non_ss_page) {
+        return TRANSLATE_SS_ACCESS_FAULT;
+    }
+
     /* Page table updates need to be atomic with MTTCG enabled */
     if (updated_pte != pte && !is_debug) {
         int pmp_prot, pmp_ret;
@@ -1780,6 +1804,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     bool two_stage_lookup = mmuidx_2stage(mmu_idx);
     bool two_stage_indirect_error = false;
     int ret = TRANSLATE_FAIL;
+    MMUAccessType fault_type = access_type;
     privilege_mode_t mode = mmuidx_priv(mmu_idx);
     /* default TLB page size */
     hwaddr tlb_size = TARGET_PAGE_SIZE;
@@ -1877,6 +1902,13 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
 
     if (ret == TRANSLATE_PMP_FAIL || ret == TRANSLATE_PMA_FAIL) {
         pmp_pma_violation = true;
+    } else if (ret == TRANSLATE_SS_ACCESS_FAULT) {
+        /*
+         * Shadow stack accesses to non-SS pages are always store/AMO
+         * access faults.
+         */
+        pmp_pma_violation = true;
+        fault_type = MMU_DATA_STORE;
     }
 
     if (ret == TRANSLATE_SUCCESS) {
@@ -1903,7 +1935,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
         cpu_check_watchpoint(cs, address, size, MEMTXATTRS_UNSPECIFIED,
                              wp_access, retaddr);
 
-        raise_mmu_exception(env, address, access_type, pmp_pma_violation,
+        raise_mmu_exception(env, address, fault_type, pmp_pma_violation,
                             first_stage_error, two_stage_lookup,
                             two_stage_indirect_error);
         cpu_loop_exit_restore(cs, retaddr);
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 9edab1fd7ad..fdcf2aa6f50 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -88,6 +88,13 @@ tests += {
   }
 }
 
+tests += {
+  'test-ss-non-ss-page.S': {
+    'cflags': cflags + ['-march=rv64imafd_zicsr'],
+    'qemu_args': ['-cpu', 'rv64,zicfiss=true,zimop=true,zcmop=true', qemu_args],
+  },
+}
+
 if 'qemu-system-riscv64' in emulators
   tcg_tests += {
     'riscv64-softmmu': {
diff --git a/tests/tcg/riscv64/test-ss-non-ss-page.S b/tests/tcg/riscv64/test-ss-non-ss-page.S
new file mode 100644
index 00000000000..41d6a4773a9
--- /dev/null
+++ b/tests/tcg/riscv64/test-ss-non-ss-page.S
@@ -0,0 +1,239 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * Zicfiss: sspush and ssamoswap.d to a page that is not a shadow stack page.
+ *
+ * Runs in S-mode with Sv39 and menvcfg.SSE = 1. A shadow stack instruction
+ * that accesses a page which is neither a shadow stack page (xwr = 010) nor
+ * read-only (xwr = 001) must raise a store/AMO access fault (cause 7).
+ * Checked on RW (011), RWX (111), X (100) and RX (101) pages, with
+ * U = 0 and A = D = 1.
+ *
+ * The exit status is a bitmask of the cases that did not raise cause 7
+ * (0 = pass). Case numbers:
+ *   0/1: sspush/ssamoswap.d on RW    2/3: on RWX
+ *   4/5: sspush/ssamoswap.d on X     6/7: on RX
+ *
+ */
+
+/*
+ * Based on the assembly reproducer in issue GitLab #4622
+ * provided by Umer Shahid
+ */
+
+#define CSR_MENVCFG  0x30a
+#define CSR_SSP      0x011
+#define CSR_MNSTATUS 0x744
+#define ENVCFG_SSE   (1 << 3)
+
+/* VA of the first test page: VPN2 = 5, VPN1 = 1, VPN0 = 0x100 */
+#define SV39_VA 0x140300000
+
+#define PTE_V 0x01
+#define PTE_R 0x02
+#define PTE_W 0x04
+#define PTE_X 0x08
+#define PTE_A 0x40
+#define PTE_D 0x80
+
+/*
+ * Machine-mode setup: trap vector, clear mstatus.MDT (Smdbltrp resets it to 1),
+ * set mnstatus.NMIE (Smrnmi; traps and is skipped on harts without it),
+ * PMP entry 0 = all of memory RWX so S/U-mode can run.
+ */
+.macro PROLOGUE
+  la    t0, mhandler
+  csrw  mtvec, t0
+  li    t0, 1
+  slli  t0, t0, 42
+  csrc  mstatus, t0
+  csrsi CSR_MNSTATUS, 8
+  li    t0, -1
+  csrw  pmpaddr0, t0
+  li    t0, 0x1f
+  csrw  pmpcfg0, t0
+.endm
+
+/* Clear the trap record before the instruction under test. */
+.macro CLEAR_TRAP
+  li    s9, 0
+  li    s10, 0
+  li    s11, 0
+.endm
+
+/*
+ * Jump to `label` in privilege mode `mpp` (0 = U, 1 = S); code there returns
+ * to `back` in M-mode by executing ECALL.
+ */
+.macro RUN_IN mpp, label, back
+  la    s8, \back
+  li    t0, 0x1800
+  csrc  mstatus, t0
+  li    t0, (\mpp << 11)
+  csrs  mstatus, t0
+  la    t0, \label
+  csrw  mepc, t0
+  mret
+.endm
+
+/*
+ * Sv39 tables: root[2] = 1 GiB identity leaf at 0x80000000 with `idflags`
+ * (code and data); root[5] -> l1, l1[1] -> l0, so l0[0x100 + n] maps
+ * VA SV39_VA + n*4K. MAP_PAGE n, label, flags maps that VA to `label`.
+ */
+.macro SV39_INIT idflags
+  la    t0, pt_root
+  li    t1, ((0x80000000 >> 12) << 10) | \idflags
+  sd    t1, 16(t0)
+  la    t1, pt_l1
+  srli  t1, t1, 12
+  slli  t1, t1, 10
+  ori   t1, t1, PTE_V
+  sd    t1, 40(t0)
+  la    t0, pt_l1
+  la    t1, pt_l0
+  srli  t1, t1, 12
+  slli  t1, t1, 10
+  ori   t1, t1, PTE_V
+  sd    t1, 8(t0)
+.endm
+
+.macro MAP_PAGE n, label, flags
+  la    t0, pt_l0
+  li    t2, (0x100 + \n) * 8
+  add   t0, t0, t2
+  la    t1, \label
+  srli  t1, t1, 12
+  slli  t1, t1, 10
+  ori   t1, t1, \flags
+  sd    t1, 0(t0)
+.endm
+
+.macro SATP_SV39
+  la    t0, pt_root
+  srli  t0, t0, 12
+  li    t1, 8
+  slli  t1, t1, 60
+  or    t0, t0, t1
+  csrw  satp, t0
+  sfence.vma
+.endm
+
+.macro CASE page, n, insn:vararg
+  li    t0, SV39_VA + \page * 4096 + 0x800
+  csrw  CSR_SSP, t0
+  CLEAR_TRAP
+  \insn
+  la    t1, causes
+  sd    s10, (\n * 8)(t1)
+.endm
+
+.macro HANDLER_AND_FINISH
+  .balign 64
+mhandler:
+  csrr  t5, mcause
+  li    t6, 8
+  beq   t5, t6, 1f
+  li    t6, 9
+  beq   t5, t6, 1f
+  addi  s9, s9, 1
+  mv    s10, t5
+  csrr  s11, mtval
+  csrr  t6, mepc
+  addi  t6, t6, 4
+  csrw  mepc, t6
+  mret
+1:
+  jr    s8                    /* ECALL from S/U: continue in M-mode at s8 */
+
+finish:                       /* a0 = result code */
+  la    a1, semihost_exit     /* SYS_EXIT(ApplicationExit, a0) */
+  sd    a0, 8(a1)
+  li    a0, 0x18
+  .balign 16
+  slli  x0, x0, 0x1f
+  ebreak
+  srai  x0, x0, 7
+3:
+  j     3b
+.endm
+
+  .section .text.init
+  .option norvc
+  .globl _start
+_start:
+  PROLOGUE
+  SV39_INIT (PTE_V|PTE_R|PTE_W|PTE_X|PTE_A|PTE_D)
+  MAP_PAGE 0, page_rw,  (PTE_V|PTE_R|PTE_W|PTE_A|PTE_D)          /* 011 */
+  MAP_PAGE 1, page_rwx, (PTE_V|PTE_R|PTE_W|PTE_X|PTE_A|PTE_D)    /* 111 */
+  MAP_PAGE 2, page_x,   (PTE_V|PTE_X|PTE_A|PTE_D)                /* 100 */
+  MAP_PAGE 3, page_rx,  (PTE_V|PTE_R|PTE_X|PTE_A|PTE_D)          /* 101 */
+  li    t0, ENVCFG_SSE
+  csrs  CSR_MENVCFG, t0
+  SATP_SV39
+  RUN_IN 1, smode, back
+
+/*
+ * sspush and ssamoswap.d are emitted as raw opcodes so the test builds
+ * with cross-compilers that lack zicfiss.  The original instructions
+ * are kept in the comments above each line.  Once the compilers in our
+ * containers support zicfiss, restore them, add ".option arch, +zicfiss"
+ * here and use -march=rv64imafd_zicsr_zicfiss_zimop in meson.build.
+ */
+
+/* S-mode: run each instruction on each page, then ecall back to M-mode. */
+smode:
+  li    x1, 0x1111111111111111
+  li    a1, 0x2222222222222222
+  /* CASE 0, 0, sspush x1 */
+  CASE 0, 0, .word 0xce104073
+  /* CASE 0, 1, ssamoswap.d a2, a1, (t0) */
+  CASE 0, 1, .word 0x48b2b62f
+  /* CASE 1, 2, sspush x1 */
+  CASE 1, 2, .word 0xce104073
+  /* CASE 1, 3, ssamoswap.d a2, a1, (t0) */
+  CASE 1, 3, .word 0x48b2b62f
+  /* CASE 2, 4, sspush x1 */
+  CASE 2, 4, .word 0xce104073
+  /* CASE 2, 5, ssamoswap.d a2, a1, (t0) */
+  CASE 2, 5, .word 0x48b2b62f
+  /* CASE 3, 6, sspush x1 */
+  CASE 3, 6, .word 0xce104073
+  /* CASE 3, 7, ssamoswap.d a2, a1, (t0) */
+  CASE 3, 7, .word 0x48b2b62f
+  ecall
+
+/* M-mode: a0 = bitmask of the cases whose cause is not 7. */
+back:
+  li    a0, 0
+  la    t1, causes
+  li    t2, 0
+  li    t4, 7
+1:
+  ld    t3, 0(t1)
+  beq   t3, t4, 2f
+  li    t5, 1
+  sll   t5, t5, t2
+  or    a0, a0, t5
+2:
+  addi  t1, t1, 8
+  addi  t2, t2, 1
+  li    t5, 8
+  blt   t2, t5, 1b
+  j     finish
+
+  HANDLER_AND_FINISH
+
+  .data
+  .balign 16
+semihost_exit:
+  .dword 0x20026, 0
+
+  .balign 4096
+pt_root:  .zero 4096
+pt_l1:    .zero 4096
+pt_l0:    .zero 4096
+page_rw:  .zero 4096
+page_rwx: .zero 4096
+page_x:   .zero 4096
+page_rx:  .zero 4096
+causes:   .zero 64
-- 
2.39.5 (Apple Git-154)


