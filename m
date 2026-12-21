Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8A7606A33A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BQvUUXsP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfdMJ-0000gH-7D; Mon, 21 Dec 2026 08:23:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xfdMF-0000fS-88; Mon, 21 Dec 2026 08:23:20 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xfdMD-00026E-FS; Mon, 21 Dec 2026 08:23:18 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBUREr4005036; Mon, 21 Dec 2026 13:23:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=EL+1vzUGnGLFN0XVH
 Y+FBA5zo9YfWHewtzGIgTuDDm4=; b=BQvUUXsPf9/mA3KrcbVw8qceYRGfOc7TC
 U4i0N+lhk7cOZWY6if3dMB2n2WCAHiwq3K6f2Z6dFfAc+EL3Gddn8mOfH+i6Ii2/
 XNU3qB3mde71hN1BmoJAb+FDtVSJadn3LlXZc5kROwpJCfi0BJHFAXvHMMeUSGDs
 Cd87KwrV3L3Q8Xs60m4sDJFLhuVo9f3DjCiJQgu7Zw2KhBMQokxOGFHTqQTVuaGY
 OjGBZZ08QdLSYcmigMy3P1ppat08dR1fmmogjOU/BBMpBWQRbNEHHSNOjVKrV/+E
 RDLhOhJeq32oo9TBzkOIn4SbYghP2bABkcKZ/BWFlIGA+Xhd3U3WQ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpm0r6g-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 13:23:15 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBYGvo264843; Mon, 21 Dec 2026 13:23:14 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rgvr93-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 13:23:14 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BLDNDJu53608954
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 21 Dec 2026 13:23:13 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 14F5558061;
 Mon, 21 Dec 2026 13:23:13 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 571DF5803F;
 Mon, 21 Dec 2026 13:23:10 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.39.20.4])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 21 Dec 2026 13:23:10 +0000 (GMT)
From: Narayana Murty N <nnmlinux@linux.ibm.com>
To: Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Glenn Miles <milesg@linux.ibm.com>, Gautam Menghani <gautam@linux.ibm.com>
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
Subject: [PATCH v2 2/2] hw/intc/pnv_xive: Reject TIMA accesses without a vCPU
Date: Mon, 21 Dec 2026 18:52:49 +0530
Message-ID: <20261221132249.65662-3-nnmlinux@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221132249.65662-1-nnmlinux@linux.ibm.com>
References: <20261221132249.65662-1-nnmlinux@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXw8Dq8a+F53mK
 9PP1LM2yKvO88d14ZUEBZW2jEQ7o/KNpkTDCdW62D1pfe2m6W9nUwdrl7p9e9T040G457hnpAh7
 xRRlgVq6ErF7dqigayePl3oEUtY3jLwXBHBCRudH1okaq5n8bhMOyHpsD3mgCJh19q0MCO13kPt
 w8zjlKb0ep9CJRGaPFnj2jZZPh3JY3A0rR8PIJ3s/t+BfwnN3xizy6v40oS1Vq8QI4J/9dhxtK8
 qs/JLZIlCzZ7F38PHq0bGwTftdO1+WbEhNw9Jxr6Is3Ncc2k0mtPqMc2Ard1gUMuq7KdFH/6xiV
 ps3NzCTzHGQqnVzbWzD3H52PaojTS5yXEp7YzOWDvfTud0mQ/9YLIZ9kUGJqrH7LV9yEf6or6eQ
 1uGqgUnj+eGRnaOnEeb+5wpwrOtJF3nz+x3nEbXl2cnLJUplw3CckjXq6Vi4V8iuN8z0hUd4c2/
 /LpaPPjbrcHtzCdFnYA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX62LSq7rai1XB
 jEKFMCKeXwqwdhHFehj9IUsbgbU3nKr+4DAONqHo9Xra/oqj1vtgKdiDlo7FYDpHa/7AniWzOCy
 W1oiX6z5jriUdbEJ0ag6u6eLpcVQeuk=
