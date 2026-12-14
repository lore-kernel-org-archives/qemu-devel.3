Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C90606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J+gGLHJz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J94rPGz8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd8vq-0003LS-KU; Mon, 14 Dec 2026 11:29:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8vo-0003KJ-Gx
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:29:44 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8vm-0006KI-Fe
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:29:44 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGAmeu2657732
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 16:29:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=PLbRHaYJK7X
 8XhlTaKwhJPffBqzd2WbOUBg9XUX5lI4=; b=J+gGLHJzdzHdyjXIIaixn3z68ty
 hzlkaD9EEC8vZwVR9XtumNqw7yFgq82HQHIuHoucgu8xyRTnGzrgFS1FaAi5DwaZ
 lYV/kIML2cQ62/qEjqXYQpObr0KY7NsNn608gR8jSfI9HUW06SUqr5pBxaJ+oO4L
 S3lorkQPcTpYpN5/fAWZydCErLUySLb1TWE9fj9MTmWyM4j1WYlFSsKD86OhiSZu
 FIO01YGk4rBu4KghfqD9BiRN0hv/veHC3PwLo4DGD+OJhFlqaDi/x9zz8BW6ohze
 fCRyrEnYphs3aRfVj8kejMX7zqjYWtHCBV5mOYkRVEOBvClo9vap99kGFHg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw20nm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 16:29:41 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f5844e383so607059485a.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 08:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797265780; x=1797870580; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PLbRHaYJK7X8XhlTaKwhJPffBqzd2WbOUBg9XUX5lI4=;
 b=J94rPGz8I+Y8qZTfTuKJYDrGMzAO2CUMkkAwF4u10h9d/CHclSDxIa5/jAkaFUGfjT
 rjQVQS/gJM82Tw0eZMmqxzGK1CKl37xzTUhW6velK0HRe+TFIMtZP2urK9TJgSmqleaC
 Jkp2SSWKmH5hws8rRIkbYAz3Qc3MZvwH6UZ52RhntGDB3/5OyvRZbXz9ZYfEjNJ8uy7O
 MfhiakocskMm3sfwrd5+hSkmOtML9WkqHbrT++V0owCT2jYd2pR0dEyMAoEefXqE9zhn
 s4TNlNZ/z8nrhGTanJVXDiykowqjfOAMUuoeSkYweRO9zF2mCmNR1ZYGpJED4HLoifpW
 raWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265780; x=1797870580;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PLbRHaYJK7X8XhlTaKwhJPffBqzd2WbOUBg9XUX5lI4=;
 b=AB1b2fmWGp2pkYry5ATTKGx+ko7QD15rEhkA910uDLL/R64uIcQ2wsJxQUguTtyN8k
 z6upsc/kiY61acdXQkkeKOXMDKQUbjZgIMuM/kDvcxVXWCfltASpfoK8xi2alPIi5gKJ
 yTJdx0KcFpS82xhmLrIoevCBzUKuG3XOQZum5nkFIUVNlPtd3nydtcDS18Nc8js+phVc
 69AwprLo+ats176YjOeNoznHS3AkDbR5JYprC1UQM59INnrQCaOz1bP8pNjwKTkk0i9R
 +OiK0JCYYcgCTerm4dCi1Kv9aTP3/Nu4FQNds/UOu48Pusz9hZXCuV2dIxtR3lhu1LsW
 NcZQ==
X-Gm-Message-State: APuU4Z+3JDzoBNhiuBjsxULjnYeAUbnQL2/T3YN1Lo7/TNeXD50LuyHe
 oQvXf0FiDmxayshgbZiAfqc3NL+k1SfyjRUixxczte91PPmWgeB5pKRCq2cByQ9C99D3BDvMCW6
 FEQZUjRIpdkfwQ/pozhvUGDBknVsImosXWieH1fjC7DUER1OIv1b003cYXU2sFyHjHg==
