Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04901606A68E
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lQLG5cgj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=To9J2L6u
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd4Mc-0005nJ-7Y; Mon, 14 Dec 2026 06:37:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xd4Le-0005iv-TZ
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:36:13 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xd4Lc-0003hj-Cq
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:36:06 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEBHEpx1586987
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 11:36:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 3qemhOh3JZ1bATHcxB8QSy5KFZ5SUw5OtHNMNhtUv4E=; b=lQLG5cgjOKar/9bW
 Gl5Ve8O0SdwcAN9RanRZpAD2HJvX1Tx8D99qBx9sIN3FsryS6dUJtoOJ6RVDgQHo
 GteQYpN+in5F+FPPGFazuaXbzoSnG8rQztPPT6e8kDxagl76PqVK2kTgoP/acsyH
 nlPJ9Dc5sQM0JtvdyqJjZcXnZq9XbNrvDedy2Kldb1yhkOxiZsqKla4uqS1TN2p3
 A9m78XBQw7r7SfqTqI+ZTzsZJVl1C5Nbx7HczBHR4ENf+/dNP4epIdNEy3SV6k1T
 +o5vce9M+MWPQkovZuz43fswnd9ne1dCWMtcH02JrncDfz0N51KrsVSYL+r1b9wZ
 857IKQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje988bpf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 11:36:01 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-5602a8d7ca4so2189321cf.3
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 03:36:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797248161; x=1797852961; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=3qemhOh3JZ1bATHcxB8QSy5KFZ5SUw5OtHNMNhtUv4E=;
 b=To9J2L6uhDtbtWYZQSs5IhdNHNQgYDrfELLZQLivAT4I9EXHj5oh/+rxxkqotjmTtT
 W1hx8YB1nkmxz2Z+ZD+uc4dbwRmkAfgp9+mzBCzrKfY+mky/cVyPQF2j9CH4adUupFji
 KsWcR5/l5z30Ow/V/gxHzgkQqnvv5MDHPoeoYOTruETXn7Iafw2+V7LB2vsN07H0rViV
 UXWlsYxjl4c6niaiQ/MuwaFW8Dr3hhU67lVUkHrmLLspEFItjAcbZ3TYZWqKk6Hc1ipo
 t48uaLfpeBSNDLmyMG3PlzYyX0kr59BbPEPXUzYsNGw2rinXqXvKADOXvgBZRenvjMf/
 c2/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797248161; x=1797852961;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3qemhOh3JZ1bATHcxB8QSy5KFZ5SUw5OtHNMNhtUv4E=;
 b=lMEDiPX+NBAVJxDx6NFISOhlBXZDbmUwHF15jkemsg9lWJH/JT96qK/zTj12cJdFf6
 WzkgJ1/y2AEjPmevv+bu6RZCBCh+5V0bhPtPoQ/v7SrHPPkeIW7EnWmUtSmwJdw5Lzce
 WAna3IkHJVvaabMILi+DdBHdoFPqRitWmTwo9qpv17uP4WPM6fJIHrg+sy65d9Rmy4V7
 GSBKvEb4W+PXlaQ6kNlFTpRxWK/gVg/Tnw4WESJeOQn9o6Au5A1DuuxtfHZ8jJbqX+vZ
 ZUgZrSUIjd/EhZ3xNbeBvTwNUvF3VVgB7bAKQm3TV+pEgqminZAMD1sNXP5PpRM7gTJa
 4mxg==
X-Gm-Message-State: APuU4Z8trjYbJAF57C1Bl+xgrkkh9E7IhSJ1Vw0D0bSwxaBFOPNi/S1d
 vGZAvB29qie9ZQH2mHWbizO5pRzeg91tc6d9XU4K1KU5A65GndOOrRN6ux7osPCIpBMr4uyGvRF
 1jCP+z9OgKsYJMK6B49r6fjrINolDtG6S0i+btmqf5v0tBb1IMtepjfvcLQ==
