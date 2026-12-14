Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B203606A33F
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CgmFUIQ7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cpL12Njf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd8wL-0003hC-2o; Mon, 14 Dec 2026 11:30:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8w4-0003aq-NP
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:30:00 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8w2-0006Po-L6
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:30:00 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGBBA61297040
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 16:29:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=D+2tIosnI34
 3Mx7SHVPQ1vKcbnLFafp1NWDcKYZMWHY=; b=CgmFUIQ7R8rQj8mxCqgwNUBvSwG
 yzyBvb2fJ06tJrivOXZgblwCs0eP0wGJfRH7JUN4E3aLkxIV26Wab/CHZqtxgqbA
 LdleTYqWL+h+3SKWbXXzyOCR/OfwIB/0mOyraGsr0kmjCgvvrL5RQDcBK+HRyzzs
 RJA+Y6cm1khzwwAg4lpzleqtmqFZnWZ2D27pKdMxJrdiGDnGb0SOMQc5Zikr7Jli
 k5m+I6syenUHCgh+u6N2wq8Mq9LaEyRdfYBswEFTowJxfvzZLSrUBYmp2PDIEVl4
 /U7OzKaS0muUtUiNYqyV6q5njg/mJ8Sl5nLiRsUgMBrronjubFv/+RXUuSQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsk71u-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 16:29:57 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f33438950so759438585a.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 08:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797265797; x=1797870597; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D+2tIosnI343Mx7SHVPQ1vKcbnLFafp1NWDcKYZMWHY=;
 b=cpL12Njfhs1fRJfYfj1iPRrwF41y/s1U4RvznoJGLBQroUS231LOlayxsqzCLecl4B
 1+C4/f4VOfzktkTziar3L+agaeVCjCAt726kI8mndbh4VsU7dCteVXRvLPaE6hnIenNd
 i7rM03vdU2v2sQHS9RWPzph+Cx7irUGAUmzVkI9g+2YBU67o9MSiR8CASsqnBXbX8gU+
 S3oDv8GRi06vroETecFoHX/qJ0AG9V6D3F8/jniVEHIzelOAt2ndYkgCUpaSPHuSK+Dp
 rkN+DNLEV2ANpqjuL42xKmqF2J+7ypebdmYxlBDCnUma/JnBgndAbBPrJqr7fzgnYfwT
 D8HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265797; x=1797870597;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=D+2tIosnI343Mx7SHVPQ1vKcbnLFafp1NWDcKYZMWHY=;
 b=qliKa9egmsSvZAonf+XDupyY4GjjkCtclJCqdYoMgM9fDulkOGWUY4XZJ+4o25bcQN
 hXPvf+oQXj1WZ9fFNAnkTjyMEW3Fu05owi+ZhldrBzZ4AZDalKzQWQ1UVBO76ypjTA54
 bvO5AwBkdkEd9YSJDNIuiKZA411I0bFMWEBLwViAQaI0O1TQnAGc+aFLEUOx+n70OXIa
 oa2B7m6386r7vub146msfhVx5Sh/qEDflOpKSo/3ZfpDAsQQW2AXKrYFaAH//YoMdE2E
 nqQZetI/v7Bn3Re+RU6MRU0L3/wRqgay0KvOT81UIhrh4/fQTyQ97uhSRzd2yYyD1xgA
 DXQw==
X-Gm-Message-State: APuU4Z99RWvlYOw4SohKMF+65UgZxQLCHjrPTysiwZYQpbqd8qCagBV6
 km9XYd7SVAIotIqMNj4+Xi8BJAQ93WBG3V8wNMy+RSJ1HRk2PzZoZXbJNwD1bfOrr2TEhbuUivk
 Obq3PD3gVaXm4AJorLtfhhIZKm8D1HKvkFcE974YgtpFsqvEkTmmxy7AbPfKZCZpuNQ==
X-Gm-Gg: AZFdTZclDNLifhi+QujzFvSaYlwEtu8KcxywJdMZDIr4BtX6HIr5vf9E+QB0bHzVgoz
 ctF2Z101DBLLq6WK0q+4HQofo/LLHZrIi0kkQi7Pj1vUUQJGY2Jv/CZR4+Ck8/yuPgyGRs24l8s
 FmH63F2u5G+xJFk4T5aNL2UUL7Yb2StakuIzKFujVOyMGKxtY+ZTHsI1wkc1rp24etrCKv0ZDw3
 ITiD72qeTX3X/KVPEyi6o3goht73HcxVwpeWIZK9L9YUMh0uX6b2lUVjhaNcXyAck56MVRPMNje
 gl7NYcovTpLZ+0lYRICtG6RmwVIEN4EpmU2fckqUI9Il/g6FcSLlwDpClD1yM/lcVzlyBJeHVpJ
 WDph8rtkDxyfexLy2D85+AQoCX22SXr6wPHCY3jiYF+hrMsIcWkAeQiUu0AN9nvm3ha56QQEG9A
 WKuw0jJ92/yyUL4ntNxdudFegzXJ3jVx5XeTlBQ40GFw==
