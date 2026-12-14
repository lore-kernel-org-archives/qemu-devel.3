Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991E6606A32E
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Aa8LkJhP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V1pk6Kmq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd8w4-0003aj-NQ; Mon, 14 Dec 2026 11:30:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8w3-0003Wj-8G
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:29:59 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8vy-0006OD-QC
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:29:58 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGAmQq2657727
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 16:29:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=1AjcEz9AJUM
 uo3sjBk+d/T3hteGnX9rf4DSSMEa76tw=; b=Aa8LkJhP5j1TX6iIB6cWnh/e/rL
 P9GvwFp/K1jp9KPfXbQxK6AC8RNKKaDp0Br8WQqJgGNxE0HqYr/TWYS44pQ55js3
 NQWN4M899ilxSYo609r9zEe7KUJLlfatX/vCFUVA5nla+poRZuGjiLaauKJVRliL
 dslF5VxXN8iFCHB8mTglhvj3C1m+hdkhrr+v7KRbCVk1e8xewPLROMIS+AV8lreX
 jwbueUfFiUsqjzybGBgSy+Q52MdEpce9Z9+TGHHu7/cqSQ9uiLn0dOltCygUu2D3
 rkrsXKFPfil+ZYOTxkPsYF1AWakmQnHEPZtoEQkqYMYLg0UOr2epbRcCu1A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw20p8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 16:29:53 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-93f32050e72so1135330485a.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 08:29:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797265792; x=1797870592; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1AjcEz9AJUMuo3sjBk+d/T3hteGnX9rf4DSSMEa76tw=;
 b=V1pk6KmqzeTa9ZC5kHPqa2Is/Wbc+yUaRAOPEGuk0JQ9RWxow49K9DJIWEzOwbAAjg
 F+CHPh8TPDZ9xxyRukbFGoUX+V30UOufBZYDhx4MWL4LAFXT3amB7VKUJWBK4RxZNOw4
 wcul/UCKl+xyhddsEk8NIR4uT0GiZ4Bv5po1UW5liYSDx4P0xQBT8H8yPYRcJYS2d66s
 wC2/D+4prM/HN3Rnz9yLLJv2/sASwdVgP/2BJhkNwpPd2ejLAY6Fpf6FZ5K2HYccIT/9
 cljUwdc2KypZPCZ8iNlXuyP/yWFjNmBypjzckxt7Qkuwh2roHIe6yyxqH3pVyLmYUqA6
 AN/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265792; x=1797870592;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1AjcEz9AJUMuo3sjBk+d/T3hteGnX9rf4DSSMEa76tw=;
 b=O8gMFly7L9bGjRVzZuFDN/XENweZVX/Yn+wmE+Msy3j0ZFgkAudflFpC5RRBvGMNhz
 lpCjcHT9XYQ63EGM8P54QvcBR725ddQS8k7ji76qcMxN1hk8cjm7oUII6nV5vep5yp29
 w+r4+4jm+MJeQ5pmkwxxzlcshD3SFbe4TkSfRWRq2dFgsiyMwyB5c3hd2NfEpvnES/cP
 vkxDIXiLcMPOYERHHnftiERIl/6wjtpqy5yIUV8ebPmiswnQGHP8XUaDflbIsOfeQtka
 vBp6iUWrUrWWMo6DHLsn3KfbfgF2CnJVLSQBar59+943W3JywHamS6pD3RlTBaLJ0f9C
 +AYg==
X-Gm-Message-State: APuU4Z+udrS6sdVUEex7NYa7XRTVLWYD5IdLcYtttvVElG4t5m5YXTAJ
 FxlOnZNqj42BuIkpBgA+Zso2e+Il6WV/4Yoz78sdNIj/EhRZZcouaKqmsckStdRIzzV//1wYvL9
 OQ049W/xgtpwkyXb7AP4HtFo03sVKaoqR/5aQy/CsA2dYsFJP7vfUeFqY4DZJxky4BA==
X-Gm-Gg: AZFdTZeSDbljbzJwc72LfoSLXVN2G5spVynBHyv6ZvR8r2yCh6P68GvQ9iW96OetAuO
 8KqHIrU7fovUbcRaK4srYR2jmMdyQkM1BpRaif4+OM3yZ+1rRp1ausScdX5oA6x8O/rvk+/xpZL
 /R3QgRLihRD5kPQUJ3poZaK6teXg2CwDYQiQ+o2JvwgKyasxML8BmZ/52HSK3OtJ4zr2zC7IZF1
 9J4I8uGqpNj/rhXu/vd0v3fQ1G3uh6IL1upV7EeQwWHhJS9KPcEJa8UQzZBXldU3DEZe06R/lyU
 XppYyixF9xrnDxdbR3nO3C4goCT6OexPwdRfSn3RsbEAc3zS12Xp1tUKqhRpxmBPDDxiPnaG+st
 suTWNfwA2fARJ5ctAj4g7oJopep5OHEuBHBa7kSqX4SUEf+btMKjBjNuZZEDYAYzdUWO3YROFXK
 vZPJoasjKBrNsLOtdRS50p6U9rwoGFx6plFtQEgncN1g==