X-Proofpoint-GUID: _S1F9OVtOd_FTGrBSexZxAEms_nP6BbY
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b292843 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=bapKxF2XlznxiBlqipAA:9
X-Proofpoint-ORIG-GUID: KyTPFxNTc31gXaHdttMGGIlA5x9w-kVm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210031
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=nnmlinux@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Amit Machhiwal <amachhiw@linux.ibm.com>

The PowerNV XIVE and XIVE2 TIMA MMIO handlers use current_cpu to find
the thread context, as the spapr XIVE TIMA does. Once CQ_TM_BAR is
programmed through XSCOM, the TIMA is mapped into system memory and a
TIMA access made outside a vCPU context, such as through qtest, hits a
NULL current_cpu in ppc_cpu_pir() and crashes QEMU.

Add a MemoryRegionOps.valid.accepts callback to pnv_xive_tm_ops and
pnv_xive2_tm_ops to reject accesses without a vCPU before they reach the
TIMA handlers, while leaving normal vCPU accesses unchanged.

Reproducer:

  writeq 0x000603fc10084048 0xc006030203180000
  read 0x0006030203180000 0x4

run with "-machine powernv -accel tcg -nodefaults -display none -qtest
stdio".

  Before: ../hw/ppc/ppc.c:1538:18: runtime error: member access within
          null pointer of type 'struct PowerPCCPU', core dumped.
  After:  The read is rejected and QEMU exits cleanly.

Signed-off-by: Amit Machhiwal <amachhiw@linux.ibm.com>
Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 hw/intc/pnv_xive.c  | 7 +++++++
 hw/intc/pnv_xive2.c | 7 +++++++
 2 files changed, 14 insertions(+)

diff --git a/hw/intc/pnv_xive.c b/hw/intc/pnv_xive.c
index 13ac2c6ccb..ba1375c323 100644
--- a/hw/intc/pnv_xive.c
+++ b/hw/intc/pnv_xive.c
@@ -1646,6 +1646,12 @@ static uint64_t pnv_xive_tm_read(void *opaque, hwaddr offset, unsigned size)
     return xive_tctx_tm_read(XIVE_PRESENTER(xive), tctx, offset, size);
 }
 
+static bool pnv_xive_tm_accepts(void *opaque, hwaddr addr, unsigned size,
+                                bool is_write, MemTxAttrs attrs)
+{
+    return current_cpu != NULL;
+}
+
 const MemoryRegionOps pnv_xive_tm_ops = {
     .read = pnv_xive_tm_read,
     .write = pnv_xive_tm_write,
@@ -1653,6 +1659,7 @@ const MemoryRegionOps pnv_xive_tm_ops = {
     .valid = {
         .min_access_size = 1,
         .max_access_size = 8,
+        .accepts = pnv_xive_tm_accepts,
     },
     .impl = {
         .min_access_size = 1,
diff --git a/hw/intc/pnv_xive2.c b/hw/intc/pnv_xive2.c
index ae424d01c4..62e561850f 100644
--- a/hw/intc/pnv_xive2.c
+++ b/hw/intc/pnv_xive2.c
@@ -2256,6 +2256,12 @@ static uint64_t pnv_xive2_tm_read(void *opaque, hwaddr offset, unsigned size)
     return xive_tctx_tm_read(xptr, tctx, offset, size);
 }
 
+static bool pnv_xive2_tm_accepts(void *opaque, hwaddr addr, unsigned size,
+                                 bool is_write, MemTxAttrs attrs)
+{
+    return current_cpu != NULL;
+}
+
 static const MemoryRegionOps pnv_xive2_tm_ops = {
     .read = pnv_xive2_tm_read,
     .write = pnv_xive2_tm_write,
@@ -2263,6 +2269,7 @@ static const MemoryRegionOps pnv_xive2_tm_ops = {
     .valid = {
         .min_access_size = 1,
         .max_access_size = 8,
+        .accepts = pnv_xive2_tm_accepts,
     },
     .impl = {
         .min_access_size = 1,
-- 
2.54.0


