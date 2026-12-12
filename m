Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A0C4606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 15:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ynGgX9+W
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcOsp-0003my-E9; Sat, 12 Dec 2026 10:19:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xcOsk-0003jh-7Q; Sat, 12 Dec 2026 10:19:30 -0500
Received: from [115.124.30.110] (helo=out30-110.freemail.mail.aliyun.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xcOsd-00070r-Cr; Sat, 12 Dec 2026 10:19:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1797088744; h=From:To:Subject:Date:Message-Id:MIME-Version;
 bh=Yll9QhTS5k4SzNrQVEeNpkXbzVs8qmkMQG/vNjYyCTM=;
 b=ynGgX9+W8cNHzXqomP1LXoW72N4LJwL6q0Hp9O3ZrDmgeImkSiCbRIdg17OvxMBOerJXpdZdZEAZKGZdkxq28v9p0csz2wMP6HlEHJncmf1xF1ZkO5Xvi0o8Aw45NPo476uExW9ioNm9NV+hEvacOSF0MXggWcTlf730yC3RM5Q=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R701e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033037026112;
 MF=zhiwei_liu@linux.alibaba.com; NM=1; PH=DS; RN=8; SR=0;
 TI=SMTPD_---0XH0D3tf_1797088741; 
Received: from localhost.localdomain(mailfrom:zhiwei_liu@linux.alibaba.com
 fp:SMTPD_---0XH0D3tf_1797088741 cluster:ay36) by smtp.aliyun-inc.com;
 Sat, 12 Dec 2026 23:19:03 +0800
From: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com
Subject: [PATCH v9 0/9] target/riscv: Implement experimental Smsd extension
Date: Sat, 12 Dec 2026 23:18:37 +0800
Message-Id: <cover.1797007500.git.zhiwei_liu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 115.124.30.110 (deferred)
Received-SPF: pass client-ip=115.124.30.110;
 envelope-from=zhiwei_liu@linux.alibaba.com;
 helo=out30-110.freemail.mail.aliyun.com
X-Spam_score_int: -166
X-Spam_score: -16.7
X-Spam_bar: ----------------
X-Spam_report: (-16.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds experimental RISC-V Smsd support for RV32 and RV64 TCG.
Smsd combines supervisor domain identifiers with memory protection tables.
The MPT can check physical accesses after address translation and enforce
permissions separately for each domain.

The implementation follows the SDID and MPT chapters of riscv/riscv-smmtt
at commit 425006ea2ca83184a6504128427177d43ba62dda.

This series depends on the six-patch G-stage PMP/PMA v2 series.
https://lists.gnu.org/archive/html/qemu-riscv/2026-12/msg00340.html

The prerequisite preserves PMP and PMA access faults during G-stage
translation of VS PTE addresses for reads and A/D updates. It also
keeps the guest fault address zero for direct G-stage physical access
faults.

The original QEMU RFC
https://mail.gnu.org/archive/html/qemu-riscv/2025-09/msg00216.html

The previous QEMU revision
https://patchew.org/QEMU/20260723200325.24969-1-zhiwei._5Fliu@linux.alibaba.com/

OpenSBI v7 by Rahul Pathak
https://patchwork.ozlabs.org/project/opensbi/list/?series=531089

v8->v9

    1. Combine Smsdid and Smmpt into the experimental Smsd extension after
       the ARC update. Use x-smsd and smsd-sdidlen for CPU configuration.
       https://github.com/riscv/riscv-smmtt/commit/ff5069fa99fc1fdd97c9fb8d96329e13afa82712
    2. Handle SDIDLEN=0, Bare and WARL CSR values, and save the new state
       across migration.
    3. Add MPT checks for final accesses and implicit page-table reads
       and A/D writes, including the permission checks for HLVX and
       shadow-stack accesses. Classify MPT failures as physical access
       faults so they use the prerequisite's nested fault propagation.
    4. Adopt the current RISC-V disassembler opcode definitions. Allow
       SDIDLEN configuration on vendor CPUs and drop the redundant break
       in the MPT walker.
    5. Register TCG tests with Meson, move Smmpt34 to the RV32 suite, and
       share the assembly harness. Use rv64g_zicsr for the RV64 lp64d
       builds. Build RV32 and RV64 softmmu with -Werror and run 18 Meson TCG
       tests covering Smsd, Smmpt and the G-stage prerequisite.
    6. Boot four-hart Linux with OpenSBI v7 on RV64 using PMP, Smepmp
       and MPT alone. The original RV32 firmware fails to allocate its
       MPT root when Smsd is enabled. The RV32 tests pass with a local
       OpenSBI allocation fix.

v7->v8

    1. Match the riscv-opcodes encodings for MFENCE.PA and MINVAL.PA in
       the decoder, disassembler and tests.
       https://github.com/riscv/riscv-opcodes/pull/389/

v6->v7

    1. Update to Smmpt v0.4.9, including the CSR numbers, mmpt layout,
       and MPTE encoding and validation rules.
    2. Enforce Smmpt64 root alignment and use the MFENCE.PA and MINVAL.PA
       instruction names.
    3. Add SDIDLEN configuration, disassembly and bare-metal system
       tests. Refresh the base and drop superseded review tags.

v5->v6

    1. Use explicit MPTE field extraction, PAGE_* permissions and
       little-endian MPTE loads.
    2. Align MPT fault reporting with PMP and gate MPT logging on the
       extension. Make Smmpt imply Smsdid and refresh the base.

v4->v5

    1. Refresh the base.

v3->v4

    1. Collect review tags.

v2->v3

    1. Correct the build failure in patch 2 and refresh the base.

rfc->v2

    1. Update the mmpt read-zero handling and correct the ISA string order.
    2. Mark Smsdid and Smmpt experimental and collect review tags.

LIU Zhiwei (9):
  target/riscv: Model Smsd configuration and state
  target/riscv: Walk Memory Protection Tables for Smsd
  target/riscv: Integrate Smsd MPT checks into the MMU
  target/riscv: Implement Smsd fence instructions
  disas/riscv: Decode Smsd CSRs and fence instructions
  tests/tcg/riscv64: Add Smsd CSR and Smmpt43 tests
  tests/tcg/riscv64: Cover Smmpt52 and Smmpt64
  tests/tcg/riscv32: Add Smmpt34 and Smsd CSR coverage
  tests/tcg: Register Smsd tests and cover MMU interactions

 disas/riscv-op.c.inc                          |   2 +
 disas/riscv.c                                 |   5 +-
 target/riscv/cpu.c                            |  45 ++-
 target/riscv/cpu.h                            |   7 +
 target/riscv/cpu_bits.h                       |  27 ++
 target/riscv/cpu_cfg_fields.h.inc             |   2 +
 target/riscv/insn32.decode                    |   2 +
 target/riscv/internals.h                      |  12 +
 target/riscv/machine.c                        |  21 ++
 target/riscv/riscv_smmpt.c                    | 349 ++++++++++++++++++
 target/riscv/riscv_smmpt.h                    |  26 ++
 target/riscv/tcg/cpu_helper.c                 |  87 ++++-
 target/riscv/tcg/csr.c                        |  72 ++++
 .../tcg/insn_trans/trans_privileged.c.inc     |  24 ++
 target/riscv/tcg/meson.build                  |   1 +
 target/riscv/tcg/op_helper.c                  |   3 +
 target/riscv/tcg/tcg-cpu.c                    |   5 +
 tests/tcg/riscv32/smmpt-common.S              |   1 +
 tests/tcg/riscv32/system/meson.build          |  47 +++
 tests/tcg/riscv32/test-smmpt34.S              |  88 +++++
 tests/tcg/riscv32/test-smsd-csr.S             |   1 +
 tests/tcg/riscv64/smmpt-common.S              | 267 ++++++++++++++
 tests/tcg/riscv64/system/meson.build          |  74 ++++
 tests/tcg/riscv64/test-smmpt.S                | 106 ++++++
 tests/tcg/riscv64/test-smmpt52.S              |  91 +++++
 tests/tcg/riscv64/test-smmpt64.S              |  98 +++++
 tests/tcg/riscv64/test-smsd-csr.S             | 142 +++++++
 tests/tcg/riscv64/test-smsd-mmu.S             | 295 +++++++++++++++
 28 files changed, 1891 insertions(+), 9 deletions(-)
 create mode 100644 target/riscv/riscv_smmpt.c
 create mode 100644 target/riscv/riscv_smmpt.h
 create mode 120000 tests/tcg/riscv32/smmpt-common.S
 create mode 100644 tests/tcg/riscv32/test-smmpt34.S
 create mode 120000 tests/tcg/riscv32/test-smsd-csr.S
 create mode 100644 tests/tcg/riscv64/smmpt-common.S
 create mode 100644 tests/tcg/riscv64/test-smmpt.S
 create mode 100644 tests/tcg/riscv64/test-smmpt52.S
 create mode 100644 tests/tcg/riscv64/test-smmpt64.S
 create mode 100644 tests/tcg/riscv64/test-smsd-csr.S
 create mode 100644 tests/tcg/riscv64/test-smsd-mmu.S


base-commit: 8b6f5f9f4d80752564c680f882d01998a018253a
-- 
2.43.0