X-Gm-Gg: AZFdTZfSxaw+EcaE81is7drAqBJWQqcmrvWA3UWBMqeCB34dREon5lk5KG7YJ+hiGuP
 Vj3uWUNAF+7Y4fGSU3rMVnKPuZVfEy7L7PHdGKjg20XiPJrx61shhw/J0dVFFD2K6M7/YSlaOwE
 H/dMx73DNA3BcgzKJscAJoM8NeslqK9g30fTHjoonyCtOSSiCWHksJwv4rP0ysxR8mDHq1EX1Zp
 4fxikNr3fVGcN+WGdSsNksoXmWFa25BBdcHv3d4GCRgWd0rUGHvY4xqaprKSYoAuvUjGqt5dYZj
 sOretFUqhXLGu9G/RDLeHBJVZPeRiWj3e1Df+DSuGlZESsiBXgs/htQ0INKwyWGPHZ6UFguHJQH
 /9MnLL13lzh9FsLTr25djlv4gDQA9XGrkTRQ43QNkxFRhb64aJQ2nmK7Q9h2RJZE0qZX0YS4hkw
 kBFCgMx/4cGeifZpWBkA==
X-Received: by 2002:a05:622a:1a97:b0:560:234b:a7ec with SMTP id
 d75a77b69052e-560234babaemr45832791cf.45.1797248160733; 
 Mon, 14 Dec 2026 03:36:00 -0800 (PST)
X-Received: by 2002:a05:622a:1a97:b0:560:234b:a7ec with SMTP id
 d75a77b69052e-560234babaemr45832341cf.45.1797248160288; 
 Mon, 14 Dec 2026 03:36:00 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a469bf6sm226420115e9.3.2026.12.14.03.35.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 03:35:59 -0800 (PST)
Message-ID: <0c2fc6ee-a938-4920-9b8e-6657a36ce7eb@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:35:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/qdev: Fix stack overflow in qdev_get_fw_dev_path()
Content-Language: en-US
To: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@gmail.com>
Cc: qemu-devel@nongnu.org, "Michael S . Tsirkin" <mst@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
References: <20261214091606.48941-1-philmd@oss.qualcomm.com>
 <CAJ+F1CLJJ+-DdS_8TqXKo+Epfm4v0ZtPQRvD8WowBiaARsjx+g@mail.gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <CAJ+F1CLJJ+-DdS_8TqXKo+Epfm4v0ZtPQRvD8WowBiaARsjx+g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1fd4a1 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=69wJf7TsAAAA:8 a=CbRuoQVY_jNYr7elN2MA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-GUID: esc2Oa_SVy0dpNi9mV8fRdn-3_7naFdN
X-Proofpoint-ORIG-GUID: esc2Oa_SVy0dpNi9mV8fRdn-3_7naFdN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfX9uhCmoEd0Z0R
 UhPbp8KyyjTg1tlG8CO1KlTzQ7/lcf17PyhwGgFSUXPgLSodzD4PD19Av5tbQh05d9JAjlbyz+j
 XlzQUfFE0o/1GLAYKCwdD7EzK8vReDz2+AvmnfSnErP+cCeHsElmysAz+512ePTFiQeofIjMUJG
 82rmIHMv3BSaSKaMgi2YqmNTvuVx0W5kEmrHF977OF08EVo86bx82+WjxEnD+wJJDghH2cZQK9a
 +Wzbe//JsSdztVGgOU7CDZlhJHuKP0VgXrem+Ck0IJvLGdSK+Uby4D/CZCJTZHoKV8qbSEaV6vs
 H3f9BWk0c9jQB/sg/bDiOfNKembVRP4AfmZ8yAvUuqBwQC9HuANeA3yzTeTp6jKCuZi1KqmPGac
 4x2yP3W1R7MMpLdBykI4Bn8oGQzpWCXuUkmVV6FUdxipNFmLE5QeEYDSRu022UiaCjHdHyJroOP
 hp9VO/+yWwOY4vgus3w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfX80ehm3E6GlUJ
 chGuyIWwGk1u5Ejzfqfmci6yGiieqo/Ba0EnIJuaEl861t3Y6zoU57RtXrY1c89WJFgFdKEt9ZI
 wX1i1js3TFGQDN+0ladvV5i27MqdujE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140046
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

