Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD09F606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IvcICrsF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FkcAbOP/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xduID-0004vh-Vf; Wed, 16 Dec 2026 14:04:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xduIB-0004vZ-Vq
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 14:04:00 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xduIA-0007kK-Bh
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 14:03:59 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGH533P450760
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 19:03:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 gSmxd+Nxp70SKo8e1eFbpi+uJZ6upgRvU9qH2xAhI0I=; b=IvcICrsFw2J8wyQ2
 5m0zUiSkzrZQUkELhIkQTPpOli7GIQWZnEBmV8X1D0nlTt75uHbY628nKmJ+uCuO
 b2uOpZQmFiHtBqomKhgkJ1pDnWOox1yMaEZ3GLVSKKM7J813gsHZdCvKgOGLjlIS
 bKAEMgZS3B9mvQifaQTyyl6xTXFRZumP1i+zwqk1K1Orq6Sz1Jn75mmKJeGAzrMA
 KMKgVmgH1ga1uKV9REfOSYdoJfTVx6C8Y+3Fkr4nSUq8dnXSER4TV0Ectl68tomy
 2b5+0Jla1Ms6fnuM9rmx61+ex5kpTb6660XUDytDBRMp1k3aZuTGv8i/ym91KFce
 AN4u0g==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com
 [74.125.224.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxgj27-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 19:03:55 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id
 956f58d0204a3-6790b1d3bc9so3591142d50.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 11:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797447834; x=1798052634; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=gSmxd+Nxp70SKo8e1eFbpi+uJZ6upgRvU9qH2xAhI0I=;
 b=FkcAbOP/7F50CbvtSuyJm0sif6jJbexUH51haFrdyMoFQecunwtXwZ62+OqIlpv4yW
 OSWZY38E1WPWtw62Y70YWfg9cfpAL2fO7INs5KcNnubHIRnPIInzEv4BS0F2YhxsSoCU
 ssIBkFDPgAT+xDdOQvOSlRtYApPCSpzW0hXmJ9CeFXtS8yCOV8qhxBWd3OwTamcfo19g
 C46PTlISK7X+LRF//1+vdK0OP+9hY20CcvBcxBxNlb5AEKP/iOeClpTJ7E1KoH86cIcS
 HH/hoOECgP8vfUen5/Tz/PPSrWOib4yRC4ASIQma9w7EfRFlRTk+L0LpkCDUdVntaKgi
 fYhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797447834; x=1798052634;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gSmxd+Nxp70SKo8e1eFbpi+uJZ6upgRvU9qH2xAhI0I=;
 b=2M8/fa6c4/SiQVw1WSD4Iby9mKCmQ4me1vA4nutUHb50Ca1Qx7+oebkheJ7vKCPP2j
 oangxDXFR36ZC33qz8N5DfkEXWjLtppL1/9o93RnGwR4fD0tfAy5zlEtjbW17CVGR6LA
 GZaeYVJoGHC4HL/nyMHK2SmeXdZn2NKPGJQ7vP7rVUC1d0i3j93qR8uEU2UhLyKD8cKk
 d6NOwWnoSJ7cGocA16A2E9zesKJv684MGtDYW1xJ/D2oV9Ejo765U2U+ELTK2qklAyiz
 aij7BhGpFUgsdHxtJWkHg3sU12JCIqIQoBwRVsKJ4mdAwcUZM4nkoe6iw5CUTbzlK+/V
 Fe8g==
X-Forwarded-Encrypted: i=1;
 AL+hErG8j5yth25rvPSU69fdi5MSJ7F0Qb9kDlqirRg8pgTwO6wnGllqDvE1HuiKXRolonj8h2b6YJg+MSoB@nongnu.org
X-Gm-Message-State: AB4q+uHF3HvkV9B6zHUBkB0GfrXMKnhqlGDsoDH8UU6U4uFKV6z81ELk
 F41/+v/N4S8UE8sRd/GDgbMe8soP1AscQv4F2Ek2Yxp7bhj4OhsVp7hT76nvdihiO9gnnhrTPpS
 2dyGxF15MvmhAzEb6yriamaVYDk9OBLdZTL1KpSLZIWGm0u80Lix66U0nkIwOeggT18q+
X-Gm-Gg: AZFdTZdWbzGmPoo4P4TNPX2eOBmolZ6/Q2v7YQL7C+SVNnLURmueRuvzogTt/ZLPQni
 E2hGR0TFdtoCkzjBwMBBo3EVTG4dAgLvX9ZGdEIowVChxlDn1v2o4DR09ln2PmjLx75atyRurtl
 VjyPaXlDXqcNNkSMiXMHZAJMjtEK49Jfl8yjYWKLHpVPMwj6qGH7s1Dj7yxvuTYHIciz+MSSjWY
 786jjTDtsNJeJcMhza6CjiBZXb7xA9HhvVjzYBo4ksfVKeQBzV2OkQyAaotCaIoNet1IHg9JfHs
 87v/BOt4QbZ8Ik5cnwIt+wsSoNoX3WoChhXElKgTG1I9Cs5g92UrTEGq22xby+0SPQ58eecKu3K
 3V5+mwfz2rbGKD0w33dTlP9V3pf35J0L8675CpLEGZCxQSU/0oltZ8rJ49OgdURAAgHGUYwQBpT
 dB4+GG3A==
X-Received: by 2002:a05:690e:190a:b0:67d:bbf9:11d5 with SMTP id
 956f58d0204a3-680a449a9e2mr1517916d50.55.1797447833723; 
 Wed, 16 Dec 2026 11:03:53 -0800 (PST)
X-Received: by 2002:a05:6122:f06:b0:5ea:ddfd:3e99 with SMTP id
 71dfb90a1353d-5f1ab698ebamr2281578e0c.10.1797447822623; 
 Wed, 16 Dec 2026 11:03:42 -0800 (PST)
Received: from [10.111.129.99] ([212.136.9.21])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670e93502sm107531066b.20.2026.12.16.11.03.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 11:03:41 -0800 (PST)
Message-ID: <0db600a6-82d4-47a5-af6f-5de9e4a54f57@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 20:03:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 02/15] hw/dma/k230_gsdma: add a mandatory dma link property
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-devel@nongnu.org, Markus Armbruster <armbru@redhat.com>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <20261208225801.1458801-3-pierrick.bouvier@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261208225801.1458801-3-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: r7y_Pu-FzF1PjuM-0Xnl8Mv3-0uNcHHf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NSBTYWx0ZWRfX2gj1rggRCWQM
 mqMJV/DdIg/Ue9qm9kI+N2xW11dZK8JjEuDnya+FOCDD2eYRyrNjvJgQeuhUmvfsVPCWdsnYzv7
 Dg1McaU2IUlpNkyO4mT/w8chlg8HPuM=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b22e09b cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=/bviTfK1dmy+WGcHzWQ0gg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=kx-ebMM4yqimi8OMF_IA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=nd2WpGr1bMy9NW-iytEl:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NSBTYWx0ZWRfXzuOcb7xlFolj
 vFjE9iE2NmPF31hz0r1xXetn6pUjX+nR8wIp8VN311plbDPZLWKcQJlIlWSONP2xYvn7rEillOk
 lN4OIBj2pMVo7O0ASM7rvgyl/CidipV1XIPDAVZ5pgdJ4djYe0ROcAHcJ+n0dRoAnDuVOj+bIoF
 ULle0KD0muTem1qfsmkNxwGi5w3rjaqKXDed8Df6OQIMan70Z8QTTZCMRTzNCGupO5GsRCineSB
 AZ3tdSOaLS50U0gvhVLmYWsNuIeI81rxG4E89K6ulc8WdZaR8+7qKXw7TncYmrLv2J76Zpi9qzI
 KTKT4/E78PeMfKLmMpKQL+NjhpxzuPqriVx8skEV+DrDYz9uIwmK7TU1XZb5Ct4ghoATOzf71hQ
 INO8MYT81SFDm5Dh+2XIzd1EgOmHuevED2FqkQOjauEwA5LUIZyFUkWIiLeFJzuS5/xylzYUdVX
 vxAw6nnaCSLjufuyqLQ==
