Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DCC606A33C
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qUPHNqaq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbJTT-00046v-LQ; Wed, 09 Dec 2026 10:20:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xbJTF-000455-7K; Wed, 09 Dec 2026 10:20:41 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xbJTB-0005CI-P8; Wed, 09 Dec 2026 10:20:40 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9AUGeD3502988; Wed, 9 Dec 2026 15:18:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=obe2K7
 uIeT5EdR51C9UpLyhT5vQ18+ARTGWPrLuS7tk=; b=qUPHNqaq+FJ60zk8sUzZJj
 2vzWN4PyjXey0B0qq8znCwSfkWnL975LtGj1U5SrzggXi8DLZqFRkoyGr0ujIo8h
 i/yZXC4fvvuU5vjR+ELBGMaH161IF+qT0I4LRV0F5pujpyyTaSBA+t8eU0nmShTl
 G6XTM9ArqpLQuHs6VOFxxv8v0Sm4EXD6YjtUiLzRfZZijIxExYLmmsJIm2TJiURw
 DvKagoZJwofnMEKh0YKrHwqmhCKhUIBHtfVmHXzCr+su19e6s7n7ly0V9T/zhBrT
 Hyn9Lw94T65j2oFfigcIDjT1Hus6duc/iY//U+WE0R445vUIQdkzFqZcy/ykGomA
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab449xb-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 09 Dec 2026 15:18:55 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9AYEsT2500344; Wed, 9 Dec 2026 15:18:54 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxehf9gt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 09 Dec 2026 15:18:54 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B9FIqkm32899612
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 9 Dec 2026 15:18:53 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8E16F58069;
 Wed,  9 Dec 2026 15:18:52 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 00DE758051;
 Wed,  9 Dec 2026 15:18:47 +0000 (GMT)
Received: from [9.39.26.237] (unknown [9.39.26.237])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  9 Dec 2026 15:18:46 +0000 (GMT)
Message-ID: <948426f1-0630-412f-8b0e-74220919df82@linux.ibm.com>
Date: Wed, 9 Dec 2026 20:48:45 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 07/13] runstate: Start/stop interrupt controllers
 before/after ordinary devices
To: Peter Xu <peterx@redhat.com>,
 "Maciej S. Szmigiero" <mail@maciej.szmigiero.name>
Cc: Alex Williamson <alex@shazbot.org>, =?UTF-8?Q?C=C3=A9dric_Le_Goater?=
 <clg@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Paolo Bonzini <pbonzini@redhat.com>,
 Avihai Horon <avihaih@nvidia.com>,
 Peter Maydell <peter.maydell@linaro.org>, Glenn Miles
 <milesg@linux.ibm.com>, Gautam Menghani <gautam@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org, qemu-devel@nongnu.org
References: <cover.1792758435.git.maciej.szmigiero@oracle.com>
 <eeedb2ec3c595fb060884d24733a0a4379322178.1792758436.git.maciej.szmigiero@oracle.com>
 <axh11OnR5RiLjPky@zhexu-thinkpadt14gen5.rmtcaon.csb>
Content-Language: en-US
From: Narayana Murty N <nnmlinux@linux.ibm.com>
In-Reply-To: <axh11OnR5RiLjPky@zhexu-thinkpadt14gen5.rmtcaon.csb>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX5KC1uXGNGp62
 X6eK7B3RgEpSFvxDjCBgQ5/fFeUDbeE79MFwdjkBZH+7O4znLi4KYJfONtrqY/OqygcXEJ3C3m0
 Ro6jAJ0w3XEDr9+suXryMBMs0uP3SjmNra2d+DDwKTSvhAfczDI3qxTX/wb9QZEZKrwoDMIugYY
 UN/uq0Gdh6tK4C+45sexbDnUkiKBPsSieU5Y5L2nq0UyQ62ZGkX4D7RhOwdCKtQa0o2lmy3oSPK
 S8jqSAZzFS4JGUA0WklxER0NambaXLl33wt/z9F/66x6EyITGfnr4+SkBld85qFOwTPf2IotBrQ
 7JKAmOR5jYGwylZcSBSEpSY5l/45J85V9zs2W/WIlkYDPKPm9TxUgrrRsTAhucIjrtmehFDQZE8
 jQVfEIz7H2XuTRAzSUS5fHRBX3r6SNPOrgGFLEvGcw9+G+CrS7PKoYf9ufxANCFcT1KC2qBJHyB
 qLQf991x7wWYS1YgM2g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX0fMYaOkNX1WE
 wF4k69ueiHZAnpFXB6mWDBQBv5ASHhjK6lyOnNnPg+NvgSAbGxMuzHUcNxPrBeP0iNSobiPsmAK
 FQpbyQynW10zyb+IVVX7Y7GHY93kbrI=
X-Proofpoint-GUID: fEr2eQSKwgHRgtP0OsBRW67ytLufzrNj
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b19715f cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=ZYuS2ID6FUn3g8b7834A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: MQdPMq3_kjpoIIMst2t2Wecfpa-KfTKU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1011 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maciej S. Szmigiero,

