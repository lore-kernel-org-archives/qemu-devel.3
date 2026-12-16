Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29613606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Pa4rf1Xt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdt3F-0004fD-3H; Wed, 16 Dec 2026 12:44:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iii@linux.ibm.com>)
 id 1xdt31-0004Te-Uu; Wed, 16 Dec 2026 12:44:17 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iii@linux.ibm.com>)
 id 1xdt2z-00019m-Iw; Wed, 16 Dec 2026 12:44:15 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGG0CjH2450430; Wed, 16 Dec 2026 17:44:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=wPPxA9
 I7jVDc4ongL2/o+ILvQnkC23ULZBrXajcRJNg=; b=Pa4rf1Xtebfd03enODdqiA
 /gZ2WnYc26JG0Ljx/ghO1lWFJ+B3vX0Hn2e3kwWrQqrOEX+5F8hC8u7PiGHsoe0T
 /6AQo+1kkb5xOw7O+n/UdpCH06qBx/4DFTULrgEre2Hq/9NB9NqZoi0FoNUXUmuv
 0ZTdBK/2RVuC5MCRA9J6eWTWuKg/OVCp39BF3zzm6av+F2CZA0Z/T7opskbiEyku
 yWRjPbR5akB2IdT6TjTwUDHpcvTTDIftG9FRK4D7myU6TQmMHKSgC4jByQ4ZMtY4
 SEgVX5kunrnS2XLCiWiyQWWj4SUVvqXpdo8udx1Whz7oFewgQuABnAP4lCGDuXmg
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemq25w-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 17:44:09 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGFnQVa1564056; Wed, 16 Dec 2026 17:44:08 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jk3k36h4b-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 17:44:08 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BGHi7nW24314588
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 17:44:07 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id F28295805E;
 Wed, 16 Dec 2026 17:44:06 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0A8FC5805C;
 Wed, 16 Dec 2026 17:44:05 +0000 (GMT)
Received: from [0.0.0.0] (unknown [9.87.143.132])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 17:44:04 +0000 (GMT)
Message-ID: <edab63f6-5e9b-4ba3-8548-f6d8d00b6e10@linux.ibm.com>
Date: Wed, 16 Dec 2026 18:44:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] tests/s390x/tcg: Add cpacf clear key register
 update tests
To: freude@linux.ibm.com
Cc: Andrew Holden <andy0x48@linux.ibm.com>, qemu-devel@nongnu.org,
 qemu-s390x@nongnu.org, richard.henderson@linaro.org, david@kernel.org,
 cohuck@redhat.com, farman@linux.ibm.com, mjrosato@linux.ibm.com
References: <20261120131443.61606-1-andy0x48@linux.ibm.com>
 <20261120131443.61606-4-andy0x48@linux.ibm.com>
 <829af07e-9d11-4ad5-9818-94a12a4a1407@linux.ibm.com>
 <59cc7cf7db5cc00e07f5e2c87305cd2c@linux.ibm.com>
Content-Language: en-US
From: Ilya Leoshkevich <iii@linux.ibm.com>
In-Reply-To: <59cc7cf7db5cc00e07f5e2c87305cd2c@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OSBTYWx0ZWRfXwjFoOsXeWBoZ
 5cIzhTCs/pr79m72R702PG8JvwPW1trF2wAQD32UySem6O/4V8vid9ZDfwhbd2ihScPUxM40+VC
 K/t5yEeSKgR5U26lqiN/wcyqcJ+MDUM=
X-Proofpoint-GUID: 1nkGBgyu2Z8Z-2NzUlctHbfb9hK_TmIn
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b22cde9 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=p0WdMEafAAAA:8
 a=VnNF1IyMAAAA:8 a=56mdFW8ujFX3ay_93VYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 1nkGBgyu2Z8Z-2NzUlctHbfb9hK_TmIn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OSBTYWx0ZWRfX+CHAyvVbl60H
 TZwG9q30wnSBN2Xjl1vtN+IIHvI1W4HCvCkwBPTCBqSMQNQcltPJin4NQ16xTZdyLsyNQEBtrED
 0tJuGdY7I9CnxCy9uWk2JJDSLXI6DLwMC25e2d9gIiuWncpQ+nsEX2nNP7cgvaJ/H7JDJAGkrsl
 rfZ5EP0F1T34YyPlG/FWMnBPuQcO5Nt5SXIbAnj9+wm0vWPVyWvo2HyQzi86gAZAqM5bMFC7IKg
 Kmu1FuZsuZ22lgM2zpafibDeXw6gwC+fRR7VYVQLJuoj1Pfl1leTeZmFfIj65kPpi04qqPpxG5Z
 FlLgosE+A4YZKxEdJvuW21YYX+dT9w7V3TC3eI0B5z6iYvz6/xDE8yVDHuCWIeJQDXxFuyeix7M
 5xzPzX+zcyGoFmoO7Z0UocW9BRbO0aJfQD+zaCi80J3g25fxD1wp7T75N4qr2kB+4CSO3/xQyaI
 qbvBibTCJAUM62guZFA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160069
