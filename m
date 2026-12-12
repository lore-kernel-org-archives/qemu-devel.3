Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7F7606A32C
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 15:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=IiJzYseX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcOsw-0003r4-2z; Sat, 12 Dec 2026 10:19:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xcOsn-0003m0-Nn; Sat, 12 Dec 2026 10:19:33 -0500
Received: from [115.124.30.100] (helo=out30-100.freemail.mail.aliyun.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xcOsi-0000X1-9E; Sat, 12 Dec 2026 10:19:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1797088757; h=From:To:Subject:Date:Message-Id:MIME-Version;
 bh=e2sXduZefqoK0od5Jep1/aP4R/vbU4yCvVJKElhO2jQ=;
 b=IiJzYseXKIbyvP8M7gqDvcpWgSRI6sXWcmBxfgGsZVvmLhqz1wqPndkGU4Fone63N3vlzfA6kGSRpOV81aCgJSLVXeGTqoq16czJNta2CjOiXf7noIq/vWR6z62D5/1PcIQ2pUGQD+TuC8qFKy1f0/cfLIOg0UiZt2AEdece/90=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R921e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033071064103;
 MF=zhiwei_liu@linux.alibaba.com; NM=1; PH=DS; RN=8; SR=0;
 TI=SMTPD_---0XH0D3wZ_1797088754; 
Received: from localhost.localdomain(mailfrom:zhiwei_liu@linux.alibaba.com
 fp:SMTPD_---0XH0D3wZ_1797088754 cluster:ay36) by smtp.aliyun-inc.com;
 Sat, 12 Dec 2026 23:19:15 +0800
From: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com
Subject: [PATCH v9 9/9] tests/tcg: Register Smsd tests and cover MMU
 interactions
Date: Sat, 12 Dec 2026 23:18:46 +0800
Message-Id: <41a82e7cff0dc4892ba6abd0ee027ce7f1e56d32.1797007500.git.zhiwei_liu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <cover.1797007500.git.zhiwei_liu@linux.alibaba.com>
References: <cover.1797007500.git.zhiwei_liu@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 115.124.30.100 (deferred)
Received-SPF: pass client-ip=115.124.30.100;
 envelope-from=zhiwei_liu@linux.alibaba.com;
 helo=out30-100.freemail.mail.aliyun.com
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Register the tests with Meson, including all four modes with MBE=1.
Check implicit A/D writes, nested G-stage access faults, HLVX in VU
and VS contexts, MXR, actual S/U/VS instruction fetch, fence privilege,
shadow-stack read-write permissions and PMP protection of MPT reads.

Use rv64g_zicsr for the RV64 tests so GCC can build them with the
lp64d ABI. G includes the D and Zifencei extensions.

Signed-off-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
---
 tests/tcg/riscv32/system/meson.build |  47 +++++
 tests/tcg/riscv64/system/meson.build |  74 +++++++
 tests/tcg/riscv64/test-smsd-mmu.S    | 295 +++++++++++++++++++++++++++
 3 files changed, 416 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-smsd-mmu.S

diff --git a/tests/tcg/riscv32/system/meson.build b/tests/tcg/riscv32/system/meson.build
index 117ae6fbce..92c2898c57 100644
--- a/tests/tcg/riscv32/system/meson.build
+++ b/tests/tcg/riscv32/system/meson.build
@@ -22,6 +22,53 @@ tests += {
   },
 }
 