On 09/12/26 2:55 AM, Peter Xu wrote:
> On Fri, Oct 23, 2026 at 09:16:18PM +0200, Maciej S. Szmigiero wrote:
>> @@ -813,8 +803,12 @@ int kvmppc_xive_connect(SpaprInterruptController *intc, uint32_t nr_servers,
>>       memory_region_add_subregion_overlap(&xive->tm_mmio, 0,
>>                                           &xive->tm_mmio_kvm, 1);
>>   
>> -    xive->change = qemu_add_vm_change_state_handler(
>> -        kvmppc_xive_change_state_handler, xive);
>> +    xive->change_start = qemu_add_vm_change_state_handler_prio_full(
>> +        kvmppc_xive_change_state_start, NULL, xive,
>> +        VM_CHANGE_STATE_PRI_HIGH, VM_CHANGE_STATE_DEPTH_XIVE);
>> +    xive->change_stop = qemu_add_vm_change_state_handler_prio_full(
>> +        kvmppc_xive_change_state_stop, NULL, xive,
>> +        VM_CHANGE_STATE_PRI_NORMAL, VM_CHANGE_STATE_DEPTH_XIVE);
> 
> So this is one example I start to question myself, on why we needed this if
> we have the depth info.  I meant, why we still need to specify two
> different priorities for a same type of device.  We shouldn't.
> 
Agreed. From the pSeries XIVE perspective, the depth-first approach 
looks simpler.

As long as the XIVE sources are restored before the VFIO workers are 
started, and all VFIO state transitions complete before the XIVE state 
is synchronized on the stop path, we should be able to retain the 
existing combined kvmppc_xive_change_state_handler(). This would also 
avoid the changes in patch 6.

> The depth is exactly the info needed to solve this ordering problem.
> 
> I believe it is because we do priority-first approach, which makes sense
> when we only think about VFIO and its trick on threadify the state
> transition.  But then it stops making a lot of sense here.. and then it
> also makes these changes very weird, requiring different PRIORITY passed
> into vmstate handlers, and split start/stop.
> 
> So I'm exploring if we can still make it depth-first, then such issue
> should go away.  At least, avoid specifying different priorities.
> 
> If we go back and think about the VFIO problem, it's fundamentally not
> about priority, it's about asynchronous.
> 
> So I have another thought.  I apologize if I'm asking different things
> during review, but essentailly I'm thinking with you together to figure out
> the right approach, and it looks like the problem isn't that trivial to
> notice what is right upfront..
> 
> So... How about we don't introduce priority at all, but instead this?
> 
>    (1) Provide async support for vmstate notifiers
> 
>    It means, when an notifier->async is set, vm_state_notify() will create a
>    thread, let it run, and move on running all the rest notifiers with the
>    same depth, then before moving to the next depth, join() all the async
>    notifier threads.  We should likely declare that no BQL is allowed or it
>    doesn't make sense doing async at all (and vm_state_notify holds it).
> 
>    (2) Merge VFIO's prepare_cb() and cb() into one async notifier
> 
>    In the notifier, it needs to do the trick I mentioned while discussing
>    with you on v1, roughly:
> 
>    [1] https://lore.kernel.org/qemu-devel/ah86Z0r5sMnxwgo-@x1.local/
> 
>    There, sem can't work because we don't have the main thread doing SYNC,
>    so we need N vfio threads sync itself, start with moving to P2P, all wait
>    on vfio_p2p_done_event, then moving to PRECOPY_STOP together.
> 
>    With this, we can also drop the prepare_cb() completely from the notifier
>    core when doing this, similarly like what this series do, but without
>    introducing a new priority concept: just do it in the same notifier with
>    the sync trick above [1].
> 
>    (3) We need to enable special depth variables similarly as what you
>    proposed
> 
>    Perhaps starting with throttling qdev_get_dev_tree_depth() to only allow
>    returning 1<=depth<1000, then we can reuse anything <=0 and >=1000.  Then
>    we should define:
> 
>    - IRQ chips, etc. to use -1/-2/... as you suggested
> 
>    - VFIO may need to stick with some constant depth to make sure when
>      different vfio devices exist at different pci depth they got properly
>      ordered, say, all with depth 0 enforced (or -1,-2,... but needs to be
>      lower than irq chips)
> 
A common depth for VFIO devices makes sense on pSeries as well, where 
passthrough devices can reside at different PCI hierarchy depths across 
multiple PHBs.

With the proposed per-depth joining, keeping all VFIO workers 
participating in the P2P barrier at the same depth would ensure that 
they are all launched before we start waiting for their completion.

I think the key ordering requirement here is that the interrupt 
controller handler runs before the VFIO handlers on start and after 
their completion on stop.

Once the ordering is settled, it would be good to exercise the KVM XIVE 
stop/resume path on pSeries with VFIO MSI/MSI-X devices under active 
I/O, including migration and cancellation where supported.

Thanks,
Narayana
>    - backends (net, audio, etc.) to be 1000
> 
> Thanks,
> 


