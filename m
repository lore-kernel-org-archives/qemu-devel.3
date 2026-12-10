Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F6E606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsPv03YE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cUc5Rmdi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbRc0-00084Y-Q9; Wed, 09 Dec 2026 19:02:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbv-00081H-Kn
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:02:12 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbq-0006tL-Iu
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:02:11 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9La9Qu712984
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:02:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=7tz2D7e0ow4
 0HKbS7s4Y5ilghQzCxXR+PgWjrg3JGa8=; b=OsPv03YEzqgyassQpm0DO48IEqQ
 GM0/fQ5dx0B821hbVS7PHZz3XMFU9dLvXJwuBF9EMgcsaNo/Kgb4eER9V/gJDkOR
 VHXQhlGRgd1poLHIS7hPXgCd3yiS0qgCDr4Mj2cVGxhAVeNdOAcv8Ax0OgqKTbZn
 RGHkCqWY7fAbXEvWK8QxgazVpYKIalOyEg90nrBlS8v64Rd/YvAvvrOenDOrcZbw
 xiC0VPT5I7ooy0E07CqDpkhmhz6oJteHDs03qJvTKA0jqrKj4yuuo6SnWpP8ki7m
 Nnuxw4EEaIEKbRisSebMB6YDQppfIub7eRCasnXtLZOFFkidUYIiD4d4okQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf591b3t9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:02:02 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-9211d51dd37so31036736d6.3
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 16:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796860921; x=1797465721; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7tz2D7e0ow40HKbS7s4Y5ilghQzCxXR+PgWjrg3JGa8=;
 b=cUc5Rmdi+ltB1FGWciUFH8E0hHv0h/rsURR4d4SlSvWWSGAqS6vyDSRT+I8eHdWk8X
 L05UjUcQtyavKhJWWskuTDqcmvoXDLpswLjbqGgO4Ona2liRVHowPfdY8uLkZKzz5kVn
 SaQ3W2Hx/BqjASBvzmcTJQvU0hj3Cd5q1iZ2ZG2K1UB/y+cOcCePYJaQjAD2Ndh+jRhp
 Mt8ZO9TIlfW8dehkG1aKSkVKbNmdVg3rkOv9g/MDUcCg8BOBCNehMR+M6qKxV0TvI9k8
 2zCdeGdCWv+qSD90DQPviepgBOZphR7D79caZh5UF8j3DlFgcW9iGWXVoRwrLMPJAzBb
 BTUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796860921; x=1797465721;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7tz2D7e0ow40HKbS7s4Y5ilghQzCxXR+PgWjrg3JGa8=;
 b=tk4ar/ltakuGvdqdBqMkEjSry9EFKJPXlcPxLREbOSCOp3fwN79n8kOVNdLC9Lt+vD
 FqJRfpH1gx3DwxVMsXAMC17l71sABXFyuP8GqJZDKitUQzuzRuh8Kk+kZmnuthhDyNn0
 9Vn5Jw5X3Wvz8Ibn9zhWNHWVwSnx1gMqtti3KpkoaV5/PMXOoMhB2tGKL6GfiznjTWpH
 DdqrkSS0+7I/8ak4nd69BGSsvmNjr71ctR2hMknH9pCO2quEEcEgU521gfo3Xl/ncVtV
 q3BCu807lBeSHcYLkLCtFF3KTs8eLPU5G+bcTEb4u374tJMGSAqWqqDgbH/MVqErBfno
 pmlg==
X-Gm-Message-State: AB4q+uGLq7xVDdhhf5BDykDdTqFizD4i5uRzTI2JvmJSGjOshSwM9XAq
 1DMgmRZMw219cwCexSbhiCk44T2ktoJDSQit0Y2y8pxuD+pnsvg1YOiZL+7LWTb2jWHni9Mu2PT
 x9z0H//8SgWHh13tDNyTwLPQ9yUc9YqBsQVSA1RpVdIB8RZOXkgrtGLk3QNQP1tMlKQ==
