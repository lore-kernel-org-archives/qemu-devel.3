Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E649606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XoxXTGa3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe9VC-0005Jg-SR; Thu, 17 Dec 2026 06:18:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xe9VB-0005JM-LF; Thu, 17 Dec 2026 06:18:25 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xe9V9-0002VD-A5; Thu, 17 Dec 2026 06:18:25 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BH80QO31914283; Thu, 17 Dec 2026 11:18:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=nqHGTD
 fUT/NFDyexrA9AQee+xjqa87kbiKnCpOI63r0=; b=XoxXTGa3u+vyBCEGds2389
 hzLPuVs7TTd1gHQHtCwEWh+pVJwMyRK+kk51cSBQeoJLKf74UWidU+UhvKNvuYrc
 qOVm5Exas1s9q6F3Xv6lxw/TLm0IzyEFmaTdoJw+xkVN5Zp9vSqxv08wht9eYf/1
 LX6qgoGvUShJEQXQv7+EQpnevzA9b3cArjHMtqPIkFYqYZCVQTRX+tRWIRL+KTG5
 +dp0qBZtueRYn8hxYCg/WVlo0vp8qzi6/RRBwWMbjHQkm7HdN2XRPELp0UxphZAC
 za9AgI/UWERGwR7ykXbYvcJ4wrmo8hUBSscWINwqQfE1ZKHj9mXX0q4B6/w8Dp+w
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwjpsb-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 17 Dec 2026 11:18:15 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BH7nImq1156667; Thu, 17 Dec 2026 11:18:14 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk7260w44-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 17 Dec 2026 11:18:14 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com
 [10.241.53.104])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BHBIDo522151706
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 17 Dec 2026 11:18:14 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CC18258065;
 Thu, 17 Dec 2026 11:18:13 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D845858052;
 Thu, 17 Dec 2026 11:18:10 +0000 (GMT)
Received: from [9.87.129.13] (unknown [9.87.129.13])
 by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 17 Dec 2026 11:18:10 +0000 (GMT)
Message-ID: <a76336d9-ceda-4983-b080-57504790a7fa@linux.ibm.com>
Date: Thu, 17 Dec 2026 16:48:09 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/7] target/ppc: CPU code refactor
To: BALATON Zoltan <balaton@eik.bme.hu>
Cc: qemu-devel@nongnu.org, qemu-ppc@nongnu.org, harshpb@linux.ibm.com,
 milesg@linux.ibm.com, Bernhard Beschow <shentey@gmail.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Aditya Gupta <adityag@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>
References: <20261216115615.1612422-1-rathc@linux.ibm.com>
 <34f14731-44f9-31e3-df8b-1220b4161507@eik.bme.hu>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <34f14731-44f9-31e3-df8b-1220b4161507@eik.bme.hu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b23c4f7 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=wMNdZWldAAAA:8
 a=NTVRFsfGihNImKRt5G0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=FUarYpL4UH3yWsho8X8J:22
X-Proofpoint-ORIG-GUID: IId66FJYAB2XmWrEINforWWhcimTCnIM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MyBTYWx0ZWRfX9v9qDEwLSJWi
 FrfgMLPNr+qJ6WAdk7AEtvtdiFsANkwH5+dufjNs601A6fA31QflSyCUDcG2xaiKvNW86hC45uy
 02bb6p0TZo6yvyP58occA28vucurVYg=
