Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AFED606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R0BkwIC3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gSMca8/x
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdd4L-0004h8-T5; Tue, 15 Dec 2026 19:40:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd46-0004Wb-Ow
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:40:18 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd44-0004vg-JD
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:40:18 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLHWG63169270
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 00:40:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=uFcST7PrQU1
 rQp5Ts/0tttCBN0l66TDEU7ZBpJP46Og=; b=R0BkwIC34wxAvcgFzs/BiOGU+Sk
 +bBDjLCoTKvviFM1F46mdg6GXxldP6IWq2WmGKPCYh31r5SPjTk24UH1vMH2QTtX
 C4jaIbc5c3FCv5J/YEPrZ4Ih9/1XQHjIPl/slt+2b9NN5enszd46GYjIXEzdZQ3D
 MwfV7areJq0SwVUZwR8+xhQu8dFTBedf52KscZCVnukqbbd1VtZIWSgoaj7Syjmy
 0NKHbW9lV03b6npD4SqBRVWbJqEYzYxRm8aT6iBZYKvJbo3dxhcZU8ZYMzmrVcBw
 UbeF8eEaW9ouA/ykKAu6seP0zaqPQMBVcbQowA3zGsZEuacVZMK89vLLTpA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yya9yn-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 00:40:05 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-536778a8137so25497231cf.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 16:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797381605; x=1797986405; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uFcST7PrQU1rQp5Ts/0tttCBN0l66TDEU7ZBpJP46Og=;
 b=gSMca8/x4lUjOxucuzOFF+XN3/2pudns6o9NQ/FgYdnUskOFRiF7OPNAgGJEj7OZci
 cMckMrUj6HjbSZNEMe/YcxEPW6KTHyr85ILrt12RqA5idthuux8wfaQ/vOlTEGBnnrBs
 ZnFWLVFFIw4C4+2nQpuFOXvIRqZc/mIzEy+m0D+4yii3mDUIMJBLYMKHmE9cdZdy01lc
 33m0TKp2LTHTBQr4+SWh2TJMStuVSjQhTc1S6O2RVAyx6PynQ8AlO8VQNsEhL15abqje
 1LZXKKnkY/X9nwuThu3eC4Wu8qd9jvOvtm6M1ffaeUG6wvVnSITgemWlow9vx8MWc6Nl
 HcPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797381605; x=1797986405;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uFcST7PrQU1rQp5Ts/0tttCBN0l66TDEU7ZBpJP46Og=;
 b=O53O6w5ARoAduz8u1GNkcmOpYD6HNqsMlg14sfYXxwwTeDmMRI5K87gxt8jXx0+GGp
 4kt6wE83NejqKhNrsdfAR4dWU4BdA1HnjOSrfPztbyYt/Z0yV/e8BmMpAMZInCcAbKHw
 5LPkUx4ZS/CdVqgVjEwQXnR54j0XBYN98FShjfna/v4ouAC1GmBs03iuhg5h/lTrdWcC
 Vc8CyiUESCxkQtv3fMjjGFjvyXe9xwa/vqTSofZuhbRviZDWJUNeQWGZ2r/+if2isjE3
 o7b6pRe7/X/k4LnD8cN49y2Jg9mBzqF7qSRzOFDA9+CFtn5tiPLSB+0pzdzqbdTVrH8f
 8RHQ==
X-Gm-Message-State: AB4q+uH4cE4CPd1r4Vxjcf32kPCzXHjHXa15y0KHtKMm6ZH4zobx7gnp
 wRh7gn9BwBqio0ZCJkx9Sqry2KUWNLWTOnymChM5tU9EakK4vkkfG13PQsExdlHP1qyZeAwsn0W
 7b5tnUd1PkQAdCnUrvf3ZYYrluYWPJEOulUobVxDFZEPcsT7Ddy3oU0qBhAU66T6edg==
