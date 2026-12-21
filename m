Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E076606CC75
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=oVwGxKNC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfhfC-0005es-Ro; Mon, 21 Dec 2026 12:59:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xfhfA-0005eK-Qc; Mon, 21 Dec 2026 12:59:08 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xfhf8-0001V8-Dx; Mon, 21 Dec 2026 12:59:08 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLFUHnG2096872; Mon, 21 Dec 2026 17:59:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pp1; bh=/b2l4HQyP9KlzRjMjuxf7r1ACLE8hX
 pzh/l/II0uZbY=; b=oVwGxKNCZ+LQ0DkPrM/zfo96NM4XwHcS+4fUzFR5n7wWM1
 MmUNJFeqouEtjs+qw5jzt01wBhloFXExeANRjUBIgtSwNV5GyCvmO3d6LuZbY4ki
 h3UeuY04b4/7EvgsDtZAZ94Uhk37OtBATcTtvr/Ye+uPKiw0YuOcbkS2R4r2rclf
 FQmgeZiEYfKO3TYPXTNOi6tqSD8jneCoJ1dqFO+DGGIae+4bJYDvuHCWvLqx8xU0
 Q8LKggu12nf56PXSqanadj9kvd79OITSVqBK8r+ixU4VANm3rfiWyyIFDZftGL/g
 SUBHw9GJI59PRe61lJgQ5b80PquxnQ2xLvoLOwug==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp5222t-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 17:59:03 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLFYHAc3599663; Mon, 21 Dec 2026 17:59:02 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6xydj3v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 17:59:02 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BLHx1Oj13959776
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 21 Dec 2026 17:59:01 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 796615804B;
 Mon, 21 Dec 2026 17:59:01 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id AD31B58055;
 Mon, 21 Dec 2026 17:59:00 +0000 (GMT)
Received: from fedora (unknown [9.5.7.39])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
 Mon, 21 Dec 2026 17:59:00 +0000 (GMT)
Date: Mon, 21 Dec 2026 23:37:33 +0530
From: Amit Machhiwal <amachhiw@linux.ibm.com>
To: Utkarsh Verma <uverma@linux.ibm.com>
Cc: qemu-devel@nongnu.org, qemu-ppc@nongnu.org,
 Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-stable@nongnu.org
Subject: Re: [PATCH v2 1/3] spapr: nested: Check guest state buffer len in
 H_GUEST_{GET, SET}_STATE
Message-ID: <20261221215952.ea254049-65-amachhiw@linux.ibm.com>
Mail-Followup-To: Utkarsh Verma <uverma@linux.ibm.com>, 
 qemu-devel@nongnu.org, qemu-ppc@nongnu.org, Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>,
 qemu-stable@nongnu.org
References: <20261130104850.190510-1-uverma@linux.ibm.com>
 <20261130104850.190510-2-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130104850.190510-2-uverma@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfXyragGJDA5ed+
 GsHeWsJuZ7UYd+C/7qsv+UtdPxjb15onrZCdpE37bt0z201RFiRA9cIjzC5jlljImyzt0sVQ6H1
 xMPjE8mszVLzRyHlZuByqw47ewy5i10=
