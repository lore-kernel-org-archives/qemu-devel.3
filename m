Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B25F7606A6AE
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qDWBaBDv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbJW1-0005jI-Ei; Wed, 09 Dec 2026 10:23:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xbJW0-0005j7-DX
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 10:23:32 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xbJVy-00030X-Km
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 10:23:32 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9AUJHF3494981; Wed, 9 Dec 2026 15:23:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=s4syBa
 mf5o6LwOlOjbrMPQvcvslcJryDK0Hz+h/ET40=; b=qDWBaBDvYB29DqwVtQchoH
 93UBAqSTbAs4ri1YW5Uv2ZLKvw2p22gNjGTDMCMpTW+ijZ6mMM1xn5pw6DRsG9Je
 TKQI9gOfmdQLDwfvL87xpCtCe3Ub+blcR9CmP4pxuskBynD3Eakl/BwHpltDNoVA
 GxmGqkB1AjxiVKGtR6f2P7TFOwyMuxPriqc3IX8DZhJYXXTQiaXsH8mTDawSCtU0
 44s+/l7uWgpeKWrNWRzO6it/9gGoqRBHXkoKzcrMy9BMwU7TZFRHbyUyeLA9+laX
 O2oMV91kQmW5c7HF4O6DO4D8KAmkFMMMB0QalzjWs7MmbVh+HaklMhsElWdUOfug
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qgs3j-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 09 Dec 2026 15:23:26 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9FH4ZJ656618; Wed, 9 Dec 2026 15:23:25 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j69vu0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 09 Dec 2026 15:23:25 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B9FNOd333620684
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 9 Dec 2026 15:23:24 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 535735805F;
 Wed,  9 Dec 2026 15:23:24 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id BA7985805E;
 Wed,  9 Dec 2026 15:23:19 +0000 (GMT)
Received: from [9.39.26.237] (unknown [9.39.26.237])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  9 Dec 2026 15:23:19 +0000 (GMT)
Message-ID: <7f09ed12-5d23-4bf2-ad74-62469a694480@linux.ibm.com>
Date: Wed, 9 Dec 2026 20:53:18 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 06/13] spapr/xive: Split VM state change handler into
 start and stop parts
To: "Maciej S. Szmigiero" <mail@maciej.szmigiero.name>,
 Alex Williamson <alex@shazbot.org>, =?UTF-8?Q?C=C3=A9dric_Le_Goater?=
 <clg@redhat.com>
Cc: Peter Xu <peterx@redhat.com>, Fabiano Rosas <farosas@suse.de>,
 Paolo Bonzini <pbonzini@redhat.com>, Avihai Horon <avihaih@nvidia.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Gautam Menghani <gautam@linux.ibm.com>, qemu-devel@nongnu.org
References: <cover.1792758435.git.maciej.szmigiero@oracle.com>
 <8945320039882c06fa33682db6fc0b097e11d7e5.1792758436.git.maciej.szmigiero@oracle.com>
Content-Language: en-US
From: Narayana Murty N <nnmlinux@linux.ibm.com>
In-Reply-To: <8945320039882c06fa33682db6fc0b097e11d7e5.1792758436.git.maciej.szmigiero@oracle.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: 49sz-SUvXc80NZwN94fKptyCGg_i1o5W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX9YTBjRWVmXSf
 a2LOdPV4FkENnxxKLhHZQHZnCm0zJDOZNWYbpi85r9gscjETynZ6ykFHcYtmkgT48DSaoqbK24I
 QvJNMoAtJMQih0AMYJx3HQ2T7XX9OMVGywvwRi1StKRFd1/mtdzgowxnYXplpmmzM4pBo+cjSLm
 E8PcmXeulJLyV+V5FaAluMB2TjtGcB1ImKLS8rsOqNnj00ixE3CeJZNhUtA7VIxZFvDG+SQxAWN
 x4EW4+J8qjjR92oW0TEex3v0gJvh1Ywmd877AuFQbGDT+B4NCaTPPqpcd6Ed56BgEiih160fY0D
 Fs0qMzAjPIC+t7nLJjq0xsT3ceIJqDvefnA/nS09Px4UWAO4uVGU+60YTVLtnmHBeHxrutlFJfl
 ZLpW9/w6Qp2YXmkcH3cFpCSBnkqybs0nUOzZ7EH6gpaVekrhvqgTzUJwbTswfVqwtSzMIjRM5kD
 N0CJLEi1MrCiBz1BJgA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX+HkSWhr6szt3
 nr/jy+We5YmNx3QceHybemdJe2TcQC22rNJ0uGsK/Arn2jWsAcHkCmwQgyo8A7CPfSSZ6KzUl87
 Eq/iU5PyOsaGBV3Tv2/INIKyvtjLxLc=