X-Received: by 2002:a05:620a:6f8b:20b0:949:6b50:417e with SMTP id
 af79cd13be357-94b002d33bcmr970064885a.27.1797265791962; 
 Mon, 14 Dec 2026 08:29:51 -0800 (PST)
X-Received: by 2002:a05:620a:6f8b:20b0:949:6b50:417e with SMTP id
 af79cd13be357-94b002d33bcmr970061285a.27.1797265791466; 
 Mon, 14 Dec 2026 08:29:51 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94c229b3a5csm439303785a.6.2026.12.14.08.29.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:29:50 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v2 09/11] target/riscv/tcg: do not change
 hstatus/htinval/htinst in VS-mode traps
Date: Mon, 14 Dec 2026 13:29:21 -0300
Message-ID: <20261214162923.3653-10-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
References: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 1t-akhanQrX8-mrsSw9UzLyTtCgM3l9n
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b201981 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=zbWuo8Fsy1OzIw4b3t4A:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 1t-akhanQrX8-mrsSw9UzLyTtCgM3l9n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX7Ub2hbtuQntP
 bDzFyBUAAiAs6RJm0il7/vA2f7ndkn1+N99UtR8prBYvM6y6rQ9frpPJJCWWSfUupxrZmKlUXhJ
 Hf6A6VEta3qK4QhXh20zQzJcFi/VuOg+infKFSmGZOyusEpXN7DUp+nFzc2f8OWQOI0pdI3Ks+q
 Nifn9kvYb+iM+7u0gw3rYVb8v8zBCWIUpde0jI5lFN7NTCI7b+QbVxS20yeaeEgKJyIjbcCIMYD
 qjIX9q3OMqlGmy8F+7Vr0Ivm3NAYRZTKs5OE1M/7Qw+mXk/5ZaoZsu1g+mtV3Wawxa3e6ZxxNUH
 bOmlO5kOQBGiy1ar7JQNvF/PCnl2Qzb+9A4vKegFa8sK1dybfHvN+KR1BUdstli++4w4C0Cx1IA
 ugaoRXn3UvdyiaYZhxrE1aCc+iQ4ZrZm0gnPUkO9IhlqsPObWujH897GIJTswUQjTxLTKHbEBHy
 GYOQGgMyno0/8VSoKfA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX94NrzZ5Z9as6
 qDZHwGO787HMzeQWqQyejKRsdy2wo3vKRHrD0Uak/XOmvLvElQ2Fu0zSxFfJkcjz+tLMfwMy9cf
 l5TlC/QW8rOmYrJo8QSmPdDEGO/E9d8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We can't change hstatus, htinval and htinst in VS-mode traps.  Gate all
these changes using (!vsmode_exc).  There's also no need to clear
write_gva in the vsmode_exc code path.

The attached testcase for this issue [1] was a little too much this time.  Lots
of macros, two trap entries in different modes and so on.  I decided to cave and
asked Claude Code to reduce it.

[1] https://gitlab.com/qemu-project/qemu/-/work_items/4951

AI-used-for: tests
Fixes: 3067553993ae ("target/riscv: Set htval and mtval2 on execptions")
Fixes: 8e2aa21b0a0d ("target/riscv: Update [m|h]tinst CSR in riscv_cpu_do_interrupt()")
Fixes: 86d0c457396b ("target/riscv: Fixup setting GVA")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4951
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/cpu_helper.c            |  12 ++-
 tests/tcg/riscv64/system/meson.build     |   5 +
 tests/tcg/riscv64/test-hs-csrs-vs-trap.S | 129 +++++++++++++++++++++++
 3 files changed, 142 insertions(+), 4 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-hs-csrs-vs-trap.S

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 0e9a6daba0..a3af5ecf4d 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -2362,7 +2362,6 @@ void riscv_cpu_do_interrupt(CPUState *cs)
                               cause == IRQ_VS_EXT)) {
                     cause = cause - 1;
                 }
-                write_gva = false;
             } else if (env->virt_enabled) {
                 /* Trap into HS mode, from virt */
                 riscv_cpu_swap_hypervisor_regs(env);
@@ -2378,7 +2377,6 @@ void riscv_cpu_do_interrupt(CPUState *cs)
                 env->hstatus = set_field(env->hstatus, HSTATUS_SPV, false);
                 htval = get_guest_phys_fault_addr(env, async, cause);
             }
-            env->hstatus = set_field(env->hstatus, HSTATUS_GVA, write_gva);
         }
 
         s = env->mstatus;
