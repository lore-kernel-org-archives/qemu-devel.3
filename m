Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC04D606A325
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fuiz6v2W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AiU4H3ZM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbRbX-0007s3-VC; Wed, 09 Dec 2026 19:01:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbS-0007rJ-U3
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:01:43 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbQ-0003kw-LK
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:01:42 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9IlxcA2019487
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:01:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=Ov8rKHR6SmZ
 twbUGMrMYHghJNhIQrQ85fPphBx2Cozs=; b=fuiz6v2WzAaplMn/N49NqI28mQd
 UPUcjofNtORHd+gS2UUE/TSV/zUmrO4jyFWjozdOerwZtsHC9iE3RCSfY8YXLtvZ
 V6nPCbUAYK6adn7qj6dkX6hDzV4Ahjf7tW4Hz0LwRtWrXu0whRPjLae/WqPO3F/K
 g4nq2l/Ve6f3zs6vEnBwnCxcxcj/gPDPpRYiEjHnNol0qlDbdq1J3JhCCQ7AMGrW
 cR27jpCir3NEZL2GxgCAryqcyi3i1CnJY47scjMvG6Z4Rf4eQrTKZeXH/Zc5Rk/i
 t83VJQimts7/vTRSolcq3Vco7uHrWh9rhFw59CULBsWd0jYk5sGFGav3dRw==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pnad06-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:01:37 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-92135a58c91so39924426d6.1
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 16:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796860897; x=1797465697; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ov8rKHR6SmZtwbUGMrMYHghJNhIQrQ85fPphBx2Cozs=;
 b=AiU4H3ZM2XStwv/Yn1s/1KR33ZxAYjjdET7uvjY8zF2VsaIrZ0siilVPnf/+mZ4U7x
 +u6rosnlfsdGMfVB8qIoRXGsHMK9VhbjA4EaLhgkL+9Rq9F0rW4bBw0ICzIqks61uR+L
 n+FSE4cYMS6Mug9ZnvaXhdQqeKOtcGcgsKkVQh/7O8DALYYUk49a3OPj9sUo2qJATc6h
 HOM7kT80LbOqcZzgmaHq39BQQ3T/k2ZUfK3rGPpMwzDJGUsu15pNnjANmpnEf8+4V1BV
 ATtTyAOuGmbVEbR4tDBnx5K1z2iL0crmPscALTq7IrQpzn96FMbU0hxuh4teUqtwPCf3
 erZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796860897; x=1797465697;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ov8rKHR6SmZtwbUGMrMYHghJNhIQrQ85fPphBx2Cozs=;
 b=YZQ597mEUDmHOXrbkosodPPxhVfIAQeN5jDiimeN9I8MrREaqhcRA9zyvgHg4nBmB1
 jkgy4HCyo8o2ik0E56jWeaUAJqf+Eioqs1saP0dC5IPs9RxcCerhU/N2AEPmqjXlva9D
 LvfeWnk9Dvh6phzI2BVKZfgYGHkLPXOtdKNBCOSuv1jbmHdrnOtitclcsCS5C3EJliwt
 Y1k+Wm7sCmqEH8Om7tQQrx0sT4FznDIwT9/s5gU9DjYY0tMDhZpcMlsEHwAgq2K74xjx
 tJT9L7/Vt89mEaMHhpgtDjmlklxyEgqn5wpwad8dh/rVKzHjKHdLzfQ5+5urmgQd6v2E
 yslA==
X-Gm-Message-State: AB4q+uGTsJ+0FSRzSiF6b+86CvW07Dv2sRMpDudBTJvAN9+uxN1Iz3Z/
 gpurrd9Cocpn56ZwjK5gt7YJtA2/pUM7wplrhhJUY5JtERVMJYfSnu704mC1t0AQaPcnAG9a+gl
 vjVThf+Y88lFhWgT8zB0q2zcbDVPfA8IMJzk0i63ecaxglGtyDh0aOMlzKc5yC5c2zw==
X-Gm-Gg: AZFdTZdJDzT0rzSIvWsE70OYpvjlkBHMQlFoyahRdvKoAz8d7xKPQBGJIPqA/eHBggV
 RDg27O8eO5NufdSZx6oJj/1Ft1zBkORdz1oe2vWKi+XjPNswpmbiDtLDfyW0opiPWz4Hd78J7o4
 Cda+7e5233aq4n2L7mnmEhuQHUYC69uhCi0Zn8CNNYbf2X3tEM5RkVo6JmsFBzdQxifxvSitrlX
 g09saPtYQerLiW3LmSKLjy9x9A5QSarZYHv/w4dIHGv9ifGGBlI1cxh6mCVdeH4Nq+cs5+ipH3G
 Y5LtUg2XxgRVbcOve6gDINUt0e2vLHzwHXxJcuwKc8/bfMR2v9/z+TwSa0qsWk4tvL88iwxLhw/
 UWHoHkRMTHxBCjJ5bAEQTYWu3OxUotRBWju9AaRumZrlojIzw+pWdoqSFHS7tOk6rk//stM50Hf
 VlZnyhLDaORlc=
X-Received: by 2002:a05:6214:5281:b0:921:dd0b:1c with SMTP id
 6a1803df08f44-923c36c1c3bmr68351436d6.36.1796860896499; 
 Wed, 09 Dec 2026 16:01:36 -0800 (PST)
