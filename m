Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B141606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:41:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EPTrDAD1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DO34HW38
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdd3w-0004KU-5o; Tue, 15 Dec 2026 19:40:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd3r-0004D7-PP
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:40:03 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd3o-0004J7-ST
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:40:03 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLHSN73169001
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 00:39:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=BTo1GuvJtTR
 O7S3Indez6GKxtWZACY0AMGq0YwHA628=; b=EPTrDAD16tWa+DFLuBhxCaC2k0O
 CqpbeDOAnJxWkX9WWXzITCu06lOtq/OGlP/3cSSSTeisDQCUdScy0n2EXf3gW0nH
 9gazQR1YuNsCC2SL2vqwSMJ3S4HB0vPiOBm9VY70jvGxj7lpHev45Vlmfk2nIWwY
 olDPan7LzyFFT1+8pMOyQfVug/B1PKWt1aRGtklhg8xTtona1b1r+d/Kqidpra4I
 QP5uFDsFWyfVsy0KlcEf2Dj9MUseuKmyOXDjHrwtTjSOODJT2Ge9uwLperIWPrcb
 eZ87yA7n+IPlRHjhjcVUkvGzuC3c9FBWXYUcIgC4dynldOe2bOdUsZ0pevQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yya9y7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 00:39:59 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55dbf67a45dso17540181cf.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 16:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797381599; x=1797986399; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BTo1GuvJtTRO7S3Indez6GKxtWZACY0AMGq0YwHA628=;
 b=DO34HW38Mt6XPpZyNYf4r3hO+EphI5pjMo34lZyMD/NnwZ8UBx8Rps+agiwCsEJffQ
 +H5SpbfD/Lc1loi1Pc8mKkEPvunurNqcyAgA/8qbg3tmBAAIeFUXieQE7OFxtk3Pkmi+
 FwuLfONg0Btw21lg7Rbhbjsg4iNHo08VNMI116D55rrEWH2MIuTzEUqU9bCsQkOyt/OY
 Oh1qnrZKczwSjnHUDRwPPnHKSFEWL+MzVdconkjgacsUI5uYYGqvCcD/d5eDZIP0sBM7
 ZS17KasydcPf3yLViAO80phquSDhWHzGZx7whx8vhpL0WNwOycS0s05sNSxfSm5tHXJr
 RzeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797381599; x=1797986399;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BTo1GuvJtTRO7S3Indez6GKxtWZACY0AMGq0YwHA628=;
 b=Zai5X4EDVHlSgoZR1Mwk8/RWlChGRgTyVY76Bz7jQXWPOZKcFWduW1wIFMTfLcDtfN
 66eGcZo3B6qAz5spT7V4mPBFT5XOUvF1S4ig8QtX0NqdSVSNCEA9/vgxWjfDOfZ3Hauk
 tJKCTVBiD5J50wUrhEWMDEMF1N30H+rYnIbDrwGvsagzcxp+dg0I9FMCYQuhVIpKHkAs
 QkVPzCQejE4Dvy3dA72qlCRokM9FNrTaIGNDIPv2xFVwXyKR+iXl0MHiI5GWmBuxNZ94
 UjAvbBOvD86IX784l3qTSyBxsqLQyhHabxs9Ngf6AyHecoa99p3reugV5paD7v4+OgZl
 zRKw==
X-Gm-Message-State: AB4q+uG5CHBQUAIleK8wIEdC+WR+q8Z+iMjsjuQlIfjxZ7RmZFZiA+Nu
 nWuH8xsOSgxmcLnm0rvcJhfWai723fRC/PesxYz8q6lLnVvTqHpZARMDHZBFn8TjGw1BygRaj7Y
 4fWkTyJNGqtAKUC4UKXfPUpv9XZKNU5Pk1SfpvG4c4mldQZ5hiRSe9p4aEloTCEimkA==
