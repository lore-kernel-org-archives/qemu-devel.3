Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F32C3606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:46:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pgpDKzFK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T3OXw+Hp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKER-0008Sf-6R; Thu, 17 Dec 2026 17:45:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeIQ9-000115-BD
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 15:50:03 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeIQ3-0000mi-CG
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 15:49:46 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHJnsoK1046466
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 20:49:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=VgNuo5N7sX4
 aoFqA0w2rV8dOxR0v7WojHOyoMzLJ4Uo=; b=pgpDKzFKZQrjyz2cytgJxiWElDf
 /ITm8w57i+XhVw2BGI9MOfd5fm+cTcOc1WuDScwVcunK+WkOFAhpQf1FurQ4XCz6
 0VZB8yN81OW05qFKWcu2GP6jyB2Gy2EGIAT7kVPFpt8Gt0N83gEhHR9oSiqVQ24W
 nqpbBy++FvfFwcjlMGURHiOP2eeID2KIy9q8yRqd8ZlC1ZF+n3XOaUzV31jv0wcS
 rHRgCC4vlFVYUNYQ1H5XQj4hFSTZAX93iPKyGO14ZoMrwskzjNMFVP7s5n/goRqa
 RRiJzvOJ3mecy0PJNGbew99JD5MmfaIJfRfBAawKTeqVEiDp5UFRR8+E9og==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp880bt4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 20:49:12 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-56025714867so18418661cf.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 12:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797540551; x=1798145351; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VgNuo5N7sX4aoFqA0w2rV8dOxR0v7WojHOyoMzLJ4Uo=;
 b=T3OXw+HpRk0HSiURj6wqpzdcNnSaKg4rtZncYK21jah0KFrLxzsck7UD//pRTAKGkk
 X9MZUepo6q7dGl3pQuBBk9ua/58mwqAJ4WZvs6LvAzZD2Z9uccY77jKOJU9lk4OVcnpj
 BGvbKDZ4B2IXwB3z3gjYFHQ2H7uU6lcPO51hnvDwmdI4uYSN4LrxH+1p20tnVaPcL68M
 fR8Cj16ysxAUOGNCsp2QZGcoRvr6szt2yNBjNFM66Qb6BL7OE/C85wpLUnBwb6Pchkii
 lzlQxarTdirmyZtbIk30RVyFbqLM2xYERj4tMcv9xP9XHFd9Xg22T4oI862X57JDY1j5
 Wx3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797540551; x=1798145351;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VgNuo5N7sX4aoFqA0w2rV8dOxR0v7WojHOyoMzLJ4Uo=;
 b=UwcS7sSYGuMzp4a9Y74byd7q06RUCSqNutu41jV3UoVF/a8VOyhFzJDOPRSNbmfp+K
 5PQ0TgsubfpM1YFokeYwP/JE5Ih9arJWV23BgYjwDNnYAI5AXrTV4o24ySfNuGLP6977
 Ms3HjnphRQbhdRd+pWYzbHzI6yXYwpmxhQyow5tcqaiG4etmjHQwr4Na5nt75jnJGRR8
 EHvLZx3yd1iIhDKmnikfKqeowYEAU/HtE0oGFiY3EpBHzXOxFT+wVZ9He1yfdg9rE2UW
 EaW4PJqcPjl7iDKqIBq37MZgL1tEwPAoyPLZqXbYNt9mTw3Zg6NXwp9aUjt9YxANRJvd
 VIMQ==
X-Gm-Message-State: AB4q+uFGTIZrgxRm1/Zkn+Y2qrgxYtuNlnG579eBJdM4DTWJTGGgX8rS
 jRLaPlCvdpBpIjUVHdRt0ziSRzpxZhY8Lrgcv6cHya8RqFOFpO39OE/JR0p9TkuL/ZSFqt1vdGs
 I2z58y2eiKFAF8S5Pv4KUmPK5LT0pGsgwwAlzids0v3XwmamOdpuNAfBuzcUVc9B4PQ==
X-Gm-Gg: AZFdTZebuGPqBha7iIp2NbEd2ic1aoyj079GW5IaxUcHSIhUTpSfb85RigQdvKM8lxS
 P8XYlcgtjBGbcPSDU+5J0TO9eKsfvcD+TTLPPK2zf0/Azu9vvcV7bROYEtpjlA8VHiL4ZxD6MZM
 iw01ev5jZuj8LxyZJUJU4EwHWHyqzbjqe5croTB3RhYRpbNtsStzaKw4I0L+wWXJ9B4GwTpIF+t
 JcItq62BBFniFB9gQUNngXgCPvkBbJg6gpuwFW/J0m8TOMkAfvfvXI1utYnaQOrJtXScFrg/GuX
 nGLqKiI0EZpBhJx5ByKHICoKlV//6GOFOgwxwXhIWQ2EGbWh3eerCn7m+SbGxo2FmInELhXRZnm
 +3/BhPbSqzg0iTVNl1eFWBoNYU7GW6KrCtmMI2Uqga4T2S0SZNuqpRMi7HF9NC5+ILzMGFJuYng
 TReCjVjWifiJcW4TUw3lzFDjXW5VLN2IPXwOkDv/M/+3Zc5gqeSwVi
