Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F372606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AliDPY2M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WyShTSZH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdaqG-00061l-3K; Tue, 15 Dec 2026 17:18:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdanX-0003r2-4N
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:15:03 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdanV-0007JH-1C
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:15:02 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGrFo1462195
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:14:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ufsiW+MSOIyvdkggmUgPeUt52f88FPGfoVYFahhFjd8=; b=AliDPY2MOkHI5dTq
 0idp9ggGKasUT4Svwshng/USOYmFvJHK6nRYWSXAQfEDme1KjzS8NjYm75UZuR4O
 g9NTENAVRzpXeWp3n+SNj4CjXTM7yyDJgQldWAGqSyj/tFAo2Z/ecq5US0CGerh7
 Qwxdrej1QCqlOvITvNxZxnVJGk2UUZMH0MOtUcPXrMGGci3EaM2TRWU/Z+2sd/YQ
 dYGOsCHJYRQelNEhn41z7TwferiHxFNCVgBRDhWkIwQ/xGsqWEcHM0PsuNS7es+o
 KOR50cGf3xmSWDeOjgrwfU9Wvly7rKm8mdAXNembdqtvLXcWYUD2imrYzXZj9GIB
 FBhv6g==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m49c9c-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:14:58 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2f4fa9a6f47so19323365ad.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 14:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797372898; x=1797977698; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ufsiW+MSOIyvdkggmUgPeUt52f88FPGfoVYFahhFjd8=;
 b=WyShTSZHQVVamOWcMnooB2yxn0HbUr5AGRie6Kq+Vz0/jVu5K8prDtWyUSIPBjbSD1
 OGAPHv4gVgg0ej9yjCQGxNZIpziwab29NsrX0TYtx+dK+qoLfcZN7cx60oK8MAWQz3nl
 dM9R7BNLIZoSnB5QYXPqfyBCzCb42VSPCB+Ey+8EHaoTWbNkAvPBgFB8jd9F/GZCJ1QO
 GF7MZsHmU9c5IRchCm587xZLwaubK/NGbTbDzyhTXwihq9YmfX7StWo3kNWPgDVPm8H9
 dOEFGXSOXEKgjGp1RbKJyclxeefu2x2F22syeTF77I8O3nl2Bgax1UjP5CioJGenWAVo
 yypQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797372898; x=1797977698;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ufsiW+MSOIyvdkggmUgPeUt52f88FPGfoVYFahhFjd8=;
 b=un2FHPElADl4UCoylXitnnNrUeZDMjw97ypzn0Btn7/zvqfBRrWG+aO/CXn3sxmlkg
 RUmaXVzi2RAZA34GMQrDQc+EwAi/B2HbRMbn1Amgq1ZuDk/42CjmMLiZU87P7iXqPq+6
 yw8p3XthBtDXJdmRXfmBSoSaLSiKMKJihfYlukO3ffCTPF7Pj+gDStX29FENSp2jLPk2
 u1oDZ8fS4l5jteOhjvHXJD4eAP/k4eqraaHjFtnOFFGIRa7ZCgAuHda+zzYhRmJbW3bE
 1QVA1WNDCrd694qFUaJP+xuPmPU+ZXKgA7bPwqTyn6Iq32to1uctn9P6J/+whvsSl5hS
 CD5Q==
X-Forwarded-Encrypted: i=1;
 AL+hErG+dBwLvDV8wW12HDKd3fCOocWS53gIuqLHSSN+wjHB9Fllf16UxmxNAKMIDHqwmgWR86t7zVm3YSrJ@nongnu.org
X-Gm-Message-State: AB4q+uFSvRUlbH5j7t+3ESaYxbOyndW6JE3/GNFCUFpXpn4bIzpsj9jg
 cbI8pyBv32VZDAR/fblUrcuXwv+iL44O2HslYFLk89BARvz9b477mG4SjS8SGv38e5oHZ/8bAkF
 HDwO+cl8iQXAVTzAHYu/4JgWHClYnFuimNtYBWPzYfuz9IQhM+3n9xetTug==
X-Gm-Gg: AZFdTZekTw19i2FptBmFXe/K8DRCcZn+3Z9VsdUhUoMN+8pYv5oxRBkf3u3n9nwaqqs
 PiaPs8bX8u27O/ckeqmlR2XypOC/KHvfndJSCI/5gc+xRD7UzyPR5FmvyglqTSReeFfItYxxTnD
 3leTTGUxwm3vSbWB3rNwEXU9m5sePRsNpn2a1cFnFmM6MPLoIs76mkqsafGyPIuvJManXmca6VP
 MfAZENjuWgYu2uKi775EspDxa6sk0LMtdv0jcrpEj2V4wcnT2/BwPGx6GyWe1FxFimV5KCyMvrx
 WlPO06obLoT3UX2V/Def21x0xKUmgSJzoY20fqPxFHHUizkBGtT/HNswGEWDavX4TTwePGPU7wk
 Lk5vepC8pS0598RskTR81wSvFvqvbcAVTGLBMepfB3Rx1vuxMD1F9IezP6jFshGYmeDVrzqe2Ez
 rmqF0jcf5XpSly3E0tp9XEczsQTIAG8YV1btkl0fbqLPE=