X-Received: by 2002:a05:620a:8283:b0:94a:74b2:9a18 with SMTP id
 af79cd13be357-94b00382c4amr957041285a.54.1797265796663; 
 Mon, 14 Dec 2026 08:29:56 -0800 (PST)
X-Received: by 2002:a05:620a:8283:b0:94a:74b2:9a18 with SMTP id
 af79cd13be357-94b00382c4amr957036185a.54.1797265796006; 
 Mon, 14 Dec 2026 08:29:56 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94c229b3a5csm439303785a.6.2026.12.14.08.29.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:29:53 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v2 10/11] target/riscv/tcg: check HENVCFG_(ADUE|PBMTE) for HLV
 and friends
Date: Mon, 14 Dec 2026 13:29:22 -0300
Message-ID: <20261214162923.3653-11-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
References: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX1M3pUHAIE53B
 UjJgicFYN3maubGKx0BwYzn7KHKU1qDP4w88tgixGZlkJF7XO6OxEf6qajp3yjHKP3k+mkwxeKq
 b+AIomgFEiKoRYsTffR334KMJG62KmU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX/xMUYO9Y1iwo
 WGqs8oqaZfwTeCqRcEsnwhqEe2ziAzN79sv5Ctjdu/+VzkihsWsPr2tQ1fp35t/B+UO1p5xgGpT
 Q/HWmBfsB4cGKoOFlhVZjIS2atM2T8Bor6V7eXyk34yR0FbqAHFbgD4y0poWJCbkjIlrfYf7cPf
 ik9XJjhrmqT+S5mllltulOGjbi+SUGGzM60nVEzCQm77+NW6DdCFzNJYx1IktqoFnt5aD1VXT0p
 tmk8r5xpnch/7MovTIUDNpQn3bG/eUamHRpRtO27X/nzwdyY5kO3H3d5OrsHB5B/soq0AR+D03T
 djjVYSqeZiYQ/TNYnFf4nfyGsTocnVQi7WQvXpW/pxAW/7XC8ULXnd+OZ3Vp3SzRYdNxNYKmh1A
 x3jGhkK4AR3A2TAhJwlVCYoJ3/9EQ246iO1Y+F7+pTba5/GM3a01gojug+MKD6CtDoGdgCx0+KC
 w9C1IOHEfx7/hipGQWQ==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b201985 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=-e9U1nnUNZ2kS_uxPggA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: JpWL_OmWUCqvvDUIGyl0cbHgu1umP-zX
X-Proofpoint-GUID: JpWL_OmWUCqvvDUIGyl0cbHgu1umP-zX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140065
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

We're not honoring henvcfg.ADUE and henvcfg.PBMTE when translating hlv,
hlvx and hsv.  This happens because our check is filtering for V=1 and
these instructions run with V=0.

Remove the env->virt_enabled flag since, for this case, it will allow
these insns to be handled accordingly while not adding any unintended
side effects.

As for the testcase, added this is another case where the bug reproducer
[1] was too harsh to reproduce by hand and I used AI to reduce it.

[1] https://gitlab.com/qemu-project/qemu/-/work_items/4815

AI-used-for: tests
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4815
Fixes: 7a6613da99cc ("target/riscv: Add *envcfg.PBMTE related check in address translation")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/cpu_helper.c             |   9 +-
 tests/tcg/riscv64/system/meson.build      |   5 +
 tests/tcg/riscv64/test-hlv-henvcfg-adue.S | 113 ++++++++++++++++++++++
 3 files changed, 126 insertions(+), 1 deletion(-)
 create mode 100644 tests/tcg/riscv64/test-hlv-henvcfg-adue.S

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index a3af5ecf4d..12d9835618 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -1214,7 +1214,14 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
     bool adue = svadu ? env->menvcfg & MENVCFG_ADUE : !svade;
     bool svrsw60t59b = riscv_cpu_cfg(env)->ext_svrsw60t59b;
 
