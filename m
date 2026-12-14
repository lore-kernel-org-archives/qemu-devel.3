Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98759606A334
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LHY9/5gU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TfObZItx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd8vx-0003Q2-7O; Mon, 14 Dec 2026 11:29:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8vv-0003Ng-0u
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:29:51 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8vs-0006Lb-Hs
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:29:50 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGBODX3451139
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 16:29:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=nCOyvqW7vb7
 V8N0AYPJKaF0v3WJt1BluYpiUqLdGTjQ=; b=LHY9/5gUfVObe8QY5HTP+0eexTM
 EVbhhhhy9afhxZ+E/DEpkRLKwXZwUbieJswsn26xKDnFQ3N0CD3ppcQH9ydwNzF4
 BuF0RHI7GCQYqf1VdgeweMBOPUwqON9bX0Reaf1a7Cm1nmzVm7c5hKtkEUwTLHW8
 Af30/q9t0XaWuS6kPbx8fRRqf1oC+1fF4S6JnATrxKdZ5UjxxNaM/HeIlwl7wtWz
 nKVDoR1M4wj96aPtAIk9pKpPLZH1eGIG6B933z3ktSH54ZG9OErXqCuuR8jpVqE3
 IicSHKm7wTXLdVGLIZlSILLlwXjFSqsuFNTxjhN1IxCxq43m7cyIqPtfBGw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfgxye-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 16:29:47 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f20addba1so631645885a.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 08:29:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797265787; x=1797870587; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nCOyvqW7vb7V8N0AYPJKaF0v3WJt1BluYpiUqLdGTjQ=;
 b=TfObZItxEt/tI1KdRDLWfcAeFMvEDlZ4EdTIvWXtATwcsOQ0G/vYraBobuQoOzI+NO
 qtpkh6v/yhnpLa05/TIw6ZV/pmtKwxQEF4yPqdcxfaAvzHH3JI8CVy4Ej5OVASw0rwqg
 ET4sOwHqHGFYT3kkDJnMJa8/eJbTUeAAnKvs4ar2LD/zE0O2n4wINpz9R2tR7UBunQ7W
 CPxlNJlD7++xoqzwcgxI5fkRVnYp3y5A/yLnNHo0bF/F+Osx1k2CZXGQ+Sk1dutS0FJu
 qvzfAFzWRw0576mn25FIbEpw765IitPL9+j/QNCyzKGY1MAMR8SnW7IW+bGp0dTYO05h
 X0Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265787; x=1797870587;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nCOyvqW7vb7V8N0AYPJKaF0v3WJt1BluYpiUqLdGTjQ=;
 b=AiI+BRkhOXJ7vkC7DxH2Rbt+aowwPiY/0CXTJwwYlg/hiaWOsuryyXQltWo5VQibHL
 4vTINKoOCH35fDOWAMop9WEPFHhjwz2xjh9xaZpa1ZSUVmqTEdzhIpWk4yLNGyrUYhc2
 ryPe/+fSU9w8cC4PRAczWAWHEfE5saJ5l2/CtjEFL37tCtSuPWXZfEawB71MS03c+YAA
 OI0nWgifGCSw9C8NPhWIsltcO/EQ8TkYcLzVBVLL+mTf2/9FYI6JPxFlT0XgJ4gUT6tO
 ieop1cqEqVrYRzekRtTcxRYqwWp/1NgKBXgzkCL3xR7qjTC7HiC6gVLk38j9WYQNadeD
 b6Xg==
X-Gm-Message-State: APuU4Z8Gukp6UiD4kUksVBNdU12NvaP11LAv4JuWjIqEK7EeTpqLq4An
 ii/m6EIzJxBiMl0/MAlAJktyyJB2HxA5jlLadZHEsiE3MtrP1/Rzsg/b9s/9AiwuCTaHYA8o1Gm
 9/iuQ5nIAkqdLntXn1GFNwId3N8l6ANh9AVSD/hqt7iNhgWiKxXJJsrk3wZMBikAMtQ==
