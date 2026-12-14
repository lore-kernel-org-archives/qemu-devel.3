Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606A3606A33B
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qrVk6kFs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd76z-00056T-8s; Mon, 14 Dec 2026 09:33:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zycai@linux.ibm.com>)
 id 1xd76x-00056J-8Y; Mon, 14 Dec 2026 09:33:07 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zycai@linux.ibm.com>)
 id 1xd76u-0003Kx-ED; Mon, 14 Dec 2026 09:33:06 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEE0PTC111739; Mon, 14 Dec 2026 14:33:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=duD4BD
 fUcNy81F7RBvDy7KgZhN6n60bXlZww0RMoUJ8=; b=qrVk6kFsy1kX16YfjoQA3z
 E0xcjZD358tzBIVDSRIPUweH/cz5X+KDtMY9ZKZ/WTs8sOXd+yCcgZX2OYvtqKfd
 R65Gz6YCNCK1KQsJgWP88J3fgSSxia609Q4brzL3kzV12GrL8lSOrtioEYH/173o
 OfZgK1okpjrpXgXgBWcxMt0sK8PqhRULlw7B0iv8zKNgo6q6yx4Ic208/YHLu2Pg
 GKHo6D6wA66L01WC4z5uJITojnCUYKwH3a/PcRd2yKK843tfgpiJWe8s71+hOV1I
 0RyWpfs4zh7MyM7MEuB5EKRVv/1kx+oElzSsWKvVw9trQcv+4rMDKvvbIeKRaMog
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyem9nyd-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 14:33:01 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEDnNQU2079762; Mon, 14 Dec 2026 14:33:00 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3gw4uv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 14:33:00 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BEEWxgi21496372
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 14 Dec 2026 14:32:59 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D949258055;
 Mon, 14 Dec 2026 14:32:58 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 312E658043;
 Mon, 14 Dec 2026 14:32:58 +0000 (GMT)
Received: from [9.61.130.90] (unknown [9.61.130.90])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 14 Dec 2026 14:32:58 +0000 (GMT)
Message-ID: <ad5137db-469e-4303-b4ff-1e515031ac72@linux.ibm.com>
Date: Mon, 14 Dec 2026 09:32:57 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] pc-bios/s390-ccw: Print message if maximum boot
 attempts reached but devices remain
To: Jared Rossi <jrossi@linux.ibm.com>, qemu-devel@nongnu.org,
 qemu-s390x@nongnu.org, cohuck@redhat.com, mjrosato@linux.ibm.com
Cc: farman@linux.ibm.com, jdaley@linux.ibm.com
References: <20261208010915.3406940-1-jrossi@linux.ibm.com>
 <a1eeb4b8-300e-439a-8f5d-9c4208b2384c@linux.ibm.com>
 <498bb30d-b32d-4354-a264-ab9b287d0fd3@linux.ibm.com>
Content-Language: en-US
From: Zhuoying Cai <zycai@linux.ibm.com>
In-Reply-To: <498bb30d-b32d-4354-a264-ab9b287d0fd3@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfX+wZ4/MVgNKxH
 OG0jRj3G+PMINDpOKTtssHCf7BEw5VUNhtaNU7EyoVKP/ttirARGEb2OFBNMNKWixN9bx1uud+V
 0jd9Az48bhgq5g8TSk45EazpX+MNnLg=
X-Proofpoint-GUID: 4ezvjRfN_3XZhDDGagtSoMv30chEs6Ce
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b1ffe1d cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=7fW0whecbIqbbj-zfLMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 4ezvjRfN_3XZhDDGagtSoMv30chEs6Ce
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfX6TWBUcfSgMzL
 MPQkY5O3S4yeeql2vRDk+wqCeOjxlz/fy2sCCh9LSmfKR3rkzrPk0ZLbMBMNW5HrVRYYv5rRDBJ
 RPXN+rDFNBpzFljB6ibeXSeEgh8PAkr5hCYQQADNj9zi9CMsIOpqOavHtyo3P931hP6uu4qXXl8
 LA81XylVVv1SVqiW1PaOWe9lf58iv8U0oFSh/bjlLIB5/OgD+bnboa8gKVQEQZ7Nxy31GuU+xDT
 dbgDDnhAJzHgvE905mU2CnIwE37aOCD6IkS3gK5wXY7sFKMFtvwV7uH2H9chAkA5Nas/o+vgYFm
 jBgOQiI8Cmo/PKfvEhhUUSmZyBPXmoDzoxoi3kO/6IjryKyv3CG+xVd/Niaua3W/t/MzZ9VKzW5
 go5BxEo9pKaFISLQX6yr6a33I9HaatsaOgzmCrh/c+L5R6uBwGqyZvrUmwWnAZBMePwn9uI5rR7
 5A8MNrx5cmqo+RIHcsQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140057