@@ -2393,10 +2391,16 @@ void riscv_cpu_do_interrupt(CPUState *cs)
         env->scause = cause | ((target_ulong)async << (sxlen - 1));
         env->sepc = env->pc;
         env->stval = tval;
-        env->htval = htval;
-        env->htinst = tinst;
         env->pc = (env->stvec >> 2 << 2) +
                   ((async && (env->stvec & 3) == 1) ? cause * 4 : 0);
+
+        /* A trap into VS-mode can't touch hstatus, htval and htinst.  */
+        if (!vsmode_exc) {
+            env->htval = htval;
+            env->htinst = tinst;
+            env->hstatus = set_field(env->hstatus, HSTATUS_GVA, write_gva);
+        }
+
         riscv_cpu_set_mode(env, PRV_S, virt);
 
         src = env->sepc;
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index c3b9d8a868..0ebd7d6fd3 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -211,6 +211,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-hs-csrs-vs-trap.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-hs-csrs-vs-trap.S b/tests/tcg/riscv64/test-hs-csrs-vs-trap.S
new file mode 100644
index 0000000000..66c0c0690f
--- /dev/null
+++ b/tests/tcg/riscv64/test-hs-csrs-vs-trap.S
@@ -0,0 +1,129 @@
+/*
+ * Test that a trap taken into VS-mode does not modify hstatus.GVA, htval
+ * or htinst. These are HS-level state, written only by traps taken into
+ * HS-mode.
+ *
+ * A breakpoint is delegated to VS-mode via medeleg and hedeleg. The
+ * ecall from VS-mode (never delegated) brings us back to M-mode, where
+ * the three registers are checked against the values set up before.
+ *
+ * Reduced using Claude Code from the reproducer attached to
+ * https://gitlab.com/qemu-project/qemu/-/work_items/4951.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ */
+
+#define MSTATUS_MPP_S   (1 << 11)
+#define MSTATUS_MPV     (1 << 39)
+#define HSTATUS_GVA     (1 << 6)
+#define CAUSE_BREAKPOINT 3
+#define CAUSE_VS_ECALL  10
+
+#define HTVAL_VAL       0x45670
+#define HTINST_VAL      0x3000
+
+#define CSR_HEDELEG     0x602
+#define CSR_VSTVEC      0x205
+
+	.option	norvc
+	.text
+	.global	_start
+
+_start:
+	/* Allow lower privilege modes to access all memory. */
+	li	t0, -1
+	csrw	pmpaddr0, t0
+	li	t0, 0x1f	/* NAPOT, RWX */
+	csrw	pmpcfg0, t0
+
+	lla	t0, m_trap
+	csrw	mtvec, t0
+	lla	t0, vs_trap
+	csrw	CSR_VSTVEC, t0
+
+	/* Delegate breakpoints M -> HS (medeleg) and HS -> VS (hedeleg). */
+	li	t0, 1 << CAUSE_BREAKPOINT
+	csrw	medeleg, t0
+	csrw	CSR_HEDELEG, t0
+
+	/* Set up the state that must survive a trap into VS-mode. */
+	li	t0, HTVAL_VAL
+	csrw	htval, t0
+	li	t0, HTINST_VAL
+	csrw	htinst, t0
+	li	t0, HSTATUS_GVA
+	csrs	hstatus, t0
+
+	/*
+	 * Save what htval/htinst read back, in case an implementation
+	 * does not hold the values as written.
+	 */
+	csrr	s1, htval
+	csrr	s2, htinst
+
+	/* Sanity check: the setup itself must have worked. */
+	csrr	t0, hstatus
+	andi	t0, t0, HSTATUS_GVA
+	li	a0, 1
+	beqz	t0, _exit
+
+	/* mret into VS-mode (MPP=S, MPV=1) at vs_code. */
+	li	t0, MSTATUS_MPP_S | MSTATUS_MPV
+	csrs	mstatus, t0
+	lla	t0, vs_code
+	csrw	mepc, t0
+	mret
+
+vs_code:
+	ebreak
+	/* Not reached: the breakpoint is taken into VS-mode. */
+	li	a0, 2
+	j	_exit
+
+vs_trap:
+	/* Trap taken into VS-mode. Go back to M-mode. */
+	ecall
+	j	.
+
+m_trap:
+	csrr	t0, mcause
+	li	t1, CAUSE_VS_ECALL
+	li	a0, 3		/* not the ecall from vs_trap */
+	bne	t0, t1, _exit
+
+	csrr	t0, hstatus
+	andi	t0, t0, HSTATUS_GVA
+	li	a0, 4		/* hstatus.GVA was cleared */
+	beqz	t0, _exit
+
+	csrr	t0, htval
+	li	a0, 5		/* htval was overwritten */
+	bne	t0, s1, _exit
+
+	csrr	t0, htinst
+	li	a0, 6		/* htinst was overwritten */
+	bne	t0, s2, _exit
+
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
-- 
2.43.0