X-Gm-Gg: AZFdTZdDd/dGUzVjTpcqqdsrJI3y+gnv40tRBBG60Md7WnNtbAG0ZOm1ybAPfK4HrZV
 USwQ1KpXeQLiHpfjpvz9RTgHW7/LIovRIb2prwA5JpCDGV5G63IP2Uu64Ooo4b9lAHDCEzU8xX9
 7CtSdV8VLw4RTn25qV88NHEioimnVf/BMgqkXyRduDR0qCQY9PfINzg3ZCBiKX6A4GpDisDfMad
 oqvc6XWTly93Hil/1o7zFZ/WSDGt5K0676kJUc8PlrC77L0f+BPxQaGSb+9swiK8MKKHmDq+ruR
 xkl6gWdRkKnAWqjfypXHzxrs49WkqF0VhzguaA5GopzoOG/WK7twnoCn7qxk1WnRqe8LxWQsn+m
 y4UZ3RYAv3iix+kNXUltY/IaE5lHbcbhnUm4SHqFgVeqKfydn+MP4ox0H24kACzcOwfyTP1FbMN
 tBLxmNewIf9RqJIbzA5Bb6QVod/E3WN8i58kypO3uSVw==
X-Received: by 2002:a05:622a:13d4:b0:55d:3350:d270 with SMTP id
 d75a77b69052e-5603fe4b760mr7355431cf.35.1797381598623; 
 Tue, 15 Dec 2026 16:39:58 -0800 (PST)
X-Received: by 2002:a05:622a:13d4:b0:55d:3350:d270 with SMTP id
 d75a77b69052e-5603fe4b760mr7355081cf.35.1797381598065; 
 Tue, 15 Dec 2026 16:39:58 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e09dffdsm7151491cf.14.2026.12.15.16.39.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 16:39:56 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v3 06/11] target/riscv: check excp_cause before using
 env->guest_phys_fault_addr
Date: Tue, 15 Dec 2026 21:39:29 -0300
Message-ID: <20261216003935.8783-7-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
References: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b21dddf cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=SRrdq9N9AAAA:8 a=JF9118EUAAAA:8 a=FuvTFPoN6XDEhXvJyDYA:9
 a=fZXuFCWdFK5KMEFu:21 a=kacYvNCVWA4VmyqE58fU:22 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-ORIG-GUID: jfdYAepFgTwIdW9ATA2dG64WrH7x71DH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXwSW1MVba6MHe
 eHuU9WSPHiBLmhdAAVYz3mJWK0AGK+utRwU2xO2xKO6M2jZs1XqaQFd7DvtWmrO6idm5fxLlDAK
 oPIjjeR7ItiuyZ3WNg39jPp0b5ZahUWM8F8dqORUzFexJms5Y9rJ1U77KYUjuMCtLyWmst0PtJB
 W00xkWhvZnvcyYYqmbNOfqyn50Uz8ccBslSXKOFq8kQZt9mYNkoFwUohK2vTRWvWv9iMWUMdz/h
 TVP9xAxzhoF1iCSJpih05gyG+wj4tQE83OItRtiHFACYxZDie+HCAfey/oZ/PoL74/nToo12DE0
 LTQSCCue8VlvezUn4Hlj3bCM2HvKfQbaIo0GLS3iz0da0nwJRSgFz+XHsmf28QA7/k8bjOqhL1o
 qGZVzpXfU3r1DNIc4iIovDIgGxGWnmM9pv6TD5gX+YBMjaDQ75+SkzNmOO/tjMQpnJSTf5GjmPt
 DEAhW9akQhW9UrGgFNg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX5SshLxK/tz24
 Bnt5U/qJVIalkM79evBy7Owup85sVPLJ0Z5Mi5nOrcfmOgqCs3+2zv7E5kyBH79jlnzgVzSxDs4
 k7SBQFuB6tZyRLrb8/GQyXFzvxl2+MI=
X-Proofpoint-GUID: jfdYAepFgTwIdW9ATA2dG64WrH7x71DH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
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

Gitlab 4955 [1] reports that htval/mtinval2 is being wrongly set in two
cases:

1 - access fault raised during a G-stage page table read that hits a
physical address with no memory;

