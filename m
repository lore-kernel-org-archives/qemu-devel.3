Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BC50606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mWq46Xlu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gwluvasp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbRc6-00089f-1X; Wed, 09 Dec 2026 19:02:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbq-0007zO-LG
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:02:08 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbl-0006Na-8v
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:02:04 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9NK6QO2749085
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:02:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=Da2ZDVbcKAU
 qTIx0mtl18SwAYgwdRuhGLut5fTclpHI=; b=mWq46XlucvCfKaOBJFZwnuQrlzZ
 lsieDu5V3qxCfilVojRqA4CRX5mh0Rjj0Ltz3hELkOvL23NmyC6eKm3w3mXnspf6
 ovlVFevtOv11j5Sw8Ks4JaOXB7qVkoKzlqrWd83IPVGSDflsV62/oHAcXU0nDQdr
 OL4P4Mjhe9GXYy0bwpCWOHF1Twrn9tJzIttPVtzCRqnhGExVhzaiLqmRKlOwTmbs
 Koicyr0XuMdc1v68/BQDtlNmnU+IwIqeLLdhEEJZbtNlzmD9qmo89RIMqvFreUYy
 +09iNcgIQmn3rvMkxKF8uvBQGxp0BqoS+RkVI6ruPPU2pYlQd71dyInA4Jg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3b9kxa-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:01:59 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-92135a58c91so39932086d6.1
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 16:01:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796860919; x=1797465719; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Da2ZDVbcKAUqTIx0mtl18SwAYgwdRuhGLut5fTclpHI=;
 b=gwluvaspgUk+PnfSAIlZbDoMBr83AX+AdsoyFanyTATeQN+xl40H0c+vHIeev8up1I
 vTfzcOwkC/mLL4kqRSCxS7cPaBIueVGNy1uJjMpu1g3yi/NQLQwZp12ua+L+CW9qyzEj
 l4gdOWyuz8I2QyxlSt57Lb13C2+KveOAikNWNPi3hW/CZswm6FTCFaNMJQ+PeXtZk0sw
 YsxrTDqIyUEF0wtriABJjPApI13zIUVFc3R9w0/RZIE8UhMDDzaKRliuf06JL2BNPbNH
 dZTjJ8lyqr5zHMfVSYDsDIYYaM2B2etF7gJFrI/uxuJQ2uRfMeRZ/GR118mREZoVIzAp
 B7jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796860919; x=1797465719;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Da2ZDVbcKAUqTIx0mtl18SwAYgwdRuhGLut5fTclpHI=;
 b=VVkSSEcjqg1IcQO9UAY40YIUwCim2zIkj67rniUIPnhIBOO9Z68oD9sV5S8r8Kw7bF
 07/gtpB8DzKXS+hWdF4xrAhF1zl+nToexqKDGNntcv50Y3iCt5BxgIHBeleREEmlcHSN
 BP+iB8Yspd0aivZ0/4nkT2LffGeIzMT6qxmGFOwbAEX4/fbzHdxcJjYu3losdwx74XbP
 u9UH1i2vaexwHyRNjWu5fsbpktxaSaxpbi+M+Pi2BT+mqUVxXWsYCUHbtRQXGiwCUrHC
 X5UkKcyTb65v8LxS8hrcYdWETY5zSZroiKh2pxG9wQnUf/hGjBSz5ZNTsOIUfimnhbws
 Yn6g==
X-Gm-Message-State: AB4q+uF8RwO5p527vtuPlLSawwnZJsb6LiptiuPpibW3EDeLnoTnvIkm
 DH02ZnwqKY19yZVTeNS4+AiyodJtcI6ty+nnz3OCaNwcCd3kl7QcrPqes1gZGhajsrJItKt34io
 CpfHHKCgsXLpil3C6B8jiYzAro74FNDzFzVO7zfll2aWuIBghByOMR+E4u5vO8ixANw==
