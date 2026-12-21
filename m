Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B49CA606A330
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 22:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ek/eWaXH;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dDW1C+3P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfliZ-0007PG-NS; Mon, 21 Dec 2026 17:18:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xfliS-0007Et-5q
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 17:18:48 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xfliO-0004Af-J2
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 17:18:46 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLJcreI2989510
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 22:18:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 8oGjAMSTsw/Kmmk/Ff4jlQCk9zNb74TrobRaKLZmaBI=; b=ek/eWaXHiY3/nBFi
 RSUu9L7mH+SOOWkeFI8QWCpyBe04+Rdk1fyiQJUkV3+INT/36KHMLeXbMSEy3QVO
 3/w1HwVLFQEmDH6kVRPMzjadgwEsicus8OtPawb4Oaz4FuI1hA+QQ7fsL7XBAIz/
 F4R7kPF8jv2RMO6pcf99XlL19qOYHH5LcA5kQASKscy3n7mqY0GPvXipt/ZFPsUS
 ZNmpyS4jaIuoLGr7YcNqXn8sC9rXamL0c3htLYLo+wVtwTq8/rk4n3ZP6GFTFL/Z
 8vUwBy2bWqtsQSnaZKPSSdjaMRFcZ/1CUA1ab641JElmW0b3RiEvNbScwv5mi6ce
 t+P14Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xjsm9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 22:18:37 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-38aad61c18cso655591eec.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 14:18:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797891517; x=1798496317; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8oGjAMSTsw/Kmmk/Ff4jlQCk9zNb74TrobRaKLZmaBI=;
 b=dDW1C+3Pu9NwKMwRk1e3ZqBUhgIk4s0RSpKOLIzsP35Q8OwrLzAcLIg6hoxrhwDKCb
 MIfSFMW+m4vIv22dkdHib111yExv2HeCzAEwFvWA/IolAnRG/vAh90o1AD0BkX+FoA20
 jvkPLYrE83dvTS/bFzu5QW2VmuzT9gAlHLVJJd93dGeDVM7GBG79K5tsTm0BqSeQvnWJ
 puO2JrM/RC3Z7V+mfaEgkwOO1lk0bA4913NVKtMLNtDKgqLD+g1HpILsgcHEo7VB22Nd
 0Pj/Et0U4ILia706d8rKTvBxhUo5n53HBkFh41PuKZNDPLEzoSjvNBh4P5lHaz4s8vf7
 0mqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797891517; x=1798496317;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8oGjAMSTsw/Kmmk/Ff4jlQCk9zNb74TrobRaKLZmaBI=;
 b=WWJ3l0EHvEh/mxDymjlmdXbPkoN4Rw43vrwSZcsCbKzZ7R2zFVU8HWkKmNBgd4ib5X
 8nOEHhqoCuNh/KTB9j/rnxWf8r7/WthEcX2inyTGVCZm9MVLjTU6GGYLf+5YfPDclTHW
 Ye+H8qc6h/yjXptIz8Dp/Xhq9uxT/YtIWMnvnqAxRrJvzjh2RXaFKCyzwcfHrQleSyod
 j6aB1vuBW93wqvsriUBpjLlAhytTACCCii2T9NGznCXH76TT2pfohBa4Xo6iqiJw84LX
 wIiNFaLVn3OcWw4mRaqlj/outOVTnA3qbFXtKc8m8MJgOYbYcj500fZmX3pfhLYJyk2a
 jgGw==
X-Gm-Message-State: AB4q+uFs0WDkSnbype5J61xQs0j+7CXF3ocuFt9GOK5JzyQEJ9C9SpCr
 RuH5Y45b+kv/cxRnvLnWO27br7DkBktoSOgHCvlmNauQuG/737ZfZWIYs8CcFBT7dDTEjg12iXq
 lbV+XHE03xEIWupCSOf5ULnG+h9Vasr6BUMnuNtXPAURf2TwBea6v86wPpQ==
X-Gm-Gg: AZFdTZeWUJjzc1++6oNctwy40j+V2NR3wrAzJNxfMwN5tVdh9FkGiSD4HGXnW1M6bqn
 EImJ9Tvhyyegc5jV7gJShTCWFRQOyT6eStrRScDjO+jNJRCdptuagflSgzJAlccbdRP4plHWIHy
 r41vYEwlCyQ6TXYicKkapN+b6oWw9TemISSqjbcvNRbtbG57LVO1ScNeQ4Rdr3eW6nEBFYtCnkD
 Sh8D2jRK5A1lCW9P6BiYvbJ0O5s6x0r/4nOxuSJEcXae+iONQoeK6DCoEpEcR1b4DaFjwb5qe2q
 28sRLRrKiyiSIGqNLlj89R6dWcH5T5oawyCi4+chzHxwt8kD0vu0kJ2yo37tH/GiLaIe+sJWd3K
 1yYjfVhA7P6bhYNYgn391U9BqgkHkjy4LwGbE4u60b1R1+rt+PQT2lg3sICd6DnmBO/9wgzcxkL
 TFb6/nMxSZc3goLZN9jHVvcKjPyUNojMiC36Qy7GsDnxHz04NIndbJvujuFffqzik=