2 - after setting htval/mtval2, traps that doesn't go in the tlb_fill
path ends up retaining the old htval/mtinval2. E.g. an 'ebreak'.

To fix (1) we could tinker with get_physical_address() and
riscv_cpu_tlb_fill(), i.e. the two places where we're setting
guest_phys_fault_addr, and try to not set the value when we're not sure
we're going to use it.  This isn't trivial because at that point we
don't know the exact fault we're going to throw. (2) can be fixed by
going after the ebreak path and clearing guest_phys_fault_addr.

We're going for a more easier and robust solution: set htval/mtinval2
only for eligible exceptions: (INST/LOAD/STORE_AMO)_GUEST_FAULTs.  For
all other exceptions htval/mtinval2 are cleared, regardless of the
current value we're storing in env->guest_phys_fault_addr.

This fixes (1) because we're not setting htval for non-eligible faults
and, as a bonus, we don't have to worry about address translation
setting guest_addr when it shouldn't.  It also fixes (2) because paths
that aren't clearing env->guest_phys_fault_addr never triggers a guest
fault that sets htval.

[1] https://gitlab.com/qemu-project/qemu/-/work_items/4955

AI-used-for: tests
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4955
Fixes: 36a18664bafc ("target/riscv: Implement second stage MMU")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/cpu_helper.c                 |  24 ++-
 tests/tcg/riscv64/system/meson.build          |   5 +
 .../riscv64/test-htval-zero-access-fault.S    | 143 ++++++++++++++++++
 3 files changed, 169 insertions(+), 3 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-htval-zero-access-fault.S

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 23496f5517..59611e2f93 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -2148,6 +2148,24 @@ static void riscv_do_nmi(CPURISCVState *env, target_ulong cause, bool virt)
     riscv_cpu_set_mode(env, PRV_M, false);
 }
 
+static uint64_t get_guest_phys_fault_addr(CPURISCVState *env,
+                                          bool async,
+                                          uint32_t excp_cause)
+{
+    if (async) {
+        return 0;
+    }
+
+    switch (excp_cause) {
+    case RISCV_EXCP_LOAD_GUEST_ACCESS_FAULT:
+    case RISCV_EXCP_STORE_GUEST_AMO_ACCESS_FAULT:
+    case RISCV_EXCP_INST_GUEST_PAGE_FAULT:
+        return env->guest_phys_fault_addr;
+    default:
+        return 0;
+    }
+}
+
 /*
  * Handle Traps
  *
@@ -2349,13 +2367,13 @@ void riscv_cpu_do_interrupt(CPUState *cs)
                                          env->priv);
                 env->hstatus = set_field(env->hstatus, HSTATUS_SPV, true);
 
-                htval = env->guest_phys_fault_addr;
+                htval = get_guest_phys_fault_addr(env, async, cause);
 
                 virt = false;
             } else {
                 /* Trap into HS mode */
                 env->hstatus = set_field(env->hstatus, HSTATUS_SPV, false);
-                htval = env->guest_phys_fault_addr;
+                htval = get_guest_phys_fault_addr(env, async, cause);
             }
             env->hstatus = set_field(env->hstatus, HSTATUS_GVA, write_gva);
         }
@@ -2395,7 +2413,7 @@ void riscv_cpu_do_interrupt(CPUState *cs)
                 env->mstatus = set_field(env->mstatus, MSTATUS_GVA, 1);
             }
 