X-Gm-Gg: AZFdTZdNYCYkaiS1xUwh+e0zTMWder8NHvwkzSS6OHZx5rER58LHVVeeRNPTIiQVZKP
 8n6kzDBde7f72WmdCPwB+LUqnLWCEmP05nOz1VR1TquBygFt8SV72YHR/jSr8UGrJ4OqnmhqPRV
 lv8h9mR5C1ZNWP29TFxslqAXtugKNHNDjpqVM0wNWFeXhHTVj6UnGU6kuRQDVMY4sRdFMwrNuwH
 yzijOjuaF3OFt0zSqZElhSDMTOcvWzuFRAu+YP9t+sTzU7rPekxnPHHHXlRTQ8uD3Fkizxc+qkS
 PCRL6VZTCwtONN61nDOUYvvPdd5bu4vzaBanOxckN2slx9ipFJLgebWaQ5WKnCU/cguaFA1ARnH
 2uEGqrD+KwqCvBdxghE8NIUp66/qv+plSOBAKARZodh57v+sMHBTDw+g/3dIh6hNS74riQdEt0O
 YJ8MF4BgDhc3Zp5SNylxkljZSXZ4tBoOWqebRG68+v/Q==
X-Received: by 2002:a05:620a:4623:b0:949:70ec:7e8e with SMTP id
 af79cd13be357-94b002fce1bmr1302124485a.54.1797265786797; 
 Mon, 14 Dec 2026 08:29:46 -0800 (PST)
X-Received: by 2002:a05:620a:4623:b0:949:70ec:7e8e with SMTP id
 af79cd13be357-94b002fce1bmr1302119985a.54.1797265786329; 
 Mon, 14 Dec 2026 08:29:46 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94c229b3a5csm439303785a.6.2026.12.14.08.29.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:29:45 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v2 07/11] target/riscv/tcg/cpu_helper.c: set write_gva for
 EXCP_BREAKPOINT
Date: Mon, 14 Dec 2026 13:29:19 -0300
Message-ID: <20261214162923.3653-8-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
References: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: f1-sKlvBWgxZccV1zT8HA8Dghz9J7_Ee
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX+5SpueLAeUde
 4oQqrHyC4xozvz9xHUKnJV+blCBxFZSMewMSYCgDxQKZlvZMMZPJ44A+t9huautJDILubQGIdqB
 PyCyVv61son8nRPBYgzZeRaajSJEHoyGDR2DpwblWEV6vWWwNi7+riP+AlLLByOE6IZkbI3xZiO
 POBFknWgkvNcMS/rwDemZ+gECKA+sYzCaLKFAXU+1ff9+uKkwlpHLsflSWU9SkCa9CVory6DMrh
 bNOpc+t7GWd8Fbm+mRTYfVkoB3zWomftXpCU6JRy8whb8gEaV0ZSU9BGnyIxbRVjNG8RSHrgwid
 X7NkjqdbssjvG4AUUejYsznksJFCW75hljP5cOWex16FUsackufWE7iydRSAqIgRqsc/9e4bEb8
 Zy5bmJDv5xBNxXXUTvvQs11KD5x64Ii64uChV0fqhZCdGi53eKwLjx1Vl0wpIQzK8d7vTt1Ub3E
 gA3hdUNaKAse/gDNzjg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX7/YqlWGtStHX
 w81PRwRUbJxybw459ADRRUOG7PdDsXmj9+v72cYoAYQ+L/T6VZ3gUTfEkQfCGgLkIiTZH/or3EO
 rpKhiQgElEPiG/yJT2M/kHQzCHHd6eM=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b20197b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=9YwRc9r0Z-DueCZgYIcA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: f1-sKlvBWgxZccV1zT8HA8Dghz9J7_Ee
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140065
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
index 091cff24ad..0d19579fed 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -2273,6 +2273,11 @@ void riscv_cpu_do_interrupt(CPUState *cs)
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
index ecf518d279..d14a6871c0 100644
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


