Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BDB7606A331
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gHqxhAAD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSSR-0002sb-RQ; Tue, 15 Dec 2026 08:20:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xdSSD-0002di-7y; Tue, 15 Dec 2026 08:20:29 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xdSSB-0004q5-8r; Tue, 15 Dec 2026 08:20:28 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD0P9F607551; Tue, 15 Dec 2026 13:20:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=F6o84H
 rD6tqlmfBJiELogPWEwJYAUgBAxTYmPvdudpU=; b=gHqxhAADN+CtdoHzQ1Efp5
 hZRV0XKVkok9UKTIXl0fnLlpZhL8ID19bqMgshlzahG8A/T0TQJHWZoFUYk69pzr
 yvyWhFP5IwgjpRYPrsKI3ptMIiYDJNAYrlZa8nexfl9jmTeE1jqzfPWezSy6ENwp
 SFNiFbB4X1UkOxTZQYgjD/EwyPhGH5K92lTlTdhy2CJxDQvJyu0s7x9tmHBgQkBj
 FcrPM9hJCHr1e3jnp32IrfLNNAAkvKDDjJ6W2prz30Pv3OjLYvKsGD1SJ8iRJWrC
 qx/Td0zNkRhhWuGNU8eH2G+xD6CwAryxiBCgx23QLG1Ez9oHzV3cy4nYCpoO1Plg
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbev0j-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 15 Dec 2026 13:20:25 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD4njt3615564; Tue, 15 Dec 2026 13:20:24 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h1epg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 15 Dec 2026 13:20:24 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BFDKNo520709946
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 15 Dec 2026 13:20:23 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CD0435805C;
 Tue, 15 Dec 2026 13:20:22 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4892158065;
 Tue, 15 Dec 2026 13:20:17 +0000 (GMT)
Received: from [9.124.218.234] (unknown [9.124.218.234])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 15 Dec 2026 13:20:16 +0000 (GMT)
Message-ID: <9fa01d8a-7c90-4f26-a56b-1645f8016a75@linux.ibm.com>
Date: Tue, 15 Dec 2026 18:50:15 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/2] ppc/spapr: Fix MSI-X shadow and BAR mmap handling
 during EEH PE reset
To: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, qemu-devel@nongnu.org, 
 qemu-ppc@nongnu.org, sbhat@linux.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, adityag@linux.ibm.com, npiggin@gmail.com,
 harshpb@linux.ibm.com, alex@shazbot.org
Cc: amachhiw@linux.ibm.com, hbathini@linux.ibm.com, shivangu@linux.ibm.com,
 anushree.mathur@linux.ibm.com
References: <20261123081546.49210-4-nnmlinux@linux.ibm.com>
 <af9fde4f-47fc-4a17-8a01-09ca23877907@redhat.com>
 <e2fc5cdd-ecc2-409f-a9f4-2fa1786fe0f9@linux.ibm.com>
 <9252d7c9-c802-4867-9b48-1c5e8fb36038@redhat.com>
Content-Language: en-US
From: Narayana Murty N <nnmlinux@linux.ibm.com>
In-Reply-To: <9252d7c9-c802-4867-9b48-1c5e8fb36038@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: IFOu3ee6lmUVh7xch8kCFVR0VeVjNPce
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b213e99 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=NEAV23lmAAAA:8 a=Ikd4Dj_1AAAA:8 a=rF4HPhFkakTtqNOdVpUA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MSBTYWx0ZWRfX8wqRdEJleIFt
 gJBhOSkwjEt4e/K2vuQ7RafwlHmELOD/5jQWnKKxB0nxqDsygKMfKZwL1wILXiD0FG3V2qWZRHa
 I0z5bP/xhi6VoMVuQbvvNa6b+pEet/0j4O2H8bwILBQY8dmIQn5w43G5N3jC0QXnmnJ8bIK1PT2
 lz8ySZLkf4nM5tmBjKKtNmUGGiacDdoRcA55jXAz0dfMq3PiNW6VjF92WCahHXeSyw7SB/WkMzh
 /+glBh9X44VACQl332260+iVjvd6FWmcfuczKxsEOoqWvSQ6rkDbJf++TCRGGI7B6V66PQTTv1l
 TVFOwBRxtyXaXk+3sN4SlmvqNfhBk/EopjRB2qimA8ttae1l2jJWRSGhrSIcuZILgfwC3A/CC+s
 b0UcaIsqMBD9eAJ+dVmFEQFREv7JzAccnFkrKA9NsbnhJu44dnSnz5FL5HFlreEcxpHd4zKEhXz
 SyvCFSEY/77Z+XtiREQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MSBTYWx0ZWRfX1GP/gmPtrMvq
 WNK8oAyfi8+f4wAKmM3rMTFSalzBmW49kqMYFkTCk/BQTIr6QFKy7gyfzavr+SHEva2FfFFUn/1
 dr992Bl6hi0BU7fYrjlcOm6fJ8P7+NY=
X-Proofpoint-GUID: g7eyqXIitPkzJxo0wRd00aB1pLdstl8A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150051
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cédric,

Thanks for the review and suggestions.

I have posted v4 addressing your comments, including the BAR mapping 
teardown, EEH background, and the relationship with Shameer's proposed 
VFIO PCI error recovery framework.

The existing two-patch structure and MSI-X shadow preservation remain 
unchanged.

v4:
https://lore.kernel.org/qemu-devel/20261215131248.80076-1-nnmlinux@linux.ibm.com/

The revised series has also been tested on POWER10 pSeries and POWER9 
PowerNV platforms with BCM5719 and NVMe passthrough devices, respectively.

Thanks,
Narayana

On 03/12/26 1:19 PM, Cédric Le Goater wrote:
> Hello,
> 
>>> assumes the reader already knows EEH, PEs and the pSeries VFIO>> 
>>> error-recovery path, and the majority of qemu-devel does not. Please
>>> rewrite it to start with a problem background that answers:
>>>
>>> - What is EEH ?
>>> - How does it differ from PCIe AER ? be explicit about the differences.
>>> - How does this relate to the ongoing proposals to report PCIe errors
>>>    to userspace and drive recovery from it [1] ?
>>> - Which platform, which processors ? PowerNV bare metal ? pSeries
>>>    guests under PowerVM/KVM ?
>>> - What is a PE ?
>>> - How does recovery work on the host?
>>> - How does it reach the guest ?
>>> - What is RTAS ?
>>>
>>> And then state the problems, not just the symptoms.
>>>
>>> Please also fix the cover letter. It seems to still describe the v1
>>> disable/restore design, and has no v3. changelog section is confusing.
>>>
>> Sure, will address these review comments in V4.
> 
> 
> You should mention :
> 
>    https://lore.kernel.org/all/20261123102237.95860-6- 
> nnmlinux@linux.ibm.com/
>    https://lore.kernel.org/all/20260901174110.45356-1- 
> nnmlinux@linux.ibm.com/
> 
> Please go through this design from Shameer :
> 
>    https://lore.kernel.org/all/20260929173305.204856-1- 
> skolothumtho@nvidia.com/
>    https://github.com/shamiali2008/qemu-master/commits/private-master- 
> vfio-aer-test-v2/
> 
> and check that it does not fit your needs.
> 
> Keeping the BAR mappings alive but disabled after a reset, that should
> have invalidated them, seems wrong.
> 
> Thanks,
> 
> C.
> 
> 
> 


