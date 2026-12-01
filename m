Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C97E606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 06:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=JzFCpACt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYHTq-0003am-Dp; Tue, 01 Dec 2026 01:36:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhumingjie.123@picoheart.com>)
 id 1xYHTo-0003aH-T3
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:36:44 -0500
Received: from va-2-29.ptr.blmpb.com ([209.127.231.29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhumingjie.123@picoheart.com>)
 id 1xYHTm-0001qM-MK
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:36:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1796106989; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=y2pMa4bO2hJpNxMJnAUZ8q7t9E6F6t62XpaZRlfdmZk=;
 b=JzFCpACtPxsypI1SVK1fJGC2rb0Hv5N8+lM9NQaKv4PkcBVya/rscNwSfclPP4J3oQQHjC
 9ca4CJNSez7ppauoBpD4zAc9CZRKCj8mLH68Y3aU7ZyAM2gSo5dTeypZtaRzOamDKrxqw0
 sSUduhWqYpUvzZT9KK91f1/44QqbSyJbu/QwNkaUKWLcKztuDttfJ+9xg5wBknIWyDwz6H
 st6HGaGfw+06m1TNzAfU+YQyQotGaWex+Kzo5RlzS8Dm1xUuOJceMXv7QD9TgDSbcr7xI1
 LFVvHbseyS6KKUle4yh2U8t+DrlUvfVWtmCp8J2zZqU5LOf97p87z1B8LWJo+A==
X-Lms-Return-Path: <lba+26b0e6aeb+4c7dca+nongnu.org+zhumingjie.123@picoheart.com>
In-Reply-To: <20261123090355.30085-1-zhumingjie.123@picoheart.com>
Cc: <richard.henderson@linaro.org>, <pbonzini@redhat.com>, 
 <peterx@redhat.com>, <philmd@oss.qualcomm.com>, <npiggin@gmail.com>, 
 <adityag@linux.ibm.com>, <milesg@linux.ibm.com>, <harshpb@linux.ibm.com>, 
 <qemu-ppc@nongnu.org>, <wangziang.ok@picoheart.com>, 
 "Mingjie Zhu" <zhumingjie.123@picoheart.com>
Received: from L67K0VQC6L ([114.94.228.66]) by smtp.feishu.cn with ESMTPS;
 Tue, 01 Dec 2026 14:36:26 +0800
To: <qemu-devel@nongnu.org>
Message-Id: <20261201063623.24919-1-zhumingjie.123@picoheart.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.54.0
X-Original-From: Mingjie Zhu <zhumingjie.123@picoheart.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
From: "Mingjie Zhu" <zhumingjie.123@picoheart.com>
Subject: [PATCH v2] accel/tcg: Reject misaligned MMIO via the transaction
 failure path
Date: Tue,  1 Dec 2026 14:36:23 +0800
References: <20261123090355.30085-1-zhumingjie.123@picoheart.com>
Received-SPF: pass client-ip=209.127.231.29;
 envelope-from=zhumingjie.123@picoheart.com; helo=va-2-29.ptr.blmpb.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

int_ld_mmio_beN() and int_st_mmio_leN() split an MMIO access into
aligned pieces and dispatch the first piece before any later check, so
a region that rejects unaligned access can never refuse the original
transaction (issue #3578).

Add mmio_unaligned_rejected(), run once before the split while the
original width is known.  It passes the access when it is aligned, when
the region sets valid.unaligned, or when it is aligned to the device
register width MIN(impl.max_access_size ?: 4, size); otherwise it asks
for the transaction to fail.  Using the register width rather than the
merged width keeps an 8-byte STRD that only needs 4-byte alignment
legal.

On failure call io_failed(MEMTX_DECODE_ERROR) without returning.  When
the target turns the failure into a guest exception it does not return,
so no fragment reaches the device; if failures are ignored, the hook is
absent, or the hook simply returns, execution falls through to the
unchanged split loop, preserving upstream behaviour instead of dropping
the access.

The sub-page container only forwards accesses and has no alignment
constraint of its own, so mark it valid.unaligned; otherwise the check
reads the container's zero default as the leaf device's policy and
rejects legal accesses such as a PCI 16550 read at offset +1.

The OCC common area is a byte-granular SRAM image with constant lookup
reads and ignored writes (impl.min_access_size = 1), and skiboot reads
a 2-byte field here from the odd offset 0x1f.  Mark its ops
valid.unaligned to match the implementation; this affects only the
common area window, not XSCOM or the other OCC register regions.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/3578
Signed-off-by: Mingjie Zhu <zhumingjie.123@picoheart.com>
---
Changes since v1:
- report the device fault with io_failed(MEMTX_DECODE_ERROR) instead
  of cpu_unaligned_access(), and fall through to the split loop when
  the target cannot take the fault;
- mark the sub-page container and the OCC common area
  valid.unaligned rather than assuming the flag is set everywhere;
- measure alignment against MIN(impl.max_access_size ?: 4, size), not
  the merged access width, so a 4-byte-aligned STRD stays allowed.

Testing:
- ACLINT mtimecmp +4 8-byte access: mcause 5 on load and 7 on store,
  with zero device-side fragments;
- PCI 16550 +1 and a virtio-mmio device behind a sub-page keep the
  upstream split accesses;
- the page-boundary two-byte read still returns 0xff5a;
- x86 VGA unaligned store/load readback succeeds with no fault
  synthesised;
- AST1030 I3C STRD attaches, and PowerNV 8/9/10/11 skiboot reach the
  "Kernel is zeros" checkpoint with no Fatal MCE.

 accel/tcg/cputlb.c | 27 +++++++++++++++++++++++++++
 hw/ppc/pnv_occ.c   |  1 +
 system/physmem.c   |  1 +
 3 files changed, 29 insertions(+)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index d79eae58df..1fa7d7e2d3 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1263,6 +1263,23 @@ static void io_failed(CPUState *cpu, CPUTLBEntryFull *full, vaddr addr,
     }
 }
 
+static bool mmio_unaligned_rejected(MemoryRegion *mr,
+                                    hwaddr mr_offset, unsigned size)
+{
+    if (likely((mr_offset & (size - 1)) == 0) ||
+        mr->ops->valid.unaligned) {
+        return false;
+    }
+    {
+        unsigned unit = mr->ops->impl.max_access_size ?: 4;
+        unit = MIN(unit, size);
+        if ((mr_offset & (unit - 1)) == 0) {
+            return false;
+        }
+    }
+    return true;
+}
+
 /* Return true if ADDR is present in the victim tlb, and has been copied
    back to the main tlb.  */
 static bool victim_tlb_hit(CPUState *cpu, size_t mmu_idx, size_t index,
@@ -1896,6 +1913,11 @@ static uint64_t int_ld_mmio_beN(CPUState *cpu, CPUTLBEntryFull *full,
                                 int mmu_idx, MMUAccessType type, uintptr_t ra,
                                 MemoryRegion *mr, hwaddr mr_offset)
 {
+    if (mmio_unaligned_rejected(mr, mr_offset, size)) {
+        io_failed(cpu, full, addr, size, type, mmu_idx,
+                  MEMTX_DECODE_ERROR, ra);
+    }
+
     do {
         MemOp this_mop;
         unsigned this_size;
@@ -2410,6 +2432,11 @@ static uint64_t int_st_mmio_leN(CPUState *cpu, CPUTLBEntryFull *full,
                                 int mmu_idx, uintptr_t ra,
                                 MemoryRegion *mr, hwaddr mr_offset)
 {
+    if (mmio_unaligned_rejected(mr, mr_offset, size)) {
+        io_failed(cpu, full, addr, size, MMU_DATA_STORE, mmu_idx,
+                  MEMTX_DECODE_ERROR, ra);
+    }
+
     do {
         MemOp this_mop;
         unsigned this_size;
diff --git a/hw/ppc/pnv_occ.c b/hw/ppc/pnv_occ.c
index b9f69daffc..a395d39201 100644
--- a/hw/ppc/pnv_occ.c
+++ b/hw/ppc/pnv_occ.c
@@ -167,6 +167,7 @@ const MemoryRegionOps pnv_occ_sram_ops = {
     .write = pnv_occ_common_area_write,
     .valid.min_access_size = 1,
     .valid.max_access_size = 8,
+    .valid.unaligned = true,
     .impl.min_access_size = 1,
     .impl.max_access_size = 8,
     .endianness = DEVICE_BIG_ENDIAN,
diff --git a/system/physmem.c b/system/physmem.c
index a7300bb9d9..6aeafa3bbe 100644
--- a/system/physmem.c
+++ b/system/physmem.c
@@ -2958,6 +2958,7 @@ static const MemoryRegionOps subpage_ops = {
     .impl.max_access_size = 8,
     .valid.min_access_size = 1,
     .valid.max_access_size = 8,
+    .valid.unaligned = true,
     .valid.accepts = subpage_accepts,
     .endianness = DEVICE_NATIVE_ENDIAN,
 };
-- 
2.34.1