On 14/12/26 12:15, Marc-AndrÃ© Lureau wrote:
> Hi
> 
> On Mon, Dec 14, 2026 at 1:18 PM Philippe Mathieu-Daudé
> <philmd@oss.qualcomm.com> wrote:
>>
>> qdev_get_fw_dev_path() formats into a char[128] and sums snprintf()
>> return values. Once truncated, the sum exceeds the buffer size, the
>> remaining size wraps and the next snprintf() writes past the end.
>> Use a GString instead. Paths which fit are unchanged.
>>
>> Reproducer, with 9 nested PCI bridges:
>>
>>    $ qemu-system-x86_64 -M pc \
>>      -nodefaults -display none -S -monitor none \
>>      -device pci-bridge,id=br1,chassis_nr=1,addr=3 \
>>      -device pci-bridge,id=br2,chassis_nr=2,bus=br1,addr=3 \
>>      -device pci-bridge,id=br3,chassis_nr=3,bus=br2,addr=3 \
>>      -device pci-bridge,id=br4,chassis_nr=4,bus=br3,addr=3 \
>>      -device pci-bridge,id=br5,chassis_nr=5,bus=br4,addr=3 \
>>      -device pci-bridge,id=br6,chassis_nr=6,bus=br5,addr=3 \
>>      -device pci-bridge,id=br7,chassis_nr=7,bus=br6,addr=3 \
>>      -device pci-bridge,id=br8,chassis_nr=8,bus=br7,addr=3 \
>>      -device pci-bridge,id=br9,chassis_nr=9,bus=br8,addr=3 \
>>      -device e1000,bus=br9,addr=3,bootindex=1
>>
>>    ==36994==ERROR: AddressSanitizer: stack-buffer-overflow on address 0x16fdfc2aa
>>    WRITE of size 1 at 0x16fdfc2aa thread T0
>>        #0 0x108fa9c9c in memcpy+0x29c (libclang_rt.asan_osx_dynamic.dylib:arm64e+0x85c9c)
>>        #1 0x198cd0ac8 in __sfvwrite+0x14c (libsystem_c.dylib:arm64e+0x4ac8)
>>        #2 0x198cd06ec in __vfprintf+0x2c84 (libsystem_c.dylib:arm64e+0x46ec)
>>        #3 0x198cf8c1c in _vsnprintf+0xd0 (libsystem_c.dylib:arm64e+0x2cc1c)
>>        #4 0x108f3fc00 in vsnprintf+0x7c (libclang_rt.asan_osx_dynamic.dylib:arm64e+0x1bc00)
>>        #5 0x108f40768 in snprintf+0x44 (libclang_rt.asan_osx_dynamic.dylib:arm64e+0x1c768)
>>        #6 0x100936630 in qdev_get_fw_dev_path_helper qdev-fw.c:81
>>        #7 0x100935fb4 in qdev_get_fw_dev_path qdev-fw.c:91
>>        #8 0x101674738 in get_boot_device_path bootdevice.c:215
>>        #9 0x101673f8c in get_boot_devices_list bootdevice.c:261
>>        #10 0x101045ac0 in fw_cfg_machine_reset fw_cfg.c:975
>>
>> Cc: qemu-stable@nongnu.org
>> Fixes: 1ca4d09ae0bc ("Add bootindex parameter to net/block/fd device")
>> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
>> ---
>>   hw/core/qdev-fw.c | 44 ++++++++++++++++++++------------------------
>>   1 file changed, 20 insertions(+), 24 deletions(-)
>>
>> diff --git a/hw/core/qdev-fw.c b/hw/core/qdev-fw.c
>> index f1489c02dfc8..e6189b1802c0 100644
>> --- a/hw/core/qdev-fw.c
>> +++ b/hw/core/qdev-fw.c
>> @@ -60,37 +60,33 @@ char *qdev_get_own_fw_dev_path_from_handler(BusState *bus, DeviceState *dev)
>>       return fw_path_provider_try_get_dev_path(obj, bus, dev);
>>   }
>>
>> -static int qdev_get_fw_dev_path_helper(DeviceState *dev, char *p, int size)
>> +static void qdev_get_fw_dev_path_helper(DeviceState *dev, GString *p)
>>   {
>> -    int l = 0;
>> +    char *d;
>>
>> -    if (dev && dev->parent_bus) {
>> -        char *d;
>> -        l = qdev_get_fw_dev_path_helper(dev->parent_bus->parent, p, size);
>> -        d = qdev_get_fw_dev_path_from_handler(dev->parent_bus, dev);
>> -        if (!d) {
>> -            d = bus_get_fw_dev_path(dev->parent_bus, dev);
>> -        }
>> -        if (d) {
>> -            l += snprintf(p + l, size - l, "%s", d);
>> -            g_free(d);
>> -        } else {
>> -            return l;
>> -        }
>> +    if (!dev || !dev->parent_bus) {
>> +        g_string_append_c(p, '/');
>> +        return;
>>       }
>> -    l += snprintf(p + l , size - l, "/");
>> -
>> -    return l;
>> +    qdev_get_fw_dev_path_helper(dev->parent_bus->parent, p);
>> +    d = qdev_get_fw_dev_path_from_handler(dev->parent_bus, dev);
>> +    if (!d) {
>> +        d = bus_get_fw_dev_path(dev->parent_bus, dev);
>> +    }
>> +    if (!d) {
>> +        return;
>> +    }
>> +    g_string_append(p, d);
>> +    g_free(d);
>> +    g_string_append_c(p, '/');
>>   }
>>
>>   char *qdev_get_fw_dev_path(DeviceState *dev)
>>   {
>> -    char path[128];
>> -    int l;
>> +    GString *p = g_string_new(NULL);
>>
>> -    l = qdev_get_fw_dev_path_helper(dev, path, 128);
>> +    qdev_get_fw_dev_path_helper(dev, p);
>> +    g_string_truncate(p, p->len - 1);
> 
> lgtm,
> but while at it we could remove that truncation by prepending '/'
> before each element instead.
> 
> diff --git a/hw/core/qdev-fw.c b/hw/core/qdev-fw.c
> index e6189b1802c0..6e3deb4b4663 100644
> --- a/hw/core/qdev-fw.c
> +++ b/hw/core/qdev-fw.c
> @@ -62,10 +62,9 @@ char
> *qdev_get_own_fw_dev_path_from_handler(BusState *bus, DeviceState
> *dev)
> 
>   static void qdev_get_fw_dev_path_helper(DeviceState *dev, GString *p)
>   {
> -    char *d;
> +    g_autofree char *d = NULL;
> 
>       if (!dev || !dev->parent_bus) {
> -        g_string_append_c(p, '/');

Good point.

>           return;
>       }
>       qdev_get_fw_dev_path_helper(dev->parent_bus->parent, p);
> @@ -76,9 +75,8 @@ static void qdev_get_fw_dev_path_helper(DeviceState
> *dev, GString *p)
>       if (!d) {
>           return;
>       }
> -    g_string_append(p, d);
> -    g_free(d);
>       g_string_append_c(p, '/');
> +    g_string_append(p, d);
>   }
> 
>   char *qdev_get_fw_dev_path(DeviceState *dev)
> @@ -86,7 +84,6 @@ char *qdev_get_fw_dev_path(DeviceState *dev)
>       GString *p = g_string_new(NULL);
> 
>       qdev_get_fw_dev_path_helper(dev, p);
> -    g_string_truncate(p, p->len - 1);
> 
>       return g_string_free(p, FALSE);
>>
>> -    path[l - 1] = '\0';
>> -
>> -    return g_strdup(path);
>> +    return g_string_free(p, FALSE);
>>   }
>> --
>> 2.55.0
>>
>>
> 
> 


