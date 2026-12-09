Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA48606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:36:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LDrtEPjA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mgj2nerO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbCDN-0003X6-LG; Wed, 09 Dec 2026 02:35:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xbCDL-0003WC-7U
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:35:47 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xbCDJ-0005Zi-3A
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:35:46 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B94Wwww3770004
 for <qemu-devel@nongnu.org>; Wed, 9 Dec 2026 07:35:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 4FifFEaR7NOt8P7LR0f3G2uJkBCW3AadMbUDC3LeC0s=; b=LDrtEPjAGsk14eIL
 YXhctW6szQixi6Qf38cfm5JxhlOEikBWQXr7UQoGsoLJMB49J04zsa5NU2wAqzCL
 DGBg4C3WFFuYB3wgfEX5rXZQAJBAq+nFvTtK4KrMAJzDPP9UI7Kts1oY245XsYWj
 53QrNDF1alS8xrP473JPbUTOf7ytbw3LY47pljY12Hg+JQ0cbZBvmUgOvC6ryjLN
 YqK2RMcZZ3O41UITmT1+McIYesxLjvUjPNkdpBujkfCM/YjpIuc355K5tT2576QM
 cTZO0DyrCrVLuZt0f5fjgVfPkbatcS2e6gjL+z1f014EwYO6GQG6RvIHDG8+8ULu
 Kcv5sg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresa7xg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 07:35:42 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55d846fd50aso16687651cf.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 23:35:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796801741; x=1797406541; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4FifFEaR7NOt8P7LR0f3G2uJkBCW3AadMbUDC3LeC0s=;
 b=Mgj2nerOJUvzo0hT142ZTKNRPnjGq4LiaFlVxBxQkdx4BhmD258Mv7mGEOscmy2NG0
 yQ5xRwRSkNO+RJ2mOku0si5yn6Asi4rifKirJpbVbtiW+Xch2jjvBZpyUBzP/QRxbEJ4
 O33f7kDDNb6FBNSbi1OvsgsOKxUxB+CS7SQARr1sLZbv55obzFk9qHAchJtL4Ex2Pya9
 kao5bv/t45dLLOV3oxjLjG8vCH4Y9fiYA4Y2xdOGZx0+rdBAjzcNOA24eJaiOaL7whTq
 7ocHjl4GR+p/mPo3drAExIWBsjYvhDa/KKWjKQtMIDc0dgZuzIpRWbnQ37i395jK+bK5
 RvaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796801741; x=1797406541;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4FifFEaR7NOt8P7LR0f3G2uJkBCW3AadMbUDC3LeC0s=;
 b=bv+K6xTFPFbt7RFw+NBM+gcleZTEXNybR32+/PGeVi8NrrO14wwMzMMO7WhYCIIVh6
 RzrtJcrjoK9+GKrunZDI7ym1XoG8ZksB4LYAUDFs53BlgTDAHPgE/4bOW+3APVc5SIAp
 eyfBjVy53TM3L9lkuhGdC+8xq5ZAUtS14nI894TPwKgXYl/vdwZOnrTDsgvbWqdJsBfy
 yhn2EPYJyZJuA6PUQO059NyNKulFgQ+XEmbO1Fhm0MR0LRdVhOB2VhaB7Oxj45gfbbCN
 8khCH8ubHTOTfrS6qg0OPOcKk36aSlr4wHN1Hq2fSW7UGyLDAj1AOyS+ZMwzV77amgfW
 r+/w==
X-Forwarded-Encrypted: i=1;
 AL+hErFuO5ovUaxot343Tl55JJn2tub/ieXQGEoEZZIdRXGOeL9u1cZyRkqi7Ln6CswSnpWbaihujBODMw53@nongnu.org
X-Gm-Message-State: APuU4Z8hE70OLGi0s519MnhZP3fVFXL5byjydDRdMFhzMTMY/2SN6eXy
 FLEgfd6mhEJm/Uju6kc5Lj9bxODH0sFnXBUtVHWyDd22iK7EsJVyuzb92S/knbZeOK3yJa/r1Ey
 UnJlGnXTZLwrdtPov3lqBpwUQYPrIks9ev15JHdVoZUHlp8HvU/q6wKuESA==