X-Gm-Gg: AZFdTZfAT2Agpz81bV2NjoITrRa7uC3c48GPzgNN69azGv0jH9PWF0ZB6ObZPIXERN0
 kjdv7F1CGpb/qJb2SadEoy7F6q9DOO61yK/wLaN+ElUzWN9iFIpojkBvOVZ84YBPEr6bULMrhLG
 Yt1KcFk5/vD4eHoGeR2Sg3U+fgVyI4XjdEqORgQ2stWbwuF24up/w1ASm3gLirvlpXAVMJaBevQ
 zcxKfkoUTx+CZWctNefuGela247GdROe/wfhJGIWo89fANlMzOC10tdjSO2PsYU+3yshirZK2Tr
 F5VPEtjzrg6wuknl/U2dIjlub9xkj79tcsAkt0Zvg0eU28+Vhg5R8XYjQn50qCGUowrYf8HmCMU
 CgXugsYxfDYF5YdGIsWJpEv4Ydpmg35vK5++P6lHoGp2Xkp6WTFO1eCS1gfA6lrqAZDHjsvdkTa
 BfQKtv4yBifz+5y7wUVBDDEFAGQG5SeJe3jzoApoaUAQ==
X-Received: by 2002:a05:622a:d07:b0:55e:3261:7c9 with SMTP id
 d75a77b69052e-5603ffb26c4mr5198891cf.60.1797381604504; 
 Tue, 15 Dec 2026 16:40:04 -0800 (PST)
X-Received: by 2002:a05:622a:d07:b0:55e:3261:7c9 with SMTP id
 d75a77b69052e-5603ffb26c4mr5198651cf.60.1797381603845; 
 Tue, 15 Dec 2026 16:40:03 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e09dffdsm7151491cf.14.2026.12.15.16.40.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 16:40:03 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v3 08/11] target/riscv/tcg: use 'write_gva' to write
 mstatus.GVA
Date: Tue, 15 Dec 2026 21:39:31 -0300
Message-ID: <20261216003935.8783-9-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
References: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b21dde5 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=JF9118EUAAAA:8 a=DjjEVpGfIuWZ0YuBNYoA:9
 a=jsIOPlKlvTJSpphC:21 a=uxP6HrT_eTzRwkO_Te1X:22 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-ORIG-GUID: TsUuHESmd2iGyUU5B6nYwkm79dxzJ9SW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX3oN3/tOB5SDg
 AYCU3t7Oty1CBlTVc2QmO5TYZnW45OVyoQwWA1Fd9gsTknpw6vy3nL0sSyAIoQuImdxdEfq7uTw
 pUnz6geFpQfhZSO5HHL13BCuHDUvUZimL9Cn9F1MfRRrw6OniTGKZd/LNLPPb4FB6ZjZXD9DCSp
 4PTvwkzNtQFWBkGrWrzgk1QKjpwYLV9G8MVGacjcd4R5qpfZwKFRTFHCD+9gHw7E1niHnfPODqR
 JXCw/sgXm6vd5M1WHghmQBdOtJT7CJSen16piLu4gR1CMxOWQxmy2w+46aTeFnR2S+WYeR27Iva
 WZFo9LoR3IK4H0/r+r3frdZi380Y7V3b3misv+yVAzERK2zjxkRixuhNM6+0kvD9CAR/3oyCt6f
 BQezUgfXsbvtmCOIe2i6Rlx+60L20QapeznkPRnUHyaMMnyktYGrybiX0xi7GBefsNH9Px1HLxr
 3W2JuObOJxKLoJXv++w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX0QGSa+9MOrOC
 fkoCrWez0hEl4FqD6Xw4xYCwkW7BUs40B9Aa5Fhp6Adz8Om/hGIfUIb7aJ5DSYSC5WG0d1LB5XD
 lOVzuh/61OEPQllcnOJmmTddM7muv78=
X-Proofpoint-GUID: TsUuHESmd2iGyUU5B6nYwkm79dxzJ9SW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We're doing some things we shouldn't w.r.t mstatus.GVA:

1 - we're setting it if we think GVA needs to be 1 but we're not
  clearing it otherwise.  This causes GVA to retain its value from a
  previous exception;

2 - there are cases where, with M-mode and V=0, we're still writing a
  guest virtual address in tval.  HLV insns are one case where that
  happens.  In the current logic, (env->virt_enabled && tval) is the
  only condition that GVA is set.  We're not considering the 'write_gva'
  flag that, in this case, is being set correctly;

