Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DDB6606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=iYEkyL81
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbliO-000160-TL; Thu, 10 Dec 2026 16:30:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jrossi@linux.ibm.com>)
 id 1xbliM-00015e-Pd; Thu, 10 Dec 2026 16:30:10 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jrossi@linux.ibm.com>)
 id 1xbliK-0003ro-57; Thu, 10 Dec 2026 16:30:10 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAGYkdw073256; Thu, 10 Dec 2026 21:30:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=UMdCI0
 bg0LMkQMu+mVQcLvzdZrGP76K5z6qBxnpyLBs=; b=iYEkyL81z70yBI4pkh8r2m
 A92QJVNkC42ZrtClYBwfd0VHCzXhJ87cIJIdc/HIqBpcThpPHhwBpBYM5a8ipdQc
 ds/67IggxnCL5qYgjwP6kMQ5a0liuOGodOI1uH2apZfudb9unmDGz6Y8Bnp5lnnB
 a4IsCZMhjByPKGTNrPhVOJOhI+kIFNB1b1cNYdVfisNw8p6k737kU/fA6jqtnUX/
 m8HoYbUaoW1YJOsLsQwohxkoEYb4n/2cCiNkKnI+jcmnjKJgkHg7lf1c7+DMcShU
 +z9YaHXGgONVl1V6XwBaSwPrD5fXa6LbHynsNR8XuUlptDk02Sti4zmJ8m/RLf1g
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43kr6f-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 10 Dec 2026 21:30:05 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAITQlG2876946; Thu, 10 Dec 2026 21:30:04 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jftnxjc9u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 10 Dec 2026 21:30:04 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com
 [10.39.53.233])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BALU3gp23790152
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 10 Dec 2026 21:30:03 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5659958060;
 Thu, 10 Dec 2026 21:30:03 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8958558055;
 Thu, 10 Dec 2026 21:30:02 +0000 (GMT)
Received: from [9.61.38.46] (unknown [9.61.38.46])
 by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
 Thu, 10 Dec 2026 21:30:02 +0000 (GMT)
Message-ID: <498bb30d-b32d-4354-a264-ab9b287d0fd3@linux.ibm.com>
Date: Thu, 10 Dec 2026 16:30:01 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] pc-bios/s390-ccw: Print message if maximum boot
 attempts reached but devices remain
To: Zhuoying Cai <zycai@linux.ibm.com>, qemu-devel@nongnu.org,
 qemu-s390x@nongnu.org, cohuck@redhat.com, mjrosato@linux.ibm.com
Cc: farman@linux.ibm.com, jdaley@linux.ibm.com
References: <20261208010915.3406940-1-jrossi@linux.ibm.com>
 <a1eeb4b8-300e-439a-8f5d-9c4208b2384c@linux.ibm.com>
Content-Language: en-US
From: Jared Rossi <jrossi@linux.ibm.com>
In-Reply-To: <a1eeb4b8-300e-439a-8f5d-9c4208b2384c@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA4NSBTYWx0ZWRfX/U0H4/3+0PmD
 iiEpD4gWnkn8AoOgAFz0BJ/kWw0bp0RDwoQpuaNn5Hq0ASwGkgbqMT2x5Hx6wIXPHgdqS3+AZpX
 BGA+YjF1beHZL8jv3LCgDndj0j++Ho9EsFfi8PRA8LTelx6M199H21x430aTxKlxsK9RVMFwN3F
 YOtLAmbUe6rCDPffNsWTp7ps1lbrXdTil4Ny/NVlz1L462U4XTkaKmwuD1jzp1yXzSAq2vYK4dw
 tG+H5x0YvxK7Jh+8ERqZFK4Q6e7pawyJUwg9EYDeon25tCDkb8Gu5c+nJlO0yeqGkFGFSLq22p1
 BoFcLSo50Jv/85ItWOCEoFdJH12wqKxyINhs44QGCVZD39MwYwMo9LfsFyZL+BkbqgQXaySt31W
 0OfR0WSK06MlT2oXsDfeZh2TAiF516nrQWlFONWR5yQYFZYNDSqtI7a3L05lnqlL+/AQcL0pgtG
 gdJOVQrNxOxH2yUkEIg==
X-Proofpoint-GUID: vhfz9dg9eDEb0HdkJhxxT3AGHxtio1js
X-Proofpoint-ORIG-GUID: vhfz9dg9eDEb0HdkJhxxT3AGHxtio1js
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1b19dd cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=tZZH_IQ2PVKctZJBy3UA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA4NSBTYWx0ZWRfX2tVP2ggczn38
 saW+P7Mz4wjE6mq1yszIXNNeMFNtcA/pDgKDauHejXkicIHL0TBljw0aRGaqh1Z0C9IE5Nk0/lm
 vYcAuxsA71sx3yV0MRMFXzqdeOHvZDQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100085
Received-SPF: pass client-ip=148.163.156.1; envelope-from=jrossi@linux.ibm.com;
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



