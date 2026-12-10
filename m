Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D4C606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jJVXn0/y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ah2kqYzF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbRbv-00080K-Gh; Wed, 09 Dec 2026 19:02:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbj-0007vU-1b
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:01:59 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbg-0005V0-5J
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:01:58 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9JeEo83562454
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:01:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=z2QtJ+XtcBk
 GuzeunijB/8AQCiFAPvvXd/dkQGHC4KI=; b=jJVXn0/yucf8O/W04ycVsP1ZYeY
 sw6LcIxzaE80zHh33Ss38/IaZ4D5AqmBlwbCAED4U1pPAAmJGWwvwdH0d7upp97p
 OYeVFuYT6+/Y8LB8P4A4dymQZkVc8wobXI0WPZBp8NlmWPn8ODhmr34djPXmu1/c
 A48cB3+rmtMUj/bUrnbUQKYpuQKCUYgEX1HuiKBfsX3s7TT/ODcyFMMw7QPZx76U
 2RTWFZWeLuvSYT+kHwZNF/5vEe8SRlfbjhZ3Jk/sSUTjw7CKfrH5i/UeJ0YjAhUq
 P+fiX76gl3hmUg2bvESa57XjgjsLWxI0DOLvEOWgNWCAZWMCTNVqCo84A1A==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbprrwt-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:01:54 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7d8f1605f88so197284137.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 16:01:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796860913; x=1797465713; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=z2QtJ+XtcBkGuzeunijB/8AQCiFAPvvXd/dkQGHC4KI=;
 b=ah2kqYzF68MP62DLWZz2UjEVnFMDCuFA5+pptTbmnX3qFiilUA2E8H1MS/bDB+kb/q
 V+JhTxC57SdoOVLu6wglrKPDl12Bt3kNvbuGp/MDkwuW69pRVjELWJZXUDVnnFH5ftxl
 eRlavU/Yw+T/m4EmXClVs77QMRJJJZh/uHXsepiuJeAlVqUMVP0zWITkWP2y51zOIuLc
 c8o+WbKfXHwc4oFn+DJceBsyFBc60JkgR/WAOkb0Yu86Bh6grOlFBP6wtC/LHZplWbRr
 faaashHl9ksYo+J2wb9CwxklkbW+xdGtTAOYg4ld0oMOdMNHooLZWG4URzTEUfwt//VZ
 4cmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796860913; x=1797465713;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=z2QtJ+XtcBkGuzeunijB/8AQCiFAPvvXd/dkQGHC4KI=;
 b=SsTfZmcXJ4KHPoUSy3Mok8N/3qkcW159Tdh2e4BD5s5pIy1636F4mUQJi7y6fUPSKd
 22IxZaQnDutUFcpGapNWuEsNiuJ4KI//8pEY2vAyuzjX8Wzrel9wXDzFDKVNkO/uj+CU
 K7VLqm2hLoXPcqKx52lN3cUVSg6S9jvrziVjH+7d3zKfY+AzNQAh3M+y1BLZUwgv/vsb
 1AbMZbTBxKGB9AHN1u0f9LwIhfgsWoJn4gfMewRsuXhi8bg6Qc7G5lAnJZS58wo+RXfB
 uSOuEi8mOhhF/Zff7q+PYMGCWS1jH0xV3r0DMm3Navj+fxUO4TlAbZ3mibMTuERClnqG
 8GaA==
X-Gm-Message-State: AB4q+uHUY3SaAIO1/mRilqyhjxDzMFzGf/HkcSzwO4IioWJoqmX/+upw
 h08PHX/jpJWv7C88Lpsm5+G57sa7yxpl6ikOZPBaRevv1zmbsjM2mhgkwo4UzzkArUm/erHytbI
 M2lwbEqZl5mtLK0ixMnNK2hrIQ5K52Xgts1Q0Q4S7rj0iup6i6UBMKNAspd43p1nkcw==
X-Gm-Gg: AZFdTZebslNuEgKZROGiwiSEJMAMWmY8yMNmfDIyK7AbKa8bfz6IZjacwR9LMXSY4sz
 msBccRPmHShqLoQ8JgG8tJZeD3TQwgxQem+UMK9ostiCbjMCOGCJ9T4lkr7iUKIpaV8Mle1seiO
 84o4hEFZpsypITM7mw3kHQVbhUNK5tQOJF3fUHOpCqeza7k8v+5D+6iCai/rgrbTuRG51RTLcA+
 8gm5n5BGFm6g2H69JSRVSLsZAScxr+uDOJ1UtQtkJzh4hZ7VP8N9LS9BJNEg9EaDi4K4U7IB9m1
 Butk90TUTWvTwEeouATym20IqLdrmJ4KrPBELrZW5IGiR+5LAB3ehovhzSsLtb2tC1gmGt3nl0n
 McFLfDzlNdfLcS+wFuf108XWg7tzponrG7TkfqWUKA2MFEqpja0M2+rE9Fo1BxuR0Y29Yh0CotL
 +bRdrPEY+mI7k=
X-Received: by 2002:a05:6102:1610:b0:7db:c46:20e2 with SMTP id
 ada2fe7eead31-7db48f35642mr2002407137.21.1796860912863; 
 Wed, 09 Dec 2026 16:01:52 -0800 (PST)
