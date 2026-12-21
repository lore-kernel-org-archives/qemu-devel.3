Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7540C606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F1UQUTzf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W7LkVIC7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfZWL-0002RR-K6; Mon, 21 Dec 2026 04:17:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xfZWH-0002R8-JY
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:17:27 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xfZWF-0003Cs-JG
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:17:25 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL8jqgw911409
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 09:17:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 jaCNXADMO5ivRplRJRPC0aIcastfB8gbfhJ8Av3CYKQ=; b=F1UQUTzf/iaYeYcK
 uioMwaoBt4vbiluhOj3zwoIn5RWw7I1iQ9oLNYvYfsPWWKyr41q/LlaBkn8SvMJd
 Hxyxw8CRX8VDTJ7F4rWpPcmNIrIwmNddN/4k6vwLc7owXbqidcQzYPocVseBc0JZ
 baR5uOFYyI896iKZpwySOcMHwTDoIqA6bm2kwiBbgRTTg95DcpD6T+NKYLPF6FRQ
 S2tl5dWtamPVRbUpb8KHAS0YTiTALBYGRH7m68cWqSNMI8KccJYYMzsEudiQFDxQ
 /SmYBN96b9C8kZPHhhuLo2fJpMUynkd19fu565/YQAsMzErrcqp+CmzkKYkRgDq5
 YnaA7A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx842m-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 09:17:20 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94c91069873so858878785a.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 01:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797844640; x=1798449440; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=jaCNXADMO5ivRplRJRPC0aIcastfB8gbfhJ8Av3CYKQ=;
 b=W7LkVIC7Zh7OlwLSd/iupE0mr+lnn+tLMNmTmAnqBj7K7nWA3Twl3YD9d8iSyj7K5A
 GvoZlqK4FFYp/y8dPjoWIfZ3HBRLVE2K31zA0QkbPPQZWKtAU7NEst1fl4V9E/jL9dqp
 bqsoRlcmIWjCYzOtj0m7duVPGX15QbFD1zkWyM4btQph6tWiie9jqlVaJ42mZt9Ebzp5
 0sVf3/J/Q48bFgKCVhoN3GlIa2yldFj5khhmMQb9hCthq80xvNgfJyOKH2yxgB3HTqnN
 Q4plnHJFlILAsV7P4aOgoFyMmP/heCJR3+pysEtLv6JSW3WpVaVbUKn4WjjdPXzu6lPG
 SsIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844640; x=1798449440;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jaCNXADMO5ivRplRJRPC0aIcastfB8gbfhJ8Av3CYKQ=;
 b=auuSAoicTOUULCYLWmBrGCD5b+KwEMNPBhgG9106xHjk2z0Oxw11aew25T23e7ka06
 1oyVD3OCerVffbDTa1M+crTMZnFFdx6K5k9E/x9AFP85zN2va62ozzgpgwr+D5o7adFt
 lWxVQbZz9q/zJKjTqTg+LSdzbYxO/wa/dHdHlKRUvuHpgQnHicUFhZzkagtHVPYiVu5v
 RCR+H7pVxv45gOdfMPI/pAuOBUX6wcGujGlQ/emh5fj7JBg32SH8umi3n7giecefR9MM
 fmpagXXXQPRYlsl4plgMyEbkSgKJa4T7phBM7j++wxgGAEH1uT94WWDElAMEH/7sI7DR
 zpBQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFqIdm3TCyKJi26JgpLAMh0a1bd7QKKYMJemNtRNGsDFwPfyW/TDrPn3pZ4V4/uoq6RyNz/tVfCD/02@nongnu.org
X-Gm-Message-State: AB4q+uEWTjJc23XwZxmj4ggLOw3OyOkE1JsIckNVxnHTUp4qjXAeARLa
 fc3ZQCfbAztsXWSQ1mzM8XiQ3xIXRmBRSJw2m3fdZD3KL0xg01uZJLxhLCYItHJN8dczTYbTFtX
 3SpjdrexClLdA1lyKRUfPHkFs35mGeml8a+MUErcBA4Rpw/1XHJyGxPFixw==