X-Proofpoint-GUID: 1aJg7OZG5gWfEs7TqES_NlYu6xzYitL5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MyBTYWx0ZWRfXwSJ9tmwKAfiz
 8RrQXCEviusR8IoXpgQT0qbOyJhRyq1+/B4qYlZBzzkw1Hkz4rbaYtYUV6TOz6dm/ZJehYZ7QFg
 n9j7/4z7gVX1GOKS0ml1mkEruC2/+0wCYmHYJOZNO8BhkqBApvTl7whVP1CKEMtC9HVlO10kDuy
 RAnkC0bWj766yPk7yf24gmpHujgsl+SlBqd3GIulBXnWVmFIB68oEFzlwUlGeKEb+NXltRdRjpS
 HR/D/vBBeZEe7Z4b/IqJeMOg6nFrHqIB7Aq2NgOPIoszIZN2OVPbP3wmxizBh5cO/5/zOi4/OGF
 yxig4EkS59sTajGvoap2h97PIlbm5Lwr50Eu1xnl5kcESW12/4lAMKEmjbExYlA3BLdOVflBIkZ
 up2GgvQfQlBEoGPwBicYuzl5/ulkgouGN0fy5xFwpMra1ZyA3BTdUM/FPO+SzuHfXmINJEhw1f6
 +H7SPXh3lUBBqUJ5IpA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170043
Received-SPF: pass client-ip=148.163.156.1; envelope-from=rathc@linux.ibm.com;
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


On 12/16/26 18:47, BALATON Zoltan wrote:
> On Wed, 16 Dec 2026, Chinmay Rath wrote:
>> The cpu_init.c file is about 8000 lines long as of now and consists of
>> a myriad list of functions that can be categorized into specific types.
>> This series aims to split/refactor cpu_init.c into multiple smaller 
>> files
>> based on the functionality of routines and the CPU type for better 
>> maintainability.
>>
>> Split details :
>> 1. Routines initializing exception vectors into a new file; ~ 500 lines.
>> 2. Routines registering SPRs for CPUs into 3 new files. One for book3s
>>   32 bit, book3s 64 bit and embedded cpus each; ~ 500, 1000 and 1000
>>   lines respectively.
>> 3. Routines initializing processors and CPU family definitions into 3
>>   files. One for book3s 32 bit, book3s 64 bit and embedded cpus each;
>>   ~ 2000, 900 and 1000 lines respectively.
>>
>> New length of cpu_init.c is ~1100 lines.
>>
>> The series does no functional change.
>>
>> Since the new files are under target/ppc, there is no need to update the
>> MAINTAINERS file. They by default fall under the PowerPC TCG CPUs 
>> module.
>>
>> Since the new files are splits from an existing file, I have retained
>> the license boilerplate header of the original file in all the new
>> files. SPDX license identifier is added, mentioning LGPL-2.1-or-later,
>> as indicated in the original file's license boilerplate header.
>>
>> The checkpatch script judges one ERROR and one WARNING due to this, but
>> mentions that this is permissible in case of code derived from a source
>> file with an existing declared license, which is precisely the case in
>> this series.
>>
>> Refactor efforts are assisted by AI.
>>
>> Chinmay Rath (7):
>>  target/ppc: cpu_init_excp: split out exception vector initializers
>>  target/ppc: cpu_spr_book3s32: split out classic 32-bit SPR register
>>    initializers
>>  target/ppc: cpu_spr_embedded: split out embedded SPR register
>>    initializers
>>  target/ppc: cpu_spr_book3s64: split out Book3S 64-bit SPR register
>>    initializers
>>  target/ppc: cpu_proc_book3s32: split out classic 32-bit CPU proc
>>    initializers
>>  target/ppc: cpu_proc_embedded: split out embedded CPU proc
>>    initializers
>>  target/ppc: cpu_proc_book3s64: split out Book3S 64-bit CPU proc
>>    initializers
>>
>> target/ppc/cpu_init.c          | 6667 +-------------------------------
>> target/ppc/cpu_init.h          |    5 +
>> target/ppc/cpu_init_excp.c     |  498 +++
>> target/ppc/cpu_init_excp.h     |   50 +
>> target/ppc/cpu_proc_book3s32.c | 1939 ++++++++++
>> target/ppc/cpu_proc_book3s64.c |  840 ++++
>> target/ppc/cpu_proc_embedded.c |  998 +++++
>> target/ppc/cpu_spr_book3s32.c  |  572 +++
>> target/ppc/cpu_spr_book3s32.h  |   38 +
>> target/ppc/cpu_spr_book3s64.c  |  943 +++++
>> target/ppc/cpu_spr_book3s64.h  |   78 +
>> target/ppc/cpu_spr_embedded.c  | 1047 +++++
>> target/ppc/cpu_spr_embedded.h  |   51 +
>> target/ppc/meson.build         |    7 +
>> 14 files changed, 7084 insertions(+), 6649 deletions(-)
>
> We could do this but I'm not sure we should. The cpu_init.c file is 
> indeed looks a bit big but it's fairly simple and rarely needs looking 
> at or modifying. Splitting it removes static from functions that 
> otherwise may be inlined or optimised by the compiler if compiled 
> together with their usage; after splitting it needs to compile more 
> files which may take longer and be less optimised. Also if somebody 
> has out of tree changes this forces them a rebase or makes it harder 
> to pick those changes if we want to upstream them. And after this 
> split we have more lines than before. So all in all I think we should 
> leave this alone even if AI makes it simple to make such changes. I 
> don't see how this would make it easier to maintain these functions 
> other than you need to scroll less.
Hi BALATON,

