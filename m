Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD86B606A32E
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FAdog014;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nt/1f+N/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd8wR-0003x4-LN; Mon, 14 Dec 2026 11:30:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8wA-0003gY-1Y
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:30:08 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8w6-0006Qq-Qv
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:30:04 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGArTV701534
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 16:30:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=6OER6fohvrp
 RdnXccyuE9eE6B2mQnDO+zSAJudpRhVY=; b=FAdog014cfAsNy6O7Z5JwsjcCF2
 mJY/83oXGykhbr9JqJuyxR6JWgmLMepcFH1UWV4YHri0FHkVK7K03wmlBF72lkMt
 ZyGFA69xfKPglrwr1oRQlph+vB2k1Xxr+QbixPvgGuj0mAczQsj32TPRwma3rqFz
 3aP6LQJ0+F/gEzD3jFLBUX3rOmtXRGYhsd3Cq/lgAtz6c/fFUhS2sfWmBA2stO0h
 aL7uZ8zoD8hjfWxf4xxW+BuJSp0fOLmvGt0i7vwzCMjI1pTOSzys3L3mJLP6ydj3
 foS7GJXk5PA3KxLOwHknfPR86FtE9q8Ki2lhU0BYyISH/xJRLt7u16q2lqA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2htxm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 16:30:00 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9308eafb465so894774885a.2
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 08:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797265800; x=1797870600; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6OER6fohvrpRdnXccyuE9eE6B2mQnDO+zSAJudpRhVY=;
 b=Nt/1f+N/hzeCBpEv/X9nRceIszkWojry/Ro3MxF4zSPWVJ1GIEF9JmcZQoeyjVl/Jq
 RAIZff8n5Y2xTx161+S9BIjbXVNhubT6f7r1Su4DJGz+ikT8x5CT80rFvrRTrb0cwMKb
 qs43ptfXkCjw/flEj1G8Hsz+jRFraF+MzFAP80p2G0mT8hC4yPXdZHfwiL3le3ReNcJb
 RCWowm9AeDkciAgEeSZ5loXJJar6KozC6NQQ0uaCC58VIU1N4kXFiWU/5U8bYpjF5SiQ
 vVcX7aetlwRzMgXczR0/J68QwP3v/OVJMtrWnboHCVqfWQY7Fke4gg7yob4n7w3Czl1A
 SSCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265800; x=1797870600;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6OER6fohvrpRdnXccyuE9eE6B2mQnDO+zSAJudpRhVY=;
 b=047xUuUbsaG9LCRydlXutkPPIL1+4i5cVoiGg3vxMX121Wcx1/FqBEz3wyZETxiBWb
 +pFPx7ZWic7TZ8+LxwnaQr+TF+aBoERCYZkwAkIAjW/M5ycSvCqzJbi/NztV1lL/mhzP
 RT4ar3ikJiBtaDo+pH5jNYkuCfXk7AXQss0mHLWjfvH7NiswXYcIb+42Et7NuWFg5xzB
 4C4zm+lHeEygvrgzj6jXINhry/pBZ6XMY+Jb2cGzPSzllCLY7rbyHAzPFRwNgOHaP98Q
 WbxCWV5DxDp6nHcgb+UY1luPnIdg9DZiu7aSLFG/54tlyQlyqHtxThqfTGaubpX5UhAA
 KzzA==
X-Gm-Message-State: APuU4Z/XxED1T8bkTQykQeg66yF+F0pSfnvhUXsZM8xlfL34nDVnMdGs
 kejRx6xJEJGIaLuazB+JYz7pBPaDwOy7YibDf9Eq4dUwmHXNyX6D+CX7T2SBJud18mX+tP9NY/1
 9R8bgxoLVby0bBp/Bz0VyZxdmOTsm4R7Dfx4vFMAD2jEwiXATV4/qPJCv+NvM5ZkEMA==
