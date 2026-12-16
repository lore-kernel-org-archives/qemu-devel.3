Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0862606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B7+EGDYE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UXPISjo1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdd3x-0004PJ-Ac; Tue, 15 Dec 2026 19:40:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd3n-00049w-KY
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:40:00 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd3j-0003p9-H3
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:39:58 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFNbAsL1311089
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 00:39:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=PB6yzMy2fwG
 QCu65LI+qxXYn7eKQE6DfFXa8Uj8TiSg=; b=B7+EGDYEPnxYsG5VffSvCILCP+V
 n70RILugB+GiMTRdXzVTEcrD3/ZYYIVj7fP+jYHPzFWZ/acnjEnrRbqhqn/yLQQN
 zdg47IU/gqlF4et2Mfr+7mnDN5jpuXdGurFHfV/QkX/iw9F2K+T2kGhr7Y1Phxwz
 /oUFma5SiJlykFElwxXKKKLNNHgEEsEngtXT6cygkgIjQAB9Pkek2++YDUoYjwxL
 ckIH0Qw064RzEUTo5q38tPzZvsxDbzIyRe20nUz/MGcB6a/PglG8YGE6G/obRJK3
 J9CD1E8gbeJPkbMh2MUZW+Vku7ECbcdSngjPLiRyEC+dREV97IQ27PsRIvw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8t2cr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 00:39:53 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-544019b1831so24544431cf.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 16:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797381592; x=1797986392; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PB6yzMy2fwGQCu65LI+qxXYn7eKQE6DfFXa8Uj8TiSg=;
 b=UXPISjo1M1E6VLTDUr8s5XinsHL1pjtDoRrDkIyGTovQcgJrGr/Mnatq7cFRLkjsjf
 4h/CE2mIaLdWpZ8E/cvZcRxap+wy+zWZyYEFjdtsbmybnF6xygtxcEFXurji+kdZCQyw
 K5q6GX7x2abAk4P0AzIe2ruc2pd3mpw4lNWBOgDylPlp2LznkxhVOssSOj8zAocHJhFi
 u5CP9hz7wLINlIMNn4DAc8didvlW5FJ6BGcJ5CqaJ9sVydai1tZ7syORzkFzf1pd0Yv4
 qneS6OxYbWOXpze55x4stILba2v+Nd9oMEOUtZsbddWhpDa2cbpWw5dg2SFwhlaTYDN/
 DqCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797381592; x=1797986392;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PB6yzMy2fwGQCu65LI+qxXYn7eKQE6DfFXa8Uj8TiSg=;
 b=TyGMG6pJwLAxexEFq6bwVO4Br3i/6UUebPyB4gOLZ8t3dAgtmX5d1cQwLGpBfoqgHA
 0MciXtwyCwHkRxChLZzMmsQdhpRnCD6N0KmNJ1cBSlGZ6Hn9A2eQyTVd/BGMlsKdv0Fr
 Af0KyNb4nPgXwaY0kWNbYLeGSMwSpkes6CtFjfI+2G6Hl8OkRPAX5C2qCIddf+fAEVqY
 QBEZlZUdTww2Vmceteu0pegt7oXhNn16QT8KUVrt3/A2AOu3p3wPG138eOQyv27S9eqZ
 P5/eOQMkejcHNJepBHGY4+aMg8dKtRpwpWo0FFn0Ty4FU87fBS/pDJJf9vzy3j5R88AG
 ZLag==
X-Gm-Message-State: AB4q+uH8+vRwz+GnRAwdO0cpXK5cOmXps7LxGZwKHWkAW1txlDNsi8mL
 QvYa3PCJzamQO8HtLCYZLFi/ZKnPYuCrjW/N//ZKyGRs89NoE277pGyslim8smWzI87RFcnhVj9
 n5K7RufYqCB37NqryqqcXdq782FOQfkgaKsUQea7AFr0/WlB0YXsxx8P7ZY2q6kD6HA==