Received-SPF: pass client-ip=148.163.156.1; envelope-from=zycai@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 4:30 PM, Jared Rossi wrote:
> 
> 
> On 12/8/26 11:05 AM, Zhuoying Cai wrote:
>> On 12/7/26 8:09 PM, jrossi@linux.ibm.com wrote:
>>> From: Jared Rossi <jrossi@linux.ibm.com>
>>>
>>> On s390x, a maximum of 8 boot devices are tried before unconditionally
>>> aborting the IPL, but there is no indication that this is the expected
>>> behavior at error time.
>>>
>>> Add a message clarifying that any device with boot order greater than 8 is
>>> ignored if all previous devices failed to IPL.
>>>
>>> Signed-off-by: Jared Rossi <jrossi@linux.ibm.com>
>>> ---
>>> v1 -> v2
>>>      Do not print "no device" error if boot target list was truncated
>>>
>>>   hw/s390x/ipl.c              | 2 ++
>>>   include/hw/s390x/ipl/qipl.h | 3 +++
>>>   pc-bios/s390-ccw/main.c     | 5 +++++
>>>   3 files changed, 10 insertions(+)
>>>
>>> diff --git a/hw/s390x/ipl.c b/hw/s390x/ipl.c
>>> index fe107af84d..33f4be1b7b 100644
>>> --- a/hw/s390x/ipl.c
>>> +++ b/hw/s390x/ipl.c
>>> @@ -709,6 +709,7 @@ static bool s390_init_all_iplbs(S390IPLState *ipl)
>>>       }
>>>   
>>>       if (iplb_num > MAX_BOOT_DEVS) {
>>> +        ipl->qipl.qipl_flags |= QIPL_FLAG_WARN_TRUNC;
>>>           warn_report("Excess boot devices defined! %d boot devices found, "
>>>                       "but only the first %d will be considered.",
>>>                       iplb_num, MAX_BOOT_DEVS);
>>> @@ -932,6 +933,7 @@ void s390_ipl_prepare_cpu(S390CPU *cpu)
>>>               }
>>>           } else {
>>>               ipl->qipl.chain_len = 0;
>>> +            ipl->qipl.qipl_flags &= ~QIPL_FLAG_WARN_TRUNC;
>>>           }
>>>       }
>>>       s390_ipl_set_boot_menu(ipl);
>>> diff --git a/include/hw/s390x/ipl/qipl.h b/include/hw/s390x/ipl/qipl.h
>>> index e733c6ce31..c77609f69b 100644
>>> --- a/include/hw/s390x/ipl/qipl.h
>>> +++ b/include/hw/s390x/ipl/qipl.h
>>> @@ -18,6 +18,9 @@
>>>   #define QIPL_FLAG_BM_OPTS_CMD   0x80
>>>   #define QIPL_FLAG_BM_OPTS_ZIPL  0x40
>>>   
>>> +/* Info flags */
>>> +#define QIPL_FLAG_WARN_TRUNC    0x20 /* set if boot target list truncated */
>>> +
>>>   #define QIPL_ADDRESS  0xcc
>>>   #define LOADPARM_LEN    8
>>>   #define NO_LOADPARM "\0\0\0\0\0\0\0\0"
>>> diff --git a/pc-bios/s390-ccw/main.c b/pc-bios/s390-ccw/main.c
>>> index b06d67c563..8207f17501 100644
>>> --- a/pc-bios/s390-ccw/main.c
>>> +++ b/pc-bios/s390-ccw/main.c
>>> @@ -439,6 +439,11 @@ void main(void)
>>>           have_iplb = load_next_iplb();
>>>       }
>>>   
>>> +    if (qipl.qipl_flags & QIPL_FLAG_WARN_TRUNC) {
>>> +        printf("\nMaximum %d boot attempts failed\n", MAX_BOOT_DEVS);
>>> +        panic("Aborting IPL without trying remaining devices\n");
>> Small nit: remove the trailing \n from the panic().
>>
>>> +    }
>>> +
>> This is an edge case and may never happen in practice, but I just wanted
>> to mention it.
>>
>> If 9 boot devices are configured, QIPL_FLAG_WARN_TRUNC is set. If the
>> first device fails to jump in jump_to_IPL_code(), it sets qipl.chain_len
>> = 0, and the new code prints the above error messages even though only
>> one device was actually attempted.
> 
> Do you recall if there was any specific reason not to use a panic to
> immediately terminate in the theoretical case of a failed jump? Setting
> the chain length to 0 was done to ensure no further IPLBs attempt to load
> anyway, but it seems like going straight to panic would be a more
> appropriate response if a failed jump did somehow occur.
> 

I don't recall if there was a specific reason we avoided using panic,
but I agree that it's a better approach and would also address this edge
case.

>> Should we also check that all MAX_BOOT_DEVS devices were tried before
>> printing this message? For example:
>>
>> if ((qipl.qipl_flags & QIPL_FLAG_WARN_TRUNC) &&
>>      qipl.index == MAX_BOOT_DEVS - 1) {
>>      printf("\nMaximum %d boot attempts failed\n", MAX_BOOT_DEVS);
>>      panic("Aborting IPL without trying remaining devices");
>> }
> 
> I don't think this is necessary because any error that results in immediate
> termination without trying remaining devices would itself be a panic and
> print it's own message instead.  The new message is only printed in the
> case of graceful failures that at least allow the code to return and retry.
> 
> Regards,
> Jared Rossi
> 
>>>       panic("No suitable device for IPL. Halting...");
>>>   
>>>   }
> 


