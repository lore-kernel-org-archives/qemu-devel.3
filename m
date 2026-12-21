Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46BCC606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dbf6x0EX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbH2-00054u-3i; Mon, 21 Dec 2026 06:09:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xfbGz-000547-Ad; Mon, 21 Dec 2026 06:09:45 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xfbGx-00017n-18; Mon, 21 Dec 2026 06:09:45 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL80Hgk1069221; Mon, 21 Dec 2026 11:09:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pp1; bh=YURtvjubTxtvxW2D8Yh2FEOzXW1+54
 Pk0aaSgdJyeBc=; b=dbf6x0EXlltvubu3rWlA4bwlHX5KRXOybuYCm0I/fNwahZ
 YnGKB5ULSqM2R9zx72CJ6ftVXmN6NGcsGsS10E7dVUYzXv7WIDLmcUE/w1qZVRBF
 /9DCOCpYAkpqG3yqBZ0udgD9bu9zG8BEQrO02Hkx0MKyQuJOECbvSFlH4sLWV6el
 yorVIYlYN80U4vp22KDtRY/L81AZ44G8tKk8WAt9cxDeGOZWN5BrtOqapI6KEa+f
 jGiDmzv9JM1w2m42wygxl/ZSV4uZtjlceUSNRipnJXXnYATVgtnKpjx8ZTYP2LTF
 nSVuiZPzOy6jwmduudZNy+XutQXceO+GybOJrGTA==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp508n4-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 11:09:39 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL7oVL8025631; Mon, 21 Dec 2026 11:09:38 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rgvcnm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 11:09:38 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BLB9afS38208076
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 21 Dec 2026 11:09:37 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 94BB35805A;
 Mon, 21 Dec 2026 11:09:36 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2DC9358056;
 Mon, 21 Dec 2026 11:09:36 +0000 (GMT)
Received: from fedora (unknown [9.5.7.39])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTPS;
 Mon, 21 Dec 2026 11:09:36 +0000 (GMT)
Date: Mon, 21 Dec 2026 16:48:11 +0530
From: Amit Machhiwal <amachhiw@linux.ibm.com>
To: Narayana Murty N <nnmlinux@linux.ibm.com>
Cc: Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Glenn Miles <milesg@linux.ibm.com>, Gautam Menghani <gautam@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
Subject: Re: [PATCH v1] hw/intc/spapr_xive: Reject TIMA accesses without a vCPU
Message-ID: <20261221161102.1227f922-c4-amachhiw@linux.ibm.com>
Mail-Followup-To: Narayana Murty N <nnmlinux@linux.ibm.com>, 
 Nicholas Piggin <npiggin@gmail.com>, Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Glenn Miles <milesg@linux.ibm.com>, Gautam Menghani <gautam@linux.ibm.com>,
 qemu-ppc@nongnu.org, qemu-devel@nongnu.org
References: <20261221045422.2688-1-nnmlinux@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221045422.2688-1-nnmlinux@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOCBTYWx0ZWRfX3yxrLQv/5w0F
 muAwIIfaM1jHNIOH0UQytZvoJeXF0sKRPESpngJhM1CEqcZKsU/A7qF1G1p7WH2oYUB1HViI2ON
 mn5eNVXBXE55QOnEKRrvQLKYLv3GNTQ=
X-Proofpoint-GUID: 34B8zdYRxZYVO7YONe2vfJlz1evBZcMG
X-Proofpoint-ORIG-GUID: 96v-l52vvzPGSSny1Vh71mcgML-VuGMi
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2908f3 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=p0WdMEafAAAA:8
 a=VnNF1IyMAAAA:8 a=ifkPm-jWBtq0Rl7nmqgA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOCBTYWx0ZWRfXyxGq4W1IOF2p
 NnT2VIRuaxIu2LSBe/pSpe3QREs8rtppRxKTcs7SHmOli6M2x14eUxiAOk92yqsJqBBDSLGTTdG
 UcP/KGXsoMKuT4imRzwBAMenv9Gbm3pDGhDjw9ljN3sLz0etE7yshf9Xep8Fa69XQKqvlDiekrS
 Kjkb6sK39ubBHJrUof4obVsozyGKwScpPGMZjcIyuhbU4cbkMnLwuLMlkY7XqWriOdk5+DxTBt6
 xQp+Li00s8G+9Lb2di7L+BedDovzIzlo887FTtZevu0C+djzTiOiPicQaIfMkOG0vQZ5RoCdXqr
 CbEZOClALe3o2pMyrtMKpZ08gREGkn1+TRzDV3WmHW2Eat4VHsds/wLvSJ+dO7RebKy5Lq/JnwJ
 GNQkQJwLrHkHcB3EyOiCdeTE0+LYwAzCOXfiG+mWLniSdP9c06rRrWt9vVB0KdNGd3+RZrW5tXH
 U9YWRzNG5wn8gps5Svg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210028
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=amachhiw@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Narayana,