X-Received: by 2002:ac8:4559:0:b0:55e:af3a:ff5f with SMTP id
 d75a77b69052e-560508e447emr43757261cf.5.1797540551508; 
 Thu, 17 Dec 2026 12:49:11 -0800 (PST)
X-Received: by 2002:ac8:4559:0:b0:55e:af3a:ff5f with SMTP id
 d75a77b69052e-560508e447emr43756731cf.5.1797540551000; 
 Thu, 17 Dec 2026 12:49:11 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e0b170dsm53356281cf.18.2026.12.17.12.49.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:49:09 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 hongzhibo@bytedance.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v2 2/2] tests/tcg/riscv64: add zibi extension tests
Date: Thu, 17 Dec 2026 17:48:54 -0300
Message-ID: <20261217204855.14749-3-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217204855.14749-1-daniel.barboza@oss.qualcomm.com>
References: <20261217204855.14749-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: yn5eygL62Rfv5Q5pYcc6iwz2QAdoE8xq
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b244ac8 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=Zky6cx6Eg-pORNKus_kA:9 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4MiBTYWx0ZWRfX3WMzUB6z/x4F
 QFd4ZARgqI6H7Yxu/IQOZ+d98nAl95TDA42gCZGHIPYBwolnLM9Es8Qmt5FowArWydvSaaUlUT6
 KjRfuazvHB3hl/QwAlwi5oMy4WjgsXF2tbqRVeR6RbKS985jTwGBPIhBsgdDVIWSyPHrxezkFYw
 g/wj7ggRFFe1XIOwNG+HnEgE/mPl5a7vZDXFHJfGyi+iEF5b/XnC2uNWbjOTnFJCghfUzGhpVi5
 DzLm6edEnwV4/ophosPRWoKjb9MjMPkhD1Q3g0l+rINpHgK+49vBflGBfNXMAoSAI/bU/d2KwxZ
 18PpWKSIs6VsxMPz9jemRIWz+i+qorpMPeampnwQNEXhCWbLL+4Ln7hYklBZVS9nDdUtX3T3H1s
 E/pwaYsMOimasJks8oQeU0bOfwwBu/aVZQJKrnDpdn825sWB/vK0KWGfaH4KVMZnXkKcM8NmZyx
 3FjOIA3VO008E7Eq7mg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4MiBTYWx0ZWRfXwp4GNecwqiWt
 rkXOgrm6pk0TTLRg/pG7j1arKQfhH1Ui7kDSPu42E6ISKxmpE6O/mXneB35rk8Ec4kpyJme1OOr
 llilCXFVgZVQoiy++AYr9Sg7/Y0NqP4=
X-Proofpoint-GUID: yn5eygL62Rfv5Q5pYcc6iwz2QAdoE8xq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170082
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a simple riscv64 test for 'beqi' and 'bnei', both added in the zibi
extension.

Note that we're having to emit them via .word directives since toolchain
support for it isn't available in distros yet.

Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 tests/tcg/riscv64/system/meson.build |  5 +++
 tests/tcg/riscv64/test-zibi.S        | 61 ++++++++++++++++++++++++++++
 2 files changed, 66 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-zibi.S

diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index c6968dc37a..5c4d4fe8d1 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -176,6 +176,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-zibi.S': {
+    'cflags': cflags + ['-march=rv64gcv'],
+    'qemu_args': ['-cpu', 'rv64,zibi=on', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-zibi.S b/tests/tcg/riscv64/test-zibi.S
new file mode 100644
index 0000000000..13f7908312
--- /dev/null
+++ b/tests/tcg/riscv64/test-zibi.S
@@ -0,0 +1,61 @@
+/*
+ * RISC-V zibi extension tests.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+	.option norvc
+	.text
+
+	.global _start
+
+_start:
+	lla	t0, trap
+	csrw	mtvec, t0
+
+	li	s0, 7
+
+	/*
+	 * This is "beqi s0, 7, 12".  "12" is a 3 insn offset,
+	 * i.e. the "_continue" label (we need to count the
+	 * current insn too).
+	 */
+	.word 0x00742663
+	li	a0, 1
+	j	_exit
+
+_continue:
+	/*
+	 * This is "bnei s0, 5, 12".  Likewise, "12" is a 3
+	 * insn offset, i.e. the "_pass" label.
+	 */
+	.word 0x00543663
+	li	a0, 1
+	j	_exit
+
+_pass:
+	li	a0, 0
+	j	_exit
+
+trap:
+	# Any trap is a fail code 1
+	li	a0, 1
+
+/* Exit through the semihosting SYS_EXIT_EXTENDED call with a0 as the code. */
+_exit:
+	la	a1, semiargs
+	li	t0, 0x20026	/* ADP_Stopped_ApplicationExit */
+	sd	t0, 0(a1)
+	sd	a0, 8(a1)
+	li	a0, 0x20	/* TARGET_SYS_EXIT_EXTENDED */
+	.balign	16
+	slli	zero, zero, 0x1f
+	ebreak
+	srai	zero, zero, 0x7
+	j	.
+
+	.data
+	.balign	8
+semiargs:
+	.space	16
-- 
2.43.0


