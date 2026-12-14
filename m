Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C008606A334
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IP0bwh8F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZXmWpGvG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd8vv-0003OE-II; Mon, 14 Dec 2026 11:29:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8vt-0003N7-Ud
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:29:49 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8vr-0006LN-IF
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:29:49 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGBCI81748251
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 16:29:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=Bw5krlP/aAu
 5higif0DwmUI84eWIj5tADKuMKQLdebE=; b=IP0bwh8FaLE7/GOEMX8Kunk7tCF
 JEaxJqCC99pbzsTxBYfQRREHeEtJt+FdhVgXb94ayydR5MXGW8b22FiVcNam8UCc
 JS8GRzDnf+zIU9FlRX5N+DcqgfHaaclYU208EMAmDoO/LDWAqNDzcovPcSGh5ict
 G9ndGeYpLsg5d39PwuqHP1S/R3H1SnZP7VRNDXfOvULrncZfAunymoRJXxja/X74
 Rt4U5+9DA9RSXkahyGxhXpPtlwPAXjAndg09CLkn7aZmCq0zuJWiHf1dfeaX4BXT
 VxqLo25lHS4crNlXGTdVWwukHwPohVhMiTfUVwPyr2TsXaM4Ym8fy0IdrPw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gs9np-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 16:29:46 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-93f37c94ceeso31856085a.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 08:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797265785; x=1797870585; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Bw5krlP/aAu5higif0DwmUI84eWIj5tADKuMKQLdebE=;
 b=ZXmWpGvGrI206d5YAyyeHJpdtFLv+RT3hN0SVx4x9q/YjblTNwF8A6OjL4lpwCgym1
 onM8F1fFImpGCV01VXqcfw+58K9BdCYJsODqA20twGZow7+zAJH71FDYnYU4XZoYpYnK
 oFGK0kI5fBl0iWcsdOIct6XI0VWQI0Jy9xCC41QBW5SHuGuSy92wNI3oe8KyDSKtb6HM
 +Ab8qYcXuMaoPKHuQ+scf8M9gC3V2l+n6PiQElhJ3STAg9cU8z+ygY7pts7ZT3kEQBEN
 zq/T+LhsDN0GcQTnUfMpWlLmzyGfXWzhFdZfiHerPqaRwuZCugLfRG9y/fWd2aOcBtqr
 W7tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265785; x=1797870585;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Bw5krlP/aAu5higif0DwmUI84eWIj5tADKuMKQLdebE=;
 b=0bVMWpQF4/s/f4m5ocKDL6Hvqiton2ZrELeZp3z37Ne9NkWv3gIzyn81tNq6w+na8w
 aMojBjVrYnr2or0nGIxh8HfftGLJ28mxFk2JCxwJWxBrdEbFKinWqT52nm49KQDOEGmy
 lbb0lv49MJl4bDuf0xj03JdHNJhLzJvIYtu0VMT3/HGANbNJvelUlTfN8b+fknh/nwHE
 77hyV1tthaCkU3w8Wg4VVL5o2PEwd4puNMYwslpzidU8rTfs1yUb497qdhZEPX73nnKC
 WuYH6+M2cAQR1vrfzYoT44AhxTiblonwWiDtTlERhhC47BfGptY+pWcgyUkBTDhXgfh4
 2Yaw==
X-Gm-Message-State: APuU4Z+rN+xexA/J+DJ7+pxHC3ReDumNF7KsEQ4/qSHP5ERm1XxWyVs4
 dkEg1D7E081RjA1mJmQz0VhdT7CAXTfhnYxpr2zgDeITfKa5AHHHiEOnThMzZytanYrCkflfk+B
 EKwxlNC4t3UvrFQdXmY5gQkJBq82VeKlKO+NHBj4kR/A6TPt++Q2ZzMY9rUmIllMXxw==
