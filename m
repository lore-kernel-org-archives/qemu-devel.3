Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1CAB606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H+8RUO3K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hQSMvNnn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeToK-0003Gn-Rc; Fri, 18 Dec 2026 03:59:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeToG-0003GU-PG
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 03:59:29 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeToE-0000tm-PR
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 03:59:28 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI7Q6sZ479389
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:59:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 d4BVNE+PH1PCq2FtEdSlzN2ZIU19hip3mMQ6BRb1+Ps=; b=H+8RUO3K/+OS7maV
 G75jAt1GCMkQPzsRTbxo13noF/p/gCBdBmOxZWJfuAykIFXHh+MESyd/VNQ5nViK
 WqIudfnRVRi/IVIEJJvfVW5qZsTVYxD4ZuGAiYQ+HewNraZ3W9u46yYRJRclxu1B
 IJebYxfXsfmP7oB2QWwoDEsHw+RUyk8RLzozuyuU+SwHcYPZYgolu5Bmo+NnBA2d
 QAFqD9TzUtgch4zD2y6Zu4mYFbhZch6zcsbGbfCOSeGsZN9lnk3U8rfUJz797OmU
 1129qL+t5+SHODWdR9h6eBxWFFjc/Bed9M0gyqquoxB/JBoUcjPK4oI7+9EgUaUU
 jUBE6w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7haujt-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:59:25 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94b075c37d7so411350085a.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 00:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797584363; x=1798189163; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=d4BVNE+PH1PCq2FtEdSlzN2ZIU19hip3mMQ6BRb1+Ps=;
 b=hQSMvNnnrVavX1cYpKrUKOnHq394g53+TUgRZ5J10J8d7V1VQjG5w0lk7J5SCIvvvN
 mhJk8IDjqmeQ2/2iQwF85z2ECqnPnEQIgiIYgD71E6b+C6hpOLLYqlmsBOej9DHxlagR
 i4ZFcNX+3zJlrKa4pyM5VoB5vK24V5uHcUdOe+m8pFFEnn2OmYvUpg3fC1qM1Fz7FIUz
 ml03UxNnkBaqSlmqU+EqOshPGRoV375CUCbJBh6pMZ5MGtXAq6AWAR2Ivfn8HJIU/M+Z
 lC6R+fH/F1cJyhkBKp0NW05CBcFZeDqOboj+iP22+pGwlgI1cgCo91YbkJqkqp5QCT10
 2Z7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797584363; x=1798189163;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=d4BVNE+PH1PCq2FtEdSlzN2ZIU19hip3mMQ6BRb1+Ps=;
 b=S8SJgHodsG4qTElMzeFpCek9ziQehyTP9AyRmDmVaX/oULmYbsu5fNyIUvIVLrtJBx
 EoCiNvYVBHq7+nXKjHsf+MMxYSKpSWIYI0mFzkCw/K9lPcodAdogMYojF8Rne9PNfuKQ
 z7H4i+lgDEgTBkv9rxmdHXhp8Igmgrg9uGk0Zi1PN9ocsZqQmsu2mb9EoEuwkmNb9b37
 t3PZfCzzODNyNWT2ZL29W3cYDLrg1MX2gN+ijs1ZWKQbKBQU+asvmuG+UkqEt+NfJhk8
 GJ2OWDjZRg+wzy3EYOwC7GPLE9YEOZvRaSEvNXjPcaC4nzML0lVrB46lt7JtFxz/2N6u
 GMHw==
X-Forwarded-Encrypted: i=1;
 AL+hErHRuYI6xdelskmWbBb9NZejhr/kYTK2Oaf7UpPeBXsv2Z7fY3+Zn8l+3+uwTr4CF8S5bqvQk+ALpLuc@nongnu.org
X-Gm-Message-State: AB4q+uGge10EvsB/S13MU2avjRjePBQsSyUosrejhcs/QGZ8l0UlZGYc
 xgCTWpWxyGkxa+SAVuZ57hZbMLoNjDRkK/a7Urh+8dVM8ToDH3tKPMQDHA82s7EYhsbX9oVrVnu
 7MyH5dAXd9Rj6DsmrA2Z2ojuw65Wp2q0HijUHgNSVjITaRAfSD4aB8OcyOA==
