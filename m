Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 057F2606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 20:28:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eM/wojbW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FXAmI243
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdZ8J-0002n0-KA; Tue, 15 Dec 2026 15:28:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdZ85-0002kA-9M
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 15:28:09 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdZ83-00045K-I9
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 15:28:09 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFIe36r2028552
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 20:28:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 lfx07Hm+xRHaEn/Oft54B5WhgC63gMSC7MmrwFTaHic=; b=eM/wojbWVXmvu0ta
 Ni7E7WrdJsay6nl1s/YVDgzgVOwoBT2mwWxeq1jZYQeIfxiaAAzJjITlVaRCI7fY
 KETokNzGKRM0Yyx4nSasGMWZb3ynoR1XdnEyjmvZJaOtNaqfch3zezHBQ7FcWT5v
 DrjUpTyfGX5ggmkkhyrg86OOrQHA7EPzPwfWqUHTa43ZbOx4jD+VTDnJ6rqCm+y6
 Z+FYwDFJt7M2OqoQygvWXmUENHufdhzWOUS0aDdo9LtFaaATR3ORcb68G3ehdoCx
 ljCnc8JNzgIpUJBq4cBFqRyfOaWKqSFhOUKdXvMb27LvTXm3vv+LYVSSsI+JL697
 Co8hjQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f0cf1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 20:28:05 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-55d53d0bd3dso16646841cf.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 12:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797366484; x=1797971284; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=lfx07Hm+xRHaEn/Oft54B5WhgC63gMSC7MmrwFTaHic=;
 b=FXAmI243EqF7YRWWxURINXR69Ek7QkwZEhU3Ns0ORsCxA9/yGOOBEeB+GM9GKr6XoZ
 NWPnOfYxi3Cb9PMf+Kq8r0SfLgddh6atSFBknRIcGcQZvasMIXJrM0d0I99fpwBOSiNG
 kGgt9YJdeCLsnnKFZw04FCObyvjzUqfWF6zKQ/wNND5C55kfTpVUvt/MAmUZFnfzxxVw
 et6Le/vM3GEoT6CsFWTMgAk7ZBDZwbHA0LIrTbr2X+SIUvWFZqM7piAR6GG10K7wxMq/
 2/5k7zMlHjF+YEaf1/zRk81yc1FnI/HOSiOvxenrXjbHULTsQtcWW6HKw0+ATWwBKj9Y
 +lGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797366484; x=1797971284;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lfx07Hm+xRHaEn/Oft54B5WhgC63gMSC7MmrwFTaHic=;
 b=ZWy1MUd16fB6KkIl7QHsxW+is5SPHENa1Hy+YeqaAAE25K+7nuCQtkn0BIHbA8Vi8/
 Q4TV8pgPjTq5qAiRRwP4iVmivV9JkGcsNb6OjmFGTYpG306QL8RtduAV4GbI+M9SjRFt
 /9mUKFcLuzDb38TMa4Ctcmgfe1bw6JmfgAgx0pe6Jqzis9agsGE06E6W9dUeomoRqWSK
 8s4ij820G6KvxdbiXAA4OV5dodu7aMhsOdz5DnvnrSw8J1oMd90D1eR9SP7KQ4o8RvNK
 6nuSY2kNsIzzUpOaDehkakD19DVvPoK/SbeLXZBOIBHXhyxy0cJKGfHx3C4k+748jas2
 /ygQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEnTvccBnoFS92swxC2bYdzFUct5deCvQ7IbL5lvofDJXkv3caYc5P2uYoUeLFrfd5nJmWXW7ELNBMz@nongnu.org
X-Gm-Message-State: AB4q+uEEhBsog+zDlmewqCnBkelWSQLblKEQrdQR8uJlyYq47MC2C6Gr
 6Ktl5YaJqLXV5ZVWvxuHhfPF7ixRGmzvJy0WFi63/+C976olJCEUCk7/Cybn1Z/oWy6NGiEOqUY
 FhMKgxBX1NmzBM5mwzH9WzI2rWvHx7RTY8bsJJjF1WrmGsCi1+vHWW0DWZQ==