X-Received: by 2002:a05:6102:1610:b0:7db:c46:20e2 with SMTP id
 ada2fe7eead31-7db48f35642mr2002352137.21.1796860912253; 
 Wed, 09 Dec 2026 16:01:52 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c3027d55sm29238246d6.5.2026.12.09.16.01.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 16:01:51 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 08/12] target/riscv/tcg/cpu_helper.c: set write_gva for
 EXCP_BREAKPOINT
Date: Wed,  9 Dec 2026 21:01:14 -0300
Message-ID: <20261210000118.1212-9-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX3oXmwB7QaexK
 n/CXMU78279+NK6Ew632RTUG0dnTuUQrlQioThqhX68+OlH3uWZTpxMVSHxrNlq32YuKyL7zt/i
 HLRKIxarUCybvnB6FLRBSYvyIiM+Ifs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX/7Hxp3qJFkR8
 tG5Ili1Gf7WP5ByzQlbF6lcyEnyQjEvLpVAie+OBZpAZ+3r7YoR5FsRPXesXpBqO2Nj3yaIAIG6
 I5iy3fzcSznnA4JRcNhAX63fRSHd1+EYNQEDc4JRQZ2MrrjPnQbIh7e0RqHttCOVGsZDOWhhA1h
 V6hUXCgl4FJwOYYGbfGzR1syfJ3WCuU6bwDzmZH/eTr02f0lOxmaBXJgbQCKwzvX4N74be3d4Za
 Bxh/HvK9u847F7Fr8SYduKWn7yiU8x2rZKUd9OjZrVm6usbA1KNtUG9dIaNI36VMhFnYl0uVz99
 VH97q2yM3Xdj1Yst7VNmdxzYq/6e4Il+SNbtBefTBgGDIsHgM/gTMy0SKsnQm4l5QexiWNERBDw
 7ZOt8CrBtEdQNq4ZqZjgKmzBUIGRTSH9xlsj4oPDa+RnpRfHNou0p+WGDmdEG6wtbGOALVVdLci
 zR2XWV8vvchnoEHx6fQ==
X-Proofpoint-ORIG-GUID: RgfzDZlbQrux2GphkSs-tJDmExjTXQ0s
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b19ebf2 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=9YwRc9r0Z-DueCZgYIcA:9 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: RgfzDZlbQrux2GphkSs-tJDmExjTXQ0s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090091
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

We need to set hstatus.GVA when setting 'tval' with a guest virtual
address.

Fixes: 0099f6053410 ("target/riscv/debug: set tval=pc in breakpoint exceptions")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4813
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/cpu_helper.c               |  5 ++
 tests/tcg/riscv64/system/meson.build        |  5 ++
 tests/tcg/riscv64/test-hstatus-gva-ebreak.S | 84 +++++++++++++++++++++
 3 files changed, 94 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-hstatus-gva-ebreak.S

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 1d03e105bc..0058080f20 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -2245,6 +2245,11 @@ void riscv_cpu_do_interrupt(CPUState *cs)
             tval = env->bins;
             break;
         case RISCV_EXCP_BREAKPOINT:
+            /*
+             * tval is a guest virtual address whenever V=1 since
+             * no translation stage is involved here.
+             */
+            write_gva = env->virt_enabled;
             tval = env->badaddr;
             if (cs->watchpoint_hit) {
                 tval = cs->watchpoint_hit->hitaddr;
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 8f6fcb3fb8..41c3a9b318 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -196,6 +196,11 @@ tests += {
     'cflags': cflags + ['-march=rv64gcvh'],
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-hstatus-gva-ebreak.S': {
+    'cflags': cflags + ['-march=rv64gcvh'],
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-hstatus-gva-ebreak.S b/tests/tcg/riscv64/test-hstatus-gva-ebreak.S
new file mode 100644
index 0000000000..69eea6b4ab
--- /dev/null
+++ b/tests/tcg/riscv64/test-hstatus-gva-ebreak.S
@@ -0,0 +1,84 @@
+/*
+ * Test that a breakpoint taken from VS-mode into HS-mode sets hstatus.GVA,
+ * since stval holds a guest virtual address (the ebreak pc).
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define MSTATUS_MPP_S   (1 << 11)
+#define MSTATUS_MPV     (1 << 39)
+#define HSTATUS_GVA     (1 << 6)
+#define CAUSE_BREAKPOINT 3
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
+	/* Delegate breakpoints from M-mode to HS-mode; hedeleg stays 0. */
+	li	t0, 1 << CAUSE_BREAKPOINT
+	csrw	medeleg, t0
+	lla	t0, hs_trap
+	csrw	stvec, t0
+
+	/* mret into VS-mode (MPP=S, MPV=1) at vs_code. */
+	li	t0, MSTATUS_MPP_S | MSTATUS_MPV
+	csrs	mstatus, t0
+	lla	t0, vs_code
+	csrw	mepc, t0
+	mret
+
+vs_code:
+	nop
+vs_ebreak:
+	ebreak
+	j	.
+
+hs_trap:
+	/*
+	 * Use a0 to write distinct error codes based on
+	 * what went wrong.  Makes for a more pleasant time
+	 * trying to find out why the test refuses to pass.
+	 */
+	csrr	t0, scause
+	li	t1, CAUSE_BREAKPOINT
+	li	a0, 1
+	bne	t0, t1, _exit
+
+	csrr	t0, stval
+	lla	t1, vs_ebreak
+	li	a0, 2
+	bne	t0, t1, _exit
+
+	csrr	t0, hstatus
+	andi	t0, t0, HSTATUS_GVA
+	li	a0, 3
+	beqz	t0, _exit
+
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
-- 
2.43.0


