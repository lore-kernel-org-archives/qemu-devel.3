Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5774606A325
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ExYGMa8n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQyVTwu7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY3yK-0004rm-Ch; Mon, 30 Nov 2026 11:11:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY3yE-0004os-DJ
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 11:11:17 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY3y8-0006dG-2X
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 11:11:13 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFkFCR3209213
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 16:11:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 CaaNw/+/GiMfM0ftH3rGUwTGaTF8nTqqySjNXVzNwYw=; b=ExYGMa8nyFdi0Sr/
 D6Ao+0HDwWcpQJsIWU2REfrGylrzTHW3uuJHNFm1JwV1vKmjs/XOtwcuzSdqlj1t
 wzzNq+6gSZQb4KKUESlhmc5XYUaDeG9Z3jqNR7z1eq6tJcDsCh4C3hOYTA09SfiN
 4dBZpW7dUtjqJ18Oc5AOkWVVigUNv5yeA/qc7nzUc+ScfmEV5lsKC1t7LuzzXqzx
 ToWmv8KIO4ZnNYWwOnue2o0RwaQZWu3hWXJf/PEfJkfswdvq8z6IfuK+LOMJHJbv
 nrYs8i9aoj8JHt9HX26qCnuOHFcKZ7lN7O2jXRd98q9HWDsPbECN8j5DFkBu6Djf
 IEuPDw==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0sp0r-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 16:11:04 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id
 00721157ae682-8b50256700cso150879357b3.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 08:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796055064; x=1796659864; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=CaaNw/+/GiMfM0ftH3rGUwTGaTF8nTqqySjNXVzNwYw=;
 b=HQyVTwu7Odowb4Knc2chgojsOqphH4aXK192Jhqwty+2Gx/Zm9FfwFX0TPMDBfVH3s
 0xbeWGLn/IqxldtxVWz6SR3JbwUKwNS5bo+1k4ckWQYylGpi7z/vvT6GHnSIysopnSr0
 /iIinufb9dNS+RHEgnHHK/5YHPXtr8y/qVDJoj05/RpB6uBkvrumorxgc1ZaOWlbBE9u
 TLPalE8jRfgORFYEgMhDOjpQQ8RnmJxSl5KGXP1IysY4ayikFGtoJq0dL2Y4ccj66pyi
 WblhGCUPKI66U8Dhj8hyQHrUcsGEcLNSuoDhJqH1dk/H0u7aeWxuBgsX9aedTTUUtnPP
 OQ6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796055064; x=1796659864;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CaaNw/+/GiMfM0ftH3rGUwTGaTF8nTqqySjNXVzNwYw=;
 b=CVTMAVyaaM/XuzkiUaGLV1Ke2B5n5WidiKQvQM4SovApcr4gtj6aqzg9JhYUmcbeww
 aOdglzUSX+nXUpruCgGbWNsNcfuN0oD+VWQu1hdjYGUV6RdStgV4UkHXucx4n+jbg3CX
 7iU/H0cw7xWdNi7pYLPhP+yV7VYMp5HEbFLo32KxeHYnsNyRDxE4c9/2/1h8tzdpjp9k
 ost7porTwJQPvsNX/0RktSVGy7lj+uSrVmrDw+oF9wkRbptTyW5LBWZPf1Sg21tz15eI
 qnyuo6JdykElrQPYZJlIi82xKbQ1bGJDT4T6mL9SoNrjIf/kTpHbIdPaUeHKzY3yIAbD
 YcaA==
X-Gm-Message-State: APuU4Z8eyJWzTN6PUuKHVRozDMINWHAN1QVXpi38JxhvSZF5XBnYMa0H
 OifC9ETUJ3P4mfEVSPMV/8EXe8HKVOPMdqR8iDIMVmSp+4goo6Id8kUTILBxsx0sigm+G3qtKBX
 yNNNpnjMfA+5/8WkCsbvWGcxMc1BX1Niub5Fgns/JZJ+YoKS8sAMvuNEb5aKk21+HYg==
