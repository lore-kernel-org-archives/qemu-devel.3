Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BCD1606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:18:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZcSgIfzp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VxPkt8La
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xff8q-0008O3-N6; Mon, 21 Dec 2026 10:17:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xff8h-0008NM-EW
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 10:17:28 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xff8d-0003Vl-JT
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 10:17:27 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBVAXu2349932
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 15:17:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 EuyPEsHLdiHS6C/n1QRzgRXMwdhW59vEy9/l5fG9+LA=; b=ZcSgIfzpsqE2M6zC
 Xkc/hhsxFlT7hcI2DL9DnocSZTDXcn4FARBaApre//FydTS2Lydc5ZpXvRcJXXc/
 PXPfyCzgWgfFcJu7ZFuWsObYZwtHHja1wixyp5YrD+SGCcwyeIbRnU+OAciCMZea
 bVrKcO1tI0rT6+ZKTggXppFMxrOZS1MJZ9lIo69GFMILU9mXpjVHX73yDZhRb//E
 LqbzJECea3VNCEWHoOrovI7cR7B0DGC+4H3xsmdmNAwEx+wY2v+JaKxUa84NfV5h
 tQ/+RxYT5Ax+59+tuS9Pd9v2xcW2ld36UoXTtL1Q2hZgzxThf3OlYtjPKGvasnZN
 OE7qkQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j9q3h-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 15:17:21 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-949b0d322fbso738274685a.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 07:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797866240; x=1798471040; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=EuyPEsHLdiHS6C/n1QRzgRXMwdhW59vEy9/l5fG9+LA=;
 b=VxPkt8LaSMcgpygYkRojBURXy83eAAr+Xbcawmy763mSH+bFIc2bCyl9cltJ8Z2J1O
 otbX9JREiPsbsN78FZLhW/0f/UjWVSWuRYM+olEpWwneU/OffAIU1igCZd1zrFxoMcJv
 fR6xg3GWcShb1vzIXYHwRQhwrlj3ktdcjsKAjgXoy8xDmzAtAStElviQrhGSo64JFw+8
 8ul5ZiOqotbz2+Ir/qxw8DHNKdAmvq+VJzye99Gs2osKA96RzZzrtb1G8puVbopwXZvn
 oLhcubbFMWo8slZWuR+sykWKknufemQnzCNyJAWXHsf8388xYzK63mevuHOHTaRSkn0n
 expw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797866240; x=1798471040;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EuyPEsHLdiHS6C/n1QRzgRXMwdhW59vEy9/l5fG9+LA=;
 b=Fm0OkPf63WTOXkshBvuY49w1/951P1VQoh0tXMR8YmHr8e0hr9LxS9Aavl/mtPfvpi
 qX5W6vi1VcPVOryK6rQBhLgSF1iEqy7yXaOj69JUt0CLcM3XDjZhsJV1AXubSxP91vjR
 gaSHvybBMpUxHtHyd/atpirdz7EWJZdrdrjKCSQVelp5jidUVIPU6UGOVcBUE6xISVXl
 f9n7TisMfLb5eOb0THQJwWFHrD2arpaNPrdpvBCjH5WSpACz5l4KpTuO+wUK8+tzs2JG
 oPPt0R2yU43tXiUes5FeKqJVYF7Yek+s5RGQwHYrBKyKGS04o8n5pvIzf5UKsUhxx7Wr
 MP0A==
X-Forwarded-Encrypted: i=1;
 AL+hErH6jtS6JItJDBsIOY5VGB5GUiYbc5AEUhIPcZ/ClKYCMDOtcMJDxRcjOBcrSV9ykdjKxI4H4cSyfF12@nongnu.org
X-Gm-Message-State: AB4q+uFmxsa3aeVXpTENXJEQBkpqQK77m6qRlf24SFxPQyKRADtoyxcs
 1zuAeI4CsV4X4w08IKSjuGeibbpcSOKpV7o5/I1sMj8tKgHxEz+E2LhT1f8IHRkm34abuDMAwn3
 erRJDWaayTv4Gz1eK0+UzkXSvbwbrq3jgzG8u0kUttA0qfYOl+o6AQAl22w==