X-Gm-Gg: AZFdTZdxg07Ecn8JRlhZ9fuSykGU3wFOt8w1EBx7MecmU/Ul858jKtcI7u1NdIKci/R
 ylHeMWG4AxNep6IclSiAMaLpJuDGsJDsh3ZOfOi136u8Tpn6WJVETtlueEzXppwV7u+3PTWBuFA
 ry9sUm2g7XZ2xtUesezUr+Kfzo9fZCainVUuEhrPloizNfxZz8FD3lTAn1rNTzhIPnzdQrI0p4H
 Yv3oavPephlqR3SxR3ENd7e6FeQKacmtPxI1x+jHqQBB1lmIZyPrYCqKeJvF8CPKfrgXEsknh3H
 IophioS6YSBZl1iaOoW+yvtXmih/2WCRRH8UUySJQL9S36WHSBLWMLUD8cC1rIb+RYw+R/2CrY9
 uNH+fE6Bjo5HvoTON03v3uiOPERt8svfcC1eEzBK+x9+ur3lqmn6EgYZSmAhb/FOUdBgtVmwzNb
 AGhBVDmzHEf70=
X-Received: by 2002:a05:6214:8509:20b0:921:282a:9705 with SMTP id
 6a1803df08f44-923c6dddf72mr42871366d6.57.1796860918661; 
 Wed, 09 Dec 2026 16:01:58 -0800 (PST)
X-Received: by 2002:a05:6214:8509:20b0:921:282a:9705 with SMTP id
 6a1803df08f44-923c6dddf72mr42870886d6.57.1796860918041; 
 Wed, 09 Dec 2026 16:01:58 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c3027d55sm29238246d6.5.2026.12.09.16.01.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 16:01:57 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 10/12] target/riscv/tcg: do not change hstatus/htinval/htinst
 in VS-mode traps
Date: Wed,  9 Dec 2026 21:01:16 -0300
Message-ID: <20261210000118.1212-11-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX5McOvApxy5Xs
 t92Ipvg6Q2I5gAgiKGIFkEGovxf59AJdDRN2iF+P7QYYaUwvdLnwXyPL9RdMwr2BB/xm0tYGzvk
 NC5mIY0tv+SBshyFZPgfOsi9ww2C9cg=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b19ebf7 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=zbWuo8Fsy1OzIw4b3t4A:9 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: 3kHIeyDYgo5HYN8Vvaf704BZTFuss_Wx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX3TftIceF5r7b
 FUJcIbWVSOK5PIVSEJJJ2oRhlZmNABMD9Uff7xziI7LHbf4fYMH3OeCP6iZ4OmPM66x1oq6IoPv
 8BAasuohKNF2qXEDNK5kQK5s8BbtnvSkXmTTOCKbTk1MALzy/UXTpHYgoQgZD8Q0D9tYlfMQibp
 cokTafFEfGTFKLl7lxvnS0vrItcytVaiMurvnMUFybjVpR1uknYXm8oilZp9E+vFi1Y6A4M/Cy3
 o+69aKtcaB/5Nmt/Pd+sKgCJ2y5MpMHtwxtybk4NVU39YWXxJcZG1RkNPIcluIrCmy7LQm9IzYe
 SBhZmoOj73Kaehlo5mcf8GwGk66GIh4Hn73ugKalTTlp6inJ8DT9itFhCcAtjXxZjvr47gRvVlV
 EwvsIQa/H1yaUJS4kRMwaT+yA2Szwn+jwZYZ3twYmAVWER8GQlzRxPi17bAfVZuetan/c7XYBNq
 /xIx63kNJTt7CggdFYA==
X-Proofpoint-ORIG-GUID: 3kHIeyDYgo5HYN8Vvaf704BZTFuss_Wx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090091
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
index 7b8bf0b832..ab785e38bf 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -2334,7 +2334,6 @@ void riscv_cpu_do_interrupt(CPUState *cs)
                               cause == IRQ_VS_EXT)) {
                     cause = cause - 1;
                 }
-                write_gva = false;
             } else if (env->virt_enabled) {
                 /* Trap into HS mode, from virt */
                 riscv_cpu_swap_hypervisor_regs(env);
@@ -2350,7 +2349,6 @@ void riscv_cpu_do_interrupt(CPUState *cs)
                 env->hstatus = set_field(env->hstatus, HSTATUS_SPV, false);
                 htval = env->guest_phys_fault_addr;
             }
-            env->hstatus = set_field(env->hstatus, HSTATUS_GVA, write_gva);
         }
 
         s = env->mstatus;
@@ -2365,10 +2363,16 @@ void riscv_cpu_do_interrupt(CPUState *cs)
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
index d63ceb6a06..eca2d0811f 100644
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


