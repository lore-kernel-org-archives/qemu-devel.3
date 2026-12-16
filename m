Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0DC8606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5xZaqjp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DXxmLg2+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdd4J-0004bq-6Z; Tue, 15 Dec 2026 19:40:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd4A-0004XL-5v
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:40:22 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd47-0005Cb-Uy
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:40:21 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGSj33718086
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 00:40:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=M+UcyMAkCQN
 njMuxeBHavbRO8bIQMvk1H71II/c+piQ=; b=m5xZaqjpzWl6NuLywh3ZZIwePgj
 NDoUcRyO5EXXKVxkwKmMFeIDUzUp7hX1E0tdeQiiFrGv8NxTAHTquHNau5F0sdvu
 cHlPID3S/36YuRi8SSRBDwQPOAarBECzfnHb88q7Fla76iAvd8ivK3zZ0gVvGr0D
 0RUfTlKXQtPQkO+8VRDSDUFpn1IvxtCFYl8bh/mqvhZmCEfZ6boCQyQ/EVFrdIB9
 Ek0V1i+IrFjcpdTaxZ7U4KE5kkUp3sfDDbEJ/id3r5KgDaioKPFr/2e5IrfH3q8r
 MPO46iCgsBTtW9lDbsx9ofSiKL2ZuFy6AfPKf268Wyy3PxwnVv84kDb2UGg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvgxnq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 00:40:08 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-5602a8d7ca4so23746371cf.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 16:40:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797381608; x=1797986408; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M+UcyMAkCQNnjMuxeBHavbRO8bIQMvk1H71II/c+piQ=;
 b=DXxmLg2+tIvHatjqzb3TOkVoSFxuzkxRkD2k+ZThnHTKSBw19EC7bAVBwP/7z7Ee/L
 o4MuJD5jvVG+U+JzSTPBbltZRL0g1CC1CIgpFv9vJ/AH9v8bFJfdhg8/ob240l4AJkFy
 CsucgCTAkGokD9yYtdNN1FktvF+jXPE7sub7BFBflBA7rqUG1zdRfUJBtNfhKZz+yuHI
 1y/hHJXV70HV+CSbMPFC9IRpMYEkiAQNDoHNUPE9xe3EgNpbEf6mxIla/gxsYedxW7Zc
 Xfirx+7iZSxRoQO+HMZ6Yydb0yc/fyGwRjiBSLDWQ7UcImmQEWR2tgFJF2NNJgq52jfV
 CcAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797381608; x=1797986408;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=M+UcyMAkCQNnjMuxeBHavbRO8bIQMvk1H71II/c+piQ=;
 b=yAin5GYXQmRj/I1/V1F0GWvx4GgJ9UQM9YiOf4nwsLJylf7LHSUEQfec9ntNysCP8H
 HCmzDjWAM+tFt3LbpgvPalawefJtksO2EJYALs6W1daEFkbPxHUmDIpqwUDdvR2vDTTA
 +IrZNM43P3NyTRR8tzoHOgREALzq5N2D4KXN+9oAZzk+V4/ro2Ozz1Biq9IPm5Rv8v02
 G8wYButa7fpkdHvMUwfZaWTJTOEo3jSAS0sQ7AJz3nxH1L5jDf1yqwyKbnwdxWoatq6G
 3ExOlLKhvp1xMjpkNckotefkVSuVQwbj0ZnidJCtafsV7YpsaUBcM/k3EqqG2wAGmn4P
 LMbQ==
X-Gm-Message-State: AB4q+uFZUIHGl3pWucwclCS7kLkvEkSOf72kGYFbvJ9So0pOqPwjxLB3
 ex9c/hS3UXKEIxx8SvdEqka3BY18fAkx9qNuBNUHLFQDqO9/ClgN/gWJ9TdiWBC7PPX/GwCAtlh
 eEOIcJGxovfRLqB1jDjWjVk7lu7VwGXeAA+h+fqMQ2hNG7IfMpP0tPs4QLi9L84THbQ==
X-Gm-Gg: AZFdTZdrl+ulAhs38yEo9QCXhC3/yNs3r+Qn8fRkLStEkTjMcdf/hOwfPZmQfwDrcU0
 Dy95l3WCzxE7HfVFuDoEzbrCdyCE4Kt5d0uEhWPBX28lwIhcvv/BrnxnlZvNcI0leyHT+WBa9+S
 9oVq3N3Y+roCYItiVelpEDm7aoRLbcF2txif2CDoKMnuGrEPw8NA9rLt/1woMHFwpXkqImQ3GmQ
 ijXlcI3WC5Lh+nCLOOxELZ+oKdvvxJ8cI44LT0JSbDWCJo3yQ7c2WXMj/cVbHcRwb6O01wN3SW6
 MY1mOPKhdY0RUHtUYgD2nDnAylr+D+mx+/V2T7uBsgd00YzT7en6rdPyM91Zyffmwq1yjgrOBPV
 0/iS5I4HC8Wa2zlPZY51g1pMB1/akxpHJQVw7QqKCDpgspUgG11plNIwq1TXGFKm+xa1vFXrvKN
 7SYDridC4U9g1Z50EQmXsMNKf2TLyOAifbk59t3dv4Tw==