X-Received: by 2002:a05:7300:cb87:b0:386:b3aa:77f0 with SMTP id
 5a478bee46e88-38a9a37ab00mr12747806eec.18.1797891516420; 
 Mon, 21 Dec 2026 14:18:36 -0800 (PST)
X-Received: by 2002:a05:7300:cb87:b0:386:b3aa:77f0 with SMTP id
 5a478bee46e88-38a9a37ab00mr12747751eec.18.1797891515608; 
 Mon, 21 Dec 2026 14:18:35 -0800 (PST)
Received: from [192.168.1.199] (104-54-226-75.lightspeed.austtx.sbcglobal.net.
 [104.54.226.75]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a366873sm27707067eec.18.2026.12.21.14.18.34
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 14:18:34 -0800 (PST)
Message-ID: <e95047ca-a8da-42e3-b0f9-d661374278e9@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 16:18:33 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/12] hw/misc: add the QUP wrapper device
To: Alejandro Lucero <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, philmd@oss.qualcomm.com,
 Laurent Vivier <lvivier@redhat.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Fabiano Rosas <farosas@suse.de>
References: <20261218022707.3571607-1-brian.cain@oss.qualcomm.com>
 <20261218022707.3571607-2-brian.cain@oss.qualcomm.com>
 <CAHDi9tobR0avf8413gnffHxTr5YDmy2vi+k61Ve4oswBEhB7kw@mail.gmail.com>
Content-Language: en-US
From: Brian Cain <brian.cain@oss.qualcomm.com>
In-Reply-To: <CAHDi9tobR0avf8413gnffHxTr5YDmy2vi+k61Ve4oswBEhB7kw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b29a5bd cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=x6rl1zRT+JsLSO7OGbGBKQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=OVOHUyIePDsPkm9Tp2MA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: -FVyld1o-8uhi8Ub_MtfTM0o7kXt3bL3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA1NCBTYWx0ZWRfX/MTtINXd50h1
 S+CLDskpw/lRCBhGDkI6rmlKbeJkJTo/cSZLaY4nv97qJwqBJGX1geMXlQWQhTIEo5WaJkpjSrO
 qscO029fwDOCd7Qtaj7Fn2abHHaOKCB3iHMlXekdP+piMDrb+etFoowsJXOW+wQhEsgngkbHIdY
 U5oqiaS8UsrmdqsCIe7g++Si3ZEuooxc8NVs6VeDfIhWZERfeV83Wdc2RpjklPLYFJrSmMwSI7w
 QxvXgTP6K6gBgTvebjHDJ9vBB2PZfTBaYJ0qyVEc0POexnP+KvvaPUWRkn/7S7AKx7HCcefuqR1
 4P+9yiZsBFrHntT+NWt/5vjC1U/YSIteJG832RW02DlTGzQujRZkBLoiENEwSmbrkkCLCf3CAql
 CS4d6dUtpmKIEiPZpzX49b2qwMo/34XudHfnsWls1OGnfKLe3JE/XkBwaWXfMiyGHwQyfEnIfgl
 Z4+YGGsDljpwHv4giRw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA1NCBTYWx0ZWRfX1A/880o0oorV
 PRFE6FHJmuMbBhCEGUcKf3cL1N73y/RmCTWU19m19NkZOZz+fO4wZkshnOa4b/0yhd6VGr36mIx
 dGdpWYNQ7iNsHJEXva0Ow2PNOShXHt0=
X-Proofpoint-GUID: -FVyld1o-8uhi8Ub_MtfTM0o7kXt3bL3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210054
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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