X-Gm-Gg: AZFdTZeXGfyHv2ViWDrQ8ij7fkCaNmDOsUiN8YGD0b0VpXWipRUAF3LzU1jGrwVRxcy
 75Hw8l8CQ/9Qo8PKlsVOIQKUk/i34VO7Q3tV0ZrIc3HuvnoeXcdhPNpzChJPD5/rHF8uYPLRXAJ
 kN2KMpvXiZ4S25ye/CGzyZMoSkPcGB2vfuuHX+pN1QSzCP3WDmPKNSarkrEdq7eadbKBJuxbdE4
 beT0hovkMetx/EAWN+4imGh26ipvPR8HQh2Uw4buaKhaDW3ilFt9AvP2+D1GEg9MW3ngMuxeCI8
 BbcM09v3baVMNouT5BbCzrclvChjQDGndZky8TaDYm0+Wsij/c4lHdHs7X/Fx1+JdONJqp2RHKj
 khT7K7WpRAzN/ghaDtR3sjzZUpuZROk2hlZQOAT2LtJHXOHeQv/w8vFUhPDmQxXPq2E6hu+z3P9
 zy5aZWLA==
X-Received: by 2002:a05:622a:7915:10b0:536:9464:6a0a with SMTP id
 d75a77b69052e-55e80776ea7mr10900391cf.52.1796801741049; 
 Tue, 08 Dec 2026 23:35:41 -0800 (PST)
X-Received: by 2002:a05:622a:7915:10b0:536:9464:6a0a with SMTP id
 d75a77b69052e-55e80776ea7mr10900221cf.52.1796801740570; 
 Tue, 08 Dec 2026 23:35:40 -0800 (PST)
Received: from [192.168.69.201] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11cda50asm17139025e9.5.2026.12.08.23.35.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 23:35:39 -0800 (PST)
Message-ID: <4c4e8180-0709-4709-a3ed-843d00ea8c92@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 08:35:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [Qemu-devel] [PATCH v3 06/20] hw/intc/arm_gicv3: Add state
 information
Content-Language: en-US
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: qemu-arm <qemu-arm@nongnu.org>, Markus Armbruster <armbru@redhat.com>
References: <1465915112-29272-1-git-send-email-peter.maydell@linaro.org>
 <1465915112-29272-7-git-send-email-peter.maydell@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <1465915112-29272-7-git-send-email-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNyBTYWx0ZWRfX1KTX7phHRQuR
 A/yTfvO5UX/5mdFNXr2JYMYCYTJbpnkIp0IzgsCPUtv7ITKtkLUsDRBrS3CSfS5qFBmhCGdDqqw
 oB5b+luJt24rfkhRALNE3kE9NPSB03U=
X-Proofpoint-ORIG-GUID: 50WHo-6-W3bVkRv0HM-xaHkqTHINCFXW
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b1904ce cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=hD80L64hAAAA:8 a=KKAkSRfTAAAA:8 a=9xt2IT8eFEGeEfpXQpwA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNyBTYWx0ZWRfX+MjS9V1n8je7
 diFF4n9Ocp3n9AWd15JcIVtdN7/M3i3qRkRkX7+SunGP+P70TtVVKlQB21hr+66WDlqP0bzQb8v
 KUhxOXJPQ/6uGPNVa4T7F5XU5BH/9TZPSBYgr8DFVglsv0cvDF6GXpXhdV937zFXQ2aDIsMvcms
 8Vwp6FMGWlVAQYqWkCFqiJtIhsTEo1xERMwiBd+MEH5gX9/orpTHq475PQ+1YeFSZpbyfpUz/Qb
 3Uur2YS36nxq+errMwNYtJ7MK9wtoaSrbenbkKpbiQV0D0dHuUVovM2wB4be9rOoczt0ACZpv1k
 DOiAsq5MFodkwhXpC1YCh9KjBDOt5qEF2QQP9W2X3aZgBhg+gXPFxvOW92cZVUp/wLZfwmLbtkL
 zwR/pxGtU2QJlGZTe71sEFV1jYkKu4LvBBdbEGNfmr+4S7cmver4sKoIipTwzzJ1VB3Tl2tYMV/
 wI85TcSvELKRorr4zKw==
X-Proofpoint-GUID: 50WHo-6-W3bVkRv0HM-xaHkqTHINCFXW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090027
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

(commit 07e2034d0817b8006ae4eff07d9d67169d52855a, old)

