Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61906606A331
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SzPcChj5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gTt+whtF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd8vi-0003H0-Mh; Mon, 14 Dec 2026 11:29:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8vf-0003E2-3j
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:29:35 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8vd-0006IJ-8T
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:29:34 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGB54U2633195
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 16:29:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=k5ftWPdNYun
 3LESJOD6D3MU8OctwDNO8P1x+CdHDKB4=; b=SzPcChj5gJ36SsvHDShMvEJVWUs
 7fCK3UKXBc4uHZ7PyjQZPF0VuggK+TnJcu0brEtjH0AFKMUSRKpJwcMhjEoyHOU0
 BaBdEYESMcqvMeIukVWUFrHXmdLYSovjsJ+bFxsbrUMUHWfw8AULALVf13Y8SCPD
 sB7Q2og/V6+gC51hQb50L6AjG2hZbUHhhakOBrpgJgAgXZ1vKbZ9xc8EK6qkQGyB
 bq7WyVYgAz5BIgCwRftrz70x22o/MysW1N9CdsvhP78LJwLocUS5vsDcCIb1+iT/
 q5112ZQepSHBvdN5i1vBtCk5f5R+qDz0liIkTxE6wijRTUK9PG0njvrEOMQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu9r5c-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 16:29:32 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94b075c37aeso383072185a.0
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 08:29:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797265772; x=1797870572; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=k5ftWPdNYun3LESJOD6D3MU8OctwDNO8P1x+CdHDKB4=;
 b=gTt+whtFvhi1wHgGP4JNOzU3OGNl9+tG5KNQmU3aFF1FklgW81lwkmgy45TEuG/TYW
 g+9sSc7ydQu/J6R09pMKhJs4ODjiS8Qk7NGVTLEaEgZyJ5C13JUkx9YREvI6OH7e2qtR
 ZiLIpYw5skLHyjLXwvA5sg1ghc5GZUinOK24a1XOCoJKKLF8hsDTdrk1I12NwdvFbRsH
 25JD3L+nNDeTsLFFMcaAgIJCob69ZA6pjfctEItgar1jq67GGlXG9fUbWq1zT19dm4ZO
 zgPLVW0d43l7pw/WwcQQJZYyyRe5ZtbGS56PkUjoKPb8IfrSidPtCddfe1/HcZuqmIu3
 /A8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265772; x=1797870572;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=k5ftWPdNYun3LESJOD6D3MU8OctwDNO8P1x+CdHDKB4=;
 b=wdB89n1r5v/o0l1FkkE+FldubFws2OeV23D9FwUk9IzjlWe0cSExrdwzx2+p5I2mTr
 iLgygO2YIqcB61KtWr1h5kcOP9UVFqk5/GlJnN/K6fpF7GXWWx3A8Yiy2UjrlIRL2wlr
 n29YBYHk+qpek2RWbU37zB1RLY0WQ7Lp0BlqU1A8otXm1YvuJeowwOwY5Pe5coEKvudl
 j7hEftpn0t/74L6G92GKtiaQdqnkxN+NI0gdvDnIbOPicMLxEaGenaS7TFgtgPPGy0Bq
 cJxk0vtyXl5GfPgMH8Da4n5BNv1n9Nczta12L4OR1dfIUKDiWOap5OBu4tHlY96GZt/p
 wUSQ==
X-Gm-Message-State: APuU4Z+9GInUqqm1kW5qP/+k+k6zKzPyvgY6Ewn8QPaniV2B0O6md998
 Ob3+36JE+eM/1SNB8ceQmIwVy4bAUnvR1XK2TAmHqVHZ2EURfsvIG9yxTae7mxnF7733YXrWkE4
 zFc8hgApR+mNF3oI5L2Nu4XWz6WN7cA5Sj9cnRFrLtWlu4BpntI/SStZAL3bkSnB5Bg==
