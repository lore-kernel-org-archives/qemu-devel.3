Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DCF0606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QCngIa6B;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B2rYepG1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbRc5-000898-Jo; Wed, 09 Dec 2026 19:02:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbp-0007zI-T2
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:02:10 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbi-0005xs-Pd
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:02:03 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9L6A9p232238
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:01:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=INZ7cMAJTIe
 6pTolIsZFAfXWmNUT35/MjFTPw5zCfSE=; b=QCngIa6B3lu227V2JIvz1/mLN2F
 8tEvWxvkgrleHHfPFV+q+m0MoSYmb8E0AK2VUgoctEenMGNELpHyS83V1QYemfcT
 XfA+fD9b2ucyPgAtHuOmGJwBQOqBSP5OFhmp/Tinbr05mdIdfcAMgU3ft6Mewqjp
 b2Hphyyrywb5JUlbCEtO5Nz4qnHWW69XG3r9gxeu/DULnSE5S0qZsjK4gTArZ7Ro
 6uV4nMDiYiHg32hYZMlEzKI9o4GDSYG/YlfAkp0AHzs5mICsn2JzQ9+JI52+kHd7
 34GwDCM3Kv/pnLLDqwh7VO8AtMX3tP8V+56D9hnRwr7AK0Nd+zDnYv0ot9g==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqj5nk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:01:57 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-921e1950a0dso29353476d6.2
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 16:01:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796860916; x=1797465716; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=INZ7cMAJTIe6pTolIsZFAfXWmNUT35/MjFTPw5zCfSE=;
 b=B2rYepG1xlgeHLEkB4txjGjhRLGpS8PtltsI2SgwDV9cpxnDc5v4PRemdhglmA+wVM
 U+Ov5U7L+gkBWMzDm/lDccIjo1bcN1TRYUt5c6HRR0YtEXSU3XwILni+A80KBi1tZEic
 wDZe13M9EhivEyM7vMtnobUeLrJL9dLFWHEDdPKLgz36HpW+fEiDWEyQMFz9QM0qhIjG
 OmjKttpzMyExwLsxhrOwdye+IoRaZ5lyEFfZ2wwSglsS6tHpuVrbtfIriI15NUkooHv0
 DD4HldgNmSTJ5N2Man7Lg1DfL/tDmJRl6cqkWOCKZMXnwbEpd4zvBZkOLRc1Caxf9vnS
 oG6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796860916; x=1797465716;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=INZ7cMAJTIe6pTolIsZFAfXWmNUT35/MjFTPw5zCfSE=;
 b=tS1OmqQBNXtK5sOur4lFVzpJZBHoRVUhfo+ZQlcY3e9vDL0TY2Z5SFZCSuo9Xitcec
 P7egnLq1PZcWp2oYtYKr5WrIJdhJH/nBZLznQxt64UGuWouI1Py0Qzy/cnbNmnl8oyXF
 Qa2eGDg4LNdmR9iwppV6HrdPZKOOiafDvdOPbrHPgUdVZXBfKliPQxNx2wIk8fgmkkQt
 ktjT53boqA7nk/GUpDanj3cxVe6awOJ2QJIuo4ZfS4444vA/3zQ5+HjHGXF84/7+5hJN
 7Rmz9eh142hkNkez0PiuGyH6LLCP+AjXaGAc/N+HpPSUMeH1lVKAcTPtiNdGu02gybYd
 FMwg==
X-Gm-Message-State: AB4q+uEhk34tuaeQo45DL74+hRgaCkm+mnHTSHiyJOx7cdpcNYMyNmrl
 R2e9mkwtGcI8BfXbcQMVVfCBzrIDP4CwAUZe2/MxBixUyglmRdakTIrx82Da/9JiUeZTblNp0h+
 eS+bMoE1zPS4fv+L01NlE/3cJ9Pfm+aesp23J3eRqSLGS8zLFg47HXF06FrhaG3lSaQ==