X-Gm-Gg: AZFdTZcCokac7jfr7OW1wl/VONLdEgfdz9LPaWTXR2Y6UqbvcMRzF3jVf1Rup8JuCxP
 Ta7qLXuGrXf0i6XR/j4Q2MCexpAzJ7Gk5U8va2CqilOD4Q/EOSuzpSOE9Jw/eTKedZ14QDb/Hfi
 4Chqz4hUcjYcmDvo4bz0M/0eI//miXVUglfHzJwmoG5P2iF/qu8dm/oWgIRqmAdvRtGx4zh3GXg
 srSioyHZaBhUOrM7ajBmkbylX+Xzu5Ls95vjA4nDLNKXP0UB9eHrcDH1BqTPgDOUjVTQjUsT5FN
 mNwJ8lIp1cMb7KIwg0LT0ihFHjkEw8xGmnwo+uAZRyoCGYtbGWCT6qKueh35zcz7/YF5gVF3dAX
 4nWU7fXRtUWNPjwuM0TObRC5BZYQ9I22vugWIW9de+YX8LtejBHgFlyRn4jBqMWadwjz6qujY9h
 av8f/uCdpZvzzTow9qwc5JUbkJmDYEHqkEiAw1+66X5w==
X-Received: by 2002:a05:620a:3710:b0:94a:d268:9d76 with SMTP id
 af79cd13be357-94b003ad111mr1432755485a.68.1797265799560; 
 Mon, 14 Dec 2026 08:29:59 -0800 (PST)
X-Received: by 2002:a05:620a:3710:b0:94a:d268:9d76 with SMTP id
 af79cd13be357-94b003ad111mr1432748885a.68.1797265798869; 
 Mon, 14 Dec 2026 08:29:58 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94c229b3a5csm439303785a.6.2026.12.14.08.29.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:29:57 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v2 11/11] target/riscv: accept zfh and zvfh for fli.h
Date: Mon, 14 Dec 2026 13:29:23 -0300
Message-ID: <20261214162923.3653-12-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
References: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b201988 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=Xj61o7I1Ux-rYxCeRoYA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: YmRetiC95qWcQSheDvIDrf5xfKavPruy
X-Proofpoint-GUID: YmRetiC95qWcQSheDvIDrf5xfKavPruy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX8+Bp6mM5zPrc
 HZfl9JkkBi8HI/nlvSphmkVQkLJfJV32cGYuQv9l2Cqjupirt0RAdKfMok3GOpPC+Gow34GSVVG
 vs28SSAZ/zGzPy4lq1vU8So04T2EDQrBV5aX/pb4NiCNjsAvi/5oligx3cFJ44gPiBA+WZXybwI
 1YePhkZfoLnayxWOJ0nXTIvPeT99s2VmzUAY0gAB6QlXT1EpszuotYQhG+N1D1HWeZusAStTE7D
 s0V9yUdIcVDygl20wKAwYnZFazPrN08IBDVY8ZOXXZvLlTx92d9wj9fl3YMvq92JBHV0A+y35x0
 V17Ex2eKyqkdkfy9O0FPVdAt1RhQ3+mGPfURszyS/x2Bq7JLPVZGLNWgtKBnmJ+Zfjo2NHYR2Ay
 L60f37HEsemYsACswSkqb+LDXYEB7nwyoexLBaisq7tANybkVvT8AIQ8KyAigVD2/OmB7/QVCoa
 myxlfKyFaGecwkL7ToA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX1pT38v/vnzjZ
 7tIkJx0mR7XB1Dybn1Cznk4T7yvQbmnLOzWthM90C6g2uM6wPCODS8GUhSqgXrqOcbcfc/BYhy9
 8Xa7T+L99dQzBBW7OdRIstPpeDarqCw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140065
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

The Unpriv Spec states, for fli.h:

"If the Zfh or Zvfh extension is implemented, FLI.H performs the
analogous operation (...)"

