Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF55C606A615
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 19:11:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AaoZCasR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfimi-0007wD-Do; Mon, 21 Dec 2026 14:11:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xfimg-0007vd-95; Mon, 21 Dec 2026 14:10:58 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xfimZ-0003sM-Fs; Mon, 21 Dec 2026 14:10:54 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLFUXO5709741; Mon, 21 Dec 2026 19:10:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pp1; bh=Yv1res2s/j4FN+vfDkCZywnyLyBtF9
 HOkb0Z72TU/Hc=; b=AaoZCasRPE+6tx4zPsHbvG7VnzMKll4A8BRadyBUoQaVu7
 yCum0rR7jW+e3qL99iqbE6mDRh2Vu3RzeTUDpgGHS4erra65/LoG/URgy38zRv9v
 KFh8hGT4yMTkArduJj452anaN9vtuyUWVlLmJEdKkuWH1kZO527GBjbF1S6o9NAc
 z+J7l7Tvvxueexc2DSg5A0VzHq8dkVBRJgLe0SgtCCZTEfP26PwYWUABkscYt6vb
 YIWTpcxgowBZQKR4CseMGVapaQcsg43O+TGPMCTkGlffaz8Y9X/i0qLlSX+GIY6W
 EqWrrI53202gNEAVtocP2c/wl0qEfAUKCmkZm2eA==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfqerk-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 19:10:46 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLFYIoi2873372; Mon, 21 Dec 2026 19:10:46 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mve4a6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 19:10:46 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BLJAivr9241230
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 21 Dec 2026 19:10:44 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6457B58066;
 Mon, 21 Dec 2026 19:10:44 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9D95558055;
 Mon, 21 Dec 2026 19:10:43 +0000 (GMT)
Received: from fedora (unknown [9.5.7.39])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
 Mon, 21 Dec 2026 19:10:43 +0000 (GMT)
Date: Tue, 22 Dec 2026 00:49:20 +0530
From: Amit Machhiwal <amachhiw@linux.ibm.com>
To: Utkarsh Verma <uverma@linux.ibm.com>
Cc: qemu-devel@nongnu.org, qemu-ppc@nongnu.org,
 Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-stable@nongnu.org
Subject: Re: [PATCH v2 2/3] spapr: nested: Fix the return codes for
 H_GUEST_{GET, SET}_STATE and H_GUEST_RUN_VCPU
Message-ID: <20261222000405.c1a7861d-cd-amachhiw@linux.ibm.com>
Mail-Followup-To: Utkarsh Verma <uverma@linux.ibm.com>, 
 qemu-devel@nongnu.org, qemu-ppc@nongnu.org, Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>,
 qemu-stable@nongnu.org
References: <20261130104850.190510-1-uverma@linux.ibm.com>
 <20261130104850.190510-3-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130104850.190510-3-uverma@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: PD_imHO4axrWSexHBnfBCzvY5YepPHjn