X-Gm-Gg: AZFdTZdYrrdZSGqJeiZxgwOvtzR3c3s/zgDvnY1z14W0t8VvgWBdNu24VLyffO7ZRwO
 C1P6xDul96zfChXz0hoGGIHdvdkAuMqiqB9MzfrdW17fW8pIcVkjapq7pLz5232drcMrQmfuYL5
 q+pmgdckZPywSl2+UCKcSiljl2YAtkRSD7llFdzHQU+99Tjwld5wdxnMRAGjS6a/Q4K4vl/VwoE
 PT0kIAvXPwMIwn4Q5BNEZEia81JJ3y+hD9bH2Vtfif7r6P5Wz4cwkRkcyj+XkuvhdKSsUbUfLWv
 E1JGZWwmbn2RwttEbdO4TDCez7+oHhpg0LR+BHDWaaw4YUjJf4Wgru6153fHRgb39JhbfWB12N9
 yDxvAdRSvnRg0VBVwE6aeNfVy4AEY+zSUHc985U5H71W1+EWBQxuF3IO2iNX5yNQSHQR18MxxA9
 VJ5f1KRpNBS7E4fjjXdQ==
X-Received: by 2002:a05:620a:f04:b0:94a:d402:8706 with SMTP id
 af79cd13be357-94f0e884d05mr904584585a.3.1797584363563; 
 Fri, 18 Dec 2026 00:59:23 -0800 (PST)
X-Received: by 2002:a05:620a:f04:b0:94a:d402:8706 with SMTP id
 af79cd13be357-94f0e884d05mr904581885a.3.1797584363124; 
 Fri, 18 Dec 2026 00:59:23 -0800 (PST)
Received: from [192.168.69.209] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ec0ebf1e36sm7974256f8f.59.2026.12.18.00.59.21
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 00:59:22 -0800 (PST)
Message-ID: <aee10157-2219-45f4-9859-7ca0c6702250@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 09:59:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 00/15] heterogeneous: remove address_space_memory from
 hw/dma
Content-Language: en-US
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Peter Maydell <peter.maydell@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>
References: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNSBTYWx0ZWRfXwJ8vc0O9P1BY
 us6PN8HfDxxxA8uncTm8KKtBlJiMSLM6XjOQh2AzCQjaJtKSVLdIezMBmPIxapXwHEmYRW88sSn
 Z1YQxz639eVSNI6J1h/y5YCEWGELRCFNiKxcHJLzNnE8bUAir5rTpp8MGiw3xmIqlqFSQy9Es0r
 HRTIiNz0NAnm4F7O2V/qzRsG1YCeVaL1rpksAcITaxq3S4pS7EQulU/CSP0qJFAAOXFeEp/jCdq
 zl+jxhEHDy2mpiayngz8eXBrzDFf3HY2dLYvPfYSTitvWRQbsPHUVDhQ9/I5JEpZnbU3KB70DaA
 pPBm/WfzdMof0rZnNW0t5uPQkQ9QCyl0X+IKUz2ENGts2QrtHzNN/C/1c3UrzpGpVnKKqxQ8Iur
 nLgChUnRXTgu1OAVOHEwY+etKQkUFIYEdu16ebrrOB6JPWdMO0lrtjyhY4ocQWS2jNhryVfPL/r
 Xg1T4TEEgVdquzvjtcA==
X-Proofpoint-ORIG-GUID: 31JN-TSSTqbEcVLCw6rY2hIOeV9f3exy
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24f5ed cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=vNBqLcRhGkyw4bauBdkA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNSBTYWx0ZWRfX4B955/k5hbfi
 sLU0PDDiXOf8Gh8dokJfnpUOrsPpcUnL2kclha/wiC105PVJiqVWzFipDDoN/kKIANAlhwHXkBm
 4aCiUFRjhozyQNBl1WLkvMwCLmUmfCw=
