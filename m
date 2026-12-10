Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F5E1606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G0h7VvcP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VorjeX2m
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbRbS-0007qf-LD; Wed, 09 Dec 2026 19:01:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbK-0007ph-QK
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:01:36 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbI-0002ZH-PJ
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:01:34 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9JKUkI1658501
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:01:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=KLC32xtd5yl
 P01Zf3+38wptR4N5v6A+6hzRUBSW/5XM=; b=G0h7VvcPtOCNeG3Um06gruOV6qD
 dbiaLBg9K/XSdRna3pQOh+BfUvGngxmHd1I1SxyhIhF322Ci+ugAxSP99qHfkWd4
 75sSP8B0IdH0yFy41tLrRH+8yWeaQgtEng9Ckd6bmqSmMvuZVltdDB0OwaBUaReI
 192fTv7xFJ6S/yITjqPKTMti9YYPgYVs8W61oYNxxsiyVP4z+Ub+r0BZw4t8UNMs
 6W91235A5vXsucPld4EbnYcgJ0nCh38FRG5xq8LeFq8lJ/BB3GyGqJ9LNVELnLIR
 4Tq0LbphcclZVuwxtVjuOhcx+rFyNg9M/aYw/UOj9AIsRcG7ybLH0BgjqCg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xvabc1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:01:28 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-93f32050e72so392513285a.1
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 16:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796860888; x=1797465688; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KLC32xtd5ylP01Zf3+38wptR4N5v6A+6hzRUBSW/5XM=;
 b=VorjeX2m8K7QkJrVnKGXxEuCLF2bt1vMlJhNbxWA+UdrX2U8K0cdTW0fO7efD0ADJa
 gN6X4lIUqrTP2d3NkZ2pBC7WHxD97EJ4vig36S6AovimZbtv34wiDqOZ4tx/ajKKw4ah
 l8ylqcGnozE/sAnjBDp86LoRiFdrJjreGwMS9AuABd2goovbvGc9VH937XcDishHNadb
 v+ZVqqLv4jqKyS8hsRQ9togWPCfNpVDOK6/zfbnvqcOx4RmumHv08sQLipiYKjdTAp+t
 SBH9n0nxt7ALKorTw77/xYJwftk7KXMvQZbXHA0Vfp76/BF+ZJdLJ4RVJqgf2XTSxRAN
 G9Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796860888; x=1797465688;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KLC32xtd5ylP01Zf3+38wptR4N5v6A+6hzRUBSW/5XM=;
 b=W5DraUjQMRaN49WRKB4/LieKpNRISMYD53Q2aevjAsTSSOoJHBO1ofyctnzjurJvi5
 HWVIIdyoKWhI5Qf2hyCEx30+2zzmkxRv7RllHAiqAQr7WM8CJ6YxRDcM57gJfDa7HH0I
 eJ06+0Auq2zKjaI+Ji9/8xvlSmJc59BxQKdpto+OsuwDt8VzlcmIzIJEnoj3GCKY0OVs
 CDOk0lRMbfGh1eS1kyQAfdFiRVRSS4e6eNRKlUaHjSslXcX8AWgNaj+x0BwY6K73P/d4
 Dl/ll3OxXyvcw+W6xKWkWgm/V97vZLa5XLn61gSGJV3DcTxTWapNKXm5h4mTypaoGtGC
 i9NA==
X-Gm-Message-State: APuU4Z9YtMq5d3jgagsLnlvmMmAxqXm2wWx/+Bkl3BVUcIWwZln2zABP
 SIKPMhgk41nNWrj2pC1SRQVri9VBqh78SKk3VCF5oSD3XPGZwYI5oyAW5I2oqo+a7YON0ndNjus
 Iv1WfosYY/1i9rKPH5tTOTPZzv/fu+A9Aafrylsg3nPcQt7yoVCKELu7PfK0QtzpBTg==
X-Gm-Gg: AZFdTZdSMrXPujXhwpKjO5qZDPY1jm8vUGdSgJ36Q+CPgmQ7JcJ1V0g0LzE1ogtGiTF
 taR44+NHnPi6DRiX5pF3Pf4U0C+q9aFlTHtHkY/4UGa2B4yiAsY0RikHuM9rM0U6A8VvalUwSkf
 KXckLDi8R7JG3wGn1sHfe1tS9/jdk0STTMEfmk1oRzb/uS0qjzyRbf+w3aIhYUWQyCVn7aQwOf1
 p55EgnmFVLW0nJ70P3e+oEiSXJ/k+tLBg0QX2Tu8AXPkLnegkdwGTle2pMckR0iOX2GuU+Hd8XX
 AESdW6dv4hVGFePknoA4zzCaxZadZDJkw9QnnVIMTN8ndRGnwRa2+vGPCessfeztGO1q7Isi00e
 gVorlAfIVE1po//Qmf2rd8eInML7yxquE83MCzn8yYdTzYgaa4mzJvEi3t/P1sD6x8xep8k0uJI
 3dGb5bnNlRQv4=