-            mtval2 = env->guest_phys_fault_addr;
+            mtval2 = get_guest_phys_fault_addr(env, async, cause);
 
             /* Trapping to M mode, virt is disabled */
             virt = false;
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 3eec2cc6d0..ecf518d279 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -191,6 +191,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-htval-zero-access-fault.S': {
+    'cflags': cflags + ['-march=rv64gcvh'],
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-htval-zero-access-fault.S b/tests/tcg/riscv64/test-htval-zero-access-fault.S
new file mode 100644
index 0000000000..516eab2f3d
--- /dev/null
+++ b/tests/tcg/riscv64/test-htval-zero-access-fault.S
@@ -0,0 +1,143 @@
+/*
+ * Test that htval/mtval2 are zero when a load access fault is raised
+ * because a G-stage page table read hits a physical address with no
+ * memory.  This is not a guest-page fault, so the CSRs must not
+ * carry a guest physical address.
+ *
+ * Reduced from the reproducer attached to
+ * https://gitlab.com/qemu-project/qemu/-/work_items/4955.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define LOAD_ACCESS_FAULT	5
+
+#define mstatus_MPP_S		(1 << 11)
+#define hstatus_SPV		(1 << 7)
+#define hstatus_SPP		(1 << 8)
+
+#define CSR_MTVAL2		0x34b
+
+/* No memory is mapped here in the virt machine. */
+#define NOMEM			0x2000000000
+
+/* Start of RAM in the virt machine, see semihost.ld. */
+#define RAM_BASE		0x80000000
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, m_trap
+	csrw	mtvec, t0
+	lla	t0, hs_trap
+	csrw	stvec, t0
+
+	/* Allow S-mode access through PMP (NAPOT, RWX).  */
+	li	t0, -1
+	csrw	pmpaddr0, t0
+	li	t0, 0x1f
+	csrw	pmpcfg0, t0
+
+	/*
+	 * G-stage root table (Sv39x4):
+	 * - entry 0 is a non-leaf PTE (V=1, R=W=X=0) pointing to a page
+	 *   with no memory.
+	 * - entry 2 identity maps the 1 GiB at RAM_BASE (our code) as a
+	 *   leaf with V, R, W, X, U, A, D set.
+	 */
+	lla	t0, gstage_root_pt
+	li	t1, ((NOMEM >> 12) << 10) | 1
+	sd	t1, 0(t0)
+	li	t1, ((RAM_BASE >> 12) << 10) | 0xdf
+	sd	t1, 16(t0)
+
+	srli	t0, t0, 12
+	li	t1, (8 << 60)
+	or	t0, t0, t1
+	csrw	hgatp, t0
+	hfence.gvma
+
+	/* GVA == GPA. */
+	csrw	vsatp, zero
+
+	/* Phase 0: the access fault is taken into M-mode. */
+	li	s0, 0
+	csrw	medeleg, zero
+
+enter_vs:
+	/* sret into VS-mode (SPV=1, SPP=1) */
+	li	t0, hstatus_SPV | hstatus_SPP
+	csrs	hstatus, t0
+	lla	t0, vs_payload
+	csrw	sepc, t0
+	sret
+
+vs_payload:
+	/*
+	 * The VS-stage is Bare, so the G-stage walk starts right away
+	 * and reads the PTE from NOMEM: load access fault.  Use a
+	 * non-zero GPA, otherwise a stale htval could not be told apart
+	 * from zero.
+	 */
+	li	t0, 0x1000
+	ld	t1, 0(t0)
+	j	_fail
+
+m_trap:
+	csrr	t0, mcause
+	li	t1, LOAD_ACCESS_FAULT
+	bne	t0, t1, _fail
+	csrr	t0, CSR_MTVAL2
+	bnez	t0, _fail
+	bnez	s0, _fail
+
+	/* Phase 1: delegate the access fault to HS-mode and try again. */
+	li	s0, 1
+	li	t0, (1 << LOAD_ACCESS_FAULT)
+	csrw	medeleg, t0
+	j	enter_vs
+
+hs_trap:
+	csrr	t0, scause
+	li	t1, LOAD_ACCESS_FAULT
+	bne	t0, t1, _fail
+	csrr	t0, htval
+	bnez	t0, _fail
+	/* We must have gone through the M-mode phase first. */
+	beqz	s0, _fail
+
+	li	a0, 0
+	j	_exit
+
+_fail:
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
+	.balign	16
+semiargs:
+	.space	16
+
+# Root G-stage page table (16 KiB aligned for Sv39x4)
+.section .bss
+	.align 14
+gstage_root_pt:
+	.space 16384
-- 
2.43.0