X-Received: by 2002:a05:622a:351:b0:55d:3721:8733 with SMTP id
 d75a77b69052e-5603fe26464mr8149101cf.33.1797381607705; 
 Tue, 15 Dec 2026 16:40:07 -0800 (PST)
X-Received: by 2002:a05:622a:351:b0:55d:3721:8733 with SMTP id
 d75a77b69052e-5603fe26464mr8148471cf.33.1797381606939; 
 Tue, 15 Dec 2026 16:40:06 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e09dffdsm7151491cf.14.2026.12.15.16.40.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 16:40:05 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v3 09/11] target/riscv/tcg: do not change
 hstatus/htinval/htinst in VS-mode traps
Date: Tue, 15 Dec 2026 21:39:32 -0300
Message-ID: <20261216003935.8783-10-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
References: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX3FLh00w6sjSg
 /kZP6kneF/cJGgA4ZMmwlt6EJwrU+lp6dnE1sJD7SSn77H4/sfIsPaGMYG1ZxUuH+rImWQn5OHc
 uEQBhxww5odk/S5k1MDfnlL6sp6GK48=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b21dde8 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=JF9118EUAAAA:8 a=zbWuo8Fsy1OzIw4b3t4A:9
 a=kacYvNCVWA4VmyqE58fU:22 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-ORIG-GUID: lyCfOVxU9aESp2xRibPGWSOIw7O-dfns
X-Proofpoint-GUID: lyCfOVxU9aESp2xRibPGWSOIw7O-dfns
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX9o82E7oqFUrh
 NDqvQK0KwpsMowUTSMhlhP4RL34aTa0l54Bsl/X3t8S1ZD0JR+9hC78SA28aRUQ/q7UvyKrfwqu
 Vvf+I+J6Z39xAQdKfyXlyi7MFfrsG+qiuIcFKk9yqwsJoZOvcGmYukyivCdKpoQi667rfPGArXH
 R8HqeDSWbX/9UzI/Fyp3Z8S9cM3eQQnsSNg/B/Z31llRVm+JHOSnvco2QUHOtWnVF8r7bTOXteo
 Brtp4zMTdIC2wZqLPZlO91zxQXnNevh+gGG8Z/pFXgVI7fuazAa2LraupXQahsxBXthX6XoOQ2O
 QimnZCd2zR85wH4/CcqIw5U2wRixQL1gOJtCKixaXtszTGN04JjKM6NsYDPZdZMv5RL86aYZn2r
 4RFSD54YzD5YEfJugkIZ+IwsOjvtsyk/D4Q8XVHcP71eQGl8eImbH1EKYHMDRK8/Zvpjzzz+lg4
 mgGEKti8Erswhh60scQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160001
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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

We can't change hstatus, htinval and htinst in VS-mode traps.  Gate all
these changes using (!vsmode_exc).  There's also no need to clear
write_gva in the vsmode_exc code path.

The attached testcase for this issue [1] was a little too much this
time.  Lots of macros, two trap entries in different modes and so on.  I
decided to cave and used AI to reduce it.

[1] https://gitlab.com/qemu-project/qemu/-/work_items/4951

AI-used-for: tests
Fixes: 3067553993ae ("target/riscv: Set htval and mtval2 on execptions")
Fixes: 8e2aa21b0a0d ("target/riscv: Update [m|h]tinst CSR in riscv_cpu_do_interrupt()")
Fixes: 86d0c457396b ("target/riscv: Fixup setting GVA")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4951
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/cpu_helper.c            |  12 ++-
 tests/tcg/riscv64/system/meson.build     |   5 +
 tests/tcg/riscv64/test-hs-csrs-vs-trap.S | 129 +++++++++++++++++++++++
 3 files changed, 142 insertions(+), 4 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-hs-csrs-vs-trap.S

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 02655f0f48..9eeacbbf69 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -2364,7 +2364,6 @@ void riscv_cpu_do_interrupt(CPUState *cs)
                               cause == IRQ_VS_EXT)) {
                     cause = cause - 1;
                 }
-                write_gva = false;
             } else if (env->virt_enabled) {
                 /* Trap into HS mode, from virt */
                 riscv_cpu_swap_hypervisor_regs(env);
@@ -2380,7 +2379,6 @@ void riscv_cpu_do_interrupt(CPUState *cs)
                 env->hstatus = set_field(env->hstatus, HSTATUS_SPV, false);
                 htval = get_guest_phys_fault_addr(env, async, cause);
             }
-            env->hstatus = set_field(env->hstatus, HSTATUS_GVA, write_gva);
         }
 
         s = env->mstatus;
@@ -2395,10 +2393,16 @@ void riscv_cpu_do_interrupt(CPUState *cs)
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
index 0000000000..2632d49f0b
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
+ * AI reduced from the reproducer attached to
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


