Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B62606A334
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 08:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TV1hDcKw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaUUU-0004fX-UI; Mon, 07 Dec 2026 03:54:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xaUUA-0004eb-16; Mon, 07 Dec 2026 03:54:17 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xaUU8-0005vA-2g; Mon, 07 Dec 2026 03:54:13 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B770F2b1501037; Mon, 7 Dec 2026 08:54:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=cSCNyR
 9sYT1RX5FADeL6MIGPnJOqfSElj4JaBD5C+24=; b=TV1hDcKwzbvOEBkIuj0WW1
 oybBmwrsOqtxa9FdDOK3VWe84AoxcKa1hTRCCWA3BGXKO8iv1gGUY0SBbuMsbAys
 RYG8pm92LIPocRPkJbiBt+ObbUzLxrGFVkKxLGB42/agF7nvXbUjmP0Tc5d0RKI+
 VmcB+iWmJt9kwgjvj99VyU1cr6iXONjd+u8tGUT8szOlWmNWhElscSvo45Y6Y8TJ
 7zJMX7nS+yQq9Rmc+TlYxGoGVgpjNO4F0JSuJ3P9wmRpArFy7yaxdr6/S0qvk/zq
 ZHRG/Ht4bxmaFZHpYjRsT95/akIHcgQZxMJRhqonmp/k5BLy4IoG96M5umTEJxEA
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3qvjt-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 08:54:05 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B76nRqb3226426; Mon, 7 Dec 2026 08:54:04 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh4aks-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 08:54:04 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com
 [10.39.53.231])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B78s34E62652922
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 7 Dec 2026 08:54:03 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1ED5F58045;
 Mon,  7 Dec 2026 08:54:03 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1E39858050;
 Mon,  7 Dec 2026 08:54:00 +0000 (GMT)
Received: from [9.87.154.152] (unknown [9.87.154.152])
 by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon,  7 Dec 2026 08:53:59 +0000 (GMT)
Message-ID: <be457a34-693a-49cb-9267-b8752fdb40b4@linux.ibm.com>
Date: Mon, 7 Dec 2026 14:23:58 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 6/6] spapr-vscsi: clamp adapter info DMA write length to
 struct size
To: Guthrie McAfee Armstrong <git@gmarmstrong.dev>
Cc: qemu-stable@nongnu.org, qemu-devel@nongnu.org,
 Gautam Menghani <gautam@linux.ibm.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Peter Maydell <peter.maydell@linaro.org>
References: <20261028052024.38377-1-harshpb@linux.ibm.com>
 <20261028052024.38377-7-harshpb@linux.ibm.com>
 <CAFEAcA-CML7CFxn7WC0d2uuE6cHJbM2-p2Lv-wcAXWU9kpsRWw@mail.gmail.com>
 <e2e9c608-f139-447f-887f-8fb4909470a3@linux.ibm.com>
 <CAFEAcA8M6PhCQV6EtKSp9VtqroA2Ah82y1--q_8Argg686_YwA@mail.gmail.com>
 <639f0cf2-f637-4fd4-bfb8-645c584a9377@linux.ibm.com>
 <eb25be0f-6743-4050-89d8-cafdaa53b2f4@linux.ibm.com>
 <479329a3-3879-43d3-9507-2d19e9ca5ace@app.fastmail.com>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <479329a3-3879-43d3-9507-2d19e9ca5ace@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMyBTYWx0ZWRfX1IaUSHt2NVSr
 wwltYTNbYEfDatLa5Zot4xGLubYafVEAznWyQnj8qph/cMP8SOrf2Rqqiy0l8urKexvFjvlLlJE
 dOimxuBuEuURW9dl1d6tLRm/Ec8nIzbseQSeGoI/0eNtkAqITb8/6DUfpTmmTxmDwUU3MXKvJpL
 KjO7qVzPSvpWCWmDp/4rqjfqzk67728LY+dvtOTYikyKjgFoWqq7XUo5ploGwgov0cb1ugpYkDz
 n4M4LMG9EctBJjy+kyhKzP9GSH9ucE8KlhzgMM5nuA5KUySZKX4SVqZuHChONhum/ka3/2wBKgZ
 1z+XcWlj4+gPWvoG19RS+wuiCZ5z6ulEBUaesfnUD+mvaAtFGx+nr6q2+hFxbrNq+Ok6j0xfYvc
 Ns7bKNg/NIDoKOb5bzEgZbHB7KP3k6/XZKlOy5p/to1n0hYJLFEqYig7Rk8KpBqcsUmBH6bQ4Yh
 MG5nPX70E3LGbj/IJXg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMyBTYWx0ZWRfX5NwWZVByjbMy
 PkHeZz/mAYs2jZJLpkJkPojS6pjTgMobzxuCQ7FSinRy4+btWHX2gf8qNdgulJkgt2IVrZf3SqD
 Kg/h34XZO0VTAcAK0i+EHq7aYItaAAk=