On 12/8/26 11:05 AM, Zhuoying Cai wrote:
> On 12/7/26 8:09 PM, jrossi@linux.ibm.com wrote:
>> From: Jared Rossi <jrossi@linux.ibm.com>
>>
>> On s390x, a maximum of 8 boot devices are tried before unconditionally
>> aborting the IPL, but there is no indication that this is the expected
>> behavior at error time.
>>
>> Add a message clarifying that any device with boot order greater than 8 is
>> ignored if all previous devices failed to IPL.
>>
>> Signed-off-by: Jared Rossi <jrossi@linux.ibm.com>
>> ---
>> v1 -> v2
>>      Do not print "no device" error if boot target list was truncated
>>
>>   hw/s390x/ipl.c              | 2 ++
>>   include/hw/s390x/ipl/qipl.h | 3 +++
>>   pc-bios/s390-ccw/main.c     | 5 +++++
>>   3 files changed, 10 insertions(+)
>>
>> diff --git a/hw/s390x/ipl.c b/hw/s390x/ipl.c
>> index fe107af84d..33f4be1b7b 100644
>> --- a/hw/s390x/ipl.c
>> +++ b/hw/s390x/ipl.c
>> @@ -709,6 +709,7 @@ static bool s390_init_all_iplbs(S390IPLState *ipl)
>>       }
>>   
>>       if (iplb_num > MAX_BOOT_DEVS) {
>> +        ipl->qipl.qipl_flags |= QIPL_FLAG_WARN_TRUNC;
>>           warn_report("Excess boot devices defined! %d boot devices found, "
>>                       "but only the first %d will be considered.",
>>                       iplb_num, MAX_BOOT_DEVS);
>> @@ -932,6 +933,7 @@ void s390_ipl_prepare_cpu(S390CPU *cpu)
>>               }
>>           } else {
>>               ipl->qipl.chain_len = 0;
>> +            ipl->qipl.qipl_flags &= ~QIPL_FLAG_WARN_TRUNC;
>>           }
>>       }
>>       s390_ipl_set_boot_menu(ipl);
>> diff --git a/include/hw/s390x/ipl/qipl.h b/include/hw/s390x/ipl/qipl.h
>> index e733c6ce31..c77609f69b 100644
>> --- a/include/hw/s390x/ipl/qipl.h
>> +++ b/include/hw/s390x/ipl/qipl.h
>> @@ -18,6 +18,9 @@
>>   #define QIPL_FLAG_BM_OPTS_CMD   0x80
>>   #define QIPL_FLAG_BM_OPTS_ZIPL  0x40
>>   
>> +/* Info flags */
>> +#define QIPL_FLAG_WARN_TRUNC    0x20 /* set if boot target list truncated */
>> +
>>   #define QIPL_ADDRESS  0xcc
>>   #define LOADPARM_LEN    8
>>   #define NO_LOADPARM "\0\0\0\0\0\0\0\0"
>> diff --git a/pc-bios/s390-ccw/main.c b/pc-bios/s390-ccw/main.c
>> index b06d67c563..8207f17501 100644
>> --- a/pc-bios/s390-ccw/main.c
>> +++ b/pc-bios/s390-ccw/main.c
>> @@ -439,6 +439,11 @@ void main(void)
>>           have_iplb = load_next_iplb();
>>       }
>>   
>> +    if (qipl.qipl_flags & QIPL_FLAG_WARN_TRUNC) {
>> +        printf("\nMaximum %d boot attempts failed\n", MAX_BOOT_DEVS);
>> +        panic("Aborting IPL without trying remaining devices\n");
> Small nit: remove the trailing \n from the panic().
>
>> +    }
>> +
> This is an edge case and may never happen in practice, but I just wanted
> to mention it.
>
> If 9 boot devices are configured, QIPL_FLAG_WARN_TRUNC is set. If the
> first device fails to jump in jump_to_IPL_code(), it sets qipl.chain_len
> = 0, and the new code prints the above error messages even though only
> one device was actually attempted.

Do you recall if there was any specific reason not to use a panic to
immediately terminate in the theoretical case of a failed jump? Setting
the chain length to 0 was done to ensure no further IPLBs attempt to load
anyway, but it seems like going straight to panic would be a more
appropriate response if a failed jump did somehow occur.

> Should we also check that all MAX_BOOT_DEVS devices were tried before
> printing this message? For example:
>
> if ((qipl.qipl_flags & QIPL_FLAG_WARN_TRUNC) &&
>      qipl.index == MAX_BOOT_DEVS - 1) {
>      printf("\nMaximum %d boot attempts failed\n", MAX_BOOT_DEVS);
>      panic("Aborting IPL without trying remaining devices");
> }

I don't think this is necessary because any error that results in immediate
termination without trying remaining devices would itself be a panic and
print it's own message instead.  The new message is only printed in the
case of graceful failures that at least allow the code to return and retry.

Regards,
Jared Rossi

>>       panic("No suitable device for IPL. Halting...");
>>   
>>   }


