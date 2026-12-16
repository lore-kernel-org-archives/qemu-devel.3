Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39035606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BEdsp41p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YESUtlz1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdd3r-0004D6-V2; Tue, 15 Dec 2026 19:40:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd3k-00048z-1F
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:39:57 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd3b-0003KV-3h
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:39:53 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGSRG1178779
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 00:39:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=dVT8Sn3fcnH
 j8UeOB3SuwcOuxYpq2YNanrFg3iFK16w=; b=BEdsp41pfx7RY0kMZwTea8hJM9+
 rOPQF2FLKm0hb0bSlPgv3whqcB6SRNrjpTqL9u3J5AoFrKXN7hBHtMFpvS/DUrtR
 cFX+zpXliuCdp/7I+hh8o5vk9C3IrXoqdJvEL8jmeD0oKU3yldXNO8AIGsDu0Qtf
 5qdmbYvqumQtLZNuQCMJ2LPJfwUFlDBM48GkOdpJneo7ss+eGG6dWpWRUbWlpWDO
 Z0xusIikswxVUXDcRSVaaTldFhRxKDfR7ZpcjdII9HxdXgt+JMTiFExbfpjYZhEB
 NkRUTLEOfhaMMKi5FZGXW5tqoOk0/A6DUtVvxIy2yWV5nDnkYkTHNViRrFA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcfs1ng-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 00:39:44 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-9241fd763feso27197396d6.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 16:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797381584; x=1797986384; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dVT8Sn3fcnHj8UeOB3SuwcOuxYpq2YNanrFg3iFK16w=;
 b=YESUtlz1Sywd7Z1w2jQK/1VMG7p7QYBVcNMljxCUKGSw5pU/cPiaN2MtIfhh7uSvVE
 4yakkgNG7592cVt1WS/PFH8Y5h2/X1wAuePa5k3cts1YeBUo9jC2WJICdr0/0AQBCuWQ
 HBbMx+6q3oR5/7hjsVSBNLPY/ojuq14zWQ9eM6h8iHj2mJZG5lmUSQzueSxKIdn/0xhq
 aEDeMNCBvC6l4krDb3X3REXH+vEpMIINdxYvRhAzCmUIzcDe1St20AQ50h92WS4k/DIP
 Jf5iIEqGOc3oTUBtj1cQPGyrBcABYEIXb8nHW3oUXXG6fXIxwbL396kmsKHrerrlkllH
 Ch5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797381584; x=1797986384;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dVT8Sn3fcnHj8UeOB3SuwcOuxYpq2YNanrFg3iFK16w=;
 b=rVBS6Z2HeT22tiRZKUhknNc0iL3fy+PIR8HUoBELbCNLZbqcnEp5anpDlhrkzgGjHH
 9fbesj4vlP40QZw5F3tWu6YD9+/tMq11TLCOweSrNRHWxfrQoL/jgj+FWnJSlxmxnpz1
 aCOOospVc23ajB3zjulPJARFl5uI1f/oCic0nYhGXUnUbVdCmyTf5au+GR/fLDFzxWbd
 ueToZ3iMvEhbGDNJBl/ilRvWom3r2QwqJqffQChM9gc84DSkQGlAEKxKwSxWVNxPDqQD
 UsSvAam1CUVBWs5kXhF+zsn8EYdI1wifgi5/ASsxfIRYvB4Ai++gVU4c8aITehChpxpO
 5wxA==
X-Gm-Message-State: AB4q+uF/nEdjxIb2zxWNAHZ3xnQeNPM8T9+AEzzgD2x6ZU/MYe/nurHH
 3rtS393iR2ifUIciZp/Qf+vJt3jO3SQEFtYHbGonsqxoh9US8x7N5VgttrU4qQ9jyBgCcqfMLLB
 J09C6oViBLbs4Nx6DFYz+Dx4u8Rm2Y/DMSUAQ6MQLVj5RzxGh7hLxHXEZx9CPrrISvQ==