X-Proofpoint-GUID: pRtYMjLLAPpMJfitCo4KTj9PsTanlNwC
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b19726e cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=yPCof4ZbAAAA:8
 a=kWfdvDQL_4KYsJuIrzQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090056
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=nnmlinux@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maciej S. Szmigiero,

On 24/10/26 12:46 AM, Maciej S. Szmigiero wrote:
> From: "Maciej S. Szmigiero" <maciej.szmigiero@oracle.com>
> 
> This will allow moving the VM start part of this handler into
> VM_CHANGE_STATE_PRI_HIGH.
The split looks fine to me. I don't see any change in the existing XIVE 
ESB P/Q restoration or stop-time interrupt synchronization.

> 
> Signed-off-by: Maciej S. Szmigiero <maciej.szmigiero@oracle.com>
> ---
>   hw/intc/spapr_xive_kvm.c | 74 ++++++++++++++++++++++++++--------------
>   1 file changed, 48 insertions(+), 26 deletions(-)
> 
> diff --git a/hw/intc/spapr_xive_kvm.c b/hw/intc/spapr_xive_kvm.c
> index 26d30b41c15c..e1a4f0b640cb 100644
> --- a/hw/intc/spapr_xive_kvm.c
> +++ b/hw/intc/spapr_xive_kvm.c
> @@ -498,39 +498,51 @@ static int kvmppc_xive_get_queues(SpaprXive *xive, Error **errp)
>    * runs again. If an interrupt was queued while the VM was stopped,
>    * simply generate a trigger.
>    */
> -static void kvmppc_xive_change_state_handler(void *opaque, bool running,
> -                                             RunState state)
> +static void kvmppc_xive_change_state_start(void *opaque, bool running,
> +                                           RunState state)
One minor comment, if we retain this split: the existing function 
comment describes both the stop and start paths. It would be clearer to 
split the comment along with the handler.

However, with the depth-first approach Peter suggested in patch 7, we 
may not need this split at all.

Thanks,
Narayana
> +{
> +    SpaprXive *xive = opaque;
> +    XiveSource *xsrc = &xive->source;
> +    int i;
> +
> +    if (!running) {
> +        return;
> +    }
> +
> +    /*
> +     * Restore the sources to their initial state. This is called when
> +     * the VM resumes after a stop or a migration.
> +     */
> +    for (i = 0; i < xsrc->nr_irqs; i++) {
> +        uint8_t pq;
> +        uint8_t old_pq;
> +
> +        if (!xive_eas_is_valid(&xive->eat[i])) {
> +            continue;
> +        }
> +
> +        pq = xive_source_esb_get(xsrc, i);
> +        old_pq = xive_esb_read(xsrc, i, XIVE_ESB_SET_PQ_00 + (pq << 8));
> +
> +        /*
> +         * An interrupt was queued while the VM was stopped,
> +         * generate a trigger.
> +         */
> +        if (pq == XIVE_ESB_RESET && old_pq == XIVE_ESB_QUEUED) {
> +            kvmppc_xive_esb_trigger(xsrc, i);
> +        }
> +    }
> +}
> +
> +static void kvmppc_xive_change_state_stop(void *opaque, bool running,
> +                                          RunState state)
>   {
>       SpaprXive *xive = opaque;
>       XiveSource *xsrc = &xive->source;
>       Error *local_err = NULL;
>       int i;
>   
> -    /*
> -     * Restore the sources to their initial state. This is called when
> -     * the VM resumes after a stop or a migration.
> -     */
>       if (running) {
> -        for (i = 0; i < xsrc->nr_irqs; i++) {
> -            uint8_t pq;
> -            uint8_t old_pq;
> -
> -            if (!xive_eas_is_valid(&xive->eat[i])) {
> -                continue;
> -            }
> -
> -            pq = xive_source_esb_get(xsrc, i);
> -            old_pq = xive_esb_read(xsrc, i, XIVE_ESB_SET_PQ_00 + (pq << 8));
> -
> -            /*
> -             * An interrupt was queued while the VM was stopped,
> -             * generate a trigger.
> -             */
> -            if (pq == XIVE_ESB_RESET && old_pq == XIVE_ESB_QUEUED) {
> -                kvmppc_xive_esb_trigger(xsrc, i);
> -            }
> -        }
> -
>           return;
>       }
>   
> @@ -573,6 +585,16 @@ static void kvmppc_xive_change_state_handler(void *opaque, bool running,
>       }
>   }
>   
> +static void kvmppc_xive_change_state_handler(void *opaque, bool running,
> +                                             RunState state)
> +{
> +    if (running) {
> +        kvmppc_xive_change_state_start(opaque, running, state);
> +    } else {
> +        kvmppc_xive_change_state_stop(opaque, running, state);
> +    }
> +}
> +
>   void kvmppc_xive_synchronize_state(SpaprXive *xive, Error **errp)
>   {
>       assert(xive->fd != -1);
> 


