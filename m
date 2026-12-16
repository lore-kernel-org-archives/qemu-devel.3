Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F812606A685
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mNyveJd5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OvVAAIJX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyDi-0002SK-2X; Wed, 16 Dec 2026 18:15:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyDE-0001xy-P4
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:15:12 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyDB-0004Pm-Mf
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:15:07 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6Z83854769
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:15:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 G0h1A4bXJMayCsc7F5R9Eo3elGNVPGnURnMFPVDVQbs=; b=mNyveJd5MCXk2+P+
 QqAO2rcFAiu3ni5SSwFimxVzVEaVyXn20+1BpgyI299HV8Yyj/xZevxh2EROLaUI
 3o24dchPJBlD929EAaCaayInvc2Ozc6m9dCXTtCetpBLetJYovlkkHvCNUaEuN7b
 4zhfscWmRfC+OpUpeTmShaknP1YJeTJgP5M6r0c2qDVFLfoSGy/vSF7GP3sotU9X
 zzV+dj5ahuo+pKviLFpV5kfpoZL7QGRPXbSj15sO0P1bB7OaDr7HUbvHUJyEpBqT
 Ol+xJsWjfVHcVjQuQTTSVXXFCuWx3Iq5nKGTBKR52Ftu0p0V/DvMXor23RRnll9B
 nA6gLQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxhe0t-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:15:03 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-386a0f79047so83168eec.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797462903; x=1798067703; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=G0h1A4bXJMayCsc7F5R9Eo3elGNVPGnURnMFPVDVQbs=;
 b=OvVAAIJXso8xIZMrtr77dOis9PJiRzlxxjF33Yv/yqqATUcgtUVcUP5I5p3c8Z0vaC
 J0MxXhUAqXUw/vTLJcpxJXkuC4p583oDGNt97r10U+ptOgOUECBu7KTP8HEZ0VneR8p+
 EMHhRvxCaeS5nYuDss94J22j1Wx4Q7dEnLdHBqSwBACbVNVrH+1APCFph5ol0eFAmACd
 NjhQx8lSyK/vPukE8X5r5FSr4Lz9e/SZPEvzlrJiMsALfU7EK8iAfTQQvUU6CFcyUrg4
 MOlGUrcBmdTY7peKXRlV9q98YRhYs+KGOdwWu1OKxkcj2xyR6WpB8Hjml7SbvNNmqvtg
 rWpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797462903; x=1798067703;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=G0h1A4bXJMayCsc7F5R9Eo3elGNVPGnURnMFPVDVQbs=;
 b=DiJIIoaR5bEN4x6JZvRJbVJfaFuaRnRpfTujlOn69NOYIcoKEfjzOoGFmIrQGhVR5u
 vhZBG0YN/mV/j2VPsL+F7guMynmkXiXZ1JCOqR8ZQf9fWOX+qKgZsSctvzDm9AzaDO0R
 khplb99jGfEBje8DIdjksWUBQ3qk1/5NRRNcsGjgG+4IxZsq8TwDyKoHEsxjyLIIuly3
 tNC4Ug2+RqPRJ1e/8YZ05HgAcN//7pQdDDrBdRz7P7XNkywvi4MxIck353eJ1N2uB3rv
 oaNGrwST+Gcz44XxDL26MUIO+5zCPJKTGJTp1k/ja3LR7IR6vj599M55yP59SyP1GH0h
 dRdw==
X-Gm-Message-State: AB4q+uFnmHLZmc70zninN4qRolyDzufvP89iP6oABq0ASaT+JZoEsOP8
 13zAwBwN9xt/Ex9EnJbXWuTBwRlsE9924CRahqV055iF0jwOEK/ErPNnck/uKAMGkEVjjn/7dqP
 pF+tBy/Y8U60KrGPzqdfiAO17yOlma89HCScyCHqOmdpgGDh1vWJEdWKgXjZoamlBtQ==
