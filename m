Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D60606A327
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:05:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZXh9MdtU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NMe8LGxt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xduIv-0005DT-Tw; Wed, 16 Dec 2026 14:04:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xduIt-00059r-AD
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 14:04:43 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xduIr-0007lh-PJ
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 14:04:43 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGFpHeJ2594279
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 19:04:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 68s+GogYMjLk9JnXyUzHj9s2sCz40wx1NKP35OZByv4=; b=ZXh9MdtUYJli9NmD
 VQVWLlwUH6VCYVRaSRQXOYW2c/Nab6j+ofoySPiG9V/iEHRbQi4BISXViHFoSR2u
 AvLSEeOEKOIEEx9hw45t3SxWk8Imk5Cwybvwo0fs4mKdHheYgnJzn4KqoMhKwcsi
 Dadp8+wsOakdVXEp4EXYGUXEH6wn2s9Q1icF71ez8x6OWISrp5Qoz+c/XHyv/I3Q
 4Qgsc7h/zhaT5EcgdBBZpR5tQS8ABwlhrlyy44AFqq67Il1nhpQcwwzLSYASgLI9
 1Rtgt3gxfzavb0RH32ugicab9WECpt48vYQR43kYl9I1NgmIJoQaLqb4+P6oJ9aJ
 ZI03/A==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com
 [209.85.221.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjm4um-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 19:04:39 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id
 71dfb90a1353d-5f03d2856b3so729098e0c.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 11:04:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797447878; x=1798052678; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=68s+GogYMjLk9JnXyUzHj9s2sCz40wx1NKP35OZByv4=;
 b=NMe8LGxteMWNqOfbZZ8OUk8hWg9w7oWrWItOCif9rERwHqJIfuGu1i9/TdQALjVd2I
 6l7AQwoMKd5+Kz50i44Rl5Mzz1d/qBgrBIDcg4wHudG7AbD7+NDrJaHD58E7FzBdaaaj
 pfthwSByVq9nqbUDuvOx/kP4sDVjOkhp26SLA2T96azXB0JYa4Vz1geABfCz6c1jSyeM
 yfCOwwzS7ikIU9MSNsJ3SZqNcAWy1wqFLnVW8Z1yNlOSYFawk/3FR1sGHbLQ7GojSjt5
 5YpZqvRdMvsnCx5xynJpGeEF26V1QFdJI2t/tvC61KZKss2zAIIwqVcmmoT3/VByekfV
 w7hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797447878; x=1798052678;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=68s+GogYMjLk9JnXyUzHj9s2sCz40wx1NKP35OZByv4=;
 b=a+GXqg5fu8kUHdH2mluOt2FNHMcZPLz9z/83rnW8Yq9C8LPWA8Vtl9s7GekFpypDkH
 gAR8DhPWZgDdgaOCaHJ9oaBaU5szIv/I1wW09aF6GpDgOjcDsZFbxaRHp4qs5N942YpX
 PfpCngwFi1NggxpZpe5Zo2Eu97R/4+0QUqGYsOKconcVhkZn0D9cn7U6V10jYGnzUVcZ
 HQQSN1Rkb64kM5U0TwrJ0QuQQkwc9tUEAdI/79ngZm3wjnZYLDEkWEK//DnbC5KV+7Rc
 WFIiAbXe/EySebG6wIfYCnvUqU1P4UvQEgZiRY8LizUOyH8/BAKurd4yDwWjvYX0aOYS
 oQug==
X-Forwarded-Encrypted: i=1;
 AL+hErG4UaJohw4jEzoN3++rv9O2LVhj3nHelUHTm6apjZpoyE7+Pb+ERuiPpBIPSVbN0IUb4plZutEkCq6Q@nongnu.org
X-Gm-Message-State: AB4q+uHcLwgHngRBA+bOcd/GBko0+KPKpCaK5L8mj/o2c42r1hv7qEua
 91jA4fXc34NrP0+pgHrT4p2wrW6CORHYyhT1fZqYvSXwjBaf9O8xDvkCcD6uCVDo/ysvVsnXJZ3
 t5hCt9aJo/HthjOMo4XZUXvSGxK18bHTJNggYgJkHvvhYEqz+NuyGDix6yw==
X-Gm-Gg: AZFdTZcWJ/G1wYGtLpAlZSpr5PrkmmSMFzukkZAZ058cwK70V4KhKC0gMzEVWo3rUyg
 yN7aRWEOuBsq9WkIivMu6iqcAAb3/pubKX3xA6o7866VH+GqnqqiWZcwSJDBqcb3ma6BRxIJuNP
 HtO1j5+0vjtjHHO5rHvVOcmorzwFeltkAYw2DnlKrJuDLUfQxboDCueTtuFyBtiGSM62nMBPG/B
 clK/d4D/cLUVNKHhIaZxfD8JqmTMBtu6yM2kz3GlRYtPRhRL1EayuuRqEnu5aUSB7VQRO0OajUY
 qzomcBYOSfJR8yzQiurQDkvMtZp4qzlCDrSspYvtmRtMDToL2PUSnA2zSxr4ojT7lu5dyM+CsCp
 JUFeJo2Hv0aWM8shGiBM1uQMBee1RRhyw9YAaNqRdM62EqLYIo/jz8RnPZFC6hfSZeFfxCz9zIF
 lpi1tq
X-Received: by 2002:a05:6122:129c:b0:5f1:9cbd:b7a2 with SMTP id
 71dfb90a1353d-5f1ab6d4d47mr1873927e0c.19.1797447878561; 
 Wed, 16 Dec 2026 11:04:38 -0800 (PST)
X-Received: by 2002:a05:6122:129c:b0:5f1:9cbd:b7a2 with SMTP id
 71dfb90a1353d-5f1ab6d4d47mr1873873e0c.19.1797447878053; 
 Wed, 16 Dec 2026 11:04:38 -0800 (PST)
Received: from [10.111.129.99] ([212.136.9.21])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670e901f1sm105858366b.19.2026.12.16.11.04.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 11:04:37 -0800 (PST)
Message-ID: <70dfe16b-f956-438a-a2a9-8d1af1cc3055@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 20:04:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 06/15] hw/dma/xlnx-zynq-devcfg: use own AddressSpace for
 DMA
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <20261208225801.1458801-7-pierrick.bouvier@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261208225801.1458801-7-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: V5wGRx1NF8cDsuLyVbCsl6khu-fJ6C7g
X-Proofpoint-ORIG-GUID: V5wGRx1NF8cDsuLyVbCsl6khu-fJ6C7g
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NSBTYWx0ZWRfX5X+dvt/2GdsH
 TNCJocJadpOtAqfIuFEeyYAexRnXlmcVsqQ94mOod+DembY4AV3U7cSC3ckdX5G5usCZikJvb20
 YlLILIr+hK19iQmFoQMh73k6Hcj9Xms=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NSBTYWx0ZWRfXxxAIPLEgOTzz
 8BV7qEYX0FVJW67WTBk5kh8IaZvU6NyMjmGw7JG5yxDTGjadBlwp189fgPMeFbQ2FJ1IHhTE2x4
 afTS0cjnt/TBLK5ofTO1I9Oeq1w06/tZGKLtZDaARnA2vbShbXXB2h412m0qnzU9c8eh/+USsfx
 JxOqSb/Ppf824w4IIV0boRg3TXvl7VqSnB8EZBplHSwtqL2dyJ7ye2po5sDXY7iPtApZQAr+rFN
 SeaO3w3r6+hUAw+c87cg52hZJTe6OZMO4yrHyoy4FARmLSVRkqVsFWvd/gtO0UKtIOR0V3meOtp
 fdYtV70UJ8bDCTBO+e+W0uSNJ53LEOsz2d/RHLN6kEi6+a2OhpkjP0Qj7uRGKEEpIYxSbx1q+pN
 ofmvN3QNQP5SukbZVin4FR44sYEm7ArhBLKSMJGJ8W6eXyhyejfVFycTOeE4TTKGZBSYt48yq0W
 sKOwDx0nflOqYyo1xVQ==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b22e0c7 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=/bviTfK1dmy+WGcHzWQ0gg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=01193kRFx1eoXNbw16kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160075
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

On 2026-12-08 23:57, Pierrick Bouvier wrote:
> Replace global address_space_memory with a private address space,
> created from system memory.
> 
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>   hw/dma/xlnx-zynq-devcfg.c         | 20 ++++++++++++++++++--
>   include/hw/dma/xlnx-zynq-devcfg.h |  1 +
>   2 files changed, 19 insertions(+), 2 deletions(-)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

