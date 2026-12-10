Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5586606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z12BU2bv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GM0PNOHv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbRbZ-0007tf-W5; Wed, 09 Dec 2026 19:01:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbS-0007rH-C2
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:01:42 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbQ-0003Zj-Fw
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:01:42 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9N8PZa1062773
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:01:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=0bGFfEJ8fj4
 sxFTaYj0VOR3d0Y2+EryBKw3/JaVCT2E=; b=Z12BU2bvYuU54bjRdBed+OXplea
 hS9U8dIueyRvPrIr9K4KervgihSTnyYbBVA+gxOwDMtvni/2Qy7Iv75oWmxR+9fm
 mSt/9UXVJKjQFtXUBestA+iNn+h7vXayYOq7kSpR7jjhuRv+vWBE5UsP1asGYZLT
 gLpyOIC45DcZLWzsTe8SVMOW57yy+5UppJ7mfV4sKgB6wQoVWCd//wNdkPrK86+6
 S8JtoJA3zDGTX7OjDfuEfljoForeJ9rIxYqVv8gaZY58Eva9ANQ68Sq6c5Slb/hE
 pahU+6Tck+GbFFmHdMPuPCd0TTwUXRlf2yPAhA6rmzqI9SKoACCadAwvNgQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqu7nk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:01:31 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55d2c5f10ddso26118381cf.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 16:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796860891; x=1797465691; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0bGFfEJ8fj4sxFTaYj0VOR3d0Y2+EryBKw3/JaVCT2E=;
 b=GM0PNOHvjWdTIZp0afcSDCcEDNP41YAvDJp2JLHj0QHI+TJv4wa3iNY3r/CA6YzP5V
 Dhi7fRK74+e7rp0IuHyyMfcdp0BGlb8MuW9Zf9PP0N5r5k3KlPYPGGTdQ+V1lnczyIyK
 w1PO04xSPPJGHwek+yHojC8QmjI55MvZfqKyGlDISylQxXrQqIOKQZD7VInJvkfWU1mz
 ell9P+iVihnWUKThiLHPrhXHQ96r420Q02TnuRALrsZAUNMnI6Jn4Vg7PL+A2OtOQ8fq
 8lObHvKFpkbay9EDePH/cuFfPKoG30Uq1B3+6Axh6ZQE7RKss72ZYXgJzU6e4zaqjHUd
 TDSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796860891; x=1797465691;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0bGFfEJ8fj4sxFTaYj0VOR3d0Y2+EryBKw3/JaVCT2E=;
 b=d1Nu+IbdIUVNpqkt9VlUnyGU5ThtR9nQ0n8c22R6HfcTquAALMD7CpkW/IEU4zr4Se
 1SMPu0UAbx7pH0ZB/IwtFMr0/vIfkCsUh8qIWsnTiqumTcrgcsgDk1NnB/W1ZkKx2cxv
 y+C1et7XroaCzkKkyl7dCNJ4n5uRW/Wo4A7dalL6x5fc/yBlSAeR9e/hJs31d8nLVq+V
 URKmrrTEH6Uqzf5VNuJ/2b6PwXBfWpjpoZ/QVLJx83HksaEJ55XnOdqmA8hLtq5G01iE
 rMMfnZTtrza2u5BFesehzSqF/qnClbnyxcZmfTIW0ueuZgx1ajHrTZfhNF7XeUs+xrKd
 Z9jA==
X-Gm-Message-State: APuU4Z9IrZIOf4yDZRV8Cz5qVUwx5Wao3iw95uQOy9HQSY6vZhhBka3B
 1AjRteXIgDm82lgH2uXE0UcE65XF19FJ9sPrnMBrtGHp8sZ6/qntrh5N3MbprwWbgVk5Ec33WG3
 7ZntSBEzhpAutNwKIOMYURvPDWOG/B6cFmADYOpOUOkYuexF2sfLQ+I6KlB8wNd5SSA==
X-Gm-Gg: AZFdTZc+zlVLOrBrUakwdjAuDEXGavF/qbDMjOOgkf2N/3CIWt7yjOLNuDDdFgLKrv8
 wfsmVvZDr2NWQhic2hzIe+HeoH1Gn9kDnVSoPFfrxr3/nlfVvYo9/G+d4oiksLiMl3ZDlS8VrL3
 G8l+LSI1bHx3zASM8KlCjkBdlvMwMVA4wqf3bonwHkpoxzFFQo9lfbaeJhEuFqGjWB/F0/S0VCQ
 BwevFz8wMZd1FlbxTzAQ6ef0GNAaIwN16xnhPfUCNTECyCHVfro+uxXGjleDBYbyGrYNcg818ET
 1qVKK/pJyYdrRMEl8o/8rHf3EC/GbSU1q6n6tiJBu6+QofoD7v0modfIeC4RxmeJ6/ORBxmfOV7
 N0pxF9AwdIaSJHpKlkbhiw/0yudb5z0X2g5B3DEK0im/lRu0gBt+v9fjHMl7HCaVe5fBvUIM6A5
 8NmQ0Dyp3KbZI=
X-Received: by 2002:a05:622a:4207:b0:536:93e0:4b46 with SMTP id
 d75a77b69052e-55e7da224f4mr65762591cf.25.1796860890539; 
 Wed, 09 Dec 2026 16:01:30 -0800 (PST)