On 12/18/2026 12:06 AM, Alejandro Lucero wrote:
> Hi Brian,
>
> qup_wrapper_ops sets .valid = { .min_access_size = 1, .max_access_size = 4 }
> with .impl = { .min_access_size = 4, .max_access_size = 4 }, while
> qup_wrapper_read() switches directly on offset and only matches
> REG_QUPV3_HW_VER (0x4).
> Sub word reads inside 0x4..0x7 still reach qup_wrapper_read() with the
> unaligned offset, so they fall through to default and return 0 instead
> of the corresponding slice of hw_version:
> $ printf 'readl 0x1000a004\nreadb 0x1000a007\nreadw 0x1000a006\n' |
> ./qemu-system-hexagon -machine virt -display none -d unimp -qtest stdio
> [I 0.000000] OPENED
> [R +0.068100] readl 0x1000a004
> [S +0.068182] OK 0x0000000030100000
> OK 0x0000000030100000
> [R +0.068225] readb 0x1000a007
> qup-wrapper: read from unknown offset 0x7
> [S +0.068290] OK 0x0000000000000000
> OK 0x0000000000000000
> [R +0.068326] readw 0x1000a006
> qup-wrapper: read from unknown offset 0x6
> [S +0.068371] OK 0x0000000000000000
> OK 0x0000000000000000
> [I +0.068483] CLOSED
> If the wrapper only supports 32-bit accesses (like qup_ops in patch 2),
> setting .valid.min_access_size = 4 would match that. Otherwise, decoding

Yes: I'll switch the min access size to 4, thanks.

Will make the change for v2.