X-Gm-Gg: AZFdTZd1qawxg3D5QJGCW5VN/bhUifwbRi8nWSm4M5h49JTfkiTryHey8T9sJxn2xku
 zAFV2toH8jxKaBmH3BQhzQRv2v5fYaMv09w6NNBEDe4B5ntp0vQuXYmvgl89AJ5fafO8pb9FMG4
 hSNTGQzVhNlUInl41if8RN/AW3Gqn2iownGuMfaUfQO4tJfr8xFiOU1SMQg6/8T530bM7t/Zzf4
 MUp0sKd1BlRk0VCDNHwbmAmR4puhNNd3Wtvgabenj2Rcv7RO8bXw9SJCVg3XmGmutJIwy1wNHZo
 5kwcDxfXRiYCAEEI3W8qBZkDgCbsXw+tzc6euLucdESCaWDAfpf/byIpnDdjSO9CH6bC87lfUDj
 RNkmd2ghOq+R/1qCNiOJKwCZep9icq+sVIhzV9sitRV0tFVrKqSy+hqrpQFWrjGhbIpjz2wsqBi
 rqTCRjqtcZRMw=
X-Received: by 2002:a05:6214:c46:b0:921:2e36:b781 with SMTP id
 6a1803df08f44-923c36a5159mr70268966d6.16.1796860916100; 
 Wed, 09 Dec 2026 16:01:56 -0800 (PST)
X-Received: by 2002:a05:6214:c46:b0:921:2e36:b781 with SMTP id
 6a1803df08f44-923c36a5159mr70268336d6.16.1796860915465; 
 Wed, 09 Dec 2026 16:01:55 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c3027d55sm29238246d6.5.2026.12.09.16.01.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 16:01:54 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 09/12] target/riscv/tcg: use 'write_gva' to write mstatus.GVA
Date: Wed,  9 Dec 2026 21:01:15 -0300
Message-ID: <20261210000118.1212-10-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b19ebf5 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=DjjEVpGfIuWZ0YuBNYoA:9 a=jsIOPlKlvTJSpphC:21
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-GUID: ocsQgMVTRH8NNgkbQdt8JHuacU-DmhNV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX4OSFM6D+Ldgu
 ibzp3pPie+LS9PvMFN7E305pk/LldxGYLcJC6YK/E85qLaM3zhpK4/d+xpkfDcwDE+B9+soRbFO
 6M7E+3NsOrnfV5PfgFZXhonHpQxVCO4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX1zbw1GNwsWaH
 orVB7CadEnfLGV6rpc+5Vlsd3BpkU918Zlk85/90tdGhO7PsTxUBH4ouS7KWmSQeC/HFpvaYzJo
 8IbVIG9Tte5Qv6FHZIwe45yUH9LzAVxj+YNdDsb+s4wRqyQ7ttLrcOaxmW+xtt2GRV+Y906xyiL
 ygQhDbzF4VvweltC9yLaocpoY31HkXVRWxMAFHzTcVwhihfGuKeSAwuZe9sJcw181AF6TDdA6MT
 UduCRZP19VrFiH4QOceg1jsThzTdaZSZJ4a7pReCpiygbBp64MN+DygUQKywurSFjqom+XCoR2e
 De9HHayo5wHwSzbLxCohWatkpBAy8IQVFATq/9PuWqiOryGwNmEX1PCz8csF6NvUWkhKA0Q7QCA
 1W76BioepQUQfGNb5eU+fveDCFtBuv7DPuHb/MFZ+Po0hufT+1i/Owees0fT11YM7ROVHzGVD3Z
 Ol6NaEakpVyoLDl5a6w==
X-Proofpoint-ORIG-GUID: ocsQgMVTRH8NNgkbQdt8JHuacU-DmhNV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090091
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
---
 target/riscv/tcg/cpu_helper.c                |   8 +-
 tests/tcg/riscv64/system/meson.build         |  10 ++
 tests/tcg/riscv64/test-mstatus-gva-hlv.S     |  91 +++++++++++++++
 tests/tcg/riscv64/test-mstatus-gva-illegal.S | 113 +++++++++++++++++++
 4 files changed, 219 insertions(+), 3 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-mstatus-gva-hlv.S
 create mode 100644 tests/tcg/riscv64/test-mstatus-gva-illegal.S

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 0058080f20..7b8bf0b832 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -2384,10 +2384,12 @@ void riscv_cpu_do_interrupt(CPUState *cs)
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
             mtval2 = env->guest_phys_fault_addr;
 
             /* Trapping to M mode, virt is disabled */
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 41c3a9b318..d63ceb6a06 100644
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