X-Gm-Gg: AZFdTZdgtNlYhPJY2hLAWrLvdCH1UN9cyUtIcJixVBTt2Cd9prJkhmGKDVs/BYGlAey
 o2AS4ZW8f04aq9NAUiJ80E2Sxe64DCV495Vy2O8PXl7q+fCLOk8HhNHGgg3+ZbKA7lL2mgBD7m2
 HbLGu7/CerCuNRDFQCps06ggP2o5USWr4oERyWp0PmNLR6ZoTK2DIrtg5rtBEnYwkeVpa+uTO4t
 zIaTyfqOdMdgvyBpql5KGIfxw7St+Zd8TNk/pmiSaFEoPGljfI/fvZ7sYezP1J3i/yTkY9YA/+h
 91Jr+Z0b/Be2/TUnaOd4tmD+trki+ycR9Q/ktZiZNvZDUX4sUpEywh0kkS0Dszj9Q9kNZsv4JiV
 qAY8XPhU/9ZIC8lZdHHnCQR2rjdUM1WRBvjmH7hmXU5sMgHAv1lSljLjoiuV/5P5D9Yuer8BwUU
 gYlK8JHAMd0aTnzKLivtH4mgJpAzwxX/q6ukZVMz5KXQ==
X-Received: by 2002:a05:622a:251a:b0:536:699d:9a1c with SMTP id
 d75a77b69052e-5603db20aafmr20447981cf.2.1797381583950; 
 Tue, 15 Dec 2026 16:39:43 -0800 (PST)
X-Received: by 2002:a05:622a:251a:b0:536:699d:9a1c with SMTP id
 d75a77b69052e-5603db20aafmr20447761cf.2.1797381583345; 
 Tue, 15 Dec 2026 16:39:43 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e09dffdsm7151491cf.14.2026.12.15.16.39.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 16:39:42 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v3 01/11] target/riscv/csr.c: make htinst writable
Date: Tue, 15 Dec 2026 21:39:24 -0300
Message-ID: <20261216003935.8783-2-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
References: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b21ddd0 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=JF9118EUAAAA:8 a=FRSEYCzRAAAA:8 a=oGVVvyaRWdn_zYHP0wkA:9
 a=iYH6xdkBrDN1Jqds4HTS:22 a=xVlTc564ipvMDusKsbsT:22 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-GUID: DVuj8JOOzTt5UsqnxiAJnYs0THTfV9q6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX76PndNPLrTVU
 tsBmwA8GU9ayCz/u3zjFjVvhHSW5atSL8v4bmiyot5slw3CESFhUATe8jD/S2vVFqzUcrdWzaq8
 sowgSOqJCLn6jw7GhfpFqWAAw0bx8xMISDoHY98UPUXtYz7LOXC4lRh7a7dSZ1+rrmvBWo7F6ir
 3gbig2p/s4qfbGXKB2KqUsO+9v2FhShcsrvCp6IxdZI293FQ7X9v6JxEo+yXKyVFSGxcZuKmO7/
 8NxZVmv1Xe6x04ySJOqcHJdCIyM/xLtaEd2fX3Jzx5hHwaICVrV3LXZLKmIQ9w+SmaJ6UQSNGvB
 VAhFj7HYx999o6v54YIyxC2LlpPGO4Wk2u1gG0RzUDUxzq2RnQo6XtQyIshsIvTebHK+ypnov0S
 ZR57Utld4VMEdvzFrFadWgV/j16/qiqInnI4C+oacz17PgY7+cmXpqprDLVz3x2ClMePeIh2rAu
 ZaNAgI3fCISo23eETFA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX3ZxdXuP7+Idk
 LeeMuzXysZD41eIqlaa/XF85W1tj18hwoZ0SYkQ+P8x4GvlKsIwLA5KEkrZCKuoUxeKc8VtKLUO
 +twQZOcItcp1KYlszJdiywH1qsBpldk=
X-Proofpoint-ORIG-GUID: DVuj8JOOzTt5UsqnxiAJnYs0THTfV9q6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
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

HTINST is a WARL CSR and we can't just ignore writes to it.  We can
either zero it or accept the written val at face value.

htval and others accept the written val as is, thus we're doing the
same.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4953
Fixes: e2eb5ca8f66c ("target/riscv: Don't allow guest to write to htinst")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
---
 target/riscv/tcg/csr.c               |  1 +
 tests/tcg/riscv64/system/meson.build |  5 +++
 tests/tcg/riscv64/test-htinst-w.S    | 54 ++++++++++++++++++++++++++++
 3 files changed, 60 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-htinst-w.S

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index d6a9956dc3..e1cd9afff8 100644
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


