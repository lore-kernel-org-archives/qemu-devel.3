Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3398E606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FoASgJ/k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q24a/70T
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbRc0-00084X-Qq; Wed, 09 Dec 2026 19:02:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbm-0007wV-SC
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:02:08 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbk-0004qY-54
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:02:02 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9Ilng92019490
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:01:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=h6/gyl5HUPT
 dgv0Z3bvEbwFF9uUaHfXgyuh2v/44vjU=; b=FoASgJ/kNl++secrabV1+4INq+b
 GdKe25HEaFmE1Rg25486DQL3HjrZtGpMu5TXeA/OHDV+PkHFavHw+inkhRoKgBJv
 5W7udzVi7KNhQR6/rjREfA4xAbXAq9Ha+wtbqYuM6f+aRVF3YMueteIi3FYZjayY
 OShj0ALMsDjiXnZPiVFKpHoDMr3Et9fblgXjfJjQFT4I0gHKzNtz9F9UF6vJGgDD
 JElY97ft35dWu72FIrzBK48RxHb7Gp3nL1DGX78XIlTE87vA1gHGvFn43Xe8/ORY
 hbl6E/k5hduX3Zp+EIRfuNaHBvJ21Vm3Nr12StuAxeGArvd8NYcaARVj0zg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pnad0t-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:01:49 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-9210bbc04abso29168316d6.2
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 16:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796860908; x=1797465708; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h6/gyl5HUPTdgv0Z3bvEbwFF9uUaHfXgyuh2v/44vjU=;
 b=Q24a/70TY4rPRFks573Ynxy+d9TQQH8kwSuZTcO9ps1qGbbWP73ln7rA4R+yEZJJvP
 vmAGsJMUaE0+4erQHxXSRp1Tapbg8gW/b3b0+BfZxt/zcQpIzH6FXlNx55oy7sjp/aIA
 EXUSZdsYUqoiZcA3j9gX3YHJ2/xVIyU1CapaYbK2sfSS6zw2FAha3MwM+q8ZMzPqTWrh
 pCd8kogS0qimReH3qiCfPHAYb8CxkGiEcJXtySkxWi9j+qiRoCwrDa09OeTIyvTfs9Rl
 4zwqW3XQ9dcn/+5J9ALqDfUhzEppODOFQTtJv2CrmqFmTN7f0T62IhrTBxhaNhbtryVU
 vFnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796860908; x=1797465708;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=h6/gyl5HUPTdgv0Z3bvEbwFF9uUaHfXgyuh2v/44vjU=;
 b=wX5pCCr4YJbub32NILdgZVdAzrI3qTZyJgfaSfPGexI5JMlLExesJKqMFZY1Ej7OBj
 eh9oYWBXK1ayM2RLjeAN7Ka1oGPHy1y8wC32jzA1bHy239avV9w6lGKi2yk+xmlTE7Kj
 49quaOxRHd+1UoxS41pjmmLzM7VuBlOSQHWbsJKrD0nOLw0YKgrYSzf3Q+FpBD+yAmLj
 R3jfdOo/kvy94KHRz/O5/VAMYijWs3PyAoLxF4GdCCvKm/3tobhK1SJRTgh+xwn7oepP
 QNH8jR5gtzRNmwTubO8AGpj3flsmsslqWuDOC85iG8bgwJSHb4tgNoDsDNy2VPohT1/h
 C2WQ==
X-Gm-Message-State: AB4q+uHc0xgcKD2fjp3jvhBRzayw8XdOQQ64SF8TjC7G2CBg/htd5XRm
 bOO9PXH8yZ4Fx8kZ7b5nwklbBKzYht03JYEJghoDrhSQcRwgqm61S6TsfHEh40BxcnXwz1k5hom
 KcWw+Cm+NjaUelEqSsrL9xdJSmW16Qw+CQaMeTzo7aOlmxhxJcdzqHfTP0z7X1nJRIw==