+tests += {
+  'test-smmpt34.S': {
+    'cflags': cflags + ['-march=rv32ima_zicsr'],
+    'qemu_args': ['-cpu', 'rv32,x-smsd=true', qemu_args],
+  },
+}
+
+tests += {
+  'test-smsd-csr.S': {
+    'exe_name': 'test-smsd-csr-0',
+    'cflags': cflags + ['-march=rv32ima_zicsr', '-DSDIDLEN=0'],
+    'qemu_args': ['-cpu', 'rv32,x-smsd=true,smsd-sdidlen=0,svinval=false', qemu_args],
+  },
+}
+
+tests += {
+  'test-smsd-csr.S': {
+    'exe_name': 'test-smsd-csr-3',
+    'cflags': cflags + ['-march=rv32ima_zicsr', '-DSDIDLEN=3'],
+    'qemu_args': ['-cpu', 'rv32,x-smsd=true,smsd-sdidlen=3,svinval=false', qemu_args],
+  },
+}
+
+tests += {
+  'test-smsd-csr.S': {
+    'exe_name': 'test-smsd-csr-6',
+    'cflags': cflags + ['-march=rv32ima_zicsr', '-DSDIDLEN=6'],
+    'qemu_args': ['-cpu', 'rv32,x-smsd=true,smsd-sdidlen=6,svinval=false', qemu_args],
+  },
+}
+
+tests += {
+  'test-smsd-csr.S': {
+    'exe_name': 'test-smsd-disabled',
+    'cflags': cflags + ['-march=rv32ima_zicsr', '-DSMSD_DISABLED'],
+    'qemu_args': ['-cpu', 'rv32,x-smsd=false', qemu_args],
+  },
+}
+
+tests += {
+  'test-smmpt34.S': {
+    'test_name': 'test-smmpt34-be',
+    'qemu_args': ['-cpu', 'rv32,x-smsd=true,big-endian=true',
+                  '-device', 'loader,addr=0x80000000,cpu-num=0', qemu_args],
+  },
+}
+
 if 'qemu-system-riscv32' in emulators
   tcg_tests += {
     'riscv32-softmmu': {
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 96a8ed4171..ef2ead8e02 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -96,6 +96,80 @@ tests += {
   }
 }
 
+tests += {
+  'test-smmpt.S': {
+    'cflags': cflags + ['-march=rv64g_zicsr'],
+    'qemu_args': ['-cpu', 'rv64,x-smsd=true', qemu_args],
+  },
+  'test-smmpt52.S': {
+    'cflags': cflags + ['-march=rv64g_zicsr'],
+    'qemu_args': ['-cpu', 'rv64,x-smsd=true', qemu_args],
+  },
+  'test-smmpt64.S': {
+    'cflags': cflags + ['-march=rv64g_zicsr'],
+    'qemu_args': ['-cpu', 'rv64,x-smsd=true', qemu_args],
+  },
+}
+
+tests += {
+  'test-smsd-csr.S': {
+    'exe_name': 'test-smsd-csr-0',
+    'cflags': cflags + ['-march=rv64g_zicsr', '-DSDIDLEN=0'],
+    'qemu_args': ['-cpu', 'rv64,x-smsd=true,smsd-sdidlen=0,svinval=false', qemu_args],
+  },
+}
+
+tests += {
+  'test-smsd-csr.S': {
+    'exe_name': 'test-smsd-csr-3',
+    'cflags': cflags + ['-march=rv64g_zicsr', '-DSDIDLEN=3'],
+    'qemu_args': ['-cpu', 'rv64,x-smsd=true,smsd-sdidlen=3,svinval=false', qemu_args],
+  },
+}
+
+tests += {
+  'test-smsd-csr.S': {
+    'exe_name': 'test-smsd-csr-6',
+    'cflags': cflags + ['-march=rv64g_zicsr', '-DSDIDLEN=6'],
+    'qemu_args': ['-cpu', 'rv64,x-smsd=true,smsd-sdidlen=6,svinval=false', qemu_args],
+  },
+}
+
+tests += {
+  'test-smsd-csr.S': {
+    'exe_name': 'test-smsd-disabled',
+    'cflags': cflags + ['-march=rv64g_zicsr', '-DSMSD_DISABLED'],
+    'qemu_args': ['-cpu', 'rv64,x-smsd=false', qemu_args],
+  },
+}
+
+tests += {
+  'test-smsd-mmu.S': {
+    'cflags': cflags + ['-march=rv64g_zicsr'],
+    'qemu_args': ['-cpu',
+                  'rv64,x-smsd=true,h=true,zicfiss=true,zimop=true,zcmop=true,' +
+                  'svade=false,svadu=false', qemu_args],
+  },
+}
+
+tests += {
+  'test-smmpt.S': {
+    'test_name': 'test-smmpt-be',
+    'qemu_args': ['-cpu', 'rv64,x-smsd=true,big-endian=true',
+                  '-device', 'loader,addr=0x80000000,cpu-num=0', qemu_args],
+  },
+  'test-smmpt52.S': {
+    'test_name': 'test-smmpt52-be',
+    'qemu_args': ['-cpu', 'rv64,x-smsd=true,big-endian=true',
+                  '-device', 'loader,addr=0x80000000,cpu-num=0', qemu_args],
+  },
+  'test-smmpt64.S': {
+    'test_name': 'test-smmpt64-be',
+    'qemu_args': ['-cpu', 'rv64,x-smsd=true,big-endian=true',
+                  '-device', 'loader,addr=0x80000000,cpu-num=0', qemu_args],
+  },
+}
+
 if 'qemu-system-riscv64' in emulators
   tcg_tests += {
     'riscv64-softmmu': {
diff --git a/tests/tcg/riscv64/test-smsd-mmu.S b/tests/tcg/riscv64/test-smsd-mmu.S
new file mode 100644
index 0000000000..99611480bd
--- /dev/null
+++ b/tests/tcg/riscv64/test-smsd-mmu.S
@@ -0,0 +1,295 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/* Exercise MPT checks on implicit accesses, HLVX and instruction fetches. */
+
+#include "smmpt-common.S"
+
+	.equ ALL_R, 0x0024924924924903
+	.equ ALL_RW, 0x006db6db6db6db03
+	.equ ALL_RWX, 0x00ffffffffffff03
+	.equ MPV, (1 << 39)
+
+	.macro MPT_FENCE
+	.insn r 0x73, 0, 0x19, x0, x0, x0
+	.endm
+
+	.macro SET_PTE value
+	li t0, 0x80202020
+	li t1, \value
+	sd t1, 0(t0)
+	sfence.vma
+	.endm
+
+	.macro SET_PT_PERM value
+	li t0, 0x80420100
+	li t1, \value
+	sd t1, 0(t0)
+	MPT_FENCE
+	.endm
+
+	.macro SET_DATA_PERM value
+	li t0, 0x80420280
+	li t1, \value
+	sd t1, 0(t0)
+	MPT_FENCE
+	.endm
+
+	.macro TEST_HLVX opcode, fault, code
+	li s0, 0
+	li a3, 0x80500000
+	.insn r 0x73, 4, \opcode, t4, a3, x3
+	li a4, \fault
+	li a5, CAUSE_LOAD_ACCESS_FAULT
+	li a6, \code
+	jal check
+	.endm
+
+	/* Enter S/U/VS; the trap handler returns to the continuation. */
+	.macro TEST_EXEC mode, cause, code
+	lla s2, .Lresume\@
+	li t0, 0x80500000
+	csrw mepc, t0
+	li t0, MSTATUS_MPP_M | MPV
+	csrc mstatus, t0
+	li t0, \mode
+	csrs mstatus, t0
+	mret
+.Lresume\@:
+	li a4, EXPECT_FAULT
+	li a5, \cause
+	li a6, \code
+	jal check
+	.endm
+
+	.option norvc
+	.text
+	.global _start
+_start:
+	lla t0, mtrap
+	csrw mtvec, t0
+	csrw medeleg, zero
+	li t0, -1
+	csrw pmpaddr0, t0
+	li t0, 0x1f
+	csrw pmpcfg0, t0
+
+	/* Smmpt43: root -> L1[64] -> L0 for the 0x80000000 RAM region. */
+	li t0, 0x80400000
+	li t1, 0x20104001
+	sd t1, 0(t0)
+	li t0, 0x80410000
+	li t1, 0x20108001
+	sd t1, 0x200(t0)
+	SET_PT_PERM ALL_R
+	SET_DATA_PERM ALL_RWX
+	li t0, 0x1000000000080400
+	csrw 0x382, t0
+
+	/* Sv39 maps VA 0x4000 to PA 0x80500000. */
+	li t0, 0x80200000
+	li t1, 0x20080401
+	sd t1, 0(t0)
+	li t0, 0x80201000
+	li t1, 0x20080801
+	sd t1, 0(t0)
+	SET_PTE 0x2014000f
+	li t0, 0x8000000000080200
+	csrw satp, t0
+	sfence.vma
+
+	/* MPT permits reading the PTE, but denies the implicit A-bit store. */
+	TEST_LOAD 0x4000, EXPECT_FAULT, CAUSE_LOAD_ACCESS_FAULT, 30
+	li t0, 0x80202020
+	ld t1, 0(t0)
+	andi t1, t1, 0xc0
+	li a0, 31
+	bnez t1, fail
+
+	/* Pre-set A/D needs only read permission on the PTE. */
+	SET_PTE 0x201400cf
+	TEST_LOAD 0x4000, EXPECT_OK, 0, 32
+	TEST_STORE 0x4000, EXPECT_OK, 0, 33
+
+	/* A missing D bit faults the original store and remains unchanged. */
+	SET_PTE 0x2014004f
+	TEST_STORE 0x4000, EXPECT_FAULT, CAUSE_STORE_ACCESS_FAULT, 34
+	li t0, 0x80202020
+	ld t1, 0(t0)
+	andi t1, t1, 0x80
+	li a0, 35
+	bnez t1, fail
+
+	SET_PT_PERM ALL_RW
+	SET_PTE 0x2014000f
+	TEST_LOAD 0x4000, EXPECT_OK, 0, 36
+	li t0, 0x80202020
+	ld t1, 0(t0)
+	andi t1, t1, 0x40
+	li a0, 37
+	beqz t1, fail
+	TEST_STORE 0x4000, EXPECT_OK, 0, 38
+	csrw satp, zero
+	sfence.vma
+
+	/* G-stage maps the VS page-table pages and the final data page. */
+	li t0, 0x80204000
+	li t1, 0x20082001
+	sd t1, 0(t0)
+	li t0, 0x80208000
+	li t1, 0x20082401
+	sd t1, 0(t0)
+	li t0, 0x80209000
+	li t1, 0x200800df
+	sd t1, 0x20(t0)
+	li t1, 0x200804df
+	sd t1, 0x28(t0)
+	li t1, 0x200808df
+	sd t1, 0x30(t0)
+	li t1, 0x201400df
+	sd t1, 0x40(t0)
+	/* VS tables use guest-physical PPNs 5, 6 and 8. */
+	li t0, 0x80200000
+	li t1, 0x1401
+	sd t1, 0(t0)
+	li t0, 0x80201000
+	li t1, 0x1801
+	sd t1, 0(t0)
+	SET_PTE 0x20cf
+	li t0, 0x8000000000000004
+	csrw vsatp, t0
+	li t0, 0x8000000000080204
+	csrw hgatp, t0
+	SET_PT_PERM ALL_R
+	li t0, MPV
+	csrs mstatus, t0
+	TEST_LOAD 0x4000, EXPECT_OK, 0, 39
+
+	/* An MPT denial in a recursive G-stage walk remains an access fault. */
+	SET_PT_PERM (ALL_R & ~(7 << 20))
+	li t0, MPV
+	csrs mstatus, t0
+	TEST_LOAD 0x4000, EXPECT_FAULT, CAUSE_LOAD_ACCESS_FAULT, 40
+	li t0, MPV
+	csrs mstatus, t0
+	TEST_STORE 0x4000, EXPECT_FAULT, CAUSE_STORE_ACCESS_FAULT, 41
+	/* Deny the VS leaf PTE after translating its guest-physical address. */
+	SET_PT_PERM (ALL_R & ~(7 << 14))
+	li t0, MPV
+	csrs mstatus, t0
+	TEST_LOAD 0x4000, EXPECT_FAULT, CAUSE_LOAD_ACCESS_FAULT, 42
+	csrw hgatp, zero
+	csrw vsatp, zero
+	li t0, MPV
+	csrc mstatus, t0
+	MPT_FENCE
+
+	/* HLVX uses X at translation, but R in the MPT. */
+	SET_DATA_PERM 0x103
+	TEST_HLVX 0x32, EXPECT_OK, 43
+	TEST_HLVX 0x34, EXPECT_OK, 44
+	SET_DATA_PERM 0x403
+	TEST_HLVX 0x32, EXPECT_FAULT, 45
+	TEST_HLVX 0x34, EXPECT_FAULT, 46
+	/* Exercise the separate VS-level HLVX context as well as VU-level. */
+	li t0, 0x100		/* hstatus.SPVP = S */
+	csrs hstatus, t0
+	SET_DATA_PERM 0x103
+	TEST_HLVX 0x32, EXPECT_OK, 65
+	TEST_HLVX 0x34, EXPECT_OK, 66
+	SET_DATA_PERM 0x403
+	TEST_HLVX 0x32, EXPECT_FAULT, 67
+	TEST_HLVX 0x34, EXPECT_FAULT, 68
+	li t0, 0x100
+	csrc hstatus, t0
+	/* MXR must not turn an execute-only MPTE into a readable one. */
+	li t0, 1 << 19
+	csrs mstatus, t0
+	TEST_LOAD 0x80500000, EXPECT_FAULT, CAUSE_LOAD_ACCESS_FAULT, 47
+	li t0, 1 << 19
+	csrc mstatus, t0
+
+	/* Actual fetches in S, U and VS must respect execute permission. */
+	lla t0, trap_to_m
+	csrw mtvec, t0
+	li t0, 0x80500000
+	li t1, 0x73		/* ecall */
+	sw t1, 0(t0)
+	fence.i
+	SET_DATA_PERM 0x403
+	TEST_EXEC MSTATUS_MPP_S, 9, 48
+	TEST_EXEC 0, 8, 49
+	TEST_EXEC (MSTATUS_MPP_S | MPV), 10, 50
+	SET_DATA_PERM 0x103
+	TEST_EXEC MSTATUS_MPP_S, 1, 51
+	TEST_EXEC 0, 1, 52
+	TEST_EXEC (MSTATUS_MPP_S | MPV), 1, 53
+
+	/* Both M-mode fence instructions must be illegal below M-mode. */
+	SET_DATA_PERM 0x503
+	li t0, 0x80500000
+	li t1, 0x32000073	/* mfence.pa x0, x0 */
+	sw t1, 0(t0)
+	fence.i
+	TEST_EXEC MSTATUS_MPP_S, 2, 54
+	TEST_EXEC 0, 2, 55
+	TEST_EXEC (MSTATUS_MPP_S | MPV), 2, 56
+	li t0, 0x80500000
+	li t1, 0x36000073	/* minval.pa x0, x0 */
+	sw t1, 0(t0)
+	fence.i
+	TEST_EXEC MSTATUS_MPP_S, 2, 57
+	TEST_EXEC 0, 2, 58
+	TEST_EXEC (MSTATUS_MPP_S | MPV), 2, 59
+
+	/* Even a shadow-stack load needs read-write permission in the MPT. */
+	li t0, 8
+	csrs menvcfg, t0
+	li t0, 0x80500000
+	li t1, 0xcdc0c073	/* sspopchk ra */
+	sw t1, 0(t0)
+	li t1, 0x73
+	sw t1, 4(t0)
+	fence.i
+	li t0, 0x80501000
+	sd ra, 0(t0)
+	csrw 0x011, t0		/* ssp */
+	SET_DATA_PERM 0xd03	/* code=RX, shadow stack=R */
+	TEST_EXEC MSTATUS_MPP_S, CAUSE_STORE_ACCESS_FAULT, 60
+	li t0, 0x80501000
+	sd ra, 0(t0)
+	csrw 0x011, t0
+	SET_DATA_PERM 0x1d03	/* code=RX, shadow stack=RW */
+	TEST_EXEC MSTATUS_MPP_S, 9, 61
+	csrr t0, 0x011
+	li t1, 0x80501008
+	li a0, 62
+	bne t0, t1, fail
+
+	/* MPT walks obey locked PMP rules as implicit M-mode reads. */
+	lla t0, mtrap
+	csrw mtvec, t0
+	SET_DATA_PERM 0x303
+	TEST_LOAD 0x80500000, EXPECT_OK, 0, 63
+	csrw pmpcfg0, zero
+	li t0, 0x201001ff	/* 4 KiB NAPOT at the MPT root, 0x80400000 */
+	csrw pmpaddr0, t0
+	li t0, -1
+	csrw pmpaddr1, t0
+	/* Entry 0 locked/no access; entry 1 allows all. */
+	li t0, 0x1f98
+	csrw pmpcfg0, t0
+	TEST_LOAD 0x80500000, EXPECT_FAULT, CAUSE_LOAD_ACCESS_FAULT, 64
+	li a0, 0
+fail:
+	j _exit
+
+trap_to_m:
+	li s0, 1
+	csrr s1, mcause
+	csrw mepc, s2
+	li t0, MPV | MSTATUS_MPRV
+	csrc mstatus, t0
+	li t0, MSTATUS_MPP_M
+	csrs mstatus, t0
+	mret
+
+	SMMPT_HARNESS
-- 
2.43.0