3 - there are other cases where (env->virt_enabled && tval) can be true
  but GVA shouldn't be set.  An example is an illegal insn exception
  taken into VS-mode into M: we're setting "tval = env->bins;" and
  env->virt_enabled will be 'true' but the spec says that, for this
  case, GVA will be zero.  Note that in that same label we're not
  setting 'write_gva'.

Note that 'write_gva' is correct for both (2) and (3).  It seems to
be the case that this flag knows more about mstatus.GVA than the current
existing (env->virt_enabled && tval) check and we should rely on it
instead.

Always write mstatus.GVA with 'write_gva' if we're trapping into M-mode
and we have RVH.  This will ensure that we have the best guess available
about GVA, either clearing it or setting it.

Note: a small comment in 'mtval2' was added to clarify that it is
independent of mstatus.GVA.

Fixes: 9034e90ad995 ("target/riscv: Convert MSTATUS MTL to GVA")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4594
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/cpu_helper.c                |   8 +-
 tests/tcg/riscv64/system/meson.build         |  10 ++
 tests/tcg/riscv64/test-mstatus-gva-hlv.S     |  91 +++++++++++++++
 tests/tcg/riscv64/test-mstatus-gva-illegal.S | 113 +++++++++++++++++++
 4 files changed, 219 insertions(+), 3 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-mstatus-gva-hlv.S
 create mode 100644 tests/tcg/riscv64/test-mstatus-gva-illegal.S

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 6c5492fed1..02655f0f48 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -2414,10 +2414,12 @@ void riscv_cpu_do_interrupt(CPUState *cs)
             }
             env->mstatus = set_field(env->mstatus, MSTATUS_MPV,
                                      env->virt_enabled);
-            if (env->virt_enabled && tval) {
-                env->mstatus = set_field(env->mstatus, MSTATUS_GVA, 1);
-            }
+            env->mstatus = set_field(env->mstatus, MSTATUS_GVA, write_gva);
 