X-Gm-Gg: AZFdTZfiq2ILQyu9/qPtFaBKxegHM3bfmS5pvqBGqzrGKutIChMmQg1ohfzALTN9rCb
 wZ9mX11iXOWJA565cbkunGTSQVwhmZlNtSTtBQc70I5OnZHItp610uHw4bfUkBZ9H9akpMmuXqQ
 mtLmcWV6G3YvSx7eEBOoXim2idPaQFsgOk+DfqjHb8y2YOzDrgTEm7LNaIx5fROzAXo1gREIa02
 Uypu+AjNzJ57ZBLlJafOvbTLWz6Dr5zmYAXbsBq8SrhImvPtlNxVRQAmSk/tVKly8dobZ+Aurwi
 FIGN+WK8cEPdsjmu03EO8wm8tg450StgJba/GL9Vf2N/JExGQdqndD4O52h2K9FY1MyemRs4LZU
 RRtU0f7+n1VSczKqNasPACeHaiWucOOi0yhQx1L8CczOPkohGMDxRC6HehT8jdarbbpf2j2BGMr
 xrSeMAy8iS4VM=
X-Received: by 2002:a05:6214:20e2:b0:921:d6f3:2a91 with SMTP id
 6a1803df08f44-923c35e27afmr71739146d6.6.1796860908194; 
 Wed, 09 Dec 2026 16:01:48 -0800 (PST)
X-Received: by 2002:a05:6214:20e2:b0:921:d6f3:2a91 with SMTP id
 6a1803df08f44-923c35e27afmr71738576d6.6.1796860907481; 
 Wed, 09 Dec 2026 16:01:47 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c3027d55sm29238246d6.5.2026.12.09.16.01.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 16:01:46 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 06/12] target/riscv: do not set guest_phys_addr_fault outside
 of get_physical_address()
Date: Wed,  9 Dec 2026 21:01:12 -0300
Message-ID: <20261210000118.1212-7-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: ab82_Oib-5zXRyBO6yWZ9oUnJxhrqxHw
X-Proofpoint-ORIG-GUID: ab82_Oib-5zXRyBO6yWZ9oUnJxhrqxHw
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b19ebed cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=8UK8DiPDI-Qv_SLvwecA:9 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX/bSmCcxQYy77
 gIlUV2FExaIfSav0fzhmtTd3SBBX9Lhodfsfu1TLcTLp8IojVHf6uB1y3l2eY9mt5F5Hf16B6lw
 ytgTvaGudyxQVshuAS3qCKTZG81on88=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfXx4M+K0T/jacp
 CASGqvQ8gFmVQ2It0HYWNXP6p7yhmX6izbOoEaQPnVkbE2hNyMUMHx75iMvm3/6nqaQD5yanYwB
 K0MHYAxaE7zWkaG6mXkrcuoo7HiwWQPCCR9vEK7n9Sk5tJ6XpX4UJBKjCiHzOqN3Q4KdPgYyzmC
 enunxtG+eE00xCBojzLIl6F2ASDF4nd+cvUN6FJIdtizll4fAApcjRHeMDkpnCvnMubSjEZyS+h
 o8X8wQKz7X8wY8tg7bg5JQbsUIl93wX6Bw7ygdYsYyfsQ/ZI8KeoZx7yj+ktXNB9aGm2PZOHrQF
 xS1NQQ+84Q7VwYO7sTYHwJz4Wkrzvo5pvtrQsG+lyDwtWDZIJFMQrtPCAMamaosyLgK9Br3Eqfb
 swGZnR/acw8KiBFR8dd560MdJ70yn+bJ+rm4TQZUMxEq9Kz0ONAGNBppFfhg4Rg06FiJunWgfdY
 CwFDT3WdCU8j7n5z/xw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090091
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

riscv_cpu_tlb_fill() is setting env->guest_phys_addr_fault in the second
stage error path.  The issue is that the function does not have enough
info to do so.  get_physical_address() sets guest_phys_addr_fault only
when we have a TRANSLATE_G_STAGE_FAIL, leaving it as zero for all other
cases.

