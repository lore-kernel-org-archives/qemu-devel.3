Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F76E606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LNqnQUNM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAFs-0004CD-EQ; Fri, 11 Dec 2026 18:42:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAFq-0004AK-Ft
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:22 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAFe-0005Rr-CN
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:13 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8dfd285e3b9so841083b3a.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032528; x=1797637328; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7xF/s3php3DQOhIaLG9upxTbLE4wkWIQy9Ic2xUPoGU=;
 b=LNqnQUNM3Xtkp73/0/apJEeg4EehGd3+aYZYGg9pYRj2Gxk+18HzmzQ7rrjQGpL4jV
 oZErebhNQ6lPIcTcfGRjOgEMMSEvRTSlmj7Fk/zLkBSaVE5rhyulzkHEcnqqE8mQPIng
 ZzVVfY5JiGCsKxPnXhLnd4o7+76QmIq1lwhpIAFfvxezgd+InU/yH/vQscT5IOM2Ftrp
 nxpY7NapcYCmbS9WAJ8hpI94BvoL35zjkIIW3+7UFmPlyIcEFM01Qv1mhA7CmwBFOHOJ
 Zyu/FZpJupNVaFEnP5QoAduIfar13rJ4kIYO3yJx9e5+uJfVJi9DpFmWF/6mtrjTlf4V
 jNXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032528; x=1797637328;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7xF/s3php3DQOhIaLG9upxTbLE4wkWIQy9Ic2xUPoGU=;
 b=hCLh+b6bzcLpgGIS089AiV/wCpxylcc+IU8LhnsLY6nwnkNCzfPW7qKMisovkc4pLY
 /7QJfGp/K9gK8abPpq3CcrFJZE+SDPNk3mKiiSveAoe/Pj+ZjbHzlx4N+rDg1fkBKFt5
 FOyZypszyjawIOfsJk3ygfEvMtcYt+XOTo7cBNiZ6iNm3MsVj5t0bgnuqvbo0EidPx90
 Egd7LqwGlq6S+Sjt4+T2KUmGWyAtQ0lsah+NxU+wLZi7cgl1SsXQegK2E1kY82QlKqbq
 L0pLI/iHuMeKehNaKdZY7pn86YXiyl/gcga8XGUeQSfV2aC5bLfsGpxDmWs/tNjQsfPV
 zN0A==
X-Gm-Message-State: AB4q+uEQ2F20zIYbV1kUc8JD8weR92vkqOk/yTdKmJWKM7UERNv0aIg4
 1FK1+/OA3LpbBslaF1xyportc8zGsfmPtfJrj8+o4WWmvc4OXVTYhp9iLOK8ABZ+6yfRdFAjArz
 123on
X-Gm-Gg: AZFdTZcYzNpFkHv4aC2HaNuJmEL/ZwBMabQAGvs4FLEPudpohXkBQH6vJBwB/YCBYyw
 Vb2XcW+/WDzi4BztVkaszvSlwHcOX5N1+H3BvTz+izFGd3MVyVzNijN+HwK40yGTeJq/lvdf+Tt
 8s3gDQ2udiVNiazYN1D5zrftO8kDBpij3hEo/+KHYiBHK6SohDv/2P547pn9mrPN4fJP07EzqGL
 vOm5HwOgwWOqJrAGtPKHrLGlYeWjWchVp7KTpF2cpaCWi9Vmyr1QufGEYmOGekXVHImsf/b3eMK
 h30rNChfz6e+mbCaHba97N3wX2u/qGe52e2mFG8vwOfdDBa6f/TtJyHQ2xrFAVBo07W+mMwpA4J
 i5qgpO12lv1qSLgqRY9iBe79OrW9Xcv8f8DmxVtu+J3BfaE908SemohYDRilzlz8PrEbFD6qOa6
 MUnkN1uGbdl7Wf1gsl32PSEByXccwjkphbVvhdbiKA0athvth2Ek6BM5eteqEOndB2Z2a4K7j+U
 EKgiOi9zY7X/Z7Oqv3YeXDJCoEFVaa/xuxuSiBh+iV+Yw5L/uUzHJjnk+N0At3h0ViNtUclsJ+k
 vG5au7MLk5NtEHxsum3zD9e9lGQaExC/Rwgnm/Lgetlyw8rG5MoEYgvYwUZW1bzeiyuFsCFlLA=
 =
