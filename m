Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA5ED606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OpkkHqbH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XhCgZtSC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdp17-0002We-5G; Wed, 16 Dec 2026 08:26:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdp15-0002WR-7C
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:25:59 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdp13-0008Gs-Hy
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:25:58 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbNsX2030884
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 13:25:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 CyiAc30FRYIbfyE5NGlSYd7J9ISz217jNgwbdFKQYN4=; b=OpkkHqbHxW+9EQOo
 +P3SZpRdttoIujM1zO+NV8v6RfY0Qp4XRJrMWFlc91Cu5otU+qTdJWVdbwJkDKf3
 xADV0w0vplZLuQw4NmT6XzyWtmRbmkTBbZTAYUtq+0nPMA/12+HYYX6ti3ziEt0k
 8u9wPWP5/TIVcEpI9VPLFjXaI6yipqOdg7Fcv7RjMA+sQqQopPHQdOWH2GED3VHt
 onV5YFpCtxI8LL/C5f2jX4/dvU2YEVusPwilnPYCDsgQWwJddW8zvdXwkWNgsgbc
 jtj+GCEbo5QNqaz+YHpXNlW5GZGE/EBBU8FT4XDC7eX3QQKkb0ZwTkehnd2zoIuP
 i5XSvg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com
 [209.85.217.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjjndu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 13:25:56 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id
 ada2fe7eead31-7cc01d48a1bso1538021137.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 05:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797427555; x=1798032355; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=CyiAc30FRYIbfyE5NGlSYd7J9ISz217jNgwbdFKQYN4=;
 b=XhCgZtSCn5QzzXVkT8Xi632BjbhKrvxAiTcnG4LRhdS44Z8/DFsqwii5Z+pxSok4Hk
 0f6H6DQ0ObhALbjDWc75S6YSzKvXssUArGnG60bPagJMaDfP3JnfmkQWPkwkprDIMRmp
 rKyCpgoF3nQ045IK2u6Hzz4VrC4pD0eOO2aZULMjLGs5ESf7UkSiZv5N3bOFKkTBJuP4
 +43zbnW9v+AOE0eJ4PU5/1INX/ZuLce1XpkUiLmWYAHZ6c7EjDSEJMUjGfuFRoaw4i/F
 NRcEkp5x3dClTX4/1n6g5bglCdGon/y33Uysixr8FvF/8Xj/XCTYtUaWjQpyk50vjEFb
 oiiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797427555; x=1798032355;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CyiAc30FRYIbfyE5NGlSYd7J9ISz217jNgwbdFKQYN4=;
 b=RqtNz9BylaPXkhizaJbTbuDd/WRyUraHn5P1vnLt8aV0c9+5ZEooUKIQHsqx79bWGK
 0Hp3dDe7ZB2PQbVc8+E+LF7gfUjTzD6UR6LHKCh7wnK5H1mA8EkTIVOvzdeu04vetwB4
 gxVNQyPemeWew+blotH2vZ0F+BIRhJaLu8gLESoH1R/u+oqvi77BQYBF0Xp2f85E/Lv0
 oZQx6DkEfavzHh2SSql8rPnlO5MArEeEQ0yUmFAULdCg6KzOkcTvw+x9TRa8pN5RdKJZ
 DI/aBYxn3OzDNYPlTjaHArPOBe2Sq7nOWo5MK24bFbM+85NHhSNAxev8GIS5lMrrdYJL
 fwbQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGwpo5e89fwPGfJIsD+AEyEtE9oc208TYtg/+QwikD2GO2pEP79ivuCMy7aa2CaIkj+S+aRJ8K1NIg7@nongnu.org
X-Gm-Message-State: AB4q+uFt5rDykAB3ayjwMA7bHOYFTFOJMyD7tFIQGp9t3yTAuH2O5k9D
 eBJTiCi1TlXqjAXKm2PE56ts8oBpzCq9UrLpkXrN5w9SOVIZMrg34yc4v6Ou45pxV+sWaQTGnox
 +Qzl2YU16J5etxvz9dD+Hm7rPFxnzZK5Zha9zAh2w6wzlU5SigIEoyCy5ILbTsw375KC1
X-Gm-Gg: AZFdTZcQkSXJk0WMzO/qWFsg/mR9fRajAyi2ADHb6sR9PzK/VrdzqmplCBLKZg3pe0z
 1aoj+4ojtdMr/ud7j8cZcXpmozCA6ldE4qHbmF7iczO2BHqNUSzFEGr0T6za32ifZUICRvSHKtX
 DxHWjdx/8wKUy6JtyW5CvWx2okBdqoxjTqX6m66fn6YjPRCCoSfcNNAAf5K98154gYgDoax554X
 bcsrsV4qcJ/qsp00OTNuU20+ttvWuW5ehHauLNopcZ//Lvlar8S+Igd96mVMw9Q32ATLD0ZDWq6
 mM9qnWr7C8yka/4/RFeBXaOiyiIc6ILQcPz7V7N9ZNCgf3/cEre70kOfPE7zsvLTe2NtAZ52DZm
 7hv90jdJ2XewtMcRjtNEGb7vpVdZQULSmTr+ZtbbJd8yeEcbp4253CSydOXdyJRZmSOOAUvY12S
 siL27nLXlGlyAGy12wVw==
X-Received: by 2002:a05:6102:32d4:b0:7c2:b741:2391 with SMTP id
 ada2fe7eead31-7dbd2483be7mr480861137.30.1797427554996; 
 Wed, 16 Dec 2026 05:25:54 -0800 (PST)
X-Received: by 2002:a05:6102:32d4:b0:7c2:b741:2391 with SMTP id
 ada2fe7eead31-7dbd2483be7mr480845137.30.1797427554434; 
 Wed, 16 Dec 2026 05:25:54 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c8e75a6sm5485049f8f.52.2026.12.16.05.25.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 05:25:53 -0800 (PST)
Message-ID: <406acbbc-99df-494d-a3b3-d496c4d2040e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:25:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 04/15] hw/dma/xlnx_dpdma: use own AddressSpace for DMA
Content-Language: en-US
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <20261208225801.1458801-5-pierrick.bouvier@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261208225801.1458801-5-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Ao8UDoo1IHncLVkzOS2O8S8MQqVMm4yq
X-Proofpoint-ORIG-GUID: Ao8UDoo1IHncLVkzOS2O8S8MQqVMm4yq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX2uA5NZzkyEpn
 k1mbdICScExtIh8hPr3APRkL23+185YM0Fs9Fym87IseKCliSIzOZ6BaXzKGowWVvpAAxgBsW+w
 PKUg7gzGm6kmaC+jb2sDXI3N8XRMfOA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX8JKRz/gYD6DZ
 62iyQc6OGE+3TCockN84k8MlUVq5Uh05sLZ3+TtpFvqE2a/d/ii2oajL2tEvVh4lQSeseuyGgQ/
 q1IPX0sCe9UN1VC+i86lkz9hVugF1OR2HJV1Hcl/o9xe0gzyKvjUKB43NA6sDPxBylNN3Neaikt
 BWJecF3gIYaSwf8U2mSdjjf13egcRp7PwyAwq1CqRlA9jRmNOSUGDLHGE7zrK7vTMjfledOJIf2
 49yiU6JioVg5+fZcfg5WhzpoJRYrJ7dPKcCKecUKUOTobKlJtO+xU51cx7JmZlx2fEJNh1PAhV/
 4xBE2FJK307ELAV1gAKjIoZtQ8r8T7Ot9AJZ7Uadc1Q7eDB5BvXgRx5/8Z71xS3zQrquvUP4p/v
 PnCKmuebu8Ew1MNMTS2vhw/gswXjG8AW4p8BKJhNr1gZi206AK+dX8m/JKDNIqs9uvzA7GUQH5g
 gHuq6KZmDuUANZlbcRQ==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b229164 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=9k161vvdrAg15fBJsVoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160053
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
> Replace global address_space_memory with a private address space,
> created from system memory.
> 
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>   hw/dma/xlnx_dpdma.c         | 29 +++++++++++++++++++++++------
>   include/hw/dma/xlnx_dpdma.h |  1 +
>   2 files changed, 24 insertions(+), 6 deletions(-)
> 
> diff --git a/hw/dma/xlnx_dpdma.c b/hw/dma/xlnx_dpdma.c
> index 9d8e7593698..b024de6bd31 100644
> --- a/hw/dma/xlnx_dpdma.c
> +++ b/hw/dma/xlnx_dpdma.c
> @@ -576,6 +576,20 @@ static void xlnx_dpdma_init(Object *obj)
>       sysbus_init_irq(sbd, &s->irq);
>   }
>   
> +static void xlnx_dpdma_realize(DeviceState *dev, Error **errp)
> +{
> +    XlnxDPDMAState *s = XLNX_DPDMA(dev);
> +
> +    address_space_init(&s->dma_as, get_system_memory(), "xlnx-dpdma");
> +}

Looking at next patch, my preference is "xlnx-dpdma-axi" or "dpdma-axi"
and dma_axi_as.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

> diff --git a/include/hw/dma/xlnx_dpdma.h b/include/hw/dma/xlnx_dpdma.h
> index 0fc24e23ad3..b9027b2a4c7 100644
> --- a/include/hw/dma/xlnx_dpdma.h
> +++ b/include/hw/dma/xlnx_dpdma.h
> @@ -36,6 +36,7 @@ struct XlnxDPDMAState {
>       SysBusDevice parent_obj;
>       /*< public >*/
>       MemoryRegion iomem;
> +    AddressSpace dma_as;
>       uint32_t registers[XLNX_DPDMA_REG_ARRAY_SIZE];
>       uint8_t *data[6];
>       uint64_t datalen[6];