So, in contrast with the rest of Zfa half precision instructions, fli.h
can work with either zfh or zvfh.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4684
Fixes: a47842d16653 ("riscv: Add support for the Zfa extension")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/insn_trans/trans_rvzfa.c.inc |  6 +-
 tests/tcg/riscv64/system/meson.build          |  5 ++
 tests/tcg/riscv64/test-fli.S                  | 89 +++++++++++++++++++
 3 files changed, 99 insertions(+), 1 deletion(-)
 create mode 100644 tests/tcg/riscv64/test-fli.S

diff --git a/target/riscv/tcg/insn_trans/trans_rvzfa.c.inc b/target/riscv/tcg/insn_trans/trans_rvzfa.c.inc
index fd7e2daebf..dd66055ad4 100644
--- a/target/riscv/tcg/insn_trans/trans_rvzfa.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvzfa.c.inc
@@ -131,7 +131,11 @@ static bool trans_fli_h(DisasContext *ctx, arg_fli_h *a)
 {
     REQUIRE_FPU;
     REQUIRE_ZFA(ctx);
-    REQUIRE_ZFH(ctx);
+
+    /* For fli.h we can make it do with either zfh or zvfh.  */
+    if (!ctx->cfg_ptr->ext_zfh && !ctx->cfg_ptr->ext_zvfh) {
+        return false;
+    }
 
     /* Values below are NaN-boxed to avoid a gen_nanbox_h(). */
     static const uint64_t fli_h_table[] = {
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 4570708af4..00f7aa486c 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -221,6 +221,11 @@ tests += {
     'cflags': cflags + ['-march=rv64gcvh'],
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-fli.S': {
+    'cflags': cflags + ['-march=rv64gc_zicsr_zfhmin'],
+    'qemu_args': ['-cpu', 'rv64,v=true,zfa=true,zvfh=true,zfh=false', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-fli.S b/tests/tcg/riscv64/test-fli.S
new file mode 100644
index 0000000000..b362c7da98
--- /dev/null
+++ b/tests/tcg/riscv64/test-fli.S
@@ -0,0 +1,89 @@
+/*
+ * fli.h with Zfa and Zvfh but not Zfh. zfa.adoc: "If the Zfh or
+ * Zvfh extension is implemented, FLI.H performs the analogous
+ * operation" (fli.h is listed under Zfa for Zfh or Zvfh).
+ *
+ * Exit codes:
+ *  1 = fli.h raised illegal instruction
+ *  2 = fli.h wrote the wrong value
+ *  0 = success
+ *
+ * Adapted from the attached testcase in:
+ * https://gitlab.com/qemu-project/qemu/-/work_items/4684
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
+	/* mstatus.FS = Initial */
+	li	t0, 0x2000
+	csrs	mstatus, t0
+
+	li	a5, 0
+
+	/* fli.h fa0, 1.0 (rs1 = 16 selects 1.0) */
+	.insn r 0x53, 0, 0x7a, f10, x16, x1
+
+	/* Zfhmin */
+	fmv.x.h a0, fa0
+
+	/* binary16 1.0 */
+	li a1, 0x3c00
+	mv a2, a5
+
+	bnez a2, 1f
+
+	beq a0, a1, 1f
+
+	li a2, 2
+
+1:	slli a0, a2, 16
+	li t2, 0x5555
+	beqz a2, 2f
+	li t2, 0x3333
+
+2:	or a0, a0, t2
+	li t1, 0x100000
+	sw a0, 0(t1)
+
+	j	_exit
+
+trap:
+	/* Record the trap and skip the instruction.  */
+	li a5, 1
+	csrr t1, mepc
+	addi t1, t1, 4
+	csrw mepc, t1
+	mret
+
+/*
+ * Exit code must be in a0 but the original testcase wrote it in
+ * a2. Copy it beforehand.
+ */
+_exit:
+	mv	a0, a2
+	lla	a1, semiargs
+	li	t0, 0x20026	# ADP_Stopped_ApplicationExit
+	sd	t0, 0(a1)
+	sd	a0, 8(a1)
+	li	a0, 0x20	# TARGET_SYS_EXIT_EXTENDED
+
+	# Semihosting call sequence
+.balign	16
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


