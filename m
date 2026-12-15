Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7134606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e/NUS2pc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ch53dk39
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdN2f-0001ID-OV; Tue, 15 Dec 2026 02:33:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdN2e-0001Hs-1n
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 02:33:44 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdN2b-0002YE-O0
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 02:33:43 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF53K9W144823
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 07:33:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 jwsGvaunqvGaTEn2ZsvFLlncSEe0Dvc9EpF2WJKpNk0=; b=e/NUS2pczR6cUlGQ
 FldUwib9yB6V1PqHr/oSD+J/3Gt5WsulTT3YdSRFpzzPYuhSCiBZDnkQkbJoiuqY
 xtPEf/TXzfXWi8QhepQpGr+xVq6AMCbbMvZUGiaf0wIrbG6oPgtH4aij9AzoJEJb
 j5PfeRh9RDX3X5pgu3U1ed6pDDczhDilfgbJbzFDBW3HTHZpLOEO2G/hWzbEfGX2
 lWrYr5ouy06/yuQbLZcoHfJqurykCUHpr0OjN7TgOE1FD/YMUeQV+4RiCfmfsgOE
 RGF9nDaGLcITVkXIGCVnAISjnHCknV000TwtNeYU0XKUNWpg/q3py8vTJgv0prx9
 MVzvjQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mggr3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 07:33:39 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55ed4f0a7b0so8162711cf.0
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 23:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797320018; x=1797924818; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=jwsGvaunqvGaTEn2ZsvFLlncSEe0Dvc9EpF2WJKpNk0=;
 b=Ch53dk39/nYQo9VDRn3nj8NBWpt5ItEOw9EttC3E47Rj2T/KxC1zpr392U9r2hXpGl
 udVVe5gh8gD1auib7H6jFDk2T5CArDqDprg5eSH0f6igDC9lv+3ERMVqIUhgbdoK7PTp
 qy1wy9J/L5MFkSX3W+6W+Nw3THUW5+T1kDHykHvBJkd5TQCp3xU66vL8QE2QaXfUisDc
 +X+Cxzdsy5ss/vw7GJ4YlXF4fXoCnt56ML7uCOo/ivKjBBY8mIWgenTMsU82JSuLwq7Z
 zl5P1z6C7OpZf6szj7N7cmVb8vfxBuC9Bz0WQrYmlq8dlMmz2E3WBrb1J/v6gkWsrty8
 ltVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797320018; x=1797924818;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jwsGvaunqvGaTEn2ZsvFLlncSEe0Dvc9EpF2WJKpNk0=;
 b=oycsAf4ZT7Wzvw0NevaTEI6ac8PzjuURSvzKrCU1IQxQsePgKuZB4blNe8KWRDZRq+
 IGJP4ebKIkvsBCtaGj5RaHzFLr9dbKXosi1tifD/Vj4o6N5J9Y+qwbbCFLgiuxW1N1ZH
 UZ9uJivtbSEuDr9dsNA97tWBjTtg8Jy774+dJD+3kjwb+YFPiGK5L/q4PBvdCz5tTsnn
 Rqwza6y8T/zO7ji0EsquhnfjUr4OeovIhcq+W2UV7BNM33esK/0ClWEtjjhXLHmgf0a5
 iunQn+nGta0soSK+Gg7IS836W1xrg+RaTzngFMClB5ze9BWRhzKr7EL4T21WoJL208ri
 FF/Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGTv/5STtSdGoKMn/ikK9qGO5aESdr88Qe0crfCYKdY1MUU3A4bVGrIdzx9NniWt+3YFq9t40dDwzfe@nongnu.org
X-Gm-Message-State: APuU4Z9/v3NPwl3if3oI0u5abEZrFSjNmFcYLuERNaHx9ROrCTOaXrKP
 TUEg+w6xsyGtZLXXQJ9rcM9Bc+dM9latdsFxQlwV02cf9918yOuJbF/rMNgnZCLqLl5l+BNJt+/
 wI9KbXeWMK98Cbu7dcmjY8Z54qRGrIRWyL6Qk6py+Vh7pDKC0FvZOKz2lJQ==