X-Proofpoint-GUID: 31JN-TSSTqbEcVLCw6rY2hIOeV9f3exy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180035
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/12/26 00:12, Pierrick Bouvier wrote:
> This series is the first step to remove address_space_memory and
> physical_memory_{read,write} from the codebase. Indeed, with heterogeneous,
> there is no notion of global memory anymore.
> The long term goal is to get rid of get_system_memory also.
> 
> The plan will be the following:
> - create a private address space for each device access global memory.
> - When device is non user creatable, pass global memory region as a mandatory
>    property. When device is user creatable, keep a fallback to create the address
>    space from get_system_memory().
> - Once all the devices converted, we can add a safeguard in get_system_memory()
>    as g_assert(!target_heterogeneous). At the moment, it's a "silent" fail, if
>    global memory is not set, you just get an empty address space.
> 
> For inspiration:
> - https://lore.kernel.org/qemu-devel/CAFEAcA8LnnAnTqSw5Mm_01KAORn9qVnNsWbouXpJ6X_B=sZ0hw@mail.gmail.com/
>    From Peter Maydell:
>    ```
>    If you find the SoC device models you're using hardcode use of
>    system_memory or address_space_memory you should treat those as
>    bugs to be fixed.
>    ```
> - hw/sd/sdhci.c is an example of a device which already adopted this pattern.
> 
> Let's start small and cover hw/dma folder as an introduction.
> 
> v2
> --

I read v1 review comments from Peter and Mark, their questions have
been answered [*], both agreed the direction is right, neither of them
objected for merging, thus I'm queueing this series.

Thanks!

[*] user-creatable devices are not in this series scope, they still
     use global memory.

> Pierrick Bouvier (15):
>    hw/dma/k230_gsdma: use own AddressSpace for DMA
>    hw/dma/k230_gsdma: add a mandatory dma link property
>    hw/dma/pl330: always create an AddressSpace for DMA
>    hw/dma/xlnx_dpdma: use own AddressSpace for DMA
>    hw/dma/xlnx_dpdma: add a mandatory dma-axi link property
>    hw/dma/xlnx-zynq-devcfg: use own AddressSpace for DMA
>    hw/dma/xlnx-zynq-devcfg: add a mandatory dma link property
>    hw/dma/i8257: use own AddressSpace for DMA
>    hw/dma/i8257: add a mandatory dma link property
>    hw/dma/sifive_pdma: use own AddressSpace for DMA
>    hw/dma/sifive_pdma: add a mandatory dma link property
>    hw/dma/rc4030: use own AddressSpace as DMA translation target
>    hw/dma/rc4030: rename the rc4030_dma typedef to Rc4030Dma
>    hw/dma/rc4030: add a mandatory memory link property
>    hw/dma/soc_dma: use own AddressSpace for DMA
> 
>   hw/arm/xilinx_zynq.c              |  2 ++
>   hw/arm/xlnx-zynqmp.c              |  4 +++
>   hw/dma/i82374.c                   |  3 ++-
>   hw/dma/i8257.c                    | 34 +++++++++++++++++++-----
>   hw/dma/k230_gsdma.c               | 43 ++++++++++++++++++++++++-------
>   hw/dma/omap_dma.c                 | 17 +++++++-----
>   hw/dma/pl330.c                    | 26 ++++++++++---------
>   hw/dma/rc4030.c                   | 38 ++++++++++++++++++++-------
>   hw/dma/sifive_pdma.c              | 35 +++++++++++++++++++++----
>   hw/dma/soc_dma.c                  | 14 +++++-----
>   hw/dma/xlnx-zynq-devcfg.c         | 33 ++++++++++++++++++++++--
>   hw/dma/xlnx_dpdma.c               | 42 +++++++++++++++++++++++++-----
>   hw/i386/isapc.c                   |  2 +-
>   hw/isa/lpc_ich9.c                 |  2 +-
>   hw/isa/piix.c                     |  3 ++-
>   hw/isa/vt82c686.c                 |  3 ++-
>   hw/mips/jazz.c                    |  6 ++---
>   hw/riscv/k230.c                   |  4 +++
>   hw/riscv/microchip_pfsoc.c        |  4 +++
>   hw/riscv/sifive_u.c               |  4 +++
>   include/hw/dma/i8257.h            |  5 +++-
>   include/hw/dma/k230_gsdma.h       |  2 ++
>   include/hw/dma/sifive_pdma.h      |  2 ++
>   include/hw/dma/soc_dma.h          |  4 ++-
>   include/hw/dma/xlnx-zynq-devcfg.h |  2 ++
>   include/hw/dma/xlnx_dpdma.h       |  2 ++
>   include/hw/mips/mips.h            |  5 ++--
>   27 files changed, 265 insertions(+), 76 deletions(-)
> 