X-Gm-Gg: AZFdTZeFwHXkP46IhyJDhAskYkjzw6JCQtponG/axEGeZAuwpdCTeyXDJNC1uE+jS8H
 BIUTzEaJpfIm3h0GD2vNvHzsxcb10xAzpmJP/XvXyg19+DvZ4W4rUUYOy9CEBlWkriNIxngUkxK
 6JwY7mBhckyYEyEvi18KYlXRwkO7OshWLezkyz7ZD3V1MAKt/qed0w1yex5OoPjsleuf+tko9Yu
 RdcSf/uOK9FHu+4bM9s6vROZZaWa8g0a2oQw6esLbUiMn8ip4gb07OFgqAR+i09/SX6aEqC9XmW
 LCoKopPgZE0AkOh4vX+rzMK8q1HeSFY8twBl03jRNUf2AmIFfvt2dZr8o+V4froNKaFRw3DF4PT
 MhR9Rr5FkE8k8OFhaNvm+BVhVgMYmUr/tRfun1zs4RCGdUGZ0ZQ3JdiSAJ0+aerAjp+oMnh95aU
 wnzhmtt8kaEVyKlFqyT7KaVYS9uCj1NnpO46LLT4IP1Q==
X-Received: by 2002:a05:620a:1a1b:b0:94c:978e:6774 with SMTP id
 af79cd13be357-94ca94bf49fmr105920485a.8.1797265784798; 
 Mon, 14 Dec 2026 08:29:44 -0800 (PST)
X-Received: by 2002:a05:620a:1a1b:b0:94c:978e:6774 with SMTP id
 af79cd13be357-94ca94bf49fmr105914685a.8.1797265784047; 
 Mon, 14 Dec 2026 08:29:44 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94c229b3a5csm439303785a.6.2026.12.14.08.29.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:29:43 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v2 06/11] target/riscv: check excp_cause before using
 env->guest_phys_fault_addr
Date: Mon, 14 Dec 2026 13:29:18 -0300
Message-ID: <20261214162923.3653-7-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
References: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX1pjVEC51wiqB
 yIjCEAths57Ff9NNgeVCh/VrBSwfjDFy3mIRE855A0QTh0Gw9SCSqymP83hQqaRYZMDZKi++WlO
 GIodTGqG5tGr1Z1nKAF/gLvVLg9yZFzP76dkk4qR93R49C8ZEeCBRuATgAOdsgKTm8Kijo1YA//
 qaH3c2mhlgdpKgURw5RPppjV4EzkUtakpVrKtYrRXdUnDNWH9pSBsZMEWO+E8bhRcMk1rvKSSox
 RDzPiUIIUZHsSzfU6ZuHJkExUkZMPYLOvM3oZO+cgx4b2xaG+4wAdnl0zGx03IeG+vWrR3tLWS7
 14VoTvZbgfeWFpubQLpVBsH66kYRw3q5ZuB9uaQ7SQLkKDLhK45wL7T94+u1VHShQlE1fouFFgJ
 DGiTJuAVJqNBPdELVjoPB9GB8uBuj/FpE1Pjq5fGAzhpJCTpZcglpOwnKcHw/L0i7EYSfm6A48x
 6hd1BNmk1a6wwQBWx5A==
X-Proofpoint-GUID: lwYoampVGMNjYrFUSaaLNRTeO1x_yqAA
X-Proofpoint-ORIG-GUID: lwYoampVGMNjYrFUSaaLNRTeO1x_yqAA
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b20197a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=FuvTFPoN6XDEhXvJyDYA:9 a=fZXuFCWdFK5KMEFu:21
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX21Lv0BzF4DoJ
 6t3saw+nRQtocVjpIhB23QIU713MuX5sp3iiU6o5O/2aN5nNAE9KPqd2n2HHxGJqANEp36Aefpz
 ymII2M3nXi1yuJg5WYPoIsYlmRJA5IU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140065
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Gitlab 4955 [1] reports that htval/mtinval2 is being wrongly set in two
cases:

1 - access fault raised during a G-stage page table read that hits a
physical address with no memory;

