Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 192E3606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fqh7U/Ei;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VAlNlTs0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdqrl-00038q-NV; Wed, 16 Dec 2026 10:24:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdqra-00035N-26
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:24:19 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdqrY-0008Qu-B4
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:24:17 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGEHilN1762006
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:24:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 HK/wk/ucLSSFRaISm5RX+22+LYD/CCzn18tcWOpnG00=; b=fqh7U/EitTe5zCJ8
 oiwzsq2yzjxsJwjMAPEkVN+QPOtcrut2O0Y7/yjZ2vWNM7TWeimCQNIMei1IzP8S
 xvOhZ10cwv+msx3UJx5Ni3+jnIX2FGAtMvxi7mufsbH3d1OOKPcwKb3sFZhhpzE3
 lHhEoaAGefKWPbCy+7gzNOV1/KPEgu0N+wMG/a37Jw7oMz+Nfqxnk6Le9e8ig4Sw
 KTNWug0vDMEyIfSXNJlrFg8rMQRZ2fC9nJ9C5ZeC3iFp/OiwCy4wqAZ+r7LGBKMR
 pzLisRvs4VcGftW31AmPwO+PQmpc9qenyBDAn5T1TfEYRnJaLjwUU30mK4+sb9cm
 4/pUgQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com
 [209.85.217.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h0899-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:24:14 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id
 ada2fe7eead31-7d2c7428eb2so321609137.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 07:24:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797434653; x=1798039453; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HK/wk/ucLSSFRaISm5RX+22+LYD/CCzn18tcWOpnG00=;
 b=VAlNlTs0CEgCizLINHxGqwvNf22fvkMX1oWH5WpdNrXJjtphhypfV6YawAflLbOKNZ
 /X/ZTyBUysRatgaXZXd1oWVhkaWOd6h44Wy7T8LMj6GH9edM8eDiWTrRChdcsBLjg5O3
 9BpWHuF284QrBmGNXVtvF7sr2aQ6B6uEHsY3RFU37lbpQtAPDRVvU4KXffTD/wy7wmW1
 bZqntm5OSiiV/yh/M6NXMjUPvVeGqfE3/vsCJuAZ3TH5Dh/KU3RD2hAorO7v+TeQiuDO
 pnSRJm42S5sLTw4bQHDe90gxqatZqH1MRqFW/tYcYoTjvpTjKJTE4qTuM+ryBFdGYkQ3
 b2XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797434653; x=1798039453;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HK/wk/ucLSSFRaISm5RX+22+LYD/CCzn18tcWOpnG00=;
 b=ekYEwHZTh/MjQQkCYu0ZiSVgw0qu3wh72MvMY23oG/kcNfVRGdRFiznariHY4nnFaw
 0g/FOM6i8AcTky58NvjqXhctRPcyYrNd1MkuUhiWH+LPBRWwd87EJoAD68U2uGg5f5YI
 C7z0UuvV+Kn6lONN3qHUqO2B6tIhljqMSTpakAZy6ihoiVRg5spgSLa2pohLmBXTeafs
 mhAbi+A4Fku+VT5o2f2JYK35rcKkj/gbdm4vA25oQq/03CJlp1ottjdjGNZyxx/Ej30b
 KMoh0bq9XbmfQg7co2PjDOlov1hu09ITo0r+L/eQ8QukUXW4RtmXDylKSoaw5x4APdQi
 E+Mw==
X-Forwarded-Encrypted: i=1;
 AL+hErHX1anmk7Mu5fjgdPrhZE/7j5K5JDGLBkSdPuwzaIjBuunkP9fn3+yvgaPcLg3dXr6i6un59tq7pJ8I@nongnu.org
X-Gm-Message-State: AB4q+uFjtcFB7o4Rcegh0vlguMzNcPdrTnhfvaV7DgHrRjOkof7YKqip
 uyzZKquhgSSDafX8OBmjdAn1BqY/KZoBEVzOuKzaquD04qLsT6Ov54u5GAIo6U4tmzFO7hgUv1M
 vu8Moys0VYIYpCW4EDDU93m1sLTVTSY7eK660iEazc0fpzATNC2OBroDEzQ==
X-Gm-Gg: AZFdTZe1+t0zfAi4uYeV2u6JvCaLuNNt/8WryVsnYJ9CG8jqKsfi7EZQtfNUAgRHXtc
 9EfwYDgOL+XZhCpMNFqjZDlivBpplg9DErDY6A14rJtTDLVZeDZwkuSJjrA1i6WCBDmY3pwwS72
 McGr1+l5zqjJOf+0z3AcDJKYoxGxr9llkCEai/J85J2sIBTQFjuNUDtm1j7QtsT4W4ge041SP0l
 gz7BQ+hZiM/salpgmYjNazmwYacqJr9zV+7fN0ofHlLC0lA5AVPqyiFbc2EAsqjLVsRwzQJc4Bm
 KToS5s0drBByNEL/a4cMsw5/f+0OcrH2Cwt21IDE3Inr3G5L6WHOVlfCtUo9sVOD4HG1PvlvVlT
 vabGayXdumeSGKngqEAlUqpSyFjZua8SaLd3Cq1YARAlp/y1kzhKJfIM7bStDnbtQv9CmAnqPf7
 /YbtTOiykxw4gpkWQWqw==
X-Received: by 2002:a05:6102:8098:b0:7db:1519:6c31 with SMTP id
 ada2fe7eead31-7dbd03f112bmr1190007137.21.1797434652772; 
 Wed, 16 Dec 2026 07:24:12 -0800 (PST)
X-Received: by 2002:a05:6102:8098:b0:7db:1519:6c31 with SMTP id
 ada2fe7eead31-7dbd03f112bmr1189916137.21.1797434652184; 
 Wed, 16 Dec 2026 07:24:12 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bd7ec72sm177509595e9.2.2026.12.16.07.24.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 07:24:11 -0800 (PST)
Message-ID: <a5f6dbc8-bc37-4164-a30d-832194e875d4@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:24:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 09/15] hw/dma/i8257: add a mandatory dma link property
Content-Language: en-US
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <20261208225801.1458801-10-pierrick.bouvier@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261208225801.1458801-10-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfXzL6jTXhWy++F
 dhk4S8Tb8Wu5hwRNkEeWfj81S41Gfv7ff/vSzcloIhayz5zf4l22GleTxe5wSPpSzwWBrn54w0l
 qwcuBiITMxm52sZa+LkNBBrsBlC6NF29b08zg1VHe5OsmmdrXQja+HODnsQcWceY3Zo2p7fbynB
 LTTOSXR+SQ5cwr7DQEpXVTqPfQGSl23jSqEWPi0SAzmgFAADQOxIB1h0IjfTwSXL8qOzLCIOFe3
 4hh+YbHSm2m9ycg4hy1V/1ZG4rscYalRwU8c603l2PK6yYQSoA4oXN8Xgzfi04qDQ5Hp1c6QGyw
 Oj7NnBSfPtnfYH+WILBKP/wiG+gOhqAS785u0OkUG3bTEh0sSUwKdPN84vWUTIfecleEKQkC5Gb
 OblKthQc+fTPLlqGCkO0CSUIZhW1DeJ9Y/jTJlfwoHURADFiai37t9HoZMpMTgZG1WVtV+b2i4h
 d0lG50rw5hbn0oSqQ6w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX/95SrEsyFR1f
 2drMQvotaOOC2RaLESc+kI4JrGwrJ+Ym8pvZS9xog5fKVoQ8nH6tLORrRkH0g5wIoGEw0v8RINx
 xpRUC5Y1ZQi8EEuz6+ka6us7J7Ev57M=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b22ad1e cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=_UvAUBZJ8juGTungNNAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: eovTzt12Qb7NhubYHEtCHVxQd5cv0y2l