X-Gm-Gg: AZFdTZfJqupeRuqLDSJokkMDkEAArVKZ64AFCJV9b+AUN1zAwjxoQoXulr8DanKilC/
 eZBx28Tp6HJu/+vIRILSOeLjGj4kvXjaQX0ciRd8rn5slspZNQZ0qMET18Bc0Wnl14askw0ZVYS
 qrdkm8Z7yS3CksNkHNuYHCyZCaREX5goqF8+1lN3oHOXBIaVOFE9sNkjDwLGzyArId/Q2azAFYD
 xchfpJ2KR3y0wQ9VpKm0hfn9lMbEnVyXkqD+RTBY+5qidbOcAUuSKfG+edkAB6QZ49dO/0OF8J3
 +ev19q8MHThik3iz5RVgWFLqbvlJJTH+1lcjqlq0B6iDXx3ar7iIki0Y1R+QmNJsxMem2rf7xq2
 bH10Hu22szynHrbJLzznSqZKb21ozifVj0e+YLpHnaB0Zngd2TPbxINGDWudTQ5qDneAk3ToCWm
 3ziuv6Zw==
X-Received: by 2002:a05:622a:489:b0:560:3c6c:ee58 with SMTP id
 d75a77b69052e-5603c6cf4eemr24367461cf.27.1797366484193; 
 Tue, 15 Dec 2026 12:28:04 -0800 (PST)
X-Received: by 2002:a05:622a:489:b0:560:3c6c:ee58 with SMTP id
 d75a77b69052e-5603c6cf4eemr24367121cf.27.1797366483642; 
 Tue, 15 Dec 2026 12:28:03 -0800 (PST)
Received: from [10.111.129.99] ([212.136.9.21])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c8069b1a72sm1005155a12.37.2026.12.15.12.28.00
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 12:28:02 -0800 (PST)
Message-ID: <ba4580c6-d263-4925-84b0-f606fbacde21@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 21:28:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 14/15] hw/dma/rc4030: add a mandatory memory link property
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <20261208225801.1458801-15-pierrick.bouvier@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261208225801.1458801-15-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: spxgX6MDjGWSxg8-eZF148rrgJZ7LlYU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4MSBTYWx0ZWRfX6I8ZzflM5QmJ
 lizefm+ik3xEqPLRZbSVTRr4nNpZji6KflVFU/ZJhPGukPNG8Vt1XBNI41kL74ypjHEroxE8BDB
 nwOb6E71PBQIzdaSaMxL4UqR+uFHgnTwS3wmYXTDkT6Nb1enUSktXTgSVMwQOhHYfiXdZuEI8sF
 EluJUtjoywtF+Q00UQbehUQH1m9DfY1KQk50PIQswKDfrFkJOfDyQtUGRUDVDAaxLSENvfcKZM+
 1czZfJciKgZ5Tg9MtqXP3SEPYeMp5HuMKi+gEGHjikFEwil+JGbh4vRgx7PFLNE08bTooF+380Y
 wrdc6bIOCQ54V5MEwZz5Ngc57v6JOq62VCtgGLRhUTumZjL6pKUbalOz/EGBCUY+lPbJCbxV9x+
 tbBAYnLAOqFtpI0sUqhgDdCLM4eytlzNJem4J2NBX6RkmrtYSyG0IB6xVyJnWBSsiUabOKN+inp
 Ofi2Ub8QQEv7KlVrGPA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4MSBTYWx0ZWRfX1O9sgcLZBNiv
 LOZK7NfxkFSPQAcEtet3VlnhoFwajzFINOzXAnGhL3ew/edbxxQfpXrEgmBnBhmFu9zg3myEYTN
 SbCAOi7CH2Fbn+IyvhxA17MxF4NwsNE=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b21a2d5 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=/bviTfK1dmy+WGcHzWQ0gg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=1tSEMpTH9XP_W59IOagA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: spxgX6MDjGWSxg8-eZF148rrgJZ7LlYU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150081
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

On 2026-12-08 23:58, Pierrick Bouvier wrote:
> Instead of accessing system memory, add a link property for it. As the
> device is not user creatable, make it mandatory, and set it where it's
> used.
> 
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>   hw/dma/rc4030.c        | 21 ++++++++++++++++++---
>   hw/mips/jazz.c         |  2 +-
>   include/hw/mips/mips.h |  3 ++-
>   3 files changed, 21 insertions(+), 5 deletions(-)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