Thanks for the patch.  Please find my review comments below:

On 2026/12/21 10:24 AM, Narayana Murty N wrote:
> The XIVE TIMA is banked per CPU thread. Its MMIO read and write
> handlers use current_cpu to obtain the corresponding thread context.
> 
> When accessed outside a vCPU context, such as through qtest,
> current_cpu is NULL, causing a NULL pointer dereference in
> spapr_cpu_state() and crashing QEMU.
> 
> Add a MemoryRegionOps.valid.accepts callback to reject accesses
> without a vCPU before reaching the TIMA handlers, while leaving
> normal vCPU accesses unchanged.
> 
> Verified with a UBSan-enabled build using a qtest TIMA read:
> 
>   Before: NULL pointer dereference in spapr_cpu_state(), abort (134).
>   After:  Read completes without UBSan errors; QEMU remains running
>           until terminated by timeout (124).
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5021
> Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
> ---
>  hw/intc/spapr_xive.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/hw/intc/spapr_xive.c b/hw/intc/spapr_xive.c
> index c30dace4e2..ccfe06617a 100644
> --- a/hw/intc/spapr_xive.c
> +++ b/hw/intc/spapr_xive.c
> @@ -227,6 +227,13 @@ static uint64_t spapr_xive_tm_read(void *opaque, hwaddr offset, unsigned size)
>      return xive_tctx_tm_read(XIVE_PRESENTER(opaque), tctx, offset, size);
>  }
>  
> +static bool spapr_xive_tm_accepts(void *opaque, hwaddr addr, unsigned size,
> +                                  bool is_write, MemTxAttrs attrs)
> +{
> +    /* The TIMA is banked per thread: it requires a vCPU */
> +    return current_cpu != NULL;
> +}
> +
>  const MemoryRegionOps spapr_xive_tm_ops = {
>      .read = spapr_xive_tm_read,
>      .write = spapr_xive_tm_write,
> @@ -234,6 +241,7 @@ const MemoryRegionOps spapr_xive_tm_ops = {
>      .valid = {
>          .min_access_size = 1,
>          .max_access_size = 8,
> +        .accepts = spapr_xive_tm_accepts,

The fix looks clean and correctly rejects non-vCPU TIMA accesses via
MemoryRegionOps.valid.accepts before spapr_xive_tm_read/write can dereference
current_cpu.  Verified that the qtest reproducer on `pseries,ic-mode=xive` no
longer crashes QEMU.

So, as for this patch:

Reviewed-by: Amit Machhiwal <amachhiw@linux.ibm.com>
Tested-by: Amit Machhiwal <amachhiw@linux.ibm.com>

Note:
=====
pnv_xive_tm_ops (in hw/intc/pnv_xive.c) and pnv_xive2_tm_ops (in
hw/intc/pnv_xive2.c) also dereference POWERPC_CPU(current_cpu) directly.  The
existing pseries reproducer ("read 0x0006030203180000 0x4") does not trigger
this on powernv, powernv9 or powernv10: it returns 0x00000000 and QEMU keeps
running.

The reason is that spapr_xive_realize() maps tm_mmio into system memory
unconditionally at realize time, whereas on PowerNV the TIMA is only added to
sysmem when firmware programs CQ_TM_BAR through XSCOM (pnv_xive_ic_reg_write() /
pnv_xive2_ic_cq_write() add the region when CQ_TM_BAR_VALID is set).  At cold
reset under qtest no firmware has run, CQ_TM_BAR_VALID is 0, so the read lands
in unassigned memory and never reaches the TM handlers.  Once CQ_TM_BAR is
configured via XSCOM (for example, with the reproducer like below), non-vCPU
accesses trigger the same NULL pointer dereference in ppc_cpu_pir(cpu).

  writeq 0x000603fc10084048 0xc006030203180000
  read 0x0006030203180000 0x4

and crashes as:

  ../hw/ppc/ppc.c:1538:18: runtime error: member access within null pointer of type 'struct PowerPCCPU'

  (run with: -machine powernv -accel tcg -nodefaults -display none -qtest stdio)


I confirmed that applying the same .valid.accepts callback to pnv_xive_tm_ops
and pnv_xive2_tm_ops fixes this: the read is rejected and QEMU exits cleanly
without the UBSan error or core dump.  Would you consider folding that into a
v2, or alternatively I can send it as a follow-up patch.  The change is:


diff --git a/hw/intc/pnv_xive.c b/hw/intc/pnv_xive.c
index 13ac2c6ccbf3..ba1375c32347 100644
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
index ae424d01c42f..62e561850f7a 100644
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


Thanks,
Amit