X-Gm-Gg: AZFdTZcMqoQ8M43TFlfQCtVu5P7IF3FzNQH49KzK7f8Cr1kSI5iBmKOlZJiiVj9QZx9
 u6jOFfCv2lyOX3Yj8r3BFSxq70G7Mq5Y7WezI7h3BExccBpnu8d7ZXzpM3oRakd1CYOHCuvHAmE
 cdn2x2SoEAvEfphRmROfJldh739ipGKnm/5hJEjjS05lutKeJwAdjIE3AcbMObiTRUr11cJTfq3
 Wof32iHsCRkn5TVbX3g2L94ONQ950hREAZ8LANzHDKWbBSfVNymYfXMJ5FwlqoNg0TEW0t+Doun
 v3RWPhkpGO5Amrx8ccFwEahbb7dVXz/5XDGfkeku6QP3IIB70kn9Zq3KWgFNddHvX2dPdonecAi
 qMeRftdr897LF8lYQIcRfLCJQPIwiyCuDRKUUixFog5uJfu26txzZeH/5MkXU+0VE1fcYCtpTga
 CsWwuNc/XNasCXwY+iiA==
X-Received: by 2002:a05:620a:241b:20b0:954:9838:2261 with SMTP id
 af79cd13be357-95498382ac8mr175207685a.6.1797844639738; 
 Mon, 21 Dec 2026 01:17:19 -0800 (PST)
X-Received: by 2002:a05:620a:241b:20b0:954:9838:2261 with SMTP id
 af79cd13be357-95498382ac8mr175206185a.6.1797844639293; 
 Mon, 21 Dec 2026 01:17:19 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee19e03e7sm15812031f8f.33.2026.12.21.01.17.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 01:17:18 -0800 (PST)
Message-ID: <e40f34b6-5216-4421-801a-e7bfb4027281@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:17:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 2/3] migration: Ensure VMStateField compound literals are
 const
Content-Language: en-US
To: Fabiano Rosas <farosas@suse.de>, qemu-devel@nongnu.org
Cc: Peter Xu <peterx@redhat.com>, John Snow <jsnow@redhat.com>
References: <20261218211442.1328157-1-farosas@suse.de>
 <20261218211442.1328157-3-farosas@suse.de>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261218211442.1328157-3-farosas@suse.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfXwNfdmM6bPW4T
 Q7A9i9wrMyQgNUrPdULoBD1v+E3WsjodKtAXufh2nj430Qel7ru9gklzmhvnBuzyLzyules7LsT
 PsXlKpG+wS7OWmsx1iBXeow8Gfj6DIs=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b28eea0 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=20KFwNOVAAAA:8 a=Vqag7r-lwzLo2TeSkWYA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: 86YkZwrgV6tEzcbbogIwGf4q0dOeZhKZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX1aDMWbJw3Gkh
 7e8jMpxVNxnP60RMu8j178Rm2RRgAaw96wK4AExoLaW7BS/3ZteOQ4Z9ln8FCxrJV9DGQ6yoqSo
 YY1sA2+neBGBviOVxMazRvFg4aTe6VVNY1lChIJlqWVuMP5SREf9KWyPfL5H7JR/DrjpuE3ncJ4
 c0ayp90tX45cjaSEu58K5+GLsO9z3Q+C+Up1XnF+OFmvyF3VVYooXxaUTSbcsSJ3s0sMw/Xj7VB
 1U9hiAdCB3Vv8v5cg2d+QV7JNOBYZSwW+8UXMfP4IhxYp1oI5U3mekAl9oYR+2CTomJe+QALRuu
 QhWQalJPoh9RbQ9JrfpGcHTQ2YMHlQYShXu0eH6aO9RmFCjfpl5VyQmOLBTLyrFJ/Tux178epzA
 j6jj+cWtRytUEAjZbHGErwlH8ND4YU7NBmGAtwOBV195i8JBNxHZVWxUKvtEpov1EKOdzd4EdXE
 pGWOEACASSy85dMvCfA==