X-Gm-Gg: AZFdTZc99bLVMHNXbTX1s0PlXoU4MlUs5Yw6oymls5XxIqBBzLDQ0pN0Imqt17a737z
 v/WKolHLRXO5B1xcFA1cjGr4jgJWIS91CU2LMdm61iDXy1j7Kzc02BN5i4DbsDPRNEukv9L1RvF
 aTV1cqeG9SUVBRSWTjWJEjULr9ynRGrYNRoS2O/Tbp57RbsSdDBAKOdJaKR/0VCQH3qYWmCTTKB
 1EZcAQ4QDfyqS/C34K/KvMWWsv8YO3igV1khdhLGcpNy5E8t5/y8OgOhA+nfBiElh/Y7YjadZZY
 dLmwEoS6F8eyHkQFYnFCLlb2ts4QmPNzxdHT1XX9YNJQlOGczPrLBhCixjIAiqWFkHdivMHhdR0
 Pya9apYT4TlKCFD0ivuSREg0/Pdchr9U5rCsq3G9/KNO+WjInvMa9j5eei4Nr5WZwyaQARwyNei
 bWCiwnM2P2wdawqXeEkA==
X-Received: by 2002:a05:620a:2985:b0:953:c1bb:e07d with SMTP id
 af79cd13be357-953c1bbe157mr790386385a.44.1797866239929; 
 Mon, 21 Dec 2026 07:17:19 -0800 (PST)
X-Received: by 2002:a05:620a:2985:b0:953:c1bb:e07d with SMTP id
 af79cd13be357-953c1bbe157mr790380485a.44.1797866239430; 
 Mon, 21 Dec 2026 07:17:19 -0800 (PST)
Received: from [192.168.68.102] ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc350e64sm576757785a.5.2026.12.21.07.17.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 07:17:18 -0800 (PST)
Message-ID: <2e077989-6e13-45fe-86f5-23b0a9ae76a8@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:17:15 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/riscv: riscv-iommu-sys: make wired interrupt count
 configurable
To: Zixin Wang <w1355457260@gmail.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Chao Liu <chao.liu@processmission.com>
References: <20261219033333.37350-1-w1355457260@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261219033333.37350-1-w1355457260@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfX2okiLsoPv4t+
 Crx2ClZho1OB78GIRwaM/H5D5AiYJoBHVzzB+YDhpSPBkY37IhvJrOuUPZi0IZQ/Ml8ePzxVlh4
 vRGl+eYIIXMZMLYQbCWqobbv16B2R7w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfX0K821h4KgLqF
 +7xtHw0PvjlHVSNSmm4KYj/zQKGGoUUDnW0U4Bfdp1S0aGZr50GJRKI2aHBb1o5nY0QLvnSalnE
 pnHtR1w+YChkvZR+PZDSZj6e97QqmY97FP/fGIc340o4kGERgCQ05HHuL+wcHcXkbFy15qJ8KBj
 UERUhaY0Z6FBdqVpZAY8Dbpuds5Q7qmEM3sy5PEyH4InsunCgoK6LWWjx5qKK0PEWlj6fJugu3d
 Rizz8IOX7Wvyp/YkRPKDil0Wh2431O9y6iOPLN17l2tU4Wm504CW4vP4q8kPyO2WGNfMorQ474p
 I59pbVAeIQWEozMt1t/+kBeaWFb+001qVIynomQmk1N65pHRFajxFvZkJuaawbZOn2Txy7qv5Z2
 HTRXy/s2DKnxmBbSF/57G+h840earNMlRVdwPK7qL/32YLv7YbAEEHkR0RJnKiXkMucuJ0R2K3L
 ycb5rbM72zrrmET1ggA==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b294301 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=t9496tuAAAAA:8 a=pGLkceISAAAA:8 a=8jcJlqvAGAALLwbZmKsA:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22 a=4wQ91nGE5lQcD7eh5OX0:22
X-Proofpoint-ORIG-GUID: QQ8fM3tnA0WUrxvZp13nLyR00iMiAFRo
X-Proofpoint-GUID: QQ8fM3tnA0WUrxvZp13nLyR00iMiAFRo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210037
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/19/2026 12:33 AM, Zixin Wang wrote:
> The RISC-V IOMMU system platform device always exposes four wired
> interrupts (RISCV_IOMMU_INTR_COUNT) and advertises four available
> vectors through ICVEC (0x3333).  A platform IOMMU with a different
> number of wired interrupts cannot be modelled with the wrapper: the
> SpacemiT K3 T100 IOMMU, for example, has a single wired interrupt, so a
> fixed count of four would claim unused APLIC sources and report four
> available vectors to software.
> 
> Add an "irq-count" property, defaulting to RISCV_IOMMU_INTR_COUNT so
> existing users (virt, server_platform_ref) are unchanged.  Validate the
> value, derive the ICVEC available-vector mask from it (0x1111 *
> (irq-count - 1), which is the previous 0x3333 for four interrupts) and
> create/connect only the requested number of wired IRQs.  Propagate
> qdev_realize() failure instead of continuing with a partially realized
> IOMMU.