X-Gm-Gg: AZFdTZcNbAMcZKGateVb0JH+IHIRwDQL5Uljsu2LcKcOv5Y2St8s9q6ZU8Lvz4mX0bk
 y8w4Bp5zHBj8dZqJ7/JZttllNEfOnUMaVTkqXXSJjXHpY6b1xGmUCbKqvG2HO+M0kEQ+ZXHLdE6
 BpElmkJYKvqDStYogzgX6imQANo5I0/dQPGwiWCkMouVj5Qy4YgYq890lhd3yl+2WKIsDTwYuqq
 40FsC+eXmWzUU7i6xUXVXt4PBFBOLmxr52JBge0ad7aWhSaReZ3HoRRfNSylzwIK7/9QluqnNuJ
 7AvPMTXVBNUMF7LyuZjyJjWZRP28SoVpAxVBu3W0RNs7j8kOrYal7yrNwtyTyrmVafzVwWQIaqZ
 aV2YDJavks57B9La4JwsOuBRr1w4Z6PtZNSms1iFSBUZEYSVHfs9py9/rZNM3hOHW/Ug/pt4pgJ
 QdvwYtkii+qGQ=
X-Received: by 2002:a05:6214:5291:b0:91f:2374:d001 with SMTP id
 6a1803df08f44-923c36e8f00mr71156376d6.25.1796860921170; 
 Wed, 09 Dec 2026 16:02:01 -0800 (PST)
X-Received: by 2002:a05:6214:5291:b0:91f:2374:d001 with SMTP id
 6a1803df08f44-923c36e8f00mr71155646d6.25.1796860920335; 
 Wed, 09 Dec 2026 16:02:00 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c3027d55sm29238246d6.5.2026.12.09.16.01.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 16:01:59 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 11/12] target/riscv/tcg: check HENVCFG_(ADUE|PBMTE) for HLV
 and friends
Date: Wed,  9 Dec 2026 21:01:17 -0300
Message-ID: <20261210000118.1212-12-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 8V8lvHmgI8WmMIF8s38ZA61kauO734hh
X-Proofpoint-ORIG-GUID: 8V8lvHmgI8WmMIF8s38ZA61kauO734hh
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b19ebfa cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=-e9U1nnUNZ2kS_uxPggA:9 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX7AcQu/Fwl1p/
 eSl6VvmhtxMo1SyxPbCRdF1fM0Mrm/HN2ijKO4rVHdM4lrtWtfcBbd8PxooLDLNdJPTWzbRcYIm
 TM+KyJjGKl8N9m3IvqN1uxsrfZIZK0I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX+SDcy+1Hmd2z
 4qs7OXb9xR2rPWwywPWwoFNXFXKFK09rcOY76yzNY+Z+iAnmKOIO15nZZbIuAnjHVxLMFpuGari
 zWVD/38GIRt/zc3XujDcLZDoJ5dRcCG5p+x7yfqtXA+2XMuGT/WYt0S9wTgNXQhyvUfS9qWcBM8
 7qmREyiFtfLUOGgFKcqsziQnmjY4byOqVQxsOdU5E67+DKmY2IKF0KWhqxhaNvZPbHEGSSsLaWX
 Wgdd5o/vFC135ZGwFSRrGEIvaO1Dacpz90t0LxWnwOYfKOmM3ntlVer63JvVGCO3jykhfT9N8d7
 NMEOvC5/y+/JPh0Gx5UAf4itJN925/+Kxh3wx+67Z9Mdurn5u0VzOTAjl/2Ld8jU6kYXCEkEBr2
 59UHhxgUtdwpOimue67Zy5vngrszkPr9mmWyxd7tjtf6vwz8Z7DlRrC1UA/eMlDq4dph4dh9b2G
 qc3/AYM4Wbh/i5QFzdQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090091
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
index ab785e38bf..61423c6e49 100644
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
index eca2d0811f..d3cc919e3d 100644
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


