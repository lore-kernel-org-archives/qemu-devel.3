Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C017D606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 04:55:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nZadRUzO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfVQJ-0000oO-95; Sun, 20 Dec 2026 23:54:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xfVPx-0000lW-2E; Sun, 20 Dec 2026 23:54:45 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xfVPv-0005Ss-E9; Sun, 20 Dec 2026 23:54:36 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL10LTi4188442; Mon, 21 Dec 2026 04:54:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=fyYNGClxjko6ohvSR2ThFFIoF89IatCn07g7SI1j3
 mE=; b=nZadRUzOR5RL6e8v/ym0GwE8Fqtsm4dqd/rtKjQSjzJwyLxRkKIjYHDIw
 a4yFUNTdYRZ2f0V8CWyzmD6lELVPN0mqwwY4lddC5bZYDVOMfGLq14ok0/Syu71p
 3qzz9kPMrgm4QPANs3J7ddEZ4MSWzpvCzgHfqm+t9wUU78lsq4BPm0VZlP1q97kc
 vUS3jRXIYSsVWpaQh3KweKuHWh4q4/TyVY2UjEqaTk3tJJWrataHEojXHKiQEDyi
 QQl2X9TpY78BS7rQT04BSFMggpjoWgNt5ZiaI6T34lJ94xccqLEgiiMKiyiu+9aA
 yrWliukrZtRnXZUMLiJAyP4GEWjvA==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmk71wj-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 04:54:31 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL4aeIc2159717; Mon, 21 Dec 2026 04:54:31 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvbhte-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 04:54:31 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BL4sT9224773212
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 21 Dec 2026 04:54:29 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A96FA58059;
 Mon, 21 Dec 2026 04:54:29 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 22D3158058;
 Mon, 21 Dec 2026 04:54:27 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.bl1-in.ibm.com (unknown [9.123.0.66])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 21 Dec 2026 04:54:26 +0000 (GMT)
From: Narayana Murty N <nnmlinux@linux.ibm.com>
To: Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Glenn Miles <milesg@linux.ibm.com>, Gautam Menghani <gautam@linux.ibm.com>
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
Subject: [PATCH v1] hw/intc/spapr_xive: Reject TIMA accesses without a vCPU
Date: Mon, 21 Dec 2026 10:24:22 +0530
Message-ID: <20261221045422.2688-1-nnmlinux@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: KYmeXu9hUUMXgB1koLRPElMrxC0ljtTw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX2A1J6CBgBltA
 yKSGI3RpmkD/00naumslU/XZUnndsdRcGdhdyycqpnoJ5rpdLvSz5rRyLf2sYpcekYNFRQwW8bu
 jYgbfgBXaScyH2SKA3keps3AgbeHJHc=
X-Proofpoint-ORIG-GUID: 3cnBZzNLzJ_n0a_TFucaAZdoUosoRZjz
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b28b107 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=p0WdMEafAAAA:8 a=VnNF1IyMAAAA:8
 a=6cYZVSrQHKaOvmxmNeQA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX674SHMiGFcxx
 FlfhobI17qQvib1o23eERKDt5XW5dmF8hboZr68/uIuiNg/mAXJn6EaotlPGn0lY7/iMoLOtJ1f
 Sl0cDxFE3iuAFzmhwNgZTzDNytleanYWpZjoOEAO7PxtSc0xJbN1YpS9xsOgfd1hARJ7saH3Ett
 8xNqDFkMd3XFXKsnbHr3R2Dyea6mQNgXdL+HFKucYUGY70VlezxSy0AO9Vd6yKEPrI25i0xzOnh
 2sViKuwgBvQTy8VvzeUrsR8JzVJ5JR9JwvkL1Lzn+zYWjKY1GGC/0a7gquCOumuN3s/pCIX1I0K
 TqlbwTs66jwzWL0EYixR33shkiSqxMJq0LvOZZb4snmksufWk7FuEvLQt1TKuKnu1qeXuNtcBtw
 4WlD/Agje64MvpGABkKO2Z17j0CW7lAWahZOLS9s4O86d+kxz1I/n6+fOY+VOVrkyMdubsZGCUy
 i2zJv2wGLT6OHOsUiKw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210012
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=nnmlinux@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The XIVE TIMA is banked per CPU thread. Its MMIO read and write
handlers use current_cpu to obtain the corresponding thread context.

When accessed outside a vCPU context, such as through qtest,
current_cpu is NULL, causing a NULL pointer dereference in
spapr_cpu_state() and crashing QEMU.

Add a MemoryRegionOps.valid.accepts callback to reject accesses
without a vCPU before reaching the TIMA handlers, while leaving
normal vCPU accesses unchanged.

Verified with a UBSan-enabled build using a qtest TIMA read:

  Before: NULL pointer dereference in spapr_cpu_state(), abort (134).
  After:  Read completes without UBSan errors; QEMU remains running
          until terminated by timeout (124).

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5021
Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 hw/intc/spapr_xive.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/hw/intc/spapr_xive.c b/hw/intc/spapr_xive.c
index c30dace4e2..ccfe06617a 100644
--- a/hw/intc/spapr_xive.c
+++ b/hw/intc/spapr_xive.c
@@ -227,6 +227,13 @@ static uint64_t spapr_xive_tm_read(void *opaque, hwaddr offset, unsigned size)
     return xive_tctx_tm_read(XIVE_PRESENTER(opaque), tctx, offset, size);
 }
 
+static bool spapr_xive_tm_accepts(void *opaque, hwaddr addr, unsigned size,
+                                  bool is_write, MemTxAttrs attrs)
+{
+    /* The TIMA is banked per thread: it requires a vCPU */
+    return current_cpu != NULL;
+}
+
 const MemoryRegionOps spapr_xive_tm_ops = {
     .read = spapr_xive_tm_read,
     .write = spapr_xive_tm_write,
@@ -234,6 +241,7 @@ const MemoryRegionOps spapr_xive_tm_ops = {
     .valid = {
         .min_access_size = 1,
         .max_access_size = 8,
+        .accepts = spapr_xive_tm_accepts,
     },
     .impl = {
         .min_access_size = 1,
-- 
2.54.0