X-Received: by 2002:a05:6214:5281:b0:921:dd0b:1c with SMTP id
 6a1803df08f44-923c36c1c3bmr68350956d6.36.1796860895973; 
 Wed, 09 Dec 2026 16:01:35 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c3027d55sm29238246d6.5.2026.12.09.16.01.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 16:01:34 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 04/12] target/riscv/tcg/pmp.c: mask WARL zero bits in
 pmpaddr_csr_write()
Date: Wed,  9 Dec 2026 21:01:10 -0300
Message-ID: <20261210000118.1212-5-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 3stwCWMDtpaFAr-k0SaWSaIHugdpu-8A
X-Proofpoint-ORIG-GUID: 3stwCWMDtpaFAr-k0SaWSaIHugdpu-8A
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b19ebe1 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=jS83-VrMI4d8RT_UKe8A:9 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfXyqM2gyJAEWz6
 GJznzYMdxB1ZTV6KUZ8vo6Dh8gdV4exEam5GEAN1KMQeTF8s6prHw3Kh98bsGyZvoTEa5Bojsq8
 gqrxmFaLQjFUhlhKwLntIao9orT/xDU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX2C2CyPY+4hcj
 yU5LAMCFslrWnmkEyCtoQyKVslD2piqNbG1ifegJ55uTvc5/daXyCr6eTYSCyVGpoXLBJkNyokg
 r+S8RWzqZ7HguweOYqCwNghv5s8zOi4iKj1Oz9f/UcT4pwV+3auLIT/IpWgVeH2zfh2QCnTxEU1
 6U6LdoK4O5sHTEzazEdWnSWp1ifRaYhPKRa9c25AwaPizKAmSDx6H601hi0XJMvsPEZEBRfzyok
 H0wys5nXwoOdxWI5armUulSduG0p916cCZj8DXN7Un9ydM5MkULNfGS46I0jsVLEPsDYv6OpUmo
 x5jQ/0rzI5Z7CYdaqRQUrQxOgOlCUYDZK1wQHrVPB7eoSNbY+jnFG3SkfAAyo7Mx0JtB460YvH8
 RWmH+49Lh7chlVzwgVuzLjQYftXeHIjImVCpHxfP5Eyt+a3L443Bkvd32KLyBM9oa4VXl8AcRYm
 AsN5bUVM8+b99uTR69w==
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

We're not ignoring the WARL zero bits 63:54 from PMPADDR registers.
Filter them out right at the start of the function to avoid using these
bits in the address calculation algorithm later on.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4965
Fixes: 65c5b75c38b3 ("RISC-V Physical Memory Protection")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/pmp.c                    | 18 +++++-
 tests/tcg/riscv64/system/meson.build      |  5 ++
 tests/tcg/riscv64/test-pmpaddr-reserved.S | 72 +++++++++++++++++++++++
 3 files changed, 94 insertions(+), 1 deletion(-)
 create mode 100644 tests/tcg/riscv64/test-pmpaddr-reserved.S

diff --git a/target/riscv/tcg/pmp.c b/target/riscv/tcg/pmp.c
index cdcdea64d8..b41ba9cc35 100644
--- a/target/riscv/tcg/pmp.c
+++ b/target/riscv/tcg/pmp.c
@@ -599,10 +599,26 @@ target_ulong pmpcfg_csr_read(CPURISCVState *env, uint32_t reg_index)
 void pmpaddr_csr_write(CPURISCVState *env, uint32_t addr_index,
                        target_ulong val)
 {
-    trace_pmpaddr_csr_write(env->mhartid, addr_index, val);
     bool is_next_cfg_tor = false;
     uint8_t pmp_regions = riscv_cpu_cfg(env)->pmp_regions;
 
+     /*
+      * For RV64, bits 54-63 of the address registers
+      * PMPAADDR(0-63) is a WARL zero field (priv spec,
+      * section "Physical Memory Protection CSRs").
+      *
+      * Similar to what we're doing in pmpaddr_csr_read() we need to
+      * check for TARGET_RISCV64 to avoid compiler warnings with
+      * the target_ulong 'val' being a 32 bit variable.
+      */
+#ifdef TARGET_RISCV64
+    if (riscv_cpu_mxl(env) == MXL_RV64) {
+        val &= PMPADDR_RV64_RWMASK;
+    }
+#endif
+
+    trace_pmpaddr_csr_write(env->mhartid, addr_index, val);
+
     if (addr_index < pmp_regions) {
         if (env->pmp_state.pmp[addr_index].addr_reg == val) {
             /* no change */
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 44b6994281..3eec2cc6d0 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -186,6 +186,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-pmpaddr-reserved.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-pmpaddr-reserved.S b/tests/tcg/riscv64/test-pmpaddr-reserved.S
new file mode 100644
index 0000000000..d71ec95f4d
--- /dev/null
+++ b/tests/tcg/riscv64/test-pmpaddr-reserved.S
@@ -0,0 +1,72 @@
+/*
+ * Test if reserved pmpaddr bits are zero on read and write.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, trap
+	csrw	mtvec, t0
+
+	la	x8, dpage
+
+        /* A=TOR, RWX */
+	li	t0, 0x0f
+	csrw	pmpcfg0, t0
+	srli	x9, x8, 2
+
+	/* Reserved bits [63:54].  */
+	li	t0, 0xffc0000000000000
+	or	x9, x9, t0
+	csrw	pmpaddr0, x9
+
+	csrr	t1, pmpaddr0
+	and	t1, t1, t0
+	bnez	t1, _fail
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
+	.p2align 12
+dpage:
+	.fill 4096, 1, 0x5a
-- 
2.43.0