X-Gm-Gg: AZFdTZeH7DolL4FDanVit46GfSq6e1RcVyTC7rKE4vQYlOVFzQHkgMMv5untNaKylLU
 ZQREU2C4bLbAzOHIQ51X29lD7e7hjy7vCDGeflqqtLkCk9zyo1G/cTf/cRA6wT1J/JB8pZGsL/K
 /4yG5otIMdld6TvAetJWtOwuOXP9y6QbbjfAKK/5Z8U7YOVAb17W4lJk+1M1MeqsbXCP5wYWwla
 SBqAx69RwaoAbdhpyacpBzVSq5uijGr+3N5fEfgZ6q2z1rKkuoaP3rZ66mIIm9H7c/bvKfBxIsY
 wGgbylIyGZ1Fez1xkhNhd23MxZRC8OPjZpgrmNddiSxePf2MWjDUgllJ/mlFx/FzOcOOw+y1G1F
 SSgrK7t1d2qPv+crsxESwDcExqQwhg+MYkOqnDzhu5gplnX4EeLiQ0QmmmypiY3MHbgEociWnvy
 7a9EmjeeVjhkAdyWvTJ46wN4araJ1Q3hc=
X-Received: by 2002:a05:690c:450c:b0:8b4:dc54:1d2d with SMTP id
 00721157ae682-8b52031aee1mr111473737b3.1.1796055063512; 
 Mon, 30 Nov 2026 08:11:03 -0800 (PST)
X-Received: by 2002:a05:690c:450c:b0:8b4:dc54:1d2d with SMTP id
 00721157ae682-8b52031aee1mr111472987b3.1.1796055062656; 
 Mon, 30 Nov 2026 08:11:02 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2d60sm66394808f8f.3.2026.11.30.08.11.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 08:11:01 -0800 (PST)
Message-ID: <d8d94b77-011f-4722-aab5-34c863c493d7@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:11:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 06/17] hw/usb/hcd-ohci: Replace deprecated sprintf()
 with snprintf()
Content-Language: en-US
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, qemu-arm@nongnu.org, qemu-ppc@nongnu.org
References: <20261105125203.40320-1-philmd@oss.qualcomm.com>
 <20261105125203.40320-7-philmd@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261105125203.40320-7-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: ZpFt8azITjaIIOgj3eHDwR9hu-oY6lZk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfXzSCGgZqeoAZQ
 QtMzSDXfeuxwXUFO7xapQh26I4CiZkIOl/hbEsECF1YnN+GD4XjBvl6X6jf3TqzMJoaUz6xUOwp
 /j+Fs8ov3AweBVSGSG7dUnP7OAkS5go=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0da018 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=R-6oIgqtTm9mYedTzdsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX4ShFbeSqVa9X
 ABbVBTLmERZhwhnsAub1td5D7DkbTdn8XO1626wqDDZYgYmwN2RYi53gHBwGODxERpoPU06LYBl
 46QeOCSMmaIs2mt1rC/m1gNg57TSVk/p4BPZe1LvDOLoX+VL2H7mjEZcA2GD0RgNaErhxD5ub3q
 ksw+8GtqlNL0q1dX2pi0ZO1ByMBqYHdzf0VEUowLY8Lt9NHN3b5jg6u/b5bjAzLtIWLpz0Buijx
 O3hKxphlUJaorM9EaY0ym2l+OSQHJC9MJ/7Qo3UtDEfDTmlNgjlYcBrfLrjdUkf+I1OfrAqQ4fC
 esOPAnJOEG6EMKNNx7ChAmX871dMYoxb1PACdR9WsbzWwMnO+l5TH762pI93kCuQHe5TSfcgagN
 x3YAtsH3uTsktytgfHFsj/6QTLnV+Ey3/i4Qg+3hugsvMFpMv+qYmcfZvjmptWTPFoHnaFKSk35
 rB1G42i1VklDjsl9xEg==
X-Proofpoint-ORIG-GUID: ZpFt8azITjaIIOgj3eHDwR9hu-oY6lZk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300064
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 5/11/26 13:51, Philippe Mathieu-DaudÃ© wrote:
> Replace sprintf() by safer snprintf() to avoid when using
> Apple clang 17.0.0 on macOS ARM64:
> 
>    ../hw/usb/hcd-ohci.c:875:14: warning: 'sprintf' is deprecated [-Wdeprecated-declarations]
> 
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---
>   hw/usb/hcd-ohci.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/hw/usb/hcd-ohci.c b/hw/usb/hcd-ohci.c
> index 4d38150a8458..d9fcee6c0b4b 100644
> --- a/hw/usb/hcd-ohci.c
> +++ b/hw/usb/hcd-ohci.c
> @@ -872,7 +872,7 @@ static void ohci_td_pkt(const char *msg, const uint8_t *buf, size_t len)
>               break;
>           }
>   
> -        p += sprintf(p, " %.2x", buf[i]);
> +        p += snprintf(p, tmp + sizeof(tmp) - p, " %.2x", buf[i]);
>       }
>   }
>   

ping?