X-Gm-Gg: AZFdTZd3Qr6gNAS0OGyqtGK58BQxKdkWqgdIEny1IcDdZK+nFxQ0dXTg82NbmWHSiXK
 ykdiejYtZknh6J8RjCDAovgnNrqjmGhIhPUDiRF1RokoUBtSKNzF+i0CyeeOOE2Wy+H3CcLKxRd
 7vSfHUBRPaiciUejtzEBwU6zJmMXvF7Lvh4j90Z/Mxjwz0DJJGnieoVC9wY/4f2FrMEqW41MY5/
 xM8A7dw8OyvNm085iIxOUtN2fr+HbR8xmTpmqotX3cnsB18hxhjOMNpZW9VGtKHw8XdeyyJzNJs
 VxF1w06AFhoYz//6mSQxVOpMCFABZEkMVZkMRPRdicag+6/BujAlmPO4QSLGjgVgz8RYNzeqCqE
 Kjt37rGWfopFccp+kixB2xnhS2Weuo5psifxHN2jhq9rwjwyDGywpJw469kl+HIrErnVNay4kVf
 zSC/yfQavj5KhZ25X5KA==
X-Received: by 2002:ac8:5dd2:0:b0:54f:8d78:4dae with SMTP id
 d75a77b69052e-55eab5e1f00mr140939811cf.61.1797320018359; 
 Mon, 14 Dec 2026 23:33:38 -0800 (PST)
X-Received: by 2002:ac8:5dd2:0:b0:54f:8d78:4dae with SMTP id
 d75a77b69052e-55eab5e1f00mr140939451cf.61.1797320017785; 
 Mon, 14 Dec 2026 23:33:37 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95f295914sm1607354f8f.53.2026.12.14.23.33.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 23:33:37 -0800 (PST)
Message-ID: <7d4ebda0-b863-48df-95f9-5662c2926070@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 08:33:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/9] hw/misc: Add a model for Spacemit K3 syscons
Content-Language: en-US
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 Jeuk Kim <jeuk20.kim@samsung.com>, Alistair Francis
 <alistair@alistair23.me>, Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, mps@arvanta.net,
 tgamblin@baylibre.com, w1355457260@gmail.com
References: <20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com>
 <20261129-spacemit_k3-v2-4-462c078463e9@oss.tenstorrent.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261129-spacemit_k3-v2-4-462c078463e9@oss.tenstorrent.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: GRKviaMcuQ_JOPL3AJ5X1FgFu7aceox1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOSBTYWx0ZWRfX7Ko4CbQKfL9h
 O9icD45EMI/OTLRU9QoH3uYFOpnnWfVw2B6WCBw54u8HMMGHFv1W2Z6VnIls7p+9/7bTBLCMpgD
 oVfOwNwCBQO54d27acpNtlKEY84X9yeOxQWczj73QJEHHbdjHaSERJcfD/VxcfdIjVLBP/cdaVR
 1IPtzidHaZUVHMPjcfyfUYvIz2xa1RliiA7ojkkfqJs1ieTZvO0LmbfYmlH9njUaLJa2M0ahS7+
 tjqhuR3GAJQenyZkV/TNsYpWnBJQl0XotFgOGRUs23IFElxGbeQT765+2FYv1B5RdNIZKTbBPCh
 UduzJ+XzCe/U1UbEAMK6at69JwLsMb42B9tO2m803jZj51NmaZD2Wzh9ntVHHAr9hhQXIfkr8m9
 dr/258liLvAJTzU0AKls7wWk4yelrYAXfah4YIu3ao/N/C+bCFM4NMAZHaAzl4Ki/yFH74TE8pF
 EUMuESJ3pZL4nMoK+6Q==