X-Gm-Gg: AZFdTZdP1nqXHFZ/EoJhxue3okCQ8A3duLJhQs/gUy+JIPWpqkTcvk3InwFlrPyLl+s
 YYFy9ZznGgwbGFxi+AL9qtwH68EGYJr4LdCFpvcwG3AXcb3zJR7M0uqy4/pY7d1NKX+ua3sKUiH
 64rd6HuznufGZiLS48liRKU/CXdYe6aGAtNZ9QgQm/0jYNEbTC1O2hGW2dnvpNe9i30JvhHVpEM
 o1AzLO8JZ1lZ50QVDu0BEO8vC7u4ouXzYtbYVDStoPmvVN8CAoHbjgp7G2bxp5WclpiQ3xcPzXE
 WDBV/kU08lTI8YNCc30wopJvw9RIz1LHqziS21PViHZE5/S8OYu9I9co+w0P5rWI1Tqf65ev/Y6
 mPyx/RyNRs2QW8Ks65WE0w0mFnYUdIbl8R6KxkTuREfI1rtHE6zZyfgBl5Qg/LA15b0gxUSdBSI
 o/82HMp4R+t9XJxXYw8fNyHjMzytf8TEdDaEjpDRnMkw==
X-Received: by 2002:a05:622b:210:10b0:560:4203:6a98 with SMTP id
 d75a77b69052e-56042037470mr889861cf.27.1797381592290; 
 Tue, 15 Dec 2026 16:39:52 -0800 (PST)
X-Received: by 2002:a05:622b:210:10b0:560:4203:6a98 with SMTP id
 d75a77b69052e-56042037470mr889601cf.27.1797381591815; 
 Tue, 15 Dec 2026 16:39:51 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e09dffdsm7151491cf.14.2026.12.15.16.39.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 16:39:51 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v3 04/11] target/riscv/tcg/pmp.c: mask WARL zero bits in
 pmpaddr_csr_write()
Date: Tue, 15 Dec 2026 21:39:27 -0300
Message-ID: <20261216003935.8783-5-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
References: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b21ddd9 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=FRSEYCzRAAAA:8 a=JF9118EUAAAA:8 a=jS83-VrMI4d8RT_UKe8A:9
 a=uxP6HrT_eTzRwkO_Te1X:22 a=H4N_Y-AU75W7NKDNhZlT:22 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-GUID: 80hkE8nYZKGHq2S-GDF-QmYCt9tJk5qP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXx0y05WyFzI3U
 H2FOsyjUx1EywJIhDLB7l2m2vzwxEI3BT0szTMlxXDe7o0FCT32JKneYn0I3MmeHpY31TGcSEvo
 2Z4S5ejGras70eMxwoNjz93+04EzeYM=
X-Proofpoint-ORIG-GUID: 80hkE8nYZKGHq2S-GDF-QmYCt9tJk5qP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX6qXOdhhMBlb/
 ewq5GPiTkSq2iuUpq4+EXHoIPMDZHYdJNg4YkcTYp9VnGr3m8ao0x2HnTlGJjFHX1xg/2CDOXy8
 neiih0OoKqY8qCQ97szhx7DMUPAEbljYgl/JRxMPkIoptH0bniX3fQVSUSHCjM2SDAVu7bZUMi+
 Yp5Dm89Say6tPB1bsenB6RRdxb/y6F+fhLnxOKh3czkSPDSMh16xXcBMgmFKlAXWGQtgQ6AHUYN
 KdnXzP7vvygskxhLgHq9HmQq6RI5ex7BNf08ZzFdDGE8GXRO6Co6tHm0ihKWvjMyyUPAbX+9QYg
 irVVjAzFKw36zU8MBNusJwhuAJo6mj0Ajw9LMjIej97FztdKyJsg7QDS+qBmoFwSVlKzXCtqhJE
 bwgshptam2HpEfz0s9tVFN2AfI274utBU6QW9xCvRU5Y3+auAipravaJgm3khqvqECSGicndwJv
 S/WXJbonZZ7D1DI4nMQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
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
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We're not ignoring the WARL zero bits 63:54 from PMPADDR registers.
Filter them out right at the start of the function to avoid using these
bits in the address calculation algorithm later on.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4965
Fixes: 65c5b75c38b3 ("RISC-V Physical Memory Protection")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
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