Thanks for the response. I agree that the file is fairly simple, but i 
think it will only grow bigger ahead, and thought it'd be nice to split 
it sooner than later. This would allow more granular maintenance 
ownership in MAINTAINERS. I was also hoping we could at some point 
promote the book3s 64 bit cpus from Maintained to Supported.

I would also like to understand what you think of the following other 
ways of split that I was considering :

1. A split in into following files :
     a. cpu_init.c : original
     b. cpu_init_{book3s32, book3s64, embedded}.c : Three new files with 
each containing all of their respective CPU family definitions, 
init_proc routines, spr_register routines, and init_excp routines. No 
header files needed.

This way, no static keyword would be removed from any of the routines, 
and everything that a CPU of a particular category requires of its init 
stays in the same file.
I also think that since this is not really a hotpath, and is called only 
once per vcpu creation, it should not impact performance.

I agree that this still leads to a higher number of source files 
compiled, but I'm not sure if this is gonna increase the compile time, 
since the modern compilers use parallelism. The split allows parallel 
compilation against multiple cores. And a change in CPU category would 
only result in recompilation of a smaller file as opposed to a large one.

It's true that we do have a bit more number of lines of code after the 
split, but that is mostly due to the header files and the boilerplate 
license text on each new file. This will also reduce if we split in the 
way proposed in point 1.

2. If we decide not that have more source files compiled, what are your 
thoughts on splitting them into .c.inc files like the way it's done in 
translate.c [1] ? The .c.inc files are just included in translate.c and 
it is still compiled as a single large file in spite of the split. The 
split would be :
     a. cpu_init.c : original
     b. cpu_init_{book3s32, book3s64, embedded}.c.inc : File content 
remain same as in point 1.

Please do let me know your thoughts.

[1] : Reference commits :
commit 3014427af550dfda54a067b15f7c69bcc23cec05
Author: Benjamin Herrenschmidt <benh@kernel.crashing.org>
Date:   Wed Jul 27 16:56:24 2016 +1000

     ppc: Move VSX ops out of translate.c

     Makes things a bit more manageable

     Signed-off-by: Benjamin Herrenschmidt <benh@kernel.crashing.org>
     Signed-off-by: David Gibson <david@gibson.dropbear.id.au>

commit f96511215da118ffc635c2c3698c60bf519372ce
Author: Benjamin Herrenschmidt <benh@kernel.crashing.org>
Date:   Wed Jul 27 16:56:20 2016 +1000

     ppc: Move classic fp ops out of translate.c

     Makes things a bit more manageable

     Signed-off-by: Benjamin Herrenschmidt <benh@kernel.crashing.org>
     Signed-off-by: David Gibson <david@gibson.dropbear.id.au>

Thanks,
Chinmay

>
> Regards,
> BALATON Zoltan