On 14/6/16 16:38, Peter Maydell wrote:
> From: Pavel Fedin <p.fedin@samsung.com>
> 
> Add state information to GICv3 object structure and implement
> arm_gicv3_common_reset().
> 
> This commit includes accessor functions for the fields which are
> stored as bitmaps in uint32_t arrays.
> 
> Signed-off-by: Pavel Fedin <p.fedin@samsung.com>
> [PMM: significantly overhauled:
>   * Add missing qom/cpu.h include
>   * Remove legacy-only state fields (we can add them later if/when we add
>     legacy emulation)
>   * Use arrays of uint32_t to store the various distributor bitmaps,
>     and provide accessor functions for the various set/test/etc operations
>   * Add various missing register offset #defines
>   * Accessor macros which combine distributor and redistributor behaviour
>     removed
>   * Fields in state structures renamed to match architectural register names
>   * Corrected the reset value for GICR_IENABLER0 since we don't support
>     legacy mode
>   * Added ARM_LINUX_BOOT_IF interface for "we are directly booting a kernel in
>     non-secure" so that we can fake up the firmware-mandated reconfiguration
>     only when we need it
> ]
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> Reviewed-by: Shannon Zhao <shannon.zhao@linaro.org>
> ---
>   hw/intc/arm_gicv3_common.c         | 159 +++++++++++++++++++++++++++++-
>   hw/intc/gicv3_internal.h           | 172 +++++++++++++++++++++++++++++++++
>   include/hw/intc/arm_gicv3_common.h | 192 ++++++++++++++++++++++++++++++++++++-
>   3 files changed, 518 insertions(+), 5 deletions(-)
>   create mode 100644 hw/intc/gicv3_internal.h
> 
> diff --git a/hw/intc/arm_gicv3_common.c b/hw/intc/arm_gicv3_common.c
> index b9d3824..bf6949f 100644
> --- a/hw/intc/arm_gicv3_common.c
> +++ b/hw/intc/arm_gicv3_common.c
[...]

> @@ -90,6 +94,7 @@ void gicv3_init_irqs_and_mmio(GICv3State *s, qemu_irq_handler handler,
>   static void arm_gicv3_common_realize(DeviceState *dev, Error **errp)
>   {
[...]

> +    s->cpu = g_new0(GICv3CPUState, s->num_cpu);
> +
> +    for (i = 0; i < s->num_cpu; i++) {
> +        CPUState *cpu = qemu_get_cpu(i);
> +        uint64_t cpu_affid;
> +        int last;
> +
> +        s->cpu[i].cpu = cpu;
> +        s->cpu[i].gic = s;
> +
> +        /* Pre-construct the GICR_TYPER:
> +         * For our implementation:
> +         *  Top 32 bits are the affinity value of the associated CPU
> +         *  CommonLPIAff == 01 (redistributors with same Aff3 share LPI table)
> +         *  Processor_Number == CPU index starting from 0
> +         *  DPGS == 0 (GICR_CTLR.DPG* not supported)
> +         *  Last == 1 if this is the last redistributor in a series of
> +         *            contiguous redistributor pages
> +         *  DirectLPI == 0 (direct injection of LPIs not supported)
> +         *  VLPIS == 0 (virtual LPIs not supported)
> +         *  PLPIS == 0 (physical LPIs not supported)
> +         */
> +        cpu_affid = object_property_get_int(OBJECT(cpu), "mp-affinity", NULL);

Design question, do we really need to access this field with QOM
getter? It is initialized as ARM64_AFFINITY_MASK = 0xFF00FFFFFF or
set externally. What do we gain in parsing it (besides discarding
error with errp=NULL)?
Is it not safe to directly access the field instead?:

            cpu_affid = ARM_CPU(cs)->mp_affinity;

> +        last = (i == s->num_cpu - 1);
> +
> +        /* The CPU mp-affinity property is in MPIDR register format; squash
> +         * the affinity bytes into 32 bits as the GICR_TYPER has them.
> +         */
> +        cpu_affid = (cpu_affid & 0xFF00000000ULL >> 8) | (cpu_affid & 0xFFFFFF);
> +        s->cpu[i].gicr_typer = (cpu_affid << 32) |
> +            (1 << 24) |
> +            (i << 8) |
> +            (last << 4);
> +    }
>   }