X-Gm-Gg: AZFdTZcmbtyQq140XpBsucxsF3vJXZGfUoZN3jXiJL93bV4XOGOnI8hsFAZyyKmV2RB
 +1iSvA0rlHolAy4TmAFgVvORacxRMl9HePJzYTnCQ/cJUJaNvFQR/ZxHfxLWecGQha6sdfTItUJ
 PZWC5qpZz/u3G5AcHxFb/RingkJJzHO5qsICJVIN5JA/g3SNLxETzexDL5LJKlSOkmHu/PIKHhH
 iaLPfh5PlPd5l6itOgHo3vKs+vmCpm6WooVV9WohMwEFAMPmYMFJQdse4LoIEtmoWRimy3YuezO
 a9cr/54yxPT5XxOno379u9GiCGqyoMD6I4fcreHCNO5SjnKl9REo77Hub5+kOp8y3rhT9Guqv/Y
 TBmnEmTvtS70sqPtCaLSI9F8iDb3VWy+gLADPtpR+PjLs6iNUh4l8i4YBt4TjUxopunnNA3pPNh
 GY9A9hnefM6MsPyZlY5RiPLTNdkVJF7XwnXwL0crKTIA==
X-Received: by 2002:a05:620a:4444:b0:94c:9152:66bd with SMTP id
 af79cd13be357-94c91526914mr820354585a.27.1797265771658; 
 Mon, 14 Dec 2026 08:29:31 -0800 (PST)
X-Received: by 2002:a05:620a:4444:b0:94c:9152:66bd with SMTP id
 af79cd13be357-94c91526914mr820348885a.27.1797265771170; 
 Mon, 14 Dec 2026 08:29:31 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94c229b3a5csm439303785a.6.2026.12.14.08.29.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:29:30 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v2 01/11] target/riscv/csr.c: make htinst writable
Date: Mon, 14 Dec 2026 13:29:13 -0300
Message-ID: <20261214162923.3653-2-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
References: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX+amEYk/HEw9i
 aT/FC9vKEtEZJC2XFardmfpF2o0rb6zOw9/8TV+CKPrisp4rBl95GLdi6Z3GIj+rkaZq1EGApd9
 aA4LscppNU09HoNAMrpDmzA+6oUcGYawhuayM9c+BJZU8NJro1OyJRTvUL2oK5ujGDmtkLlkCKq
 OW7+sDLsv89Afu+E3hGJb3EASNpNCPiPlkuSs1oyo9ESMx2Dl5mK8wpYk83cub6QGdVodKpP7Hn
 xX8zHVP8ZFf4iHElhxR7/h0/R8dLrmGU1KY+U0mRdcO4rdAlLwa2gnnhtgiz/mLcc4BlVNsFasR
 7Pc4Or48YWcaX71k5RjmhD6CwYur1cQWagTY1bTymX4O7KW1qU7Ro3yzxWswceBsSvo7mcW8udp
 3LDa92HnB743Lw+0HFuy8IcAfP9rVnf60Brk4AY0Dnla72kpgrsZHJ0bjErd1cpYjl9Y7DVYWZy
 G1Bo1MYDJON+NLiEIHA==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b20196c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=JF9118EUAAAA:8 a=FRSEYCzRAAAA:8 a=oGVVvyaRWdn_zYHP0wkA:9
 a=NFOGd7dJGGMPyQGDc5-O:22 a=xVlTc564ipvMDusKsbsT:22 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-ORIG-GUID: PY0A8Ti6gyOSBLkOsaSqhnUbcfEpoMP7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX3X0K/EQfy8zv
 8FQtnKPdR++63Tar1KpNVLb73OyTNFksBG/DExbj90vKTn9I4ZjwYZuKZYxiY6wTsKA7i9/yesE
 6QW8sCL3FRZLK6m2bhX5xwWIUDi3Ibk=
X-Proofpoint-GUID: PY0A8Ti6gyOSBLkOsaSqhnUbcfEpoMP7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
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


