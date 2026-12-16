Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E56BF606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D10MJK+q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iDsLpllg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xduFW-0003br-V4; Wed, 16 Dec 2026 14:01:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xduFT-0003aU-7Y
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 14:01:11 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xduFQ-0007Wj-Vp
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 14:01:10 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGFp7WJ3946947
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 19:01:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Fk7ifkHWW42Yh2qkYsTHWDHqHohkOkYIqKulMvGnTaU=; b=D10MJK+qETLLKEZO
 oKC65r02R4uOw7fz3xfbXXB1sMFRb5q3rgA10vLvdo8PBRA6mvQBCGJK5SM6/hVI
 E64IMNp4DX9FV7luIaUwqgY3ghHbqHH033DyMu8/++O/HeV+p8YcFT2yBNB9K4NS
 LcJ0yq4WiK/z6Wk9yEk0vDf9kSI2/GwEPTjqZmdg7CH3BfTwZqnovTWaGKrw2fbV
 w3mnGH/gqEXJpSkyui+ltMnTvoLLIqJs3/pfODoEo71CFdIVOaVVDwn46sgfzTyh
 2HV24+n0zEwZvUxPZoSzFC+XmSN324v7ZhDXy34fD5ZRBdaf2NyS0K0bJBnIxVtC
 aC/Ubw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9aard1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 19:01:05 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55eaf4e4f92so10313701cf.3
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 11:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797447665; x=1798052465; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Fk7ifkHWW42Yh2qkYsTHWDHqHohkOkYIqKulMvGnTaU=;
 b=iDsLpllgXbd0Jssrvhl5OKBkHYKfaMvUr58SKDTnEl8T/gauui6aLqow+vW4ltlEgy
 C/gilmVKjkKNSHUtTuDsmO4qDs0gU7Vg3+BrBdWfTuYH6BcD4KnzzMY/7F3T+r4m2E8i
 4olm9815dmpQuOq+UOhsAA8R5ewyeBxN8MhqfxHgzyKCYRGtQweTsBPjDViRrUrq7PJa
 VQq6L0coajj+M2GR5RPDfyOyjMkaPyW17Tg1B8xvp9uRQgxTzTjX5HfNZmidFzwJxzKX
 qXDdWfZMtvgjS2XCQsT2xLpBk5RKrLUgYq8b1GGME/iUstSYYDh6HqST98IzdxeVV2HC
 Eknw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797447665; x=1798052465;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Fk7ifkHWW42Yh2qkYsTHWDHqHohkOkYIqKulMvGnTaU=;
 b=EELILC3UNq4VeCecZPQJONpYr1fsrzD2zqgGXxEItmuHVyZNwRbMyr8OzdMmxYz/nG
 IJ7068c2zeANBDrNQdbDaLkZmmbPGMw9XqicJ4ieXtErnbzr5Mz4zGjW2mI7nXAFCBXY
 j+z7kgQ9cZtyyeq5dQ3URlDx9kzcghqy4t7p6fUVcNFLeFLPKnc1QTB6yurMrJUnZO6q
 X6nS/GnYXutoEmCSb+Vfr9Mjb/SrhYUOYpwB3CahSjAVl2+P30FX8qE9rdwYxUHmOA4n
 QHpOHvbCzVsKtjPgAxVPlO2vmk91veX2EmDUz0Jv+g8lAKoLFoqIWR5j/iX60hPkzsRT
 vBdQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGAnxcHKY15Spvy5JiuAvupj4A+iCsb3LyVfAgnJqn/dKUrSyJtlQlg4OVhaHKbOPkq3lH9OgifnI8B@nongnu.org
X-Gm-Message-State: AB4q+uFCCuf4jHhA/kbKvRJ+UevCef/N7EKhIeebcZOzo+qIJ09bFPZO
 WP8PusWat7p7q9kh7U6OpvD2bnvoH0rQBwsve0Fona42E7DPhszp6aR2dCxfsGvgbKBwvd/aoYw
 r7MmxQoLV78iJH/W9xWzixz9q1QAXfED9ps0ZWnlGnYBhzdDvmCZ+mZZ/KA==
X-Gm-Gg: AZFdTZe6RkeWmwEZccSyu25+pPoolleQDhDzZV+cIvB/j5hrXJ1MvT4kaPvZd6eUXrc
 +MUewtN5i4ad7C/tXCZxu/A1ODXjBtO2SKkgo1KLAeJsuhH/2ZPMU2M2CI8hB0FoDXAxexNu25D
 hm6ul06vV/EtzOHhWvIC+pExHMwxG3SYw8JSzJ//5oPHDPpdW2elnVqdNtu5tnfJKzzVVQ7RO6g
 8w+bAVQT+RUQAv+T0FSeidDXn3tGUzwxQmOf9DmOsZ2mD6Au9pEo5atZyQ1gK55mx1WeCy7CSBa
 zBgcj3cIDHRxhg6AlH3GQEEEGIeJo/X/IYYHbLDuPbY8O1+BQM7cXHE4o/P3S8J3tmnjQsTDei8
 TPYUFGYD6besbssYWcptjI/A+3sdndHpnWwQqR23RYY5a4xt+pjrZX5Vb5E1imjSVkeN4tSxvTA
 utI3+6169bXYy8Z7/3ADMrmm07kv8HqUgv0tmotq9Inx1hUATN
X-Received: by 2002:a05:622a:448:b0:55c:cff6:5683 with SMTP id
 d75a77b69052e-5603da88f4dmr71497621cf.1.1797447664127; 
 Wed, 16 Dec 2026 11:01:04 -0800 (PST)
X-Received: by 2002:a05:622a:448:b0:55c:cff6:5683 with SMTP id
 d75a77b69052e-5603da88f4dmr71496301cf.1.1797447663125; 
 Wed, 16 Dec 2026 11:01:03 -0800 (PST)
