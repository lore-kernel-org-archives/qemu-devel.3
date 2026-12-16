Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31273606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AB5vaqTK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JFp/6O04
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdd4M-0004hx-7p; Tue, 15 Dec 2026 19:40:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd4H-0004bu-T2
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:40:30 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd4F-0006A1-7u
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:40:29 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGXJL2352579
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 00:40:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=AFfxNNl4WCU
 qtFgn7bJJh45y3iwfLz8OKbKA0pSYDU8=; b=AB5vaqTK1z60vDDpgnJnjSjEBQ+
 6l/X5SX4Ps65O6+TRpJzza5PGC/uTNuyaV7/dEO7582aArbvqfqj1S81LLdc5S+y
 0XNB8ONlI82OFP9zrNg93q9KeCIMVHFYYemlIQrqesu4M5g8gvax4sFvwWuuoTl5
 68kdKLGdUy1AuGufN21ZiFs61UaFxLu+aJtIsQa+T6HgeNC0FTieIZRWoDobwArk
 zNfNLO6NaBsuTn1bxx6114Fl29+5BapQzASEXqJeU7BCTh+Y+apK1KYA9NPq3UMM
 +67H2RIGWXb6hkmD6XHSShGQKeWBsPR9vByiLzjU8wGKn8mkjHrUPNUJ8pw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbpes0mu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 00:40:15 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-5602d358163so14636481cf.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 16:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797381615; x=1797986415; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AFfxNNl4WCUqtFgn7bJJh45y3iwfLz8OKbKA0pSYDU8=;
 b=JFp/6O0425BgvtcdylqBquG2i0aB09399XIcpUP1KyUtjErfimiI61QFGrJdL13Qzd
 1omkdABMGYntcM6nI2Usx+nXIsUREYofieVPKwR/hUQBrAcH+FcfyDZWNrb0Liqt4Hx+
 BatbDA35KB+k/D2BHe5B32eQ5vMT4OfRbB9FXQtBrRjkNDcRCKi6i3xf/fsDhni9/P9b
 nCw9o+exjo0faE4lUhqUV5qqPHZL5K2VO5t64T/i+3cVZGZPp+evDulrc3zXChOfV7DL
 pF4qsacN5+GjChvSRmtus1SU9hJ5LHDbd251g11Xqq5t7ADt6A6hKwEr5xovNOPKY/H4
 Bwtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797381615; x=1797986415;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AFfxNNl4WCUqtFgn7bJJh45y3iwfLz8OKbKA0pSYDU8=;
 b=M7P3AOBaj9w5jyJXqzk7nS8qHWPUzgcsSEQ1mxqRPe/4b0EIvBsuu9UAQZSeyMf7fc
 mhbhUdE3TfD6HqueMgvw7c9nAHCeNSYBmpHcr6W13IDWzS/x/STosFtkbIlpxax6tllj
 VBLvvwAChsq1IGN4ig6X5pV8nxQeRiLOr4j6a5tKY45aS92i0Njd6C56+KTt7W1sblwv
 me4vfio5cM1NDmS8kokWHT4mm1IrxD+uidbC493HVKvYbspGxx6+LemS3bzdFMIQf03e
 PgPSGsMJ/ygPzjPKJWNZSW8BgS7usZkza6/Z1y09dFrnHqoaBy5v6fplZiAgz1Euld/7
 f0OA==
X-Gm-Message-State: AB4q+uHUosoQtga3NQFgiXK4Hwj+kExeMxHAQBjERjcxfwNbbP7P74Ll
 G3j5Q+uqVsmETw8IN1JlylceyqYPuo/gu89OBHeojUJVI7hgFA6zhhwdb8aQp/ud4pXA3T5NWyP
 JlxNoysg0B0Jv5s15b+1pxRce14HHWemFAZeCfVJhE2/z+brJCzKHvcu16K9of+o9Ew==