X-Proofpoint-GUID: s9dpgmXJReynQ7QlfRJii9zZpEdq1eBX
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2979b6 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=69wJf7TsAAAA:8
 a=VnNF1IyMAAAA:8 a=Mv0XTgYJyNb9LOP-nfQA:9 a=CjuIK1q_8ugA:10
 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfX0kvaV7yTYCqy
 dHjExdlnnprrSiZiNdDZDWwUERfiEKqnsqnBOwPAD/zvabH80dKfugRWGq30oU/2Szs7nCRxtNT
 qfjfuMCSZb+ALIFwHqGUaXJvH7lQTEI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfX6kkMnn/IWWOy
 4WnHkMZt72UhYQPxlwVUaMS/cVwixQ+liXLYbJNBuYJYezXE2Fd1GlPw/FfOIKhQnoub4wp5UM2
 ujHDYGLPnfks7IY+pzoy0/Wh7+kt/bHNs8PkU9DDnSyfgwFiN9U9zHCW6rJvWDUZcuYtwAZb7PB
 BJs6A6P0nbz+7FCaf8vuKhccPpEbFp3pipCIjwb6D9hLprhU4tRISEkc1te0GZci7ZXVJbXmXa0
 yyL8MqGV8cJLd9HYo5BQtPlXIrpPLjhRs/NP84qH46vAarYgJnuhrBeRQzyicH+TmUhUinXhJB/
 02Rc3HBfBSRxfdcUeRbsQl4bJHtZuWUepyrJ8MF10OY0GzAqknJowJyv8jTw11jeiscYpT7iu5c
 GIjq2K2AiGjBcL+obi+tQA5dp7wUOROiUTjwH5rvQ7Bt1m8k+1xeYRF90Yf1VnAP7qMuUj5Z2yt
 ebM58jaIgwDbY3jqv7Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210043
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=amachhiw@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/11/30 04:18 PM, Utkarsh Verma wrote:
> Instead of returning H_P3 for any kind of error in
> H_GUEST_{GET,SET}_STATE and H_GUEST_RUN_VCPU hcalls, return proper error
> code.
> Additionally add the missing return code values: H_INVALID_ELEMENT_ID,
> H_INVALID_ELEMENT_SIZE, H_INPUT_BUFFER_NOT_DEFINED, and
> H_INPUT_BUFFER_TOO_SMALL (values taken from Table 180 in PAPR v10.60)

The values match Linux's arch/powerpc/include/asm/hvcall.h.  A few comments on
the commit message:

- I believe it needs a Fixes tag:
  Fixes: 64c43909b297 ("spapr: nested: Introduce H_GUEST_[GET|SET]_STATE hcalls.")

- This patch also replaces assert(buflen <= GSB_MAX_BUF_SIZE) below with a
  return of H_P5.  That is a guest-triggerable abort fix like the ones in 1/3.
  Either mention it here, or move it to 1/3, as an L1 with buflen > 1 MiB still
  aborts QEMU after 1/3 alone.

> 
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
> ---
>  hw/ppc/spapr_nested.c         | 64 ++++++++++++++++++++++++++---------
>  include/hw/ppc/spapr.h        |  4 +++
>  include/hw/ppc/spapr_nested.h |  1 +
>  3 files changed, 53 insertions(+), 16 deletions(-)
> 
> diff --git a/hw/ppc/spapr_nested.c b/hw/ppc/spapr_nested.c
> index 35b5ae9785..b636da8dd0 100644
> --- a/hw/ppc/spapr_nested.c
> +++ b/hw/ppc/spapr_nested.c
> @@ -1112,17 +1112,23 @@ static void log_element(struct guest_state_element *element,
>                    be64_to_cpu(*(uint64_t *)element->value));
>  }
>  
> -static bool guest_state_request_check(struct guest_state_request *gsr)
> +static target_ulong guest_state_request_check(struct guest_state_request *gsr)
>  {
>      int64_t num_elements, len = gsr->len;
>      struct guest_state_buffer *gsb = gsr->gsb;
>      struct guest_state_element *element;
>      struct guest_state_element_type *type;
>      uint16_t id, size;
> +    target_ulong rc;
>  
>      /* gsb->num_elements = 0 == 32 bits long */
>      if (len < (int64_t)sizeof(gsb->num_elements)) {
> -        return false;
> +        if (gsr->hcall == H_GUEST_RUN_VCPU) {
> +            rc = H_INPUT_BUFFER_TOO_SMALL;
> +        } else {
> +            rc = H_P5;
> +        }

This block is repeated four times (three in guest_state_request_check() and
once in map_and_getset_state()).  A small helper would avoid that and the local
rc in guest_state_request_check() would go away:

    static target_ulong gsr_buf_too_small(struct guest_state_request *gsr)
    {
        return gsr->hcall == H_GUEST_RUN_VCPU ? H_INPUT_BUFFER_TOO_SMALL : H_P5;
    }

Thanks,
Amit