X-Proofpoint-ORIG-GUID: 86YkZwrgV6tEzcbbogIwGf4q0dOeZhKZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025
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

On 18/12/26 22:14, Fabiano Rosas wrote:
> From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> 
> Since commit 03fee66fde3f ("vmstate: constify VMStateField")
> VMStateDescription::fields takes a const VMStateField *, and
> the API has expected const-qualified compound literals ever
> since. Still various files declare non-const (VMStateField[])
> literals, forcing the linker to place these tables in .data
> instead of .rodata.
> 
> Convert the remaining (VMStateField[]) compound literals to
> (const VMStateField[]) so the arrays can live in read-only
> sections.
> 
> Teach checkpatch.pl to reject new non-const VMStateField[]
> compound literals, so this stays fixed.
> 
> Inspired-by: John Snow <jsnow@redhat.com>
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> Reviewed-by: Peter Xu <peterx@redhat.com>
> Link: https://lore.kernel.org/qemu-devel/20261120172902.63398-1-philmd@oss.qualcomm.com
> [farosas: added missing cpr.c and vmstate.c instances]

Uh, only 1 month passed and I don't recall this at all, but
pretty sure it was tested. Maybe cpr.c and vmstate were updated
meanwhile, requiring a rebase? Anyway thanks for fixing directly!

> Signed-off-by: Fabiano Rosas <farosas@suse.de>
> ---
>   hw/acpi/generic_event_device.c |  2 +-
>   hw/char/max78000_uart.c        |  2 +-
>   hw/char/stm32l4x5_usart.c      |  2 +-
>   hw/gpio/bcm2838_gpio.c         |  2 +-
>   hw/gpio/pca9554.c              |  2 +-
>   hw/gpio/pcf8574.c              |  2 +-
>   hw/gpio/stm32l4x5_gpio.c       |  2 +-
>   hw/i386/amd_iommu.c            |  4 ++--
>   hw/i3c/dw-i3c.c                |  2 +-
>   hw/intc/hex-l2vic.c            |  2 +-
>   hw/misc/aspeed_ltpi.c          |  2 +-
>   hw/misc/aspeed_pwm.c           |  2 +-
>   hw/misc/bcm2838_rng200.c       |  2 +-
>   hw/misc/riscv_cmgcr.c          |  2 +-
>   hw/misc/riscv_cpc.c            |  2 +-
>   hw/misc/stm32l4x5_exti.c       |  2 +-
>   hw/misc/stm32l4x5_rcc.c        |  6 +++---
>   hw/misc/stm32l4x5_syscfg.c     |  2 +-
>   hw/net/i82596.c                |  2 +-
>   hw/net/npcm_gmac.c             |  2 +-
>   hw/net/npcm_pcs.c              |  2 +-
>   hw/sensor/adc128d818.c         |  2 +-
>   hw/uefi/var-service-core.c     |  2 +-
>   hw/uefi/var-service-policy.c   |  2 +-
>   hw/uefi/var-service-sysbus.c   |  2 +-
>   hw/uefi/var-service-vars.c     |  6 +++---
>   hw/vfio/cpr-iommufd.c          |  4 ++--
>   hw/vfio/cpr-legacy.c           |  2 +-
>   hw/vfio/cpr.c                  |  4 ++--
>   migration/cpr.c                |  4 ++--
>   migration/vmstate.c            |  2 +-
>   scripts/checkpatch.pl          |  6 ++++++
>   target/arm/machine.c           |  2 +-
>   target/i386/machine.c          | 10 +++++-----
>   target/ppc/machine.c           |  2 +-
>   35 files changed, 52 insertions(+), 46 deletions(-)