+            /*
+             * Note that mtval2 can be set even if mstatus.GVA is zero
+             * (e.g. double trap exceptions) so this is fine.
+             */
             mtval2 = get_guest_phys_fault_addr(env, async, cause);
 
             /* Trapping to M mode, virt is disabled */
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index d14a6871c0..c3b9d8a868 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -201,6 +201,16 @@ tests += {
     'cflags': cflags + ['-march=rv64gcvh'],
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-mstatus-gva-hlv.S': {
+    'cflags': cflags + ['-march=rv64gcvh'],
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
+
+  'test-mstatus-gva-illegal.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-mstatus-gva-hlv.S b/tests/tcg/riscv64/test-mstatus-gva-hlv.S
new file mode 100644
index 0000000000..f5fbe7df7f
--- /dev/null
+++ b/tests/tcg/riscv64/test-mstatus-gva-hlv.S
@@ -0,0 +1,91 @@
+/*
+ * Test that a hlv fault will set mstatus.GVA.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define MSTATUS_GVA                             (1 << 38)
+#define RISCV_EXCP_LOAD_GUEST_ACCESS_FAULT      21
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	/*
+	 * hlv accesses are done with the effective privilege of the
+	 * guest, so PMP applies even in M-mode.  Allow all memory.
+	 */
+	li	t0, -1
+	csrw	pmpaddr0, t0
+	/* NAPOT, RWX.  */
+	li	t0, 0x1f
+	csrw	pmpcfg0, t0
+
+	lla	t0, trap
+	csrw mtvec, t0
+
+	/*
+	 * Enable two-stage translation (Sv39x4 in hgatp) pointing to an
+	 * empty (all zeroes) root page table in .data.  Sv39x4 root tables
+	 * are 16KiB and must be 16KiB aligned.
+	 */
+	lla		t0, gstage_root_pt
+	srli		t0, t0, 12
+	/* Mode = 8 (Sv39x4).  */
+	li		t1, 8 << 60
+	or		t0, t0, t1
+	csrw		hgatp, t0
+	hfence.gvma	zero, zero
+
+	/* Set vsatp to Bare, i.e. guest virtual == guest physical.  */
+	csrw		vsatp, zero
+	hfence.vvma	zero, zero
+
+	/* This should trigger a load guest page fault into M-mode. */
+	li      a0, 0x1000
+	hlv.w   a1, (a0)
+
+	/* hlv must fault; reaching this point is an error. */
+	li	a0, 1
+	j	_exit
+
+trap:
+	/* Assert that we got ourselves a load guest-page fault.  */
+	csrr	t0, mcause
+	li	t1, RISCV_EXCP_LOAD_GUEST_ACCESS_FAULT
+	li	a0, 2
+	bne	t0, t1, _exit
+
+	csrr	t0, mstatus
+	li      t1, MSTATUS_GVA
+	and	t0, t0, t1
+	li	a0, 3
+	beqz	t0, _exit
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
+	.balign	16384
+gstage_root_pt:
+	.space	16384
+
+	.balign	16
+semiargs:
+	.space	16
diff --git a/tests/tcg/riscv64/test-mstatus-gva-illegal.S b/tests/tcg/riscv64/test-mstatus-gva-illegal.S
new file mode 100644
index 0000000000..091443594c
--- /dev/null
+++ b/tests/tcg/riscv64/test-mstatus-gva-illegal.S
@@ -0,0 +1,113 @@
+/*
+ * Test that an illegal instruction from VS mode into M mode
+ * does not set mstatus.GVA.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define MSTATUS_MPP		(0b11 << 11)
+#define MSTATUS_MPV		(1 << 39)
+#define MSTATUS_GVA		(1 << 38)
+#define RISCV_EXCP_ILLEGAL_INST	2
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, trap
+	csrw	mtvec, t0
+
+	/* All traps go to M-mode.  */
+	csrw	medeleg, zero
+
+	/*
+	 * We need to set PMP to avoid that 'mret' to lower priv
+	 * cause an insn access fault ...
+	 */
+	li      t0, -1
+	csrw    pmpaddr0, t0
+	/* NAPOT, RWX */
+	li	t0, 0x1F
+	csrw	pmpcfg0, t0
+
+	/*
+	 * Set mstatus to drop into VS-mode:
+	 * - MPP (12:11) = 01 (S-mode)
+	 * - MPV (39) = 1 (V mode enabled)
+	 */
+	li	t1, MSTATUS_MPP | MSTATUS_MPV
+	csrc	mstatus, t1
+	li	t1, (1 << 11) | MSTATUS_MPV
+	csrs	mstatus, t1
+
+	lla	t0, vs_mode
+	csrw    mepc, t0
+	mret
+
+vs_mode:
+	/*
+	 * This should always throw an illegal insn excp
+	 * if we're not on machine mode.  In other words,
+	 * we'll go to 'trap'.
+	 */
+	csrr	t0, mstatus
+
+	/* If we're here we failed.  */
+	li	a0, 1
+	j	_exit
+
+trap:
+	/* Check for illegal insn cause.  */
+	csrr	t0, mcause
+	li	a0, 2
+	li	t1, RISCV_EXCP_ILLEGAL_INST
+	bne	t0, t1, _exit
+
+	/*
+	 * In theory we could skip checks for MPP and MPV to
+	 * assert we came from VS-mode (what else could happen?).
+	 * Alas, life is hard, writing ASM tests is harder and
+	 * all sorts of weird stuff happens.
+	 */
+	csrr	t0, mstatus
+	li	a0, 3
+	srli	t1, t0, 11
+	andi	t1, t1, 0b11
+	li	t2, 1
+	bne	t1, t2, _exit
+
+	li	a0, 4
+	srli	t1, t0, 39
+	andi	t1, t1, 1
+	li	t2, 1
+	bne	t1, t2, _exit
+
+	/* Finally, check if GVA is zero.  */
+	li	a0, 5
+	li	t1, MSTATUS_GVA
+	and	t1, t1, t0
+	bnez	t1, _exit
+
+	/* We made it.  */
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
+semiargs:
+	.space	16
-- 
2.43.0