X-Gm-Gg: AZFdTZflCakq+qzvMkUfYXlpFY97dlwHHQbUX1kw7tl+owsRqMhYRVchmYN18AqNbNG
 uupPzx7QewayZn4kJsdtfTMFZosM9PrG65eFfVGeo6Ue5BSwVoOUOVci1A/JuweIqlxAELZ5c+1
 aFDFJ33rBBSW8WIdpDCXR/LZOp7rX+0GVCXXECthyE8yeXpHY4tTsN5j0M/O9h52DkpTpeSPM1X
 +mPML8JOnnKo4gqyWtcoIJr5dY3zghvMOEVW+R4RuBbRpdRsQYYddrFScceI1FSpnpSWAcm60o/
 lW8NGXISnGufq1wgVJ6Xk/iFb3aV2O63Q5b/6aGvc5Gfnbi7PxaHOSfigJ1RPtl+u5pSrN9wr8t
 HvZm52K3MfjRhMuy2TerbkEU2RPuGicMjYfm9PwijSRfzhku/j4sgfXUD7qJrx0u/o5DqeL82C8
 8KynTZ8QR5dBPl9yRmAVIHtmplcCqlUtf8lFH5dqV4pA==
X-Received: by 2002:a05:622a:1a98:b0:560:2999:ed4c with SMTP id
 d75a77b69052e-5603fe39e75mr8828571cf.15.1797381615002; 
 Tue, 15 Dec 2026 16:40:15 -0800 (PST)
X-Received: by 2002:a05:622a:1a98:b0:560:2999:ed4c with SMTP id
 d75a77b69052e-5603fe39e75mr8828261cf.15.1797381614461; 
 Tue, 15 Dec 2026 16:40:14 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e09dffdsm7151491cf.14.2026.12.15.16.40.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 16:40:13 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v3 11/11] target/riscv: accept zfh and zvfh for fli.h
Date: Tue, 15 Dec 2026 21:39:34 -0300
Message-ID: <20261216003935.8783-12-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
References: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=B+csQ+tM c=1 sm=1 tr=0 ts=6b21ddef cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=JF9118EUAAAA:8 a=Xj61o7I1Ux-rYxCeRoYA:9
 a=kacYvNCVWA4VmyqE58fU:22 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXyCaoYuTcTd7+
 J57SBiUSyiCTkUiGbl7hCq9BpGvue3CPoguw93sbWKFt5oh0ENK4SSXY94MNuXGu7utZR3QCPiA
 n5elvNYRDMTOV+4rTInZMv0cQ+K7KrSlxUuSdne7G+DNGMMNYG0rLGqHcx+9PHT2I0lMcj5/PU4
 +R83Lk0CitParcUjP4/r0aSyw0x9WA1DR2UIkzoJVQ4kjucjsfDmjLz48UC8dEXMB1aVYgYdHlH
 qPTy4TMV8ijjqmf8yjt3RiuUEThB1+RJG2mXBjgNS290P37/z8aqgkkbwa9HmrDDUjQ395Bk6mv
 m5XV9ry/m927EWec8B3D+h58s4upEfXPfoe9Oj7j0Q3EWFspoQrybVv/GUvycBM+EOi8GmsHRjU
 Ee3Rx9J1oqoNFCJvE7F/xmEzQklSK8pCc7iOiqSiHl/z1vrrYyEQEbvb+LEjXxdeN4vraaCpPXw
 mx+sYdlpm/hngGu5xxw==
X-Proofpoint-ORIG-GUID: KwmEhIWm8H1QqalRnfgRWN-8YjvK5ZKz
X-Proofpoint-GUID: KwmEhIWm8H1QqalRnfgRWN-8YjvK5ZKz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX7Wf7+ndd5NBf
 gdjfFLZRvRmax9MkN62uY26UbeafdjZEPIOf3z5vR2INZA0Razn73pkGhl45UM0Y7GU2BbQW7bY
 E+XaWiCSo0+wJDSgb5lszm1ex/jHU7o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0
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

The Unpriv Spec states, for fli.h:

"If the Zfh or Zvfh extension is implemented, FLI.H performs the
analogous operation (...)"

So, in contrast with the rest of Zfa half precision instructions, fli.h
can work with either zfh or zvfh.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4684
Fixes: a47842d16653 ("riscv: Add support for the Zfa extension")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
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


