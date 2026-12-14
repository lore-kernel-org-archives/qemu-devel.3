Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA97606A329
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:32:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eFYWKWdR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fYRNV4Dz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd8vl-0003Id-N2; Mon, 14 Dec 2026 11:29:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8vj-0003HK-AK
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:29:39 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8vh-0006JO-3s
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:29:39 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGAqTF2253882
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 16:29:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=iXbzUWQBndO
 WbRia8TM3aopaPxutDb4hKsVx35kRjuw=; b=eFYWKWdRJeunMobO2xUr4GtfNEg
 dKXfnaHk681PXCuAN06+VmBpDUt+JQoU7nryKUGoeV4x/csYmREu0+1rGOCxUom/
 c45O8mx6sby/87k4MNb8O3TjDKr+V43D1iSg+YrgzFYkbNhMB2RQlBs1RMk/q2RX
 qkTmCxjnTN3NsJB0VlAJLhiYvaEldEtoRmmE2XdpiFGiF8vaX8BXi48aJiYEkceu
 +IUCjoBc0IQZe1twZCKImfnmtdjUQxJFnb1kD6SOuy83qOv+Eb8ZqSkk1OkHDfx8
 7neMdubqziX6Hfg5jXVBUgAwpxJ5ZhD8ogUXMrC0AL4eVyX08BT34qQTTTA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje989huv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 16:29:35 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-93f32050e72so1135249085a.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 08:29:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797265774; x=1797870574; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iXbzUWQBndOWbRia8TM3aopaPxutDb4hKsVx35kRjuw=;
 b=fYRNV4Dz1Ukocxs5/8KwUGb0NCzWY9wRprA+iXMAyiFRtBnC0hAboQWvze/3b0hVXH
 ObiD5cL9XRyt5P5W7tgmQLrg9ONG1mm8M8n/iOu9sVW4Ggr0yu0k5RY0gejLmyxJ0HC1
 P9sEMyGmSlj7S6BlPbmJYOtDQmZrLE6ieiB11YXmM9D/5189yXVGiFLNHoYP/sip6N0u
 AOAq08w5kUtXwI6P0i61uU9ppITFJ11vdvti5yG3cl8YO7/3/pZ90bTfUBwqbCDWQxY8
 4qlg6nFTcnJZa7JzwLOIch3Ejr1cFYCZblcHlbYHa1XE2myZtXh40PrTLcrQKvDYQajj
 C7Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265774; x=1797870574;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=iXbzUWQBndOWbRia8TM3aopaPxutDb4hKsVx35kRjuw=;
 b=SjEeYTc4uloTXWD1Lr4igUdyGj5y783CU1K9TWcR4VMazAB7MWg5UzdfS0t2lzd5SG
 uXUOTtpMfxHccX6R7qyArvp+XDJTaXz7JFmumLZUsKeyNXv3hetaf63icFzfeawhjX9q
 2NoVp1/kK9ACCOmLfj2KwSzTTSo+veozh1Z81lM/vHRa+eGkAwCnEHwlir5B12/RCYYN
 76usn9BWBkrYhThlejuUPkUPRCRNwuBNyZ60bVNl6KIuZFa3S4JtbXyMlK5a5SSrsevB
 Yk7iANUyFwMtLfsSWZIwq8zMYU82RjKLJDuPNeJvUjPeLeyuqNJcc68u6PgcMVjcQ6Zu
 IUqw==
X-Gm-Message-State: APuU4Z9IxHxweM2JRhCO7jQQWNcYlTa6kKIOxWzCdQdcrO4RHz7u0YkB
 siv7PsnNCk8iHbv0bW1I+piwnZOxP9BQvEfD5JjfYkR9E93otYFvxRNvaAI1247NY6JFi9vK13A
 iZ/mgDF4KqrvUNWpIzed3HUJhCjCtQuYo2/YuuxKPiOQYnHY+rQ4vr1C4EWlOGOOUlA==