Received-SPF: pass client-ip=148.163.156.1; envelope-from=iii@linux.ibm.com;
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/1/26 09:34, Harald Freudenberger wrote:
> On 2026-11-25 17:41, Ilya Leoshkevich wrote:
>> On 11/20/26 14:14, Andrew Holden wrote:
>>> From: Harald Freudenberger <freude@linux.ibm.com>
>>>
>>> Add simple test cases for the 4 clear key cpacf implementation
>>> functions cpacf_aes_ecb(), cpacf_aes_cbc(), cpacf_aes_ctr() and
>>> cpacf_aes_xts() which shall test if the register update and memory
>>> update during processing of data within the cpacf instruction (km,
>>> kmc, kmctr) emulation is correct. See details about how the test cases
>>> are designed and actually work testcase code. Note that as there is a
>>> signal handler evaluating the registers on the enforced address
>>> violation the cpacf.h inline function needs to use pinned registers.
>>>
>>> Signed-off-by: Harald Freudenberger <freude@linux.ibm.com>
>>> Signed-off-by: Andrew Holden <andy0x48@linux.ibm.com>
>>> ---
>>>   tests/tcg/s390x/cpacf-km-ecb-fault.c    | 368 +++++++++++++++++
>>>   tests/tcg/s390x/cpacf-km-xts-fault.c    | 511 ++++++++++++++++++++++++
>>>   tests/tcg/s390x/cpacf-kmc-cbc-fault.c   | 472 ++++++++++++++++++++++
>>>   tests/tcg/s390x/cpacf-kmctr-ctr-fault.c | 414 +++++++++++++++++++
>>>   tests/tcg/s390x/cpacf.h                 | 103 +++--
>>>   tests/tcg/s390x/meson.build             |   4 +
>>>   6 files changed, 1846 insertions(+), 26 deletions(-)
>>>   create mode 100644 tests/tcg/s390x/cpacf-km-ecb-fault.c
>>>   create mode 100644 tests/tcg/s390x/cpacf-km-xts-fault.c
>>>   create mode 100644 tests/tcg/s390x/cpacf-kmc-cbc-fault.c
>>>   create mode 100644 tests/tcg/s390x/cpacf-kmctr-ctr-fault.c

[...]

>> The tests have quite a lot of duplication; I understand that sometimes
>> things are subtly different, e.g., tweak vs no-tweak versions, but maybe
>> there is still some chance to share at least some code between them?
> 
> That's always a trade-off between clear and understandable code and
> code duplication. In general I prefer more readable and cleaner code
> over highly optimized and duplicate free code. As we are now in the
> area of sashiko these AI tools do a very good job on keeping similar
> code together.

I think it's worth to search for the golden middle here.

Sure, eliminating every single duplicated line is not great, since it
devolves into looking for superficial textual similarities and not
underlying concepts.

But it seems to me that here we went full copy-paste mode, which is
another extreme. Reading 2k lines of boilerplate code isn't fun for
reviewers.

AI revolution is definitely happening, and maybe some day it will turn
reading C code into what reading compiler-generated assembly code is
today, but we are not there yet, and I don't think it justifies
completely disregarding best practices, even for tests (note that I'm
not advocating for blindly following them either).

So I'd like to ask you to at least consider something along the lines of 
[1] (fully LLM-generated): a skeleton containing mapping setup, signal
handler setup, and printing functions, which are all the same, and
invoking a handful of instruction-specific callbacks. Granted, the first
instruction is a bit harder to review with this structure, but then the
rest are a breeze.

[1] 
https://gitlab.com/iii-i/qemu/-/commits/iii/s390x/km-dedup-2026-12-16?ref_type=tags