X-Proofpoint-GUID: m59lC_Jlf5WU7OT5Ud6AYfqSjnzdWsy-
X-Proofpoint-ORIG-GUID: ga-itzSxXL7YptJWcq1We8OdZ-bvfHVH
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2968e7 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=p0WdMEafAAAA:8
 a=69wJf7TsAAAA:8 a=VnNF1IyMAAAA:8 a=iMvUrFzJH0DbuKndJhkA:9 a=CjuIK1q_8ugA:10
 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX0SU215ph95AH
 d1fV2vpX/LahNLWtr6GF9lIHTrU1Q7sBmf0JRWIu+AtUOjiC6O8SfW40Fg8SfEgjTKVSuEeIxVK
 bjgVlR5quFo2dQ7NcJup2Q2rEVBDqQGe2z0CEEFYM5uxc32F820sQXX4KM8ZNdifqofRBqvqOKI
 I2ltzmH2xfpURG5Y4hFs0WnSDmf7VpMFgEYitbwqV7y/BEDNgujSkQEaig7y1gY8hvIXBr2LqBH
 Ac0sdX62elug/ljnLCWUk3ar8HHHtZ+1ye5Tj+fYXmbHl+XDPcX6l9Kkm7Fkmg3BBGuJNzrZYH6
 rUM5Mb7dyTIrMw8mMThPlmnLw+KLRknff0lEui+v+xjo9BW8ihqA/kh1Q9Q25O9UG0bfLqVf6LN
 6Z6pVF1dfE2CaZ0LXT+Lym+Uz5tOcqL10hBjQ65cg++f1prXU6mOIpEd9+YnXoC+eDbJId9BYD/
 ijj8hG4n10V6Ald4BKQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1011 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=amachhiw@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Utkarsh,

Thanks for addressing the review comments in v1 and sending the v2.

On 2026/11/30 04:18 PM, Utkarsh Verma wrote:
> Add validations to check for guest state buffer length before accessing
> the element header (id, size) and value fields to avoid out of bound
> memory reads. Also, do the similar fix in log_element() function.
> 
> Fixes: 64c43909b297 ("spapr: nested: Introduce H_GUEST_[GET|SET]_STATE hcalls.")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4741
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>

The patch also replaces assert(len >= 4), which a guest can trigger with
buflen < 4 and which aborts QEMU.  Could you mention that in the commit
message?  It helps the stable maintainers.

> ---
>  hw/ppc/spapr_nested.c | 16 +++++++++++++---
>  1 file changed, 13 insertions(+), 3 deletions(-)
> 
> diff --git a/hw/ppc/spapr_nested.c b/hw/ppc/spapr_nested.c
> index 10cf634da1..35b5ae9785 100644
> --- a/hw/ppc/spapr_nested.c
> +++ b/hw/ppc/spapr_nested.c
> @@ -1104,7 +1104,11 @@ static void log_element(struct guest_state_element *element,
>      qemu_log_mask(LOG_GUEST_ERROR, "h_guest_%s_state id:0x%04x size:0x%04x",
>                    gsr->flags & GUEST_STATE_REQUEST_SET ? "set" : "get",
>                    be16_to_cpu(element->id), be16_to_cpu(element->size));
> -    qemu_log_mask(LOG_GUEST_ERROR, "buf:0x%016"PRIx64" ...\n",
> +    if (be16_to_cpu(element->size) < 8) {
> +        qemu_log_mask(LOG_GUEST_ERROR, "\n");
> +        return;
> +    }
> +    qemu_log_mask(LOG_GUEST_ERROR, " buf:0x%016"PRIx64" ...\n",
>                    be64_to_cpu(*(uint64_t *)element->value));

This fixes the over-read I mentioned in v1.  Both callers run after the new
payload length check, so for size >= 8 the 8 byte read is inside the buffer.

>  }
>  
> @@ -1117,7 +1121,9 @@ static bool guest_state_request_check(struct guest_state_request *gsr)
>      uint16_t id, size;
>  
>      /* gsb->num_elements = 0 == 32 bits long */
> -    assert(len >= 4);
> +    if (len < (int64_t)sizeof(gsb->num_elements)) {

<snip>

> +        if (len < (int64_t)offsetof(struct guest_state_element, value)) {

<snip>

> +        if (len < (int64_t)(offsetof(struct guest_state_element, value) +
> +                            size)) {

The length checks look right to me: the header and the payload are each checked
against the remaining len before they are read, and len is only reduced after
that.  The (int64_t) casts also take care of the signedness comment from v1.

So, with the commit log fixed, please feel free to add:

Reviewed-by: Amit Machhiwal <amachhiw@linux.ibm.com>

Thanks,
Amit