X-Proofpoint-ORIG-GUID: GRKviaMcuQ_JOPL3AJ5X1FgFu7aceox1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOSBTYWx0ZWRfX4vb0LkuY9IJx
 eGzdJDfQYxfX1SySvZkESLeqBLAmIdsFJXh9JgHu0m+q8dn+3zdsEq+wHJ+8XiRc89xNfWJqYZI
 BHxI3izoHIVnwFtj+hvBZ5D33EICIPs=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b20ed53 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=t9496tuAAAAA:8 a=S83qL8esJ4x-csdLo2gA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=4wQ91nGE5lQcD7eh5OX0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150029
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 29/11/26 18:09, Anirudh Srinivasan wrote:
> Add a model for syscons in the Spacemit K3 SoC that implement Clocks,
> Reset, DDR Control and other mischallaneous functionality.

"miscellaneous"

> 
> Minimal functionality is implemented for each device so that the
> spacemit-k3 machine can boot up till U-Boot/EDK2.
> 
> Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> ---
>   MAINTAINERS                          |   2 +
>   hw/misc/meson.build                  |   1 +
>   hw/misc/spacemit_k3_syscon.c         | 338 +++++++++++++++++++++++++++++++++++
>   hw/misc/trace-events                 |   8 +
>   include/hw/misc/spacemit_k3_syscon.h |  80 +++++++++
>   5 files changed, 429 insertions(+)


> diff --git a/hw/misc/spacemit_k3_syscon.c b/hw/misc/spacemit_k3_syscon.c
> new file mode 100644
> index 0000000000..8761fd3a9a
> --- /dev/null
> +++ b/hw/misc/spacemit_k3_syscon.c
> @@ -0,0 +1,338 @@
> +/*
> + * Spacemit K3 Syscons
> + *
> + * Control clocks, resets, ddr and misc functionality
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + *
> + * Copyright 2026 Anirudh Srinivasan
> + */

> +#define BOOT_MODE_VALUE_NOR 0x10000200
> +#define BOOT_MODE_VALUE_EMMC 0x10000000
> +#define BOOT_MODE_VALUE_NAND 0x10000400
> +#define BOOT_MODE_VALUE_UFS 0x10000600
> +#define BOOT_MODE_VALUE_USB 0x10001000
> +#define BOOT_MODE_VALUE_UART 0x10001800


> +static uint32_t spacemit_k3_boot_mode_value(int boot_mode)
> +{
> +    static const uint32_t boot_mode_values[] = {
> +      [SPACEMIT_K3_BOOT_MODE_EMMC] = BOOT_MODE_VALUE_EMMC,
> +      [SPACEMIT_K3_BOOT_MODE_NOR] = BOOT_MODE_VALUE_NOR,
> +      [SPACEMIT_K3_BOOT_MODE_NAND] = BOOT_MODE_VALUE_NAND,
> +      [SPACEMIT_K3_BOOT_MODE_UFS] = BOOT_MODE_VALUE_UFS,
> +      [SPACEMIT_K3_BOOT_MODE_USB] = BOOT_MODE_VALUE_USB,
> +      [SPACEMIT_K3_BOOT_MODE_UART] = BOOT_MODE_VALUE_UART,
> +    };
> +
> +    if (boot_mode < 0 || boot_mode >= ARRAY_SIZE(boot_mode_values)) {
> +        return BOOT_MODE_VALUE_NOR;
> +    }
> +
> +    return boot_mode_values[boot_mode];
> +}

Looking at spacemit_k3_get_boot_mode(), sounds a convoluted way to
handle machine-specific code; not sure hw/misc/ is appropriate.

> +enum {
> +    SPACEMIT_K3_BOOT_MODE_EMMC,
> +    SPACEMIT_K3_BOOT_MODE_NOR,
> +    SPACEMIT_K3_BOOT_MODE_NAND,
> +    SPACEMIT_K3_BOOT_MODE_UFS,
> +    SPACEMIT_K3_BOOT_MODE_USB,
> +    SPACEMIT_K3_BOOT_MODE_UART,
> +};
> +
> +#endif /* HW_MISC_SPACEMIT_K3_SYSCON_H */
> 