X-Gm-Gg: AZFdTZc/NgifMlXltoe31bGXYqdV3kHHsrz4WObD4x+rtbq/nnYtdhsxOCZUGI5WDR1
 iQ2R94LIm2zoiMcylmq34KZ75C22j6trcpv3NgeZHX4ixSGPYW8FxxqmR6ZizEOar7kbqQqz9OX
 d378BOiL+pgoLtY28crMJkHBUObHPtBfk1Fhe32kVszFax+2cGXTdUsOK/VDKxqPtOBxhbI3CyI
 vuZH9LNwSihJ8l2LjAwG+iwJqPQhroO3IRX3hTWBeYrgNbiAcDD1zU0soDok2nm8WymxRVdeQyZ
 7YUJPKFK43MTfKEb5S4oYyRstqJDZO5ifo2m+wmT6UwyQKLxGNrdv19G8gLJiLVpr0BQnLRzamM
 FKjVaVAlJhynXumv6n6gdkxlLt87yNkFiP0WaHAOh+nRz81rScsWL5DgYXDK/GWgZJ1t0gaIM+W
 X6rGMDPRzJRnw+qDGEP+uf7CvqGw2hVmg8PEA1fRhXR4EliE8H1z15yA==
X-Received: by 2002:a05:7022:1582:b0:1b7:7bba:4248 with SMTP id
 a92af1059eb24-1b8597f733bmr6257682c88.12.1797462903198; 
 Wed, 16 Dec 2026 15:15:03 -0800 (PST)
X-Received: by 2002:a05:7022:1582:b0:1b7:7bba:4248 with SMTP id
 a92af1059eb24-1b8597f733bmr6257638c88.12.1797462902668; 
 Wed, 16 Dec 2026 15:15:02 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841d92absm13753407c88.13.2026.12.16.15.15.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 15:15:02 -0800 (PST)
Message-ID: <e709f235-8342-4609-8135-dcf79be4e824@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:15:01 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/15] heterogeneous: remove address_space_memory from
 hw/dma
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: OhIDZ6aAgy287aJGyRIxbQn3uggq3GOE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX0jT+hdm7qejv
 N1mxqGhGvhPaGl/GQ6xoPTZDgQhboQgtgg6O4FXRhVQ8wMfwWw4Ru89zXv2Q1eh3YiOPUf/irNp
 5LtC9tKXGMM90VzRbVDKcQ5zr/Hy+5E=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b231b78 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=gHsFFZjfYiAnLZUvXDcA:9
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX5gT/oD8y0phm
 MRhwKfbZse6xtrWFGLBNmDsUsVuvB9ONVKIXz5GHxRAf/vSRU5mMWTkk3utQcjDUuumWhaw8q+s
 F5V5M0FFiWJPQxzkBzwlWMSLSeCnB3nJU7LMUSb017/noHtxXCLon7pGS3MzzSl4+KAwOB8zxtF
 deSlQiyFvQjDBI0pFu9+loullHmD77KgwttMQAvxAAY9LMxWFxYZhMCL3Y5kZ3WiWrKE0mdP9bc
 6Gnt4g5rmDkQY6rkXe2k22jJPFRO3r6k/IliUUFDIAGpOwP3AY0TaUcXEOzrbDHgXuF2/uGdDM+
 NLJtPOGCBj2fN1LTuJEGO3H5ApUws6qytJt/FYo31qdz7Fd5Jwfeq6vfx19sh6rgzE+Az5AakEa
 bkUqL0mNtEoPCoQs7g2iB2v17SrfDaQSI+U9oEF3ySf/HZqs4Dm9BzyDyYm0rmU2G6OXTqVAO/r
 lrRmBQkgugvzngeR/fg==
X-Proofpoint-ORIG-GUID: OhIDZ6aAgy287aJGyRIxbQn3uggq3GOE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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