X-Gm-Gg: AZFdTZcQHOx5tvVN5AoDXOH8OuJpZyvHJkljlYmrtbACds1zH9kicTyJmfMXv+Y4xhk
 3ciSqZVw0oey1t3gu0d/zxpRiY/LvyN8K4AaLceruE+If2G+j9PYJ4zNJfh83VVNgAg30m6tIGx
 5EqUuhjHWiV654gTgc4JaRMtt/7eaD4VFy6aEf88X3r/O4iEgoz8AMRxWwYm6/BwBI2QdySYj+p
 JD6GuHwoPFfNl66QUltTEQ78SOqeN67jcKf8Drjy8LYaexq2zCOyyo4LdV5VbmKjaqILEHDS9z9
 89FWEUEkzHWsVUPcqiRWTEyWEmWpWTLnD2A7FcTRv82Oc0ChxEyenNiFfH/fkov6y+ojVsAj8Yf
 y5PrpyhupluTvc2WzDpi2vxBcN7IHcXdFRAWnhzboRQXBhJXppdPKk7GGeXM0KA+DIu2gnECjuF
 49odiLbn7AWZfpBm4GGdph96+8FCW6805bMH/XQh1ElQ==
X-Received: by 2002:a05:620a:4012:b0:93e:f931:a886 with SMTP id
 af79cd13be357-94b00381833mr1480444085a.57.1797265774289; 
 Mon, 14 Dec 2026 08:29:34 -0800 (PST)
X-Received: by 2002:a05:620a:4012:b0:93e:f931:a886 with SMTP id
 af79cd13be357-94b00381833mr1480439185a.57.1797265773798; 
 Mon, 14 Dec 2026 08:29:33 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94c229b3a5csm439303785a.6.2026.12.14.08.29.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:29:33 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v2 02/11] target/riscv: do not write hstatus WPRI bits
Date: Mon, 14 Dec 2026 13:29:14 -0300
Message-ID: <20261214162923.3653-3-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
References: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b20196f cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=JF9118EUAAAA:8 a=FRSEYCzRAAAA:8 a=0PqAwW6PTsnvZlNPrLsA:9
 a=IoWCM6iH3mJn3m4BftBB:22 a=xVlTc564ipvMDusKsbsT:22 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-GUID: 6BQSbkvwAGsAdo2XXRDBb0DAoehPIHGR
X-Proofpoint-ORIG-GUID: 6BQSbkvwAGsAdo2XXRDBb0DAoehPIHGR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX6Me0xtE30L3e
 o7qNgY9ThxG1Y0T8S3fjKysH4+OoM8QCdN7X/4ejBwMPAtRPUSwoJdFDwvI4wyOGEVQpA0LLKRf
 bVvRLEOph7/gfMc6hafkAdhp/mENpJPpTpXmG/6GahKOBiRbfSPzZIvM9oQIADpF6lLw2UtsymT
 GoxL5cANM8jqbeRw9rwKTOTCxRQaHI7hMQ5k8AQvhS/n9PTDZGsKIfu26ue2IYEEFfjr8a6hCjO
 N6AP9FWeYtmJDSzXvPib/+BOIyq/P4OOfGtvhXycyTBTNXaFmrpQK+WxTP121Iwow0DQF1G0k+D
 SEvOAF3tVLweTLUYR53GhKORJ9uTnUc3EcCnLDB+ENJxOLOyqv9DgcO2F1MJNyhAKrnA8YpTqvx
 4kkfti7wjK91G2Mw6oI3hlFx1bEFg+NXEmaTISB+hkGpnAnuRjVCeAfXkCJeo/o02pLGPHNNzsW
 HOuTci+vFhDdpN5QNaw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX6MRbhy6j7ayf
 M7oYh6YoHjnP8OYEE0JveOulgpkqjI3dhXrW309BxZ6/LTljzJuItFVGPRV1Pdwb292Fcomcj9B
 qGtlwCaHz4PzCY14vJVNWW3y3kzjhoU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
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