IMO you should just make icvec_avail_vectors a parameter as well, defaulting
to 0x3333, since there's no guarantee that callers want the same amount of
vectors for each interrupt cause too.  I think it's cleaner than assuming
that hardcoding a "icvec = 0x1111 * (irq_count - 1)" relation in the logic.


Thanks,
DAniel


> 
> Link: https://lore.kernel.org/qemu-devel/20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com/
> Signed-off-by: Zixin Wang <w1355457260@gmail.com>
> ---
>   hw/riscv/riscv-iommu-sys.c | 21 +++++++++++++++------
>   1 file changed, 15 insertions(+), 6 deletions(-)
> 
> diff --git a/hw/riscv/riscv-iommu-sys.c b/hw/riscv/riscv-iommu-sys.c
> index 258c171efd..13162e1b4f 100644
> --- a/hw/riscv/riscv-iommu-sys.c
> +++ b/hw/riscv/riscv-iommu-sys.c
> @@ -31,8 +31,6 @@
>   
>   #include "riscv-iommu.h"
>   
> -#define RISCV_IOMMU_SYSDEV_ICVEC_VECTORS 0x3333
> -
>   #define RISCV_IOMMU_PCI_MSIX_VECTORS 5
>   
>   /* RISC-V IOMMU System Platform Device Emulation */
> @@ -41,6 +39,7 @@ struct RISCVIOMMUStateSys {
>       SysBusDevice     parent;
>       uint64_t         addr;
>       uint32_t         base_irq;
> +    uint32_t         irq_count;
>       DeviceState      *irqchip;
>       RISCVIOMMUState  iommu;
>   
> @@ -182,7 +181,16 @@ static void riscv_iommu_sys_realize(DeviceState *dev, Error **errp)
>       PCIBus *pci_bus;
>       qemu_irq irq;
>   
> -    qdev_realize(DEVICE(&s->iommu), NULL, errp);
> +    if (s->irq_count < 1 || s->irq_count > RISCV_IOMMU_INTR_COUNT) {
> +        error_setg(errp, "irq-count must be between 1 and %u",
> +                   RISCV_IOMMU_INTR_COUNT);
> +        return;
> +    }
> +
> +    s->iommu.icvec_avail_vectors = UINT64_C(0x1111) * (s->irq_count - 1);
> +    if (!qdev_realize(DEVICE(&s->iommu), NULL, errp)) {
> +        return;
> +    }
>       sysbus_init_mmio(SYS_BUS_DEVICE(dev), &s->iommu.regs_mr);
>       if (s->addr) {
>           sysbus_mmio_map(SYS_BUS_DEVICE(s), 0, s->addr);
> @@ -195,8 +203,8 @@ static void riscv_iommu_sys_realize(DeviceState *dev, Error **errp)
>   
>       s->iommu.notify = riscv_iommu_sysdev_notify;
>   
> -    /* 4 IRQs are defined starting from s->base_irq */
> -    for (int i = 0; i < RISCV_IOMMU_INTR_COUNT; i++) {
> +    /* Wired IRQs are defined starting from s->base_irq */
> +    for (unsigned int i = 0; i < s->irq_count; i++) {
>           sysbus_init_irq(sysdev, &s->irqs[i]);
>           irq = qdev_get_gpio_in(s->irqchip, s->base_irq + i);
>           sysbus_connect_irq(sysdev, i, irq);
> @@ -213,7 +221,6 @@ static void riscv_iommu_sys_init(Object *obj)
>       object_initialize_child(obj, "iommu", iommu, TYPE_RISCV_IOMMU);
>       qdev_alias_all_properties(DEVICE(iommu), obj);
>   
> -    iommu->icvec_avail_vectors = RISCV_IOMMU_SYSDEV_ICVEC_VECTORS;
>       riscv_iommu_set_cap_igs(iommu, RISCV_IOMMU_CAP_IGS_BOTH);
>   }
>   
> @@ -245,6 +252,8 @@ DeviceState *riscv_create_iommu_sys(DeviceState *mmio_irqchip,
>   static const Property riscv_iommu_sys_properties[] = {
>       DEFINE_PROP_UINT64("addr", RISCVIOMMUStateSys, addr, 0),
>       DEFINE_PROP_UINT32("base-irq", RISCVIOMMUStateSys, base_irq, 0),
> +    DEFINE_PROP_UINT32("irq-count", RISCVIOMMUStateSys, irq_count,
> +                       RISCV_IOMMU_INTR_COUNT),
>       DEFINE_PROP_LINK("irqchip", RISCVIOMMUStateSys, irqchip,
>                        TYPE_DEVICE, DeviceState *),
>   };