On 12/8/2026 2:57 PM, Pierrick Bouvier wrote:
> This series is the first step to remove address_space_memory and
> physical_memory_{read,write} from the codebase. Indeed, with heterogeneous,
> there is no notion of global memory anymore.
> The long term goal is to get rid of get_system_memory also.
> 
> The plan will be the following:
> - create a private address space for each device access global memory.
> - When device is non user creatable, pass global memory region as a mandatory
>   property. When device is user creatable, keep a fallback to create the address
>   space from get_system_memory().
> - Once all the devices converted, we can add a safeguard in get_system_memory()
>   as g_assert(!target_heterogeneous). At the moment, it's a "silent" fail, if
>   global memory is not set, you just get an empty address space.
> 
> For inspiration:
> - https://lore.kernel.org/qemu-devel/CAFEAcA8LnnAnTqSw5Mm_01KAORn9qVnNsWbouXpJ6X_B=sZ0hw@mail.gmail.com/
>   From Peter Maydell:
>   ```
>   If you find the SoC device models you're using hardcode use of
>   system_memory or address_space_memory you should treat those as
>   bugs to be fixed.
>   ```
> - hw/sd/sdhci.c is an example of a device which already adopted this pattern.
> 
> Let's start small and cover hw/dma folder as an introduction.
> 
> Pierrick Bouvier (15):
>   hw/dma/k230_gsdma: use own AddressSpace for DMA
>   hw/dma/k230_gsdma: add a mandatory dma link property
>   hw/dma/pl330: always create an AddressSpace for DMA
>   hw/dma/xlnx_dpdma: use own AddressSpace for DMA
>   hw/dma/xlnx_dpdma: add a mandatory dma link property
>   hw/dma/xlnx-zynq-devcfg: use own AddressSpace for DMA
>   hw/dma/xlnx-zynq-devcfg: add a mandatory dma link property
>   hw/dma/i8257: use own AddressSpace for DMA
>   hw/dma/i8257: add a mandatory dma link property
>   hw/dma/sifive_pdma: use own AddressSpace for DMA
>   hw/dma/sifive_pdma: add a mandatory dma link property
>   hw/dma/rc4030: use own AddressSpace as DMA translation target
>   hw/dma/rc4030: rename the rc4030_dma typedef to Rc4030DMA
>   hw/dma/rc4030: add a mandatory memory link property
>   hw/dma/soc_dma: use own AddressSpace for DMA
> 
>  hw/arm/xilinx_zynq.c              |  2 ++
>  hw/arm/xlnx-zynqmp.c              |  2 ++
>  hw/dma/i82374.c                   |  3 ++-
>  hw/dma/i8257.c                    | 34 +++++++++++++++++++-----
>  hw/dma/k230_gsdma.c               | 43 ++++++++++++++++++++++++-------
>  hw/dma/omap_dma.c                 |  9 ++++---
>  hw/dma/pl330.c                    | 26 ++++++++++---------
>  hw/dma/rc4030.c                   | 38 ++++++++++++++++++++-------
>  hw/dma/sifive_pdma.c              | 34 ++++++++++++++++++++----
>  hw/dma/soc_dma.c                  | 14 +++++-----
>  hw/dma/xlnx-zynq-devcfg.c         | 33 ++++++++++++++++++++++--
>  hw/dma/xlnx_dpdma.c               | 42 +++++++++++++++++++++++++-----
>  hw/i386/isapc.c                   |  2 +-
>  hw/isa/lpc_ich9.c                 |  2 +-
>  hw/isa/piix.c                     |  3 ++-
>  hw/isa/vt82c686.c                 |  3 ++-
>  hw/mips/jazz.c                    |  6 ++---
>  hw/riscv/k230.c                   |  2 ++
>  hw/riscv/microchip_pfsoc.c        |  2 ++
>  hw/riscv/sifive_u.c               |  2 ++
>  include/hw/dma/i8257.h            |  5 +++-
>  include/hw/dma/k230_gsdma.h       |  2 ++
>  include/hw/dma/sifive_pdma.h      |  2 ++
>  include/hw/dma/soc_dma.h          |  4 ++-
>  include/hw/dma/xlnx-zynq-devcfg.h |  2 ++
>  include/hw/dma/xlnx_dpdma.h       |  2 ++
>  include/hw/mips/mips.h            |  5 ++--
>  27 files changed, 251 insertions(+), 73 deletions(-)
> 

v2 sent:
https://lore.kernel.org/qemu-devel/20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com/T/#t

Regards,
Pierrick