> the aligned offset and shifting by the byte lane fixes sub-word reads:
> switch (offset & ~3ULL) {
> case REG_QUPV3_HW_VER:
> value = s->hw_version >> ((offset & 3ULL) * 8);
> break;
> With that change locally:
> $ printf 'readl 0x1000a004\nreadw 0x1000a006\nreadb 0x1000a007\n' |
> ./build/qemu-system-hexagon -machine virt -display none -d unimp -qtest stdio
> [I 0.000000] OPENED
> [R +0.045337] readl 0x1000a004
> [S +0.045396] OK 0x0000000030100000
> OK 0x0000000030100000
> [R +0.045421] readw 0x1000a006
> [S +0.045437] OK 0x0000000000003010
> OK 0x0000000000003010
> [R +0.045462] readb 0x1000a007
> [S +0.045483] OK 0x0000000000000030
> OK 0x0000000000000030
> [I +0.045542] CLOSED
>
> Thanks,
> Alejandro
>
> El jue, 17 dic 2026 a la(s) 8:30 p.m., Brian Cain
> (brian.cain@oss.qualcomm.com) escribió:
>> The Linux qcom_geni_serial driver expects a GENI UART to be a child of
>> a QUP wrapper.
>>
>> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
>> ---
>>   MAINTAINERS                   |  2 +
>>   include/hw/misc/qup-wrapper.h | 27 ++++++++++++
>>   hw/misc/qup-wrapper.c         | 81 +++++++++++++++++++++++++++++++++++
>>   hw/misc/Kconfig               |  3 ++
>>   hw/misc/meson.build           |  3 ++
>>   5 files changed, 116 insertions(+)
>>   create mode 100644 include/hw/misc/qup-wrapper.h
>>   create mode 100644 hw/misc/qup-wrapper.c
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index e35c8d865a0..cd711bc6abf 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -1388,8 +1388,10 @@ R: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>>   S: Supported
>>   F: hw/hexagon/
>>   F: hw/misc/qcom-qdsp6ss-clk.c
>> +F: hw/misc/qup-wrapper.c
>>   F: include/hw/hexagon/
>>   F: include/hw/misc/qcom-qdsp6ss-clk.h
>> +F: include/hw/misc/qup-wrapper.h
>>   F: configs/devices/hexagon-softmmu/default.mak
>>   F: docs/system/hexagon/
>>   F: tests/functional/hexagon/
>> diff --git a/include/hw/misc/qup-wrapper.h b/include/hw/misc/qup-wrapper.h
>> new file mode 100644
>> index 00000000000..6180092b799
>> --- /dev/null
>> +++ b/include/hw/misc/qup-wrapper.h
>> @@ -0,0 +1,27 @@
>> +/*
>> + * QUP wrapper (GENI SE QUP) device
>> + *
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + * SPDX-License-Identifier: GPL-2.0-or-later
>> + */
>> +
>> +#ifndef HW_MISC_QUP_WRAPPER_H
>> +#define HW_MISC_QUP_WRAPPER_H
>> +
>> +#include "hw/core/sysbus.h"
>> +#include "qom/object.h"
>> +
>> +#define TYPE_QUP_WRAPPER "qup-wrapper"
>> +OBJECT_DECLARE_SIMPLE_TYPE(QupWrapperState, QUP_WRAPPER)
>> +
>> +#define QUP_WRAPPER_MMIO_SIZE 0x6000
>> +
>> +struct QupWrapperState {
>> +    SysBusDevice parent_obj;
>> +
>> +    MemoryRegion iomem;
>> +
>> +    uint32_t hw_version;
>> +};
>> +
>> +#endif /* HW_MISC_QUP_WRAPPER_H */
>> diff --git a/hw/misc/qup-wrapper.c b/hw/misc/qup-wrapper.c
>> new file mode 100644
>> index 00000000000..c53e9a9ec1a
>> --- /dev/null
>> +++ b/hw/misc/qup-wrapper.c
>> @@ -0,0 +1,81 @@
>> +/*
>> + * QUP wrapper device
>> + *
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + * SPDX-License-Identifier: GPL-2.0-or-later
>> + */
>> +
>> +#include "qemu/osdep.h"
>> +#include "hw/core/qdev-properties.h"
>> +#include "hw/misc/qup-wrapper.h"
>> +#include "qemu/log.h"
>> +
>> +#define REG_QUPV3_HW_VER 0x4
>> +
>> +OBJECT_DEFINE_SIMPLE_TYPE(QupWrapperState, qup_wrapper, QUP_WRAPPER,
>> +                          SYS_BUS_DEVICE)
>> +
>> +static uint64_t qup_wrapper_read(void *opaque, hwaddr offset, unsigned size)
>> +{
>> +    QupWrapperState *s = QUP_WRAPPER(opaque);
>> +    uint64_t value = 0;
>> +
>> +    switch (offset) {
>> +    case REG_QUPV3_HW_VER:
>> +        value = s->hw_version;
>> +        break;
>> +    default:
>> +        qemu_log_mask(LOG_UNIMP, "qup-wrapper: read from unknown offset 0x%"
>> +                      HWADDR_PRIx "\n", offset);
>> +        break;
>> +    }
>> +
>> +    return value;
>> +}
>> +
>> +static void qup_wrapper_write(void *opaque, hwaddr offset, uint64_t value,
>> +                              unsigned size)
>> +{
>> +    qemu_log_mask(LOG_UNIMP, "qup-wrapper: write to offset 0x%"
>> +                  HWADDR_PRIx " value 0x%" PRIx64 "\n", offset, value);
>> +}
>> +
>> +static const MemoryRegionOps qup_wrapper_ops = {
>> +    .read = qup_wrapper_read,
>> +    .write = qup_wrapper_write,
>> +    .endianness = DEVICE_LITTLE_ENDIAN,
>> +    .valid = {
>> +        .min_access_size = 1,
>> +        .max_access_size = 4,
>> +    },
>> +    .impl = {
>> +        .min_access_size = 4,
>> +        .max_access_size = 4,
>> +    },
>> +};
>> +
>> +static void qup_wrapper_init(Object *obj)
>> +{
>> +    QupWrapperState *s = QUP_WRAPPER(obj);
>> +
>> +    memory_region_init_io(&s->iomem, obj, &qup_wrapper_ops, s,
>> +                          TYPE_QUP_WRAPPER, QUP_WRAPPER_MMIO_SIZE);
>> +    sysbus_init_mmio(SYS_BUS_DEVICE(obj), &s->iomem);
>> +}
>> +
>> +static const Property qup_wrapper_properties[] = {
>> +    DEFINE_PROP_UINT32("hw-version", QupWrapperState, hw_version,
>> +                       0x30100000),
>> +};
>> +
>> +static void qup_wrapper_finalize(Object *obj)
>> +{
>> +}
>> +
>> +static void qup_wrapper_class_init(ObjectClass *klass, const void *data)
>> +{
>> +    DeviceClass *dc = DEVICE_CLASS(klass);
>> +
>> +    device_class_set_props(dc, qup_wrapper_properties);
>> +    dc->desc = "Qualcomm QUP wrapper";
>> +}
>> diff --git a/hw/misc/Kconfig b/hw/misc/Kconfig
>> index 685b7ff1e7a..5f596b91808 100644
>> --- a/hw/misc/Kconfig
>> +++ b/hw/misc/Kconfig
>> @@ -299,6 +299,9 @@ config K230_DECOMP_GZIP
>>   config SOPHGO_CV1800B_CLK
>>       bool
>>
>> +config QUP_WRAPPER
>> +    bool
>> +
>>   source macio/Kconfig
>>
>>   config QCOM_QDSP6SS_CLK
>> diff --git a/hw/misc/meson.build b/hw/misc/meson.build
>> index 7a071af82b0..940dee704bd 100644
>> --- a/hw/misc/meson.build
>> +++ b/hw/misc/meson.build
>> @@ -182,3 +182,6 @@ system_ss.add(when: 'CONFIG_AXIADO_CLK', if_true: files('axiado_clk.c'))
>>
>>   # Qualcomm Hexagon DSP subsystems
>>   system_ss.add(when: 'CONFIG_QCOM_QDSP6SS_CLK', if_true: files('qcom-qdsp6ss-clk.c'))
>> +
>> +# Qualcomm QUP devices
>> +system_ss.add(when: 'CONFIG_QUP_WRAPPER', if_true: files('qup-wrapper.c'))
>> --
>> 2.34.1
>>

