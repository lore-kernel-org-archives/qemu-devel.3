Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3046606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OHevYZm4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ng0y2BvA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdd3t-0004G6-RI; Tue, 15 Dec 2026 19:40:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd3k-000490-1R
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:39:57 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd3f-0003Tj-Df
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:39:53 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLH9Kd109430
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 00:39:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=A05O/vXMRpe
 5fA81l5DQy6sBURT1HEMNYtt33/Dt6JI=; b=OHevYZm45/YjUpauGPaibLvDQW8
 a9hxUV2gugKpzdL8UrEoT+5Q/0CK5HFVZq0FLQt829x5fCXesmjiAOrqLTeXpVZd
 PHlYCLXyLd41na8ejAVAHBZmL/1+KvzJpBedINrnko/MYe5KyU8zclhMIQizc8zR
 6UsB5LJNiw+sd5ogu/TDTU6B9F0tPsK8autnjJ5mJF1zAe79Efnj++M+39M17l+k
 Xu1Fci208jp7hAm78m5HkOc6tkRntZwiQvyK72CyBtkxGeg0+QK6dABOq2jo0f0l
 l5ChMkkti/4Bi3D8IPUurs3Q0uyiDw+mA/ghmbrZhSw7Sd/pcYxoYy3DQFw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e4068-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 00:39:48 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-56025714867so19538511cf.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 16:39:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797381587; x=1797986387; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=A05O/vXMRpe5fA81l5DQy6sBURT1HEMNYtt33/Dt6JI=;
 b=Ng0y2BvAulWxZsvf8ZknlwWlUgl5RwvIDbzQyjVhJI32l2hd+T4aWcxIflOw+9yMag
 LVIQRrUAEZTyGcasdmJdeBKWO4q6OibWPj/dW6iTjhrY1/h6UexpPe+gRqKF7wJmItNo
 O3ASkrl6/wqf+uqTAr81ByvJrbeWOxhxgSpLjMhZpi7YZTw1t0VLqBZz0g4M5xr/2tlY
 utno46lMdzqRWEQGLZ6w4fOtxVpNs4asSEGZO4xXbMGIqt1kDLPQ1/4mYW8q6DVC0Gwc
 zEDbusHfZFrWm+V5gfV8F8cIcTbWZWt5s3J3jiKGcfDtRQEw5huZCP3BFVw5ntTG0CxA
 EJWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797381587; x=1797986387;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=A05O/vXMRpe5fA81l5DQy6sBURT1HEMNYtt33/Dt6JI=;
 b=lePIOGWJb02bCb80ikakXxz09NgSbEQ980QPqLPSj/7ERG9EHIAy8Fm+dI42P3NhGS
 pBMx5mn5/xSUUUvEZH7zEWlZuJ3AORqLSxCRajTbnAw7YnsjzyqaXGxyZCzUkMSgq6Y3
 5x1FftJfpvjH2TXx/WWZE1Fmxr5nlrpAcDVMF0RBe8anmpB9xg6n1JDZ58gQv1+j952d
 A65lECgMEipG8TLrCw4f1vQBVRgYWV3JZPhXB2TqQA1ZRUFnu+qelnRu/E2a1i4AKF/C
 4XH5wSBN1gT8BJkowbqZdVhXY+rfkTseU1g1IZc9q+BIxuOGVUxIbchV2nEMIaLN8PZD
 B0OA==
X-Gm-Message-State: AB4q+uEruikQZvgDwSAwMdvubzHuQ0JxmizjLpf+9EQ+DbFA99Rs1jaV
 2BwHrUMYSIivalBcXk4e3e0C6KGBiTLjfThj3BfYCpp8vTNBwGWcqSe0VqtOJV8uLvK8YYv4eRJ
 sXu31nFDEq6WtOOaMsFglOimItfK0jUo4INqUdUvpQTWnI02fEvAhANBxTVtorH5J3A==
