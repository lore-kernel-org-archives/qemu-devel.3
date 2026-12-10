Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED4B2606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SG3lxCYp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbgYK-00047g-Ly; Thu, 10 Dec 2026 10:59:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jrossi@linux.ibm.com>)
 id 1xbgYI-00047F-Uk; Thu, 10 Dec 2026 10:59:26 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jrossi@linux.ibm.com>)
 id 1xbgYG-0003nM-Ob; Thu, 10 Dec 2026 10:59:26 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BACA9iP3495353; Thu, 10 Dec 2026 15:59:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=zwPhth
 wGXFOpXGJUlc88vs1ue5N4qOS81mnmhi0PrMs=; b=SG3lxCYpqF5MIZvZ9h9+Sy
 b+l/0wATRUcpkgQIRpNC+QIcXPTHEk+ja006iMnAGMcN8jxsrlXkRMuSXFLLrRlv
 4tsW88gJm1JNA7mx9dRJH3FbZLuNGFyENJLhuZmMkeFrfFuOvSzW9z+/W5tOkW5c
 8+XKYoxB7n9o7bX1sd8MbtQqGPkDG1DA1tYGx4z6v/tqcGf5CA5ZM42MlbzzDJRA
 k6Tz0iwYT5PhUOP16jNlFoczn8Vgczt8uj8f2Pxnu1ryF0SCJUs0HrMZI7cgptPC
 lme5hr7ax2n+YzDSTcy9nIg1KHF9P5YfHlecXZ3D892BKDvtXJpCsEQAeK4e5EBw
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78up1jy-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 10 Dec 2026 15:59:21 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAF7HYQ2877061; Thu, 10 Dec 2026 15:59:21 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jftnxh146-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 10 Dec 2026 15:59:21 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com
 [10.39.53.233])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BAFxJFG9306820
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 10 Dec 2026 15:59:19 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7E5D558055;
 Thu, 10 Dec 2026 15:59:19 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id ACCAB5803F;
 Thu, 10 Dec 2026 15:59:18 +0000 (GMT)
Received: from [9.61.38.46] (unknown [9.61.38.46])
 by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
 Thu, 10 Dec 2026 15:59:18 +0000 (GMT)
Message-ID: <0ff89263-df2c-421c-a8eb-abf5893c21aa@linux.ibm.com>
Date: Thu, 10 Dec 2026 10:59:17 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] pc-bios/s390-ccw: Print message if maximum boot
 attempts reached but devices remain
To: Joshua Daley <jdaley@linux.ibm.com>, qemu-devel@nongnu.org,
 qemu-s390x@nongnu.org, cohuck@redhat.com, mjrosato@linux.ibm.com
Cc: farman@linux.ibm.com, zycai@linux.ibm.com
References: <20261208010915.3406940-1-jrossi@linux.ibm.com>
 <7390ff9e-bf12-4b0c-ae40-4d428d177cc7@linux.ibm.com>
Content-Language: en-US
From: Jared Rossi <jrossi@linux.ibm.com>
In-Reply-To: <7390ff9e-bf12-4b0c-ae40-4d428d177cc7@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX2YB9NmJKgh4v
 j9BCFHvkVRtkfRd9Xnb0EehYwvpTJ1P+nSS1i5IVVGX+QHuuOxrX3EKxtCPqziw4lTSCs2LQrjF
 ZJIz4/py6oLdAwAhzT4F9YCiIwKlcd7kDvX3IBIVrKJFfOFVRfJfbGWjLII+rYjpMJuideujI2a
 uEbP2DJ6TeFyuqbM7DhXV6euqvIYG/lO+L8lD/vBvO00jQvCWeaC50bqgIZaHvoMDP4ArDkZTr/
 w1Ziuog0boncjTNIWB5XCYdD44Hz7Sw/LgKWHfNbiXSv+ODbVXTTJ5rd6WqR2Wi+Naxf5hYJIrI
 20pMCh7EGs0I03FSCZ+4pBVlyQ34/0Jc610VTmDWkLmJQyI9eCjFGCMOuSsv8H4gd+DJF291VnK
 TB2W4a54penzAAt9ik+3CEowrNbJmr9Qsyfej3sVXpSxIqhFv9LK5ioj7/wzQbFxjysTfVpWP1F
 nurKlNFC9JJmGwY2UXw==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1acc59 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=Icnr7VLLshGF-uAhq2kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: YVUNqbjmGW-D8Rpcy9YjE0V4p84_jetq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfXyY++W+HdcxN4
 6yF0Q9CeOMKoTP6Am0D5gPM+6hIDCdKBIa3mckRRDnr74xCMhK6It8HUXSglvaAIOqYZCiKxwOJ
 1JcJPYvpkb06qXBbUaiZYxBonwRJIqg=
X-Proofpoint-ORIG-GUID: YVUNqbjmGW-D8Rpcy9YjE0V4p84_jetq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061
Received-SPF: pass client-ip=148.163.158.5; envelope-from=jrossi@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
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