X-Proofpoint-ORIG-GUID: r7y_Pu-FzF1PjuM-0Xnl8Mv3-0uNcHHf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160075
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -14
X-Spam_score: -1.5
X-Spam_bar: -
X-Spam_report: (-1.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_BL_SPAMCOP_NET=1.347, RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

On 2026-12-08 23:57, Pierrick Bouvier wrote:
> Instead of accessing system memory, add a link property for it.
> As the device is not user creatable, make it mandatory, and set it
> where it's used.
> 
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>   hw/dma/k230_gsdma.c         | 16 ++++++++++++++--
>   hw/riscv/k230.c             |  2 ++
>   include/hw/dma/k230_gsdma.h |  1 +
>   3 files changed, 17 insertions(+), 2 deletions(-)
> 
> diff --git a/hw/dma/k230_gsdma.c b/hw/dma/k230_gsdma.c
> index 27e0f464945..b33d91b3ab2 100644
> --- a/hw/dma/k230_gsdma.c
> +++ b/hw/dma/k230_gsdma.c
> @@ -10,11 +10,12 @@
>    */
>   
>   #include "qemu/osdep.h"
> +#include "qapi/error.h"
> +#include "hw/core/qdev-properties.h"
>   #include "qemu/bitops.h"
>   #include "qemu/log.h"
>   #include "qemu/module.h"
>   #include "migration/vmstate.h"
> -#include "system/address-spaces.h"
>   #include "hw/dma/k230_gsdma.h"
>   #include "hw/core/irq.h"
>   #include "trace.h"
> @@ -517,11 +518,16 @@ static void k230_gsdma_realize(DeviceState *dev, Error **errp)
>       K230GSDMAState *s = K230_GSDMA(dev);
>       SysBusDevice *sbd = SYS_BUS_DEVICE(dev);
>   
> +    if (!s->dma_mr) {
> +        error_setg(errp, "'dma' link not set");
> +        return;
> +    }
> +
>       memory_region_init_io(&s->iomem, OBJECT(dev), &k230_gsdma_ops, s,
>                             TYPE_K230_GSDMA, K230_GSDMA_MMIO_SIZE);
>       sysbus_init_mmio(sbd, &s->iomem);
>       sysbus_init_irq(sbd, &s->irq);
> -    address_space_init(&s->dma_as, get_system_memory(), "k230-gsdma");
> +    address_space_init(&s->dma_as, s->dma_mr, "k230-gsdma");
>       qdev_init_gpio_in(DEVICE(dev), k230_gsdma_handle_signal,
>                         K230_GSDMA_NUM_GPIOS_IN);
>       qdev_init_gpio_out(DEVICE(dev), s->handshake_out,
> @@ -535,12 +541,18 @@ static void k230_gsdma_unrealize(DeviceState *dev)
>       address_space_destroy(&s->dma_as);
>   }
>   
> +static const Property k230_gsdma_properties[] = {
> +    DEFINE_PROP_LINK("dma", K230GSDMAState, dma_mr, TYPE_MEMORY_REGION,
> +                     MemoryRegion *),
> +};
> +
>   static void k230_gsdma_class_init(ObjectClass *klass, const void *data)
>   {
>       DeviceClass *dc = DEVICE_CLASS(klass);
>       ResettableClass *rc = RESETTABLE_CLASS(klass);
>   
>       dc->realize = k230_gsdma_realize;
> +    device_class_set_props(dc, k230_gsdma_properties);
>       dc->unrealize = k230_gsdma_unrealize;
>       rc->phases.hold = k230_gsdma_reset_hold;
>       dc->vmsd = &vmstate_k230_gsdma;
> diff --git a/hw/riscv/k230.c b/hw/riscv/k230.c
> index 1e4ca385799..34324b5f5e7 100644
> --- a/hw/riscv/k230.c
> +++ b/hw/riscv/k230.c
> @@ -228,6 +228,8 @@ static void k230_soc_realize(DeviceState *dev, Error **errp)
>                          qdev_get_gpio_in(DEVICE(s->c908_plic), K230_WDT1_IRQ));
>   
>       /* Gsdma */
> +    object_property_set_link(OBJECT(&s->gsdma), "dma", OBJECT(sys_mem),
> +                             &error_abort);

I don't understand why this is a user-creatable sysbus model. Indeed it
can not work without that link property set, and sys_mem can only be
correct otherwise we are screwed; still I'm not sure about &error_abort
(I'd also had used it) since k230_soc_realize() gets a @errp param.

Otherwise,
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

>       if (!sysbus_realize(SYS_BUS_DEVICE(&s->gsdma), errp)) {
>           return;
>       }

