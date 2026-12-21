Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 191AA606A334
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RSl7J91U
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfYXR-0005XR-S8; Mon, 21 Dec 2026 03:14:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gautam@linux.ibm.com>)
 id 1xfYXN-0005Um-LI; Mon, 21 Dec 2026 03:14:29 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gautam@linux.ibm.com>)
 id 1xfYXL-0006rk-SB; Mon, 21 Dec 2026 03:14:29 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL80DJ3924258; Mon, 21 Dec 2026 08:14:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pp1; bh=tlN970dIiW3dytgHRQmFBy7FNZrb48
 3DLvfiq64dhS8=; b=RSl7J91UsCLFxgvr8eUIL+WcD0ClyxLvKxLZC9hxrdnNg8
 iqEcSYQQ4kdRIWBxv3Lm7ukJB6SUrHXRfI5jhzQPATVnXs+qLFZACn5TV+M+Fa+5
 0O2tCu5BBrcpZMpg6l8iYlnZDF+CfE5DzPndf7BNUkfgIaOVivDbckfETlBUB6C2
 M5tGScJCCsLao7LqNikMoaj9SHgsOWmKtDdPqdPRwpFjzmSLWhcEBbxx228r3WTU
 B1RJA9LZtsmrneHHUE7QXOZ2/J7koaebBzk5Di8z1IrhTIvfAERX/AYJg0zGl3/X
 2JcOOgOfoVHv8f+4/eul1589HYq+Hz+++tgmK7Aw==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkusqnrp-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 08:14:23 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL7oMG4399831; Mon, 21 Dec 2026 08:14:22 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp58jv05s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 08:14:22 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BL8EL079241142
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 21 Dec 2026 08:14:21 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 29B8C58051;
 Mon, 21 Dec 2026 08:14:21 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 826FA58062;
 Mon, 21 Dec 2026 08:14:18 +0000 (GMT)
Received: from li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com (unknown
 [9.124.212.153])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTPS;
 Mon, 21 Dec 2026 08:14:18 +0000 (GMT)
Date: Mon, 21 Dec 2026 13:44:14 +0530
From: Gautam Menghani <gautam@linux.ibm.com>
To: Narayana Murty N <nnmlinux@linux.ibm.com>
Cc: Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
Subject: Re: [PATCH v1] hw/intc/spapr_xive: Reject TIMA accesses without a vCPU
Message-ID: <ayjbwkvd2To4ig-t@li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com>
References: <20261221045422.2688-1-nnmlinux@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221045422.2688-1-nnmlinux@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX3NEzoyLwXiyg
 5yo9d4OmB8j67sYZNvjEeIPSyh9ZBmpNoakurXym/07ZWnxh1q6vcIqhfpXvENP83FzPQgLYo7y
 lcFfvn2MKjxW1cUYrURZAIZKNtDAADNMvuSvZo5NJFPdHgRpZtveWtqTNJ+NUExp8pMEUk9WQ86
 GTU9A5J/iVAgoEF94zAS+KsbPJ471FASPEnLMcac5fEN+6upP5m8QHbI9qTJHrhhxiIfGqLxrPO
 jd8oOh5TxnWg/V1zU7frhZzQ+yEAZhoKD06zsKITnzA6f5Hzp5NcQ3dkogwUos1EK2VPWqDamUL
 SVZY1EyJ/VAJ4TErGeWzlb6Wx8Hq9PQxqgblCWTSoxIbCInmfrfYLfnyGlgyqbpBTxcacoaFX4q
 rnoZ0576RNfQhi3ohnEG02RLqbtZIC3D2lHoPQPMyNk1gKdDsgty4ZXOJaiTgZdoL3HSFPUhoyz
 qFoGXzdijiwIpWR9d5g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX9cIAYD4TDFVc
 9stEuzYvTRvKlKb9n5JCO+a3HGf33WGorEPm4gCgTcI+XIyiS0cCpiaHmFG/Rq6f4MbBGGhAnQf
 YqCCE9HjnMnRfHGOEo9UGWxJAWR3eEU=
X-Authority-Analysis: v=2.4 cv=U6oHnuru c=1 sm=1 tr=0 ts=6b28dfdf cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=p0WdMEafAAAA:8
 a=VnNF1IyMAAAA:8 a=hNkKqBbp_V6aiCxd1agA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: rM8ZSrtMiXWZcKMjzBbnLoBLD3sGVpbD
X-Proofpoint-GUID: cNccM8D6xJIPa0J1AB9H5lvbbvxLVaf8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 adultscore=0
 malwarescore=0 spamscore=0 suspectscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210022
Received-SPF: pass client-ip=148.163.156.1; envelope-from=gautam@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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

On Mon, Dec 21, 2026 at 10:24:22AM +0530, Narayana Murty N wrote:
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

Small correction: In case of PowerNV linux, we do not have any vCPUs, so
we end up using the HW page of TIMA (see XIVE_TM_HW_PAGE) which is a
physical connection to the CPU, i.e, XIVE works with CPUs also, not just
vCPUs.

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

Same as above, the comment should say CPU instead of vCPU.

With above small changes,

Reviewed-by: Gautam Menghani <gautam@linux.ibm.com>

> +
>  const MemoryRegionOps spapr_xive_tm_ops = {
>      .read = spapr_xive_tm_read,
>      .write = spapr_xive_tm_write,
> @@ -234,6 +241,7 @@ const MemoryRegionOps spapr_xive_tm_ops = {
>      .valid = {
>          .min_access_size = 1,
>          .max_access_size = 8,
> +        .accepts = spapr_xive_tm_accepts,
>      },
>      .impl = {
>          .min_access_size = 1,
> -- 
> 2.54.0
> 