On 12/9/26 3:21 PM, Joshua Daley wrote:
> On 12/7/2026 8:09 PM, jrossi@linux.ibm.com wrote:
>> From: Jared Rossi <jrossi@linux.ibm.com>
>>
>> On s390x, a maximum of 8 boot devices are tried before unconditionally
>> aborting the IPL, but there is no indication that this is the expected
>> behavior at error time.
>>
>> Add a message clarifying that any device with boot order greater than 
>> 8 is
>> ignored if all previous devices failed to IPL.
>>
>> Signed-off-by: Jared Rossi <jrossi@linux.ibm.com>
>> ---
>> v1 -> v2
>>      Do not print "no device" error if boot target list was truncated
>>
>>   hw/s390x/ipl.c              | 2 ++
>>   include/hw/s390x/ipl/qipl.h | 3 +++
>>   pc-bios/s390-ccw/main.c     | 5 +++++
>>   3 files changed, 10 insertions(+)
>>
>> diff --git a/hw/s390x/ipl.c b/hw/s390x/ipl.c
>> index fe107af84d..33f4be1b7b 100644
>> --- a/hw/s390x/ipl.c
>> +++ b/hw/s390x/ipl.c
>> @@ -709,6 +709,7 @@ static bool s390_init_all_iplbs(S390IPLState *ipl)
>>       }
>>         if (iplb_num > MAX_BOOT_DEVS) {
>> +        ipl->qipl.qipl_flags |= QIPL_FLAG_WARN_TRUNC;
>>           warn_report("Excess boot devices defined! %d boot devices 
>> found, "
>>                       "but only the first %d will be considered.",
>>                       iplb_num, MAX_BOOT_DEVS);
>> @@ -932,6 +933,7 @@ void s390_ipl_prepare_cpu(S390CPU *cpu)
>>               }
>>           } else {
>>               ipl->qipl.chain_len = 0;
>> +            ipl->qipl.qipl_flags &= ~QIPL_FLAG_WARN_TRUNC;
>>           }
>>       }
>>       s390_ipl_set_boot_menu(ipl);
>> diff --git a/include/hw/s390x/ipl/qipl.h b/include/hw/s390x/ipl/qipl.h
>> index e733c6ce31..c77609f69b 100644
>> --- a/include/hw/s390x/ipl/qipl.h
>> +++ b/include/hw/s390x/ipl/qipl.h
>> @@ -18,6 +18,9 @@
>>   #define QIPL_FLAG_BM_OPTS_CMD   0x80
>>   #define QIPL_FLAG_BM_OPTS_ZIPL  0x40
>>   +/* Info flags */
>> +#define QIPL_FLAG_WARN_TRUNC    0x20 /* set if boot target list 
>> truncated */
>> +
>>   #define QIPL_ADDRESS  0xcc
>>   #define LOADPARM_LEN    8
>>   #define NO_LOADPARM "\0\0\0\0\0\0\0\0"
>> diff --git a/pc-bios/s390-ccw/main.c b/pc-bios/s390-ccw/main.c
>> index b06d67c563..8207f17501 100644
>> --- a/pc-bios/s390-ccw/main.c
>> +++ b/pc-bios/s390-ccw/main.c
>> @@ -439,6 +439,11 @@ void main(void)
>>           have_iplb = load_next_iplb();
>>       }
>>   +    if (qipl.qipl_flags & QIPL_FLAG_WARN_TRUNC) {
>> +        printf("\nMaximum %d boot attempts failed\n", MAX_BOOT_DEVS);
>> +        panic("Aborting IPL without trying remaining devices\n");
>> +    }
>> +
>>       panic("No suitable device for IPL. Halting...");
>>     }
>
> I'm not sure how common this scenario is, but:
>
> The QIPL_FLAG_WARN_TRUNC flag is not cleared on a system_reset. If:
>
> 1. the flag is set
> 2. the boot device list shrinks
> 3. a system_reset is issued
> 4. boot fails
>
> then the panic message will be inaccurate because the flag remained set.
>
> ---
>
> To reproduce:
>
> 1. Start QEMU with a bunch of dummy disk images:
>
> qemu.sh:
>     mkdir -p /tmp/stale && cd /tmp/stale
>     for i in 1 2 3 4 5 6 7 8 9; do truncate -s 1M d$i.img; done
>
>     Q=<QEMU build dir>
>
>     $Q/qemu-system-s390x -L $Q/pc-bios -bios 
> $Q/pc-bios/s390-ccw/s390-ccw.img \
>         -machine s390-ccw-virtio -accel kvm -m 256 -display none 
> -no-shutdown \
>         -serial stdio -monitor unix:/tmp/stale/mon,server,nowait \
>         $(for i in 1 2 3 4 5 6 7 8 9; do
>             echo -drive file=d$i.img,format=raw,if=none,id=d$i \
>                 -device virtio-blk-ccw,drive=d$i,id=v$i,bootindex=$i
>         done)
>
> (you'll see 8 failures then the descriptive panic message)
>
> 2. Connect to the monitor, delete some disks, and issue system_reset:
>
> mon.sh:
>     socat -,echo=0,icanon=0 UNIX-CONNECT:/tmp/stale/mon
>
> (qemu) device_del v9
> (qemu) device_del v8
> (qemu) device_del v7
> (qemu) device_del v6
> (qemu) device_del v5
> (qemu) system_reset
> (qemu) cont
>
> You should see the same panic message, now inaccurate.

Thanks for pointing this out.

>
> ---
>
> LLM suggests clearing the flag at the beginning of s390_init_all_iplbs():

That will basically just move the inaccurate message occurrence to a
different scenario, such as a failure during reboot after a successful IPL
(i.e. when s390_init_all_iplbs() is not called). I think unconditionally
clearing the flag will cover both cases though —if the IPLB(s) are
reinitialized then the flag will be reapplied as needed, or, if there is
already a valid IPLB, the flag remains unset because we do not do anything
further with the IPLB.

>
>   ipl->qipl.qipl_flags &= ~QIPL_FLAG_WARN_TRUNC;
>
> which LGTM.

Regards,
Jared Rossi