2 - after setting htval/mtval2, traps that doesn't go in the tlb_fill
path ends up retaining the old htval/mtinval2. E.g. an 'ebreak'.

To fix (1) we could tinker with get_physical_address() and
riscv_cpu_tlb_fill(), i.e. the two places where we're setting
guest_phys_fault_addr, and try to not set the value when we're not sure
we're going to use it.  This isn't trivial because at that point we
don't know the exact fault we're going to throw. (2) can be fixed by
going after the ebreak path and clearing guest_phys_fault_addr.

We're going for a more easier and robust solution: set htval/mtinval2
only for eligible exceptions: (INST/LOAD/STORE_AMO)_GUEST_FAULTs.  For
all other exceptions htval/mtinval2 are cleared, regardless of the
current value we're storing in env->guest_phys_fault_addr.

This fixes (1) because we're not setting htval for non-eligible faults
and, as a bonus, we don't have to worry about address translation
setting guest_addr when it shouldn't.  It also fixes (2) because paths
that aren't clearing env->guest_phys_fault_addr never triggers a guest
fault that sets htval.

[1] https://gitlab.com/qemu-project/qemu/-/work_items/4955

AI-used-for: tests
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4955
Fixes: 36a18664bafc ("target/riscv: Implement second stage MMU")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/cpu_helper.c                 |  24 ++-
 tests/tcg/riscv64/system/meson.build          |   5 +
 .../riscv64/test-htval-zero-access-fault.S    | 143 ++++++++++++++++++
 3 files changed, 169 insertions(+), 3 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-htval-zero-access-fault.S

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 0689bb731e..091cff24ad 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -2146,6 +2146,24 @@ static void riscv_do_nmi(CPURISCVState *env, target_ulong cause, bool virt)
     riscv_cpu_set_mode(env, PRV_M, false);
 }
 
+static uint64_t get_guest_phys_fault_addr(CPURISCVState *env,
+                                          bool async,
+                                          uint32_t excp_cause)
+{
+    if (async) {
+        return 0;
+    }
+
+    switch (excp_cause) {
+    case RISCV_EXCP_LOAD_GUEST_ACCESS_FAULT:
+    case RISCV_EXCP_STORE_GUEST_AMO_ACCESS_FAULT:
+    case RISCV_EXCP_INST_GUEST_PAGE_FAULT:
+        return env->guest_phys_fault_addr;
+    default:
+        return 0;
+    }
+}
+
 /*
  * Handle Traps
  *
@@ -2347,13 +2365,13 @@ void riscv_cpu_do_interrupt(CPUState *cs)
                                          env->priv);
                 env->hstatus = set_field(env->hstatus, HSTATUS_SPV, true);
 
-                htval = env->guest_phys_fault_addr;
+                htval = get_guest_phys_fault_addr(env, async, cause);
 
                 virt = false;
             } else {
                 /* Trap into HS mode */
                 env->hstatus = set_field(env->hstatus, HSTATUS_SPV, false);
-                htval = env->guest_phys_fault_addr;
+                htval = get_guest_phys_fault_addr(env, async, cause);
             }
             env->hstatus = set_field(env->hstatus, HSTATUS_GVA, write_gva);
         }
@@ -2393,7 +2411,7 @@ void riscv_cpu_do_interrupt(CPUState *cs)
                 env->mstatus = set_field(env->mstatus, MSTATUS_GVA, 1);
             }
 