X-Received: by 2002:a05:620a:6609:b0:949:9cf0:bae5 with SMTP id
 af79cd13be357-94ac2e82d42mr823039385a.69.1796860887380; 
 Wed, 09 Dec 2026 16:01:27 -0800 (PST)
X-Received: by 2002:a05:620a:6609:b0:949:9cf0:bae5 with SMTP id
 af79cd13be357-94ac2e82d42mr823031385a.69.1796860886814; 
 Wed, 09 Dec 2026 16:01:26 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c3027d55sm29238246d6.5.2026.12.09.16.01.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 16:01:25 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 01/12] target/riscv/csr.c: make htinst writable
Date: Wed,  9 Dec 2026 21:01:07 -0300
Message-ID: <20261210000118.1212-2-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX/fZbVknjb8G6
 pfcJA4VcMgZa+/veRIvOxfTQI/pl08dVsb3ysD+SzDsG5IZmR7CbKpkUxNch+VI0TZSEoOerb+Q
 Aw0kp3oHIj0Zknj2SLcJ0XCC+F7eKms=
X-Proofpoint-ORIG-GUID: 0khi91ESpI8N04Moy6-36GvAp4fkDmxc
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b19ebd8 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=oGVVvyaRWdn_zYHP0wkA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: 0khi91ESpI8N04Moy6-36GvAp4fkDmxc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX6WnoIytS4LvV
 u/JKe//t3XGomqt1ZgAl5x24GT1SX49FVEfZfDMqvTKWbnYGwqIU231DsCjC7ymkMgHib/Lp9LQ
 YKykOp5XxLo5yqP81tkYwy3sgLClEu6DtOnWKvGdM0yHf7RtlCbtKlXfLvojlzHHbaGWfsLYH0d
 PYgJXMHPQInOAHSZg60mfmBV3BrZQuJ+3DtdxoJeaK1Bj86cf5gKpHGcQdsUivTRd95hzuvPTD8
 Y0jNDu6y3V5ZIF05UikRdBiMmi1CX9H4dVUBjUEbrSoOUvFEIzaZ4c4nq0P3n663DIv9nimLGbX
 Fh/D2QRRencCv7Pzd2OZvlxedx6IqbfD3mNRyl/2WoP3oNg1F/4wyyd38W7XA3WEfg+SwHwVQge
 YNaXFHpdloPB7JtFclO5/NbfsscI1AgWK74gcBAPQaH/Igiqrzb70hQ8wWIlyylBCtyXtBTh/6G
 SKvY7Kx4U9sGCmn1VBg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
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

HTINST is a WARL CSR and we can't just ignore writes to it.  We can
either zero it or accept the written val at face value.

htval and others accept the written val as is, thus we're doing the
same.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4953
Fixes: e2eb5ca8f66c ("target/riscv: Don't allow guest to write to htinst")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/csr.c               |  1 +
 tests/tcg/riscv64/system/meson.build |  5 +++
 tests/tcg/riscv64/test-htinst-w.S    | 54 ++++++++++++++++++++++++++++
 3 files changed, 60 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-htinst-w.S

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index b4288b5576..ea093606a6 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -5403,6 +5403,7 @@ static RISCVException read_htinst(CPURISCVState *env, int csrno,
 static RISCVException write_htinst(CPURISCVState *env, int csrno,
                                    target_ulong val, uintptr_t ra)
 {
+    env->htinst = val;
     return RISCV_EXCP_NONE;
 }
 
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index c6968dc37a..ad12c770f9 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -176,6 +176,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-htinst-w.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-htinst-w.S b/tests/tcg/riscv64/test-htinst-w.S
new file mode 100644
index 0000000000..c7eb64d0dc
--- /dev/null
+++ b/tests/tcg/riscv64/test-htinst-w.S
@@ -0,0 +1,54 @@
+/*
+ * Test if htinst is writable.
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
+	li	t0, 0x8000
+	csrw	htinst, t0
+	csrr	t1, htinst
+	bne	t0, t1, _fail
+
+	csrw	htinst, x0
+	csrr	t1, htinst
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


