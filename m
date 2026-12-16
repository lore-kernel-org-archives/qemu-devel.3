Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1225606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E43F4af4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V3/Wr0eq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdd4G-0004YR-Ez; Tue, 15 Dec 2026 19:40:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd45-0004WM-Dm
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:40:18 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd43-0005yo-8l
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:40:17 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGgfX1982848
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 00:40:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=Zj6+Lvp+jSA
 zOPGIvhOlqfMBWXJi+SmFZ+X1KuP6REs=; b=E43F4af4N/tKcKhTDRHjSUPNpfz
 brAk6/UAWa7xWeZklUIEFQSKSn7l9Y2zcaiRzuiYKTGx/Ss3qYi3iYX49nlLpbSq
 cWhp4kKIUKZqbmvauQIbon3itRJHcoANn8DmXTKCN51CpPwzr6LoswXUVW9pI8Gj
 //OvkkHQdpP9HgtHmvl6DX533tB7dlJvyPdSvci+l4nWDBn5zyDvI81Vig28yIuj
 MqQdboyZwgsxh9O1ZDZvHMgtWOvyBVdIMLfP8cT5nwxlAN4T5sYVL7TUmniqi8Pj
 o6VOKUw/cmYOV/DvN1B/4K/WIVFBa7Kw2pHqPjpSEMNaCvu0/Xp9dnLw9xQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0cgwn-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 00:40:13 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-923d5f78210so27444386d6.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 16:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797381613; x=1797986413; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Zj6+Lvp+jSAzOPGIvhOlqfMBWXJi+SmFZ+X1KuP6REs=;
 b=V3/Wr0eq+JV6AudFdfryiydJbPOeIMzamz7L93otb+OUm2GnSpkOTHssN9IA2ktSlU
 ti2sKKgNDz6yZ0u1nmePCtTx/CfWGeLNHLre/fOw4384z7HFcSKFHI216hXAqYrwFAXd
 vdU8EtbZlPilY1rScNJxJzQx9HZxhbKgTez5hZsuVAuGNdFf/C+Y7EvIVCWty8aRCv8p
 DBiwm1PD9THi1OYTCQbbXXlcztpZBtDOZwnYzGrdLuAYPc2uB0pD/44aTzz2v6lcbYPH
 kjQIyvOtuy5+FgbupN1IJKsPuFJhoivuPPw56RJACXb65HQmLWneePo8coRKW+TF3HHJ
 1mBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797381613; x=1797986413;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Zj6+Lvp+jSAzOPGIvhOlqfMBWXJi+SmFZ+X1KuP6REs=;
 b=T/oOwDihwY9t1nE2vyfTg4GXExtK+9gaD0j2HPEIXLbKfp9yYT4FJcWlDdhA80LbgS
 vd0CKMptIrCFXt8dluqDcptPZF6VRSMqojp2s0pjLgOkMSAYkB9SWZpF15hecoaE0Fbf
 dS64NuaOWQ4Bb+cdNl7SYIY8Oc5Zc4L+9VeVUepvDHLuNzn5n1oeVn44g+sUTI+OlZkG
 xbKrS/6642kGCnJJMDNX6nSzqrHr8Qcc5tEQURvx74An455UDoUQeTNBoxLnCnlGa8oG
 6rqiJFpXK/TT8Gc/DPE1hovOKsKgLAyM2OW/siRtq74nungUSeDQEx7TCqJx/5UNGCyj
 SGng==
X-Gm-Message-State: AB4q+uGY5+KlWOAGgU/ZcMQLIirFke+6/Ptejwi4lsWWt4kYKK8ig+E9
 Z/DIceyhX+bLs1v7GqtkAA/fJSNBMEJCz6pqgx58pH1QYcDdhpwARNTG+Whii6vFJWDuiX/R+JO
 h3eZMRBjih3IBu2DvRGlkprfFyOkoQU9z+ZmzAInAnUHj5JS719RUIwqdRABQLK8Cmg==
X-Gm-Gg: AZFdTZfxoM/JrjWPJJ/ubzYSVXdQ3npM/Ui7huX3SfqsXbAnaUiF6dqD+ke1t5KfpOA
 l/dWRJek9BLm7Pc/Fe5W1ctQl2jgMPPkDsivxC53VdvMdnAG/wfwqEjUQx4q9jApQ0xBtDyTIYX
 zNbrfhXnKwuioobQZrntSkVFULunNvmVSBOQ5IJdf8IVVHo28yrgxjN8AZl3Yz+GF+H5kCn9Rpz
 E5Am2bBeXya5ZopJHppIUP5Rmg4MvwtNXHqyoZpX/w2m6GRtrRHEVtDWKXsLnp+tDw17PcpvEWN
 Eqtko0zeByHfU8mTVZnDOEwFezlajJ/fp0IQzh1dF0Cx0P9Hm6rpGiQr5l3ZPQHGUNWTlwK5UZg
 AQM1L+So5jEKa3KWM//qRK9cv5T376AcGmClvcLeN/Th41AMY5xy1JdpLo4+1L65rTN8hlvecgt
 6Pzhzp0/yjus8aqNE6ONo/fMQb7XQgE9U1wCKi+5BUGw==