What we're doing in riscv_cpu_tlb_fill() is setting it again for almost
all second stage errors.  Commit  6c9a34424713 ("target/riscv: do not
set mtval2 for non guest-page faults") attempted to fix it but it fixed
only for PMP errors.  All other errors being thrown by
get_physical_address() are being interpreted as G_STAGE_FAIL errors that
would set mtval2/htval.

Even if we change the existing PMP check for a G_STAGE_FAIL check the
code is still moot: guest_phys_addr_fault is already being set by
get_physical_address() for G_STAGE_FAIL errors, meaning we're just doing
the same thing twice.

Let get_physical_address() be the only place where guest_phys_addr_fault
is set.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4955
Fixes: 36a18664bafc ("target/riscv: Implement second stage MMU")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/cpu_helper.c        |   5 --
 tests/tcg/riscv64/system/meson.build |   5 ++
 tests/tcg/riscv64/test-htval-zero.S  | 114 +++++++++++++++++++++++++++
 3 files changed, 119 insertions(+), 5 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-htval-zero.S

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 0689bb731e..7676132ddc 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -1835,11 +1835,6 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
                  * level exception
                  */
                 first_stage_error = false;
-                if (ret != TRANSLATE_PMP_FAIL) {
-                    env->guest_phys_fault_addr = (im_address |
-                                                  (address &
-                                                   (TARGET_PAGE_SIZE - 1))) >> 2;
-                }
             }
         }
     } else {
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 3eec2cc6d0..8f6fcb3fb8 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -191,6 +191,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-htval-zero.S': {
+    'cflags': cflags + ['-march=rv64gcvh'],
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-htval-zero.S b/tests/tcg/riscv64/test-htval-zero.S
new file mode 100644
index 0000000000..fd1f71e87d
--- /dev/null
+++ b/tests/tcg/riscv64/test-htval-zero.S
@@ -0,0 +1,114 @@
+/*
+ * Test that we're *not* setting htval/mtval2 on G-stage
+ * guest page faults.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define INST_GUEST_PAGE_FAULT	20
+
+#define hstatus_SPV	(1 << 7)
+#define hstatus_SPP	(1 << 8)
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, hs_trap
+	csrw	stvec, t0
+
+	/* Allow S-mode access through PMP.  */
+	li	t0, -1
+	csrw	pmpaddr0, t0
+	/* NAPOT, RWX.  */
+	li	t0, 0x1f
+	csrw	pmpcfg0, t0
+
+	/* Delegate faults to medeleg.  */
+	li      t0, (1 << INST_GUEST_PAGE_FAULT)
+	csrs    medeleg, t0
+
+	/*
+	 * Set a mock G-stage translation to an empty root page
+	 * table.  We want it to fault.
+	 */
+	la	t0, gstage_root_pt
+	/* PPN */
+	srli	t0, t0, 12
+	/* Sv39x4 (8) */
+	li	t1, (8 << 60)
+	or	t0, t0, t1
+	csrw	hgatp, t0
+	hfence.gvma
+
+	/* GVA == GPA.  */
+	csrw    vsatp, zero
+
+	/*
+	 * hstatus_SPV so sret enters virt mode V=1
+	 * hstatus_SPP so sret enters VS-mode
+	 */
+	li      t0, hstatus_SPV | hstatus_SPP
+	csrs    hstatus, t0
+
+	lla      t0, vs_payload
+	csrw    sepc, t0
+
+	sret
+
+vs_payload:
+	/* This should trigger a guest-page fault.  */
+	li      t0, 0x0
+	ld      t1, 0(t0)
+
+hs_trap:
+	csrr    s2, htval
+	bnez	s2, _fail
+
+	li	a0, 0
+	j	_exit
+
+_fail:
+	li	a0, 1
+	j	_exit
+
+trap:
+	# Any trap is a fail code 1
+	li	a0, 1
+
+# Exit code in a0
+_exit:
+	lla	a1, semiargs
+	li	t0, 0x20026	# ADP_Stopped_ApplicationExit
+	sd	t0, 0(a1)
+	sd	a0, 8(a1)
+	li	a0, 0x20	# TARGET_SYS_EXIT_EXTENDED
+
+	# Semihosting call sequence
+	.balign	16
+	slli	zero, zero, 0x1f
+	ebreak
+	srai	zero, zero, 0x7
+	j	.
+
+	.data
+
+	.balign	64
+cbo_step:
+	.word 0
+buffer:
+	.fill 64, 1, 0xa5
+
+	.balign	16
+semiargs:
+	.space	16
+
+
+# Root G-stage page table (16 KiB aligned for Sv39x4, zero-initialized)
+.section .bss
+	.align 14
+gstage_root_pt:
+	.space 16384
+
-- 
2.43.0