X-Gm-Gg: AZFdTZd3Ca1prsr4VFe+F1d5AIATb8GG44idXKhcSY0c1F6wecxcBK5Li9EVxVXnUC5
 FyDOc/RPO9Y90fuA3JGeMfyN52EXgBoyJqIwIWIO9FUXJ8jJ5lt88lL1E1Blm5jgzDZI2Nv5mh4
 oOqWaOANmS6jxjc3nErPvwjwrmkacKl1x9tBD6uN0ziriypVBXzOLcJHmgk3yTEEf9C0qBbqg0+
 no7zUB6gXS8E+MEtUBRbOr5Yt8ulxL+83iQdKhp8YPRi9YxEwaHR+2t3JCTjyElYwoMvodCooBG
 BWjidNsJ7Sj+vbIEc5fxQSsFKT8kH5LaY2fH2GDb8yyGfwAXVHQg5Hrt9RzzB+cJwCD2MAN31H7
 D/cVsvaCzLzHZZ4yp/SNZ+dDANiaUhpaZ/sYS46MuvykmKeysi5xWUGezyr9GsOjWZJfv42gAdQ
 Be3YCnXVxIg4d5w1XoexsGS36tKECCAzT7kq0lnoChDw==
X-Received: by 2002:a05:622a:a493:b0:55e:6091:bced with SMTP id
 d75a77b69052e-5603dca5747mr18298401cf.33.1797381586908; 
 Tue, 15 Dec 2026 16:39:46 -0800 (PST)
X-Received: by 2002:a05:622a:a493:b0:55e:6091:bced with SMTP id
 d75a77b69052e-5603dca5747mr18298191cf.33.1797381586450; 
 Tue, 15 Dec 2026 16:39:46 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e09dffdsm7151491cf.14.2026.12.15.16.39.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 16:39:45 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v3 02/11] target/riscv: do not write hstatus WPRI bits
Date: Tue, 15 Dec 2026 21:39:25 -0300
Message-ID: <20261216003935.8783-3-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
References: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX8pTnW62emZsN
 giSufShsvp2oLHD5Vdy+4Sv6CBpWYm9ODiKg/je0gSxPmjXzX/TlFqyZtBbV83qs6ZI5jYQRNYi
 bCoNBiCbX19WY22HQmB4ZY04xwAYIao=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21ddd4 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=JF9118EUAAAA:8 a=FRSEYCzRAAAA:8 a=0PqAwW6PTsnvZlNPrLsA:9
 a=kacYvNCVWA4VmyqE58fU:22 a=xVlTc564ipvMDusKsbsT:22 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-ORIG-GUID: qde5GjsvYYPOysBlGBVDPLaROQ_FTRFP
X-Proofpoint-GUID: qde5GjsvYYPOysBlGBVDPLaROQ_FTRFP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXz0I5FME876kK
 3gbIVApn/IlRRDEIM5h9xHyc3tIMgaA0sGL6EAEEwSgo5XXunI2nc9WyCxMkwPYmF94CXQDViQS
 KmfQuqkrz1RCVKHWh44+uts3VgvjcLBWK1lPVk2ZY/JslsbZo+FjwIjYUImTj73r9OwVx9rtYNC
 tvLHe0XTFrX5o5aehbm9IxO5cMycdepADAsmbWn63UQ5Ey71A6/Q4ijRS/RGTrUaR/zaegGiXQs
 SRCVyCP305m2oRICaqLN6X8ogLfKLjYsUj5Q6SuJHgwcrz2wiiPTzB+RQhxkVy0Oqp89F2dznDz
 45uxV/kirwzR6GDuXQJjGOMeBQqcyL9mHG5bUTWs/5HoJQIe7KU/UXIoLoOe4eLbpG1hkePXwVF
 oTxN9FizIKLIZf06QQXxktKP94ajbMUpulZB7ZJTxpDCy/Xsn0op6bF946MSRwIIG7l/fUbofIf
 3IAe791x8GiaCdPTiuA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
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
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

write_hstatus() is using a write mask that is initialized with 1s, i.e.
all bits are supposed writable, and we're supposed to clear the
non-writable bits.

This means that WPRI bits need to be cleared from it explicitly.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4954
Fixes: 33ca99a111b4 ("target/riscv: Add new CSR fields for S{sn, mn, m}pm extensions as part of Zjpm v1.0")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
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
index e1cd9afff8..59abd43027 100644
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