-            mtval2 = env->guest_phys_fault_addr;
+            mtval2 = get_guest_phys_fault_addr(env, async, cause);
 
             /* Trapping to M mode, virt is disabled */
             virt = false;
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 3eec2cc6d0..ecf518d279 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -191,6 +191,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-htval-zero-access-fault.S': {
+    'cflags': cflags + ['-march=rv64gcvh'],
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-htval-zero-access-fault.S b/tests/tcg/riscv64/test-htval-zero-access-fault.S
new file mode 100644
index 0000000000..516eab2f3d
--- /dev/null
+++ b/tests/tcg/riscv64/test-htval-zero-access-fault.S
@@ -0,0 +1,143 @@
+/*
+ * Test that htval/mtval2 are zero when a load access fault is raised
+ * because a G-stage page table read hits a physical address with no
+ * memory.  This is not a guest-page fault, so the CSRs must not
+ * carry a guest physical address.
+ *
+ * Reduced from the reproducer attached to
+ * https://gitlab.com/qemu-project/qemu/-/work_items/4955.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define LOAD_ACCESS_FAULT	5
+
+#define mstatus_MPP_S		(1 << 11)
+#define hstatus_SPV		(1 << 7)
+#define hstatus_SPP		(1 << 8)
+
+#define CSR_MTVAL2		0x34b
+
+/* No memory is mapped here in the virt machine. */
+#define NOMEM			0x2000000000
+
+/* Start of RAM in the virt machine, see semihost.ld. */
+#define RAM_BASE		0x80000000
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, m_trap
+	csrw	mtvec, t0
+	lla	t0, hs_trap
+	csrw	stvec, t0
+
+	/* Allow S-mode access through PMP (NAPOT, RWX).  */
+	li	t0, -1
+	csrw	pmpaddr0, t0
+	li	t0, 0x1f
+	csrw	pmpcfg0, t0
+
+	/*
+	 * G-stage root table (Sv39x4):
+	 * - entry 0 is a non-leaf PTE (V=1, R=W=X=0) pointing to a page
+	 *   with no memory.
+	 * - entry 2 identity maps the 1 GiB at RAM_BASE (our code) as a
+	 *   leaf with V, R, W, X, U, A, D set.
+	 */
+	lla	t0, gstage_root_pt
+	li	t1, ((NOMEM >> 12) << 10) | 1
+	sd	t1, 0(t0)
+	li	t1, ((RAM_BASE >> 12) << 10) | 0xdf
+	sd	t1, 16(t0)
+
+	srli	t0, t0, 12
+	li	t1, (8 << 60)
+	or	t0, t0, t1
+	csrw	hgatp, t0
+	hfence.gvma
+
+	/* GVA == GPA. */
+	csrw	vsatp, zero
+
+	/* Phase 0: the access fault is taken into M-mode. */
+	li	s0, 0
+	csrw	medeleg, zero
+
+enter_vs:
+	/* sret into VS-mode (SPV=1, SPP=1) */
+	li	t0, hstatus_SPV | hstatus_SPP
+	csrs	hstatus, t0
+	lla	t0, vs_payload
+	csrw	sepc, t0
+	sret
+
+vs_payload:
+	/*
+	 * The VS-stage is Bare, so the G-stage walk starts right away
+	 * and reads the PTE from NOMEM: load access fault.  Use a
+	 * non-zero GPA, otherwise a stale htval could not be told apart
+	 * from zero.
+	 */
+	li	t0, 0x1000
+	ld	t1, 0(t0)
+	j	_fail
+
+m_trap:
+	csrr	t0, mcause
+	li	t1, LOAD_ACCESS_FAULT
+	bne	t0, t1, _fail
+	csrr	t0, CSR_MTVAL2
+	bnez	t0, _fail
+	bnez	s0, _fail
+
+	/* Phase 1: delegate the access fault to HS-mode and try again. */
+	li	s0, 1
+	li	t0, (1 << LOAD_ACCESS_FAULT)
+	csrw	medeleg, t0
+	j	enter_vs
+
+hs_trap:
+	csrr	t0, scause
+	li	t1, LOAD_ACCESS_FAULT
+	bne	t0, t1, _fail
+	csrr	t0, htval
+	bnez	t0, _fail
+	/* We must have gone through the M-mode phase first. */
+	beqz	s0, _fail
+
+	li	a0, 0
+	j	_exit
+
+_fail:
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
+	.balign	16
+semiargs:
+	.space	16
+
+# Root G-stage page table (16 KiB aligned for Sv39x4)
+.section .bss
+	.align 14
+gstage_root_pt:
+	.space 16384
-- 
2.43.0