X-Received: by 2002:a05:622a:346:b0:560:2734:70ba with SMTP id
 d75a77b69052e-5603fe3a1e1mr7035371cf.24.1797381612590; 
 Tue, 15 Dec 2026 16:40:12 -0800 (PST)
X-Received: by 2002:a05:622a:346:b0:560:2734:70ba with SMTP id
 d75a77b69052e-5603fe3a1e1mr7034891cf.24.1797381611902; 
 Tue, 15 Dec 2026 16:40:11 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e09dffdsm7151491cf.14.2026.12.15.16.40.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 16:40:08 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v3 10/11] target/riscv/tcg: check HENVCFG_(ADUE|PBMTE) for HLV
 and friends
Date: Tue, 15 Dec 2026 21:39:33 -0300
Message-ID: <20261216003935.8783-11-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
References: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXxQrupWf5aaat
 DAPuCs6WIWqAZxQ6MlNdG7q2q6iD+fMfCCj9f5dCAMlKWlK7KzsflY5EvxCEBbWgHP44t0NUmEx
 g4EdLHL2dyHlg9l8FO+umHJRE7yNSEJjEJouK54MYqEx0AMrpxFdEsZBE5MB4P25FWLbotImi22
 Mc+fs64aUpMslcZ/e1LvWRa7oOz0B9VBr1ola3kCH34h6sp1bQSPJcCMrJQHjN1bHc1ccJv6R+N
 YiF1zisrc+UCHBLJA7qBXOBbFApmrzr7gW0f0NuzMQSHjawei3QHlIklSFNWV/zlg5yaKkdVL2R
 cWozPhM6PzMc5XboFmEp7Oca/pxCRKEjEhaop6liTEp/TPLPhNcrfLvrLxVmGDnCb1g9a36pYj3
 h6J/lR+iFIrCaH/+ZBfkG9268ISAK4nDiw6234beT0h1ws5SMDvbxCp+r/pAftqawucdrHi7lHh
 WHXsuu++5qggmx41fwQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21dded cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=JF9118EUAAAA:8 a=-e9U1nnUNZ2kS_uxPggA:9
 a=iYH6xdkBrDN1Jqds4HTS:22 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX1oTfIcLaeqQh
 DrCivHGAVZTGCjgNKAznAzkCXOk6fZFvUQPvSFRKeY1I51ow/HiA6qpTy8JBLqlaX9dl0fALsc9
 n/pnSpZ6D7egTJEhxPolAxYIGNdN7xM=
X-Proofpoint-ORIG-GUID: 0-Fwr4V6_j_zSMfbZOWAi0MaYFVV_Yjw
X-Proofpoint-GUID: 0-Fwr4V6_j_zSMfbZOWAi0MaYFVV_Yjw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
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

We're not honoring henvcfg.ADUE and henvcfg.PBMTE when translating hlv,
hlvx and hsv.  This happens because our check is filtering for V=1 and
these instructions run with V=0.

Remove the env->virt_enabled flag since, for this case, it will allow
these insns to be handled accordingly while not adding any unintended
side effects.

As for the testcase, this is another case where the bug reproducer [1]
was too harsh to reproduce by hand and I used AI to reduce it.

[1] https://gitlab.com/qemu-project/qemu/-/work_items/4815

AI-used-for: tests
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4815
Fixes: 7a6613da99cc ("target/riscv: Add *envcfg.PBMTE related check in address translation")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/cpu_helper.c             |   9 +-
 tests/tcg/riscv64/system/meson.build      |   5 +
 tests/tcg/riscv64/test-hlv-henvcfg-adue.S | 113 ++++++++++++++++++++++
 3 files changed, 126 insertions(+), 1 deletion(-)
 create mode 100644 tests/tcg/riscv64/test-hlv-henvcfg-adue.S

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 9eeacbbf69..44525e113a 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -1216,7 +1216,14 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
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
index 0ebd7d6fd3..4570708af4 100644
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
index 0000000000..246be0c01f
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
+ * AI reduced from the reproducer attached to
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