X-Proofpoint-GUID: eovTzt12Qb7NhubYHEtCHVxQd5cv0y2l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160061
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

On 8/12/26 23:57, Pierrick Bouvier wrote:
> Instead of accessing system memory, add a link property for it.
> As the device is not user creatable, make it mandatory, and set it where
> it's used.
> 
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>   hw/dma/i82374.c        |  3 ++-
>   hw/dma/i8257.c         | 15 ++++++++++++---
>   hw/i386/isapc.c        |  2 +-
>   hw/isa/lpc_ich9.c      |  2 +-
>   hw/isa/piix.c          |  3 ++-
>   hw/isa/vt82c686.c      |  3 ++-
>   hw/mips/jazz.c         |  2 +-
>   include/hw/dma/i8257.h |  4 +++-
>   8 files changed, 24 insertions(+), 10 deletions(-)
> 
> diff --git a/hw/dma/i82374.c b/hw/dma/i82374.c
> index c909cf46401..b6e8fd7fcd8 100644
> --- a/hw/dma/i82374.c
> +++ b/hw/dma/i82374.c
> @@ -23,6 +23,7 @@
>    */
>   
>   #include "qemu/osdep.h"
> +#include "system/address-spaces.h"
>   #include "qapi/error.h"
>   #include "qemu/module.h"
>   #include "hw/isa/isa.h"
> @@ -129,7 +130,7 @@ static void i82374_realize(DeviceState *dev, Error **errp)
>           error_setg(errp, "DMA already initialized on ISA bus");
>           return;
>       }
> -    i8257_dma_init(OBJECT(dev), isa_bus, true);
> +    i8257_dma_init(OBJECT(dev), isa_bus, get_system_memory(), true);

8237A manual indeed name that "system memory" :)

>   
>       portio_list_init(&s->port_list, OBJECT(s), i82374_portio_list, s,
>                        "i82374");
> diff --git a/hw/dma/i8257.c b/hw/dma/i8257.c
> index 762fe2632d6..2ad7bcea8b5 100644
> --- a/hw/dma/i8257.c
> +++ b/hw/dma/i8257.c
> @@ -28,7 +28,6 @@
>   #include "migration/vmstate.h"
>   #include "hw/dma/i8257.h"
>   #include "exec/cpu-common.h"
> -#include "system/address-spaces.h"
>   #include "qapi/error.h"
>   #include "qemu/main-loop.h"
>   #include "qemu/module.h"
> @@ -585,6 +584,11 @@ static void i8257_realize(DeviceState *dev, Error **errp)
>       I8257State *d = I8257(dev);
>       int i;
>   
> +    if (!d->dma_mr) {
> +        error_setg(errp, "'dma' link not set");
> +        return;
> +    }
> +
>       memory_region_init_io(&d->channel_io, OBJECT(dev), &channel_io_ops, d,
>                             "dma-chan", 8 << d->dshift);
>       memory_region_add_subregion(isa_address_space_io(isa),
> @@ -609,7 +613,7 @@ static void i8257_realize(DeviceState *dev, Error **errp)
>       }
>   
>       d->dma_bh = qemu_bh_new(i8257_dma_run, d);
> -    address_space_init(&d->dma_as, get_system_memory(), "i8257");
> +    address_space_init(&d->dma_as, d->dma_mr, "i8257");

While here, I'd rename the description as "i8257-dma" for 'info mtree'.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

>   }