-    if (first_stage && two_stage && env->virt_enabled) {
+    /*
+     * We were checking for env->virt_enabled here too but that
+     * would exclude HLV, HLVX and HSV.  These insns run with
+     * V=0 but must go through these checks.  Removing the
+     * virt_enabled check doesn't add any other cases aside from
+     * them so we went for it.
+     */
+    if (first_stage && two_stage) {
         pbmte = pbmte && (env->henvcfg & HENVCFG_PBMTE);
         adue = adue && (env->henvcfg & HENVCFG_ADUE);
     }
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 0ebd7d6fd3..4570708af4 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -216,6 +216,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-hlv-henvcfg-adue.S': {
+    'cflags': cflags + ['-march=rv64gcvh'],
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-hlv-henvcfg-adue.S b/tests/tcg/riscv64/test-hlv-henvcfg-adue.S
new file mode 100644
index 0000000000..14f8b37173
--- /dev/null
+++ b/tests/tcg/riscv64/test-hlv-henvcfg-adue.S
@@ -0,0 +1,113 @@
+/*
+ * Test that a HLV instruction executed with V=0 honors henvcfg.ADUE for
+ * its VS-stage translation.
+ *
+ * With menvcfg.ADUE=1 and henvcfg.ADUE=0, the VS-stage must behave as
+ * Svade: a leaf PTE with A=0 raises a load page fault instead of having
+ * its A bit updated by hardware.
+ *
+ * Reduced using Claude Code from the reproducer attached to
+ * https://gitlab.com/qemu-project/qemu/-/work_items/4815.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define MENVCFG_ADUE    (1 << 61)
+#define HENVCFG_ADUE    (1 << 61)
+#define HSTATUS_SPVP    (1 << 8)
+#define SATP_SV39       (8 << 60)
+#define CAUSE_LOAD_PAGE_FAULT 13
+
+#define CSR_HENVCFG     0x60a
+
+/* Sv39 gigapage leaf: V | R | W | X, A = D = 0, U = 0. */
+#define PTE_VRWX        0xf
+
+#define VA              0x80000000
+
+	.option	norvc
+	.text
+	.global	_start
+_start:
+	/* Allow lower privilege modes to access all memory. */
+	li	t0, -1
+	csrw	pmpaddr0, t0
+	li	t0, 0x1f	/* NAPOT, RWX */
+	csrw	pmpcfg0, t0
+
+	lla	t0, m_trap
+	csrw	mtvec, t0
+
+	/* menvcfg.ADUE=1, henvcfg.ADUE=0. */
+	li	t0, MENVCFG_ADUE
+	csrs	menvcfg, t0
+	li	a0, 1		/* menvcfg.ADUE not settable: no Svadu? */
+	csrr	t1, menvcfg
+	and	t1, t1, t0
+	beqz	t1, _exit
+	li	t0, HENVCFG_ADUE
+	csrc	CSR_HENVCFG, t0
+	li	a0, 2		/* henvcfg.ADUE did not clear */
+	csrr	t1, CSR_HENVCFG
+	and	t1, t1, t0
+	bnez	t1, _exit
+
+	/*
+	 * VS-stage: Sv39, root table with a single 1 GiB identity leaf
+	 * for VA 0x80000000 with A=0. hgatp stays Bare.
+	 */
+	csrw	hgatp, zero
+	lla	t0, vs_root
+	srli	t0, t0, 12
+	li	t1, SATP_SV39
+	or	t0, t0, t1
+	csrw	vsatp, t0
+
+	li	t0, (VA >> 12) << 10	/* PPN of the leaf */
+	ori	t0, t0, PTE_VRWX
+	lla	t1, vs_root
+	sd	t0, 2 * 8(t1)		/* VPN[2] of VA is 2 */
+
+	hfence.gvma
+	hfence.vvma
+
+	/* HLV accesses use the VS privilege level. */
+	li	t0, HSTATUS_SPVP
+	csrs	hstatus, t0
+
+	li	t1, VA
+	li	a0, 3		/* HLV succeeded, expected a page fault */
+	hlv.w	t2, (t1)
+	j	_exit
+
+m_trap:
+	csrr	t0, mcause
+	li	t1, CAUSE_LOAD_PAGE_FAULT
+	li	a0, 4		/* wrong exception cause */
+	bne	t0, t1, _exit
+	li	a0, 0
+
+/* Exit code in a0. */
+_exit:
+	lla	a1, semiargs
+	li	t0, 0x20026	/* ADP_Stopped_ApplicationExit */
+	sd	t0, 0(a1)
+	sd	a0, 8(a1)
+	li	a0, 0x20	/* TARGET_SYS_EXIT_EXTENDED */
+
+	/* Semihosting call sequence. */
+	.balign	16
+	slli	zero, zero, 0x1f
+	ebreak
+	srai	zero, zero, 0x7
+	j	.
+
+	.data
+	.balign	16
+semiargs:
+	.space	16
+
+	.balign	4096
+vs_root:
+	.space	4096
-- 
2.43.0