X-Received: by 2002:a17:90b:35d0:b0:3ac:8af9:4a6a with SMTP id
 98e67ed59e1d1-3b8e06d4b5amr138598a91.42.1797032527679; 
 Fri, 11 Dec 2026 15:42:07 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.42.06
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:42:07 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 00/51] accel/tcg: Convert victim tlb to IntervalTree
Date: Sat, 12 Dec 2026 10:41:11 +1100
Message-ID: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x42f.google.com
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is the first part of a plan with multiple goals:
  
  - Fewer guest page table walks
  - Better support for large pages
  - Softmmu for user-only
  
Here, just the first: each active cached tlb page is linked into
an interval tree, not limited to the 8 entry victim tlb.
  
On the way, finish converting all targets to TCGCPUOps.tlb_fill_align,
so that accel/tcg has more control over pte installation.
  
v2 was back in 2024:

  https://lore.kernel.org/qemu-devel/20241114160131.48616-1-richard.henderson@linaro.org/

Pierrick noticed a performance issue at the time, which I had not seen
myself.  That would need to get investigated properly.  I post this now,
without having done that investigation, as a refresh of the set and
because just today I saw two related patches on list.


r~


Richard Henderson (51):
  util/interval-tree: Introduce interval_tree_free_nodes
  accel/tcg: Split out tlbfast_flush_locked
  accel/tcg: Split out tlbfast_{index,entry}
  accel/tcg: Split out tlbfast_flush_range_locked
  accel/tcg: Fix flags usage in mmu_lookup1, atomic_mmu_lookup
  accel/tcg: Assert non-zero length in tlb_flush_range_by_mmuidx*
  accel/tcg: Assert bits in range in tlb_flush_range_by_mmuidx*
  accel/tcg: Flush entire tlb when a masked range wraps
  accel/tcg: Add IntervalTreeRoot to CPUTLBDesc
  accel/tcg: Populate IntervalTree in tlb_set_page_full
  accel/tcg: Remove IntervalTree entry in tlb_flush_page_locked
  accel/tcg: Remove IntervalTree entries in tlb_flush_range_locked
  accel/tcg: Process IntervalTree entries in tlb_reset_dirty
  accel/tcg: Process IntervalTree entries in tlb_set_dirty
  accel/tcg: Use tlb_hit_page in victim_tlb_hit
  accel/tcg: Pass full addr to victim_tlb_hit
  accel/tcg: Replace victim_tlb_hit with tlbtree_hit
  accel/tcg: Remove the victim tlb
  accel/tcg: Remove tlb_n_used_entries_inc
  include/exec/tlb-common: Move CPUTLBEntryFull from hw/core/cpu.h
  accel/tcg: Check original prot bits for read in atomic_mmu_lookup
  accel/tcg: Preserve tlb flags in tlb_set_compare
  accel/tcg: Introduce tlb_lookup
  accel/tcg: Partially unify MMULookupPageData and TLBLookupOutput
  accel/tcg: Merge mmu_lookup1 into mmu_lookup
  accel/tcg: Always use IntervalTree for code lookups
  accel/tcg: Link CPUTLBEntry to CPUTLBEntryTree
  accel/tcg: Drop CPUTLBEntryFull argument from
    tlb_reset_dirty_range_locked
  accel/tcg: Remove CPUTLBDesc.fulltlb
  target/alpha: Convert to TCGCPUOps.tlb_fill_align
  target/avr: Convert to TCGCPUOps.tlb_fill_align
  target/hexagon: Convert to TCGCPUOps.tlb_fill_align
  target/i386: Convert to TCGCPUOps.tlb_fill_align
  target/loongarch: Convert to TCGCPUOps.tlb_fill_align
  target/m68k: Convert to TCGCPUOps.tlb_fill_align
  target/m68k: Do not call tlb_set_page in helper_ptest
  target/microblaze: Convert to TCGCPUOps.tlb_fill_align
  target/mips: Convert to TCGCPUOps.tlb_fill_align
  target/openrisc: Convert to TCGCPUOps.tlb_fill_align
  target/ppc: Convert to TCGCPUOps.tlb_fill_align
  target/riscv: Convert to TCGCPUOps.tlb_fill_align
  target/rx: Convert to TCGCPUOps.tlb_fill_align
  target/s390x: Convert to TCGCPUOps.tlb_fill_align
  target/sh4: Convert to TCGCPUOps.tlb_fill_align
  target/sparc: Convert to TCGCPUOps.tlb_fill_align
  target/tricore: Convert to TCGCPUOps.tlb_fill_align
  target/xtensa: Convert to TCGCPUOps.tlb_fill_align
  accel/tcg: Drop TCGCPUOps.tlb_fill
  accel/tcg: Unexport tlb_set_page*
  accel/tcg: Merge tlb_fill_align into callers
  accel/tcg: Return CPUTLBEntryTree from tlb_set_page_full

 include/accel/tcg/cpu-ops.h          |  10 -
 include/exec/cputlb.h                |  59 --
 include/exec/mmu-access-type.h       |   1 -
 include/exec/tlb-common.h            |  71 ++-
 include/hw/core/cpu.h                |  76 +--
 include/qemu/interval-tree.h         |  11 +
 target/alpha/cpu.h                   |   6 +-
 target/avr/cpu.h                     |   6 +-
 target/i386/tcg/helper-tcg.h         |   6 +-
 target/loongarch/tcg/tcg_loongarch.h |   7 +-
 target/m68k/cpu.h                    |   6 +-
 target/microblaze/cpu.h              |   7 +-
 target/mips/tcg/tcg-internal.h       |   6 +-
 target/or1k/cpu.h                    |   7 +-
 target/ppc/internal.h                |   7 +-
 target/riscv/cpu.h                   |   7 +-
 target/s390x/s390x-internal.h        |   7 +-
 target/sh4/cpu.h                     |   7 +-
 target/sparc/cpu.h                   |   7 +-
 target/tricore/cpu.h                 |   7 +-
 target/xtensa/cpu.h                  |   7 +-
 accel/tcg/cputlb.c                   | 904 +++++++++++++--------------
 common-user/selfmap.c                |  13 +-
 target/alpha/cpu.c                   |   2 +-
 target/alpha/helper.c                |  23 +-
 target/avr/cpu.c                     |   2 +-
 target/avr/helper.c                  |  13 +-
 target/hexagon/cpu.c                 |  18 +-
 target/i386/tcg/system/excp_helper.c |  28 +-
 target/i386/tcg/tcg-cpu.c            |   2 +-
 target/loongarch/tcg/tcg_cpu.c       |   2 +-
 target/loongarch/tcg/tlb_helper.c    |  17 +-
 target/m68k/cpu.c                    |   2 +-
 target/m68k/helper.c                 |  32 +-
 target/microblaze/cpu.c              |   2 +-
 target/microblaze/helper.c           |  33 +-
 target/mips/cpu.c                    |   2 +-
 target/mips/tcg/system/tlb_helper.c  |  29 +-
 target/or1k/cpu.c                    |   2 +-
 target/or1k/mmu.c                    |  39 +-
 target/ppc/cpu_init.c                |   2 +-
 target/ppc/mmu_helper.c              |  21 +-
 target/riscv/tcg/cpu_helper.c        |  22 +-
 target/riscv/tcg/tcg-cpu.c           |   2 +-
 target/rx/cpu.c                      |  19 +-
 target/s390x/cpu.c                   |   4 +-
 target/s390x/tcg/excp_helper.c       |  23 +-
 target/sh4/cpu.c                     |   2 +-
 target/sh4/helper.c                  |  24 +-
 target/sparc/cpu.c                   |   2 +-
 target/sparc/mmu_helper.c            |  44 +-
 target/tricore/cpu.c                 |   2 +-
 target/tricore/helper.c              |  19 +-
 target/xtensa/cpu.c                  |   2 +-
 target/xtensa/helper.c               |  28 +-
 util/interval-tree.c                 |  20 +
 56 files changed, 872 insertions(+), 857 deletions(-)

-- 
2.53.0