X-Received: by 2002:a05:622a:4207:b0:536:93e0:4b46 with SMTP id
 d75a77b69052e-55e7da224f4mr65761811cf.25.1796860889908; 
 Wed, 09 Dec 2026 16:01:29 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c3027d55sm29238246d6.5.2026.12.09.16.01.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 16:01:28 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 02/12] target/riscv: do not write hstatus WPRI bits
Date: Wed,  9 Dec 2026 21:01:08 -0300
Message-ID: <20261210000118.1212-3-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b19ebdb cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=0PqAwW6PTsnvZlNPrLsA:9 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX1JphK5OLIlmi
 o4X/AY2F+nbWlwWQz7WluIJodq04nu6gcSs1Hr185qxwhf2FEqoQWOZW4d9oguPuMTxGGUSHoLO
 1YL13fusTtFlBGismc2TMliv0b3EnP8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX5MmUZ8Qc9Tsq
 CaCF8UAVJZzTEvWv0oiLXeYkpED1gyLmetaziJt1Df+vVcHSdIUArcVn0cUxw9pLkzC3sVrUtMV
 O6O9YWbr5ggEacL2sb6AIMoA0OqVjOl4Wce0Zh7jqsDq2E2xq2fr3+CNIz1ZFZtQLwjLoZjGFqX
 8i0vwmlHvUMylzcw5LVHrD993F/+vU2+e+pKmOrIHauqc+X9gVIWi9OSW+pfNDuRL/TQNG3A8MQ
 0iIsI0drA2TAKx3xcLXk24ruZaGUno73Jlc7VQSwGOSZ/8vA8JYjL7MpLCwt7+eyeFplBkpAgVE
 8+igPxH9JWd8DjBfOOBZDaTjnaclUPha31UvNXdYu+joqhWSrlLXjIji2o/wt8K/ITsy2viQfME
 eM97yIThqTnPwp9JDq+w2gO3e9rjg89FYYxZoshkwffqQHEZrv0zESSWJef1H1/2GtQrAxWzuxv
 QVeKKlQFqjl869HYPJQ==
X-Proofpoint-ORIG-GUID: rNMYgS-A2abvqoiLidhRgbGlrBXkAwJx
X-Proofpoint-GUID: rNMYgS-A2abvqoiLidhRgbGlrBXkAwJx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090091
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

write_hstatus() is using a write mask that is initialized with 1s, i.e.
all bits are supposed writable, and we're supposed to clear the
non-writable bits.

This means that WPRI bits need to be cleared from it explicitly.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4954
Fixes: 33ca99a111b4 ("target/riscv: Add new CSR fields for S{sn, mn, m}pm extensions as part of Zjpm v1.0")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/cpu_bits.h               |  9 ++++-
 target/riscv/tcg/csr.c                | 12 ++++++
 tests/tcg/riscv64/system/meson.build  |  5 +++
 tests/tcg/riscv64/test-hstatus-wpri.S | 53 +++++++++++++++++++++++++++
 4 files changed, 77 insertions(+), 2 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-hstatus-wpri.S

diff --git a/target/riscv/cpu_bits.h b/target/riscv/cpu_bits.h
index dcd3f239fe..cdb6ebe032 100644
--- a/target/riscv/cpu_bits.h
+++ b/target/riscv/cpu_bits.h
@@ -717,8 +717,13 @@ typedef enum {
 #define HSTATUS_VSXL         0x300000000
 #define HSTATUS_HUPMM        0x3000000000000
 
-#define HSTATUS32_WPRI       0xFF8FF87E
-#define HSTATUS64_WPRI       0xFFFFFFFFFF8FF87EULL
+#define HSTATUS32_WPRI       (MAKE_64BIT_MASK(0, 5) \
+                              | MAKE_64BIT_MASK(10, 2) \
+                              | MAKE_64BIT_MASK(18, 2) \
+                              | MAKE_64BIT_MASK(23, 9))
+#define HSTATUS64_WPRI       (HSTATUS32_WPRI \
+                              | MAKE_64BIT_MASK(34, 14) \
+                              | MAKE_64BIT_MASK(50, 14))
 
 #define COUNTEREN_CY         (1 << 0)
 #define COUNTEREN_TM         (1 << 1)
diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index ea093606a6..20eab5dc33 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -4987,6 +4987,18 @@ static RISCVException write_hstatus(CPURISCVState *env, int csrno,
                                     target_ulong val, uintptr_t ra)
 {
     uint64_t mask = (target_ulong)-1;
+
+    /*
+     * 'mask' is being initialized with 1s instead of 0 like
+     * other places.  This is fine, as long as we exclude the
+     * WPRI bits.
+     */
+    if (riscv_cpu_mxl(env) == MXL_RV32) {
+        mask &= ~HSTATUS32_WPRI;
+    } else {
+        mask &= ~HSTATUS64_WPRI;
+    }
+
     if (!env_archcpu(env)->cfg.ext_svukte) {
         mask &= ~HSTATUS_HUKTE;
     }
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index ad12c770f9..44b6994281 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -181,6 +181,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-hstatus-wpri.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-hstatus-wpri.S b/tests/tcg/riscv64/test-hstatus-wpri.S
new file mode 100644
index 0000000000..3cad84c8eb
--- /dev/null
+++ b/tests/tcg/riscv64/test-hstatus-wpri.S
@@ -0,0 +1,53 @@
+/*
+ * Test hstatus WPRI bits.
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
+	/* hstatus WPRI bits.  */
+	li	t0, 0xFFFCFFFCFF8C0C1F
+
+	csrs	hstatus, t0
+	csrr	t1, hstatus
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