X-Received: by 2002:a17:903:3886:b0:2ef:e9df:2422 with SMTP id
 d9443c01a7336-2f51ff5c667mr5397015ad.16.1797372898226; 
 Tue, 15 Dec 2026 14:14:58 -0800 (PST)
X-Received: by 2002:a17:903:3886:b0:2ef:e9df:2422 with SMTP id
 d9443c01a7336-2f51ff5c667mr5396875ad.16.1797372897739; 
 Tue, 15 Dec 2026 14:14:57 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5095e4b3asm28367055ad.8.2026.12.15.14.14.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 14:14:57 -0800 (PST)
Message-ID: <924b35e9-cd79-4ec4-9b5d-941c8fff4b83@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:14:56 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/11] hexagon: qfloat fixes
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
References: <20261212155006.1321281-1-brian.cain@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261212155006.1321281-1-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4OCBTYWx0ZWRfX8xMIL5ZMZN8C
 7VmRH+fLvvXOQoLJFx+VDyfaskEHjDj1JPh+9o8NYVV2xaD9x/MJ++bUTf4A3SXAPoVhbtiKjGd
 tc+DE/G44AM+T8R+fIkndjGbPjvKwhY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4OCBTYWx0ZWRfX1tPpopPR4C+3
 WRZGllbFanjGXZIvh34sfwxjQg6ATmgOnracbueocMb0XcYUoq75LtUxX4+/zWVXMqxjYJPZv6H
 vFsthHe6B2CVjq94z4XgRpwFspq8jbQ1DQmaJGbmdvfTOKkOmMjt5a0MNBUKv28hn0Nm6V6HRPw
 6epy2U/L1brAG7cK2vBRZGYPUhaK/CVF08SNj4DUo5EkZbW8r16eUkIoJqXuxO3wECw0Ob4+fd9
 1JoRebuaxfR5VjX5sf/N9iYrn8pj5e44IJzUwEunFgHJxaxfLg9aPst8/2n4VL3OrLjVFRiHJSm
 L0VavpIJ2Pd0+p6XyqJayKRV0+BdS9frTpBvfhUuvVdzNsrFEYyG3Eca83iLf9iAAf1QynzU+tx
 06ZKXWLYgiRGfxtpHvBweqWmJTrvfOjmoF+RUdB4FO0R+Gi9tcBXvg/OAqO2edkQsAKVezUP+kD
 Qpy01kJtSAh7pVGWDrA==
X-Proofpoint-ORIG-GUID: rnbEJv47xB0PwluBH85yldIIUIJaAGkg
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b21bbe3 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=4oCm-WvR2L5vFkk3T_sA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: rnbEJv47xB0PwluBH85yldIIUIJaAGkg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150088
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/2026 7:49 AM, Brian Cain wrote:
> When running more comprehensive tests, some HVX QFloat issues were
> discovered.  The implementation of QFloat has very significant per
> DSP-arch-revision behavior changes which were overlooked when testing against
> only the newest DSP architecture revision.
> 
> Brian Cain (11):
>   target/hexagon: fix the pre-v79 QFloat ops
>   target/hexagon: fix the zero of v79+ QFloat ops
>   target/hexagon: fix the rounding of negative v79+ QFloat results
>   target/hexagon: fix the exponent of a negative power of two in QFloat
>   target/hexagon: fix QFloat overflow at the largest exponent
>   target/hexagon: fix the QFloat to subnormal IEEE rounding
>   tests/tcg/hexagon: add a QFloat sweep and an hf round trip test
>   target/hexagon: pass hvx_fp_status to HVX int-to-hf conversions
>   tests/tcg/hexagon: fix the qf32 test of qfloat_v81 with some compilers
>   target/hexagon: fix vilog2 of a negative qf16 NaN or Inf
>   target/hexagon: fix vmax and vmin of NaNs
> 
>  target/hexagon/mmvec/macros.h          |  16 +-
>  target/hexagon/mmvec/mmvec_qfloat.h    |  11 +
>  target/hexagon/mmvec/hvx_ieee_fp.c     |  39 +-
>  target/hexagon/mmvec/hvx_qfloat.c      | 499 ++++++++++++++++++-------
>  tests/tcg/hexagon/fp_hvx_cvt.c         |  47 +++
>  tests/tcg/hexagon/qfloat_ext.c         | 261 +++++++++++++
>  tests/tcg/hexagon/qfloat_legacy.c      | 301 +++++++++++++++
>  tests/tcg/hexagon/qfloat_v81.c         | 432 ++++++++++++++++++++-
>  target/hexagon/imported/mmvec/ext.idef |  20 +-
>  tests/tcg/hexagon/meson.build          |  14 +
>  10 files changed, 1464 insertions(+), 176 deletions(-)
>  create mode 100644 tests/tcg/hexagon/qfloat_ext.c
>  create mode 100644 tests/tcg/hexagon/qfloat_legacy.c
> 

Series:
Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>