X-Gm-Gg: AZFdTZe9ARk68/SsYmwwbKZI43LIyCipCAc5H8YkkwR54aythWnd0cYUUK/4ypmsd+A
 fP5lJeaxsw7u1ZgmTpR+y1MsS8AuU7gUVPwSbAq6dYypG0UtFvpKVe+gWrkIL/tdnEL3QCKDDvZ
 0shVfsyAVUyW5slfGgQEz4ZA1Mv0/o8cvxVfXH0lwErDlOyL/ZWzLebNy3HcWvwFvjMIwkrqUJH
 twy/B8hFGGf/xtgoKnEv3YTCzjsigVIc9gVKNnlEFTlrUxrJcU5b9srL71Yuv9LqGZJIQQQs1X/
 DciZ6xYj5Od03OHHH1ujSXH6Nn0l3bnBMGLCSPEwtEcpbI7xLJACgliRJeqYKkXpe6JJFJgdtmh
 cX14kSVLrXIeNx/hp4Clp+NByonEgXPww6DwhJ+fzeGSiC6CFuiYTkJSZTlT8s3z+j/8tYMEvXG
 Qv/XqMdH/pe5Fb4H6Xjrxq6kqfciKS86S64YLf5S5wxQ==
X-Received: by 2002:a05:620a:4506:b0:94c:9121:b31b with SMTP id
 af79cd13be357-94c9121b4c0mr861414485a.43.1797265779861; 
 Mon, 14 Dec 2026 08:29:39 -0800 (PST)
X-Received: by 2002:a05:620a:4506:b0:94c:9121:b31b with SMTP id
 af79cd13be357-94c9121b4c0mr861404585a.43.1797265778892; 
 Mon, 14 Dec 2026 08:29:38 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94c229b3a5csm439303785a.6.2026.12.14.08.29.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:29:38 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v2 04/11] target/riscv/tcg/pmp.c: mask WARL zero bits in
 pmpaddr_csr_write()
Date: Mon, 14 Dec 2026 13:29:16 -0300
Message-ID: <20261214162923.3653-5-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
References: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: n8gMdDR27fFKRJQbDC7daKnoOB5WaNzd
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b201975 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=FRSEYCzRAAAA:8 a=jS83-VrMI4d8RT_UKe8A:9
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-ORIG-GUID: n8gMdDR27fFKRJQbDC7daKnoOB5WaNzd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX8hfeZsenKRSS
 ACr16lHjd3IqzlEhG7kB7hNCPpPE4SMqmyLR7+N9k2OG5+8qAaCvlmVw5jyd4yurLN6VF0hreDD
 cg9aJ/WI83S7IbNaRVY2w9jdh6BvxlDLt0zBN0lBoVL066u928qNk9UX+hyhebgMGkh69RxhxQp
 0Gv2PwfQNBauEut+aWoed5aNOY0JfVjCvmefOOFPv8QT6A1L5Ib9PM5r/3lZ4uXbJpxS1b5k/AQ
 mITE7bnx9WbBzuQu0T7MYu+rkJDSiN7v2fjLsJoNXh+ALO6iOqthCv8sIovUhVEcWTYTZKwYw8C
 EN8lJA2cfwgWFfUh+aKWepPWKMB5Oa1tEEDXNyPHx7HFbVu9Tshb8WCelQvE5OFS4F5UXHWlUH8
 1Iyyz253+RVKpdFFXKIxbm8ZkswKOAOKujN8EgW4BmQQHsYozH1hdPjHgM3JIsLBpexNXN+1/NG
 4AAlp1RTI/uxUTmxdmQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX22wXnxJEcMJ9
 aX/kF4N3dFdKA4i1KCA/SL7uDPkZHMfhO93TuPeSdO7MtsK2XMsn0I78877n9plR1+SiHtKoFZJ
 ZaHMXlitiywxXM5dcI2WnVi5PX3SxZ4=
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

We're not ignoring the WARL zero bits 63:54 from PMPADDR registers.
Filter them out right at the start of the function to avoid using these
bits in the address calculation algorithm later on.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4965
Fixes: 65c5b75c38b3 ("RISC-V Physical Memory Protection")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
---
 target/riscv/tcg/pmp.c                    | 15 +++++
 tests/tcg/riscv64/system/meson.build      |  5 ++
 tests/tcg/riscv64/test-pmpaddr-reserved.S | 72 +++++++++++++++++++++++
 3 files changed, 92 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-pmpaddr-reserved.S

diff --git a/target/riscv/tcg/pmp.c b/target/riscv/tcg/pmp.c
index cdcdea64d8..79332e5503 100644
--- a/target/riscv/tcg/pmp.c
+++ b/target/riscv/tcg/pmp.c
@@ -603,6 +603,21 @@ void pmpaddr_csr_write(CPURISCVState *env, uint32_t addr_index,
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