X-Proofpoint-GUID: 2o86rJlIPuYYxBYmP8w5cc_LB6k9q4jQ
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b16742d cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=p0WdMEafAAAA:8
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=69wJf7TsAAAA:8 a=OoPqrUqdwdK8H-BdH8UA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-ORIG-GUID: 2o86rJlIPuYYxBYmP8w5cc_LB6k9q4jQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070023
Received-SPF: pass client-ip=148.163.156.1; envelope-from=rathc@linux.ibm.com;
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/4/26 23:02, Guthrie McAfee Armstrong wrote:
> On Wed, Nov 18, 2026, at 3:54 AM, Harsh Prateek Bora wrote:
>> + Danpb
>>
>> Hi Peter,
>>
>> On 18/11/26 1:57 pm, Chinmay Rath wrote:
>>> On 11/17/26 20:47, Peter Maydell wrote:
>>>> On Tue, 10 Nov 2026 at 06:54, Harsh Prateek Bora
>>>> <harshpb@linux.ibm.com> wrote:
>>>>> + qemu-stable
>>>>>
>>>>> Hi Peter,
>>>>>
>>>>> On 05/11/26 8:57 pm, Peter Maydell wrote:
>>>>>> On Wed, 28 Oct 2026 at 05:21, Harsh Prateek Bora
>>>>>> <harshpb@linux.ibm.com> wrote:
>>>>>>> From: Chinmay Rath <rathc@linux.ibm.com>
>>>>>>>
>>>>>>> vscsi_send_adapter_info() used the guest-supplied common.length
>>>>>>> field directly as the size argument to spapr_vio_dma_write().
>>>>>>> Since common.length is controlled by the guest, a value larger
>>>>>>> than sizeof(struct mad_adapter_info_data) (148 bytes) caused
>>>>>>> dma_memory_write() to read past the end of the stack-allocated info
>>>>>>> struct, leaking arbitrary host stack contents into guest memory.
>>>>>>>
>>>>>>> Fix this by clamping the write length to sizeof(info), then using
>>>>>>> spapr_vio_dma_set() to zero-fill any remaining bytes the guest
>>>>>>> requested beyond that size. This mirrors the existing pattern in
>>>>>>> vscsi_send_capabilities().
>>>>>>>
>>>>>>> Closes: https://gitlab.com/qemu-project/qemu/-/work_items/4626
>>>>>>> Reported-by: Guthrie McAfee Armstrong <git@gmarmstrong.dev>
>>>>>>> Signed-off-by: Chinmay Rath <rathc@linux.ibm.com>
>>>>>>> Reviewed-by: Gautam Menghani <gautam@linux.ibm.com>
>>>>>>> Tested-by: Gautam Menghani <gautam@linux.ibm.com>
>>>>>>> Link: https://lore.kernel.org/qemu-devel/20261007144434.374749-1-
>>>>>>> rathc@linux.ibm.com
>>>>>>> Signed-off-by: Harsh Prateek Bora <harshpb@linux.ibm.com>
>>>>>> Shouldn't this be Cc: qemu-stable@nongnu.org ?
>>>>> Yes, should have been marked for stable. I have CCed it now though.>
>>>>>> Given that spapr-vscsi is supposed to be covered by the "virtualization
>>>>>> use case", have we deliberately decided we didn't want to give this
>>>>>> a CVE, or did that step in the process get missed ?
>>>>> I think it got missed, can we still request for a CVE to be assigned on
>>>>> the gitlab issue?
>>>> I asked Dan on IRC, and he said:
>>>>
>>>> "depends how far in the past it is - if we've not released the fix
>>>>    in a major release, I'd jsut temporarily re-open the bug and add the
>>>>    CVE::Required tag, and close it again once assigned
>>>>    that way we at least get a record of the CVE in the issue tracker, even
>>>>    though its missnig from the merged commit message
>>>>    if it was already fixed in a previous major release, I'd just accept
>>>>    that we dropped the ball and move on without a CVE"
>>>>
>>>> which sounds like a good idea to me.
>> Sounds good to me too, thanks!
> Hi all,
>
> Just curious whether a CVE has been or will be requested for this.
Hi Guthrie,
Following the above discussion, the following CVE was assigned to the 
issue : CVE-2026-145721.

Regards,
Chinmay
>
> Thanks,
> Guthrie