Received: from [10.222.168.147] (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603dfd8060sm25643841cf.3.2026.12.16.11.01.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 11:01:02 -0800 (PST)
Message-ID: <c8319c25-9f81-448e-bda6-8eb1511be2ef@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:01:00 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: target/hexagon: Add info tlb support
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: Sid Manning <sid.manning@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <CAJpW4SUWhZmq8ESjHjV6YRBP+kthQ7aifdDSjABYEnO7-r6jVg@mail.gmail.com>
 <135dbfca-47f5-4cdb-a17e-8f1dfa15f38b@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <135dbfca-47f5-4cdb-a17e-8f1dfa15f38b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b22dff1 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=nSR9iEcoEJQyhSbn7VAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: hnCN8y4cTluXrj4QyKpRE3ty1sDqIZIQ
X-Proofpoint-GUID: hnCN8y4cTluXrj4QyKpRE3ty1sDqIZIQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NSBTYWx0ZWRfXyCN3Kj+vZXNh
 Qaf0C57dXMiZchd0Aj99Q95+iiUDhiKFn3YYl5tHug3lL2gf+9v0gqVK1+7Opl6ySsN537/6iS6
 MLcKe6oa2hFO3opgUsXMdPvArv4eHSc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NSBTYWx0ZWRfXwoetE87mqb2d
 osdnWBLGsSYlRCYd83ZzOn7kA6A/2KeL0rUaGfro7WlELsDV4sRZsLeqX8EjrSgR8u7JnKXJIN1
 QwtPhIV4R6kq4sRe8l7uDsq48LUYeSaswoz7WwmsSSKayKb9lQwdjqOWRcxnWDCEsiWSUKIznt+
 TrJLZ91EZk9HtIa2JI5cz9CRIxaFwprB3ua5//K5Jed1SME7ixXD9IQfsA2CvAIIj497hL1Xc4J
 UYftil1HRQJLoKFAQjHOYS+y9cSsgiFOIIj81cpub8P7ZAO7+6IJvcLEpSWhljF9vjasa4QSrkp
 1kheIxsqvJ0VNhLEYCdNxwXBb0E81/Btts3NPhxTbX6JBgAHaJfP9BIJsF9gv8pDs6jTJYK/wo9
 Tyf6XlYIUnH/2FjJcwbX7JzlOs38G55QqRw+P3NZUoY4FoK1S36zK7YN0qYz7gcglei2k7T3DUT
 2zXnFxDn/XHp58TL/kQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160075
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/13/2026 8:27 PM, Brian Cain wrote:
>
> On 12/11/2026 3:21 PM, Sid Manning wrote:
>>      target/hexagon: Add info tlb support
>>
>>      Expose the TLB contents via the 'info tlb' command.
>>
>>      Signed-off-by: Sid Manning <sidneym@oss.qualcomm.com>
>
> Thanks!
>
>
> This is queued for inclusion in the next PR for 12.0.

The multi-target test case fails w/a symbol conflict due to this change, 
so I've omitted it from the upcoming PR for now.

We could change the behavior here to qualify the symbol, and a 
SysemuCPUOps hook.  Or -- some other option?


>
>
>>
>> diff --git a/hmp-commands-info.hx b/hmp-commands-info.hx
>> index 2695ff04ff..a41f285d18 100644
>> --- a/hmp-commands-info.hx
>> +++ b/hmp-commands-info.hx
>> @@ -193,7 +193,8 @@ ERST
>>           .help       = "show virtual to physical memory mappings",
>>           .cmd        = hmp_info_tlb,
>>           .arch_bitmask = QEMU_ARCH_I386 | QEMU_ARCH_SH4 | 
>> QEMU_ARCH_SPARC \
>> -                        | QEMU_ARCH_PPC | QEMU_ARCH_XTENSA | 
>> QEMU_ARCH_M68K,
>> +                        | QEMU_ARCH_PPC | QEMU_ARCH_XTENSA | 
>> QEMU_ARCH_M68K \
>> +                        | QEMU_ARCH_HEXAGON,
>>       },
>>
>>   SRST
>> diff --git a/target/hexagon/meson.build b/target/hexagon/meson.build
>> index db65edcba5..c352061c02 100644
>> --- a/target/hexagon/meson.build
>> +++ b/target/hexagon/meson.build
>> @@ -319,6 +319,7 @@ hexagon_softmmu_ss.add(files(
>>       'hex_interrupts.c',
>>       'hexswi.c',
>>       'machine.c',
>> +    'monitor.c',
>>       'common-semi-target.c',
>>   ))
>>
>> diff --git a/target/hexagon/monitor.c b/target/hexagon/monitor.c
>> new file mode 100644
>> index 0000000000..242b12cdc6
>> --- /dev/null
>> +++ b/target/hexagon/monitor.c
>> @@ -0,0 +1,25 @@
>> +/*
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + *
>> + * SPDX-License-Identifier: GPL-2.0-or-later
>> + */
>> +
>> +#include "qemu/osdep.h"
>> +#include "cpu.h"
>> +#include "monitor/monitor.h"
>> +#include "monitor/hmp.h"
>> +#include "hex_mmu.h"
>> +
>> +#ifdef CONFIG_HMP
>> +void hmp_info_tlb(MonitorHMP *hmp, const QDict *qdict)
>> +{
>> +    CPUArchState *env = monitor_hmp_get_cpu_env(hmp);
>> +
>> +    if (!env) {
>> +        monitor_hmp_printf(hmp, "No CPU available\n");
>> +        return;
>> +    }
>> +
>> +    hexagon_dump_mmu(hmp, env);
>> +}
>> +#endif

