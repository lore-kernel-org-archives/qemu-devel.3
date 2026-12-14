Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0CFD606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 21:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=easABFn1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gNzgEKcQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdDPT-0001uF-AG; Mon, 14 Dec 2026 16:16:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdDOg-0001rv-8Y
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 16:16:04 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdDOc-00053w-Im
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 16:15:48 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEK9K3a2003672
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 21:15:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ytcmWaBVwRLkieOg4VVP0XaOiI5hCTOvL5BpUNWCBkg=; b=easABFn1TG/w7TSd
 Btz8KNuKuPa5urqkNzcj3va0pkBlpVLfu3LUq6dOp6FuR3F+PuwXBkx87QliOuUL
 xQty/0L3VKSfUfcIGa3kvG1o1OPTEj3dw0ZxJI6c3QLzua52Hv+rYpa/UgmLEeKY
 cOIDt/yDy+kYz1eatzWk1CaGS4sQE0qixGeI+WEtR6Agd0n7Cwn+iIl4UgykCU4R
 63Cs4i5a/j9gNBelwHVX6bD8Ca4ej4KoG3VdsN6/uUQDO9x7viLHlp0uFNY820YW
 hrKfv9YQII6qLUh5ceiQ/8ThhK8M91TZHquFesX55DBaNJkavz4TN4/yw4QA8Ice
 rOfsUw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpk10v-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 21:15:44 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-33c35f5ca6cso6249100eec.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 13:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797282943; x=1797887743; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ytcmWaBVwRLkieOg4VVP0XaOiI5hCTOvL5BpUNWCBkg=;
 b=gNzgEKcQYawXNO655X8ZYTgciiwsct7/kfta9TAM4Ln4pAXP7ikKdYvXNBU2+cnZmg
 Pz4Pw6pwivnLmd+z9SPIFRwOrVv2P79o2NQX0myatK+aT3/kCV6nC8J4a0DJ0b6lNerZ
 QsWu0s9ClLUTzzxJoFx8GzgxG3Vuo1xMSjnJn8PfDosBCH8pSPFpJ1sCa/AH9jYfIWob
 3dh/P9VWXeHz/ncHteDiCnZktHlFlD5+zw14S659FY7lxy1Pw2ZEo0ZblEVrTJsBy6k3
 E6KI+Wum6Me1MGsoQYsLkQ6exdhf/IV+JucbikIahDq0CJAsgsiHqqd6PyHe231REIzG
 ZrpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797282943; x=1797887743;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ytcmWaBVwRLkieOg4VVP0XaOiI5hCTOvL5BpUNWCBkg=;
 b=yOeVRi/on6WAqcj5C76WWeiXqNfUmFe5+qoUCkFbfipt3CcpbKgImJkuVgahowfepx
 4PQakDd1huEe7hcolf1WdagSocek66Eamcla5YMDm4v4jVIyYXh3mHkUYtc8GfDkV1Z2
 Ylrp300cF8ngp8vANPLF3a30QpLVfeANxIsbVJRH0Lby+iogDXTS2Di/Gmqtr7VKQ6Sb
 bCmqkz4qv47aL99dxhYPy6HyxhCLnc82bNRGTTG4dPBMnCBhszPCnuFw1Dzzw6oxQwmr
 /ydN8eR5O3xwVsrK2i96iMkfmB3hgn+Xg8SPKpOfWmvadzgEwd5lMPUkrA23/K4LbFi2
 KyCg==
X-Gm-Message-State: APuU4Z+s1tFHsdMUa2KyV+Ce7jsnS4wRyisM+Sknbu6XUNfa5FiZKtnF
 E7CHXE7Su7x+SPtgAnwjOJuV+osbYyzHhvj9JQJ0sJQofEOEzXK8GwAPq3kESeDgBkryM6JwLqD
 M1LabHRrPZrQldAkoFwTg+N2vLkF0t80+BMp4zZqtuKN6vQMD1LBpWOV1r5S0uFGBtw==
X-Gm-Gg: AZFdTZf572S2ecpEaPMyCa96FWsfMhdH/VaNJsAm/MqWp+mNjivx01ttzl6APLkc9w4
 KQ+jFRatXlwrr2H6IkgMhOTUWflp93A+HE3MjIXwNmdOM9SIzmF7L7XV2S6AYxgp0HlEa5n0L80
 AbSK8UR36gQ9d8ZuB6j0Mb7UQdacTEvQwHyz5/sb1BapLWQqA9Jjg4r4Gg9m6m3rhxnc5qbt+PT
 oL+NvQQKQk/SIChQuFoyzVOoTdHaESRbmB8hCXS0T2HHu8XGkwRcdLB6OesgRejw7XHnRIQKzft
 0huiqfNB6wCJdi3dQ5ynyobV1VRV39GUJ4vNe/FZZiC6y8cSSK5RWecmei5yEIbx3uHrNze+1c7
 b3/aXBdPrXsTxYMcprZBFMblNnKKh4QvuH8FqKCuwj6uqBZibqTZJPEudNz+TZ5akCJC0DSz4uu
 WMaSK/UCnU5hIo5yoNtiK74y5WgI5+OJ7XaybgZft1F7A=
X-Received: by 2002:a05:7300:2152:b0:372:14fb:2573 with SMTP id
 5a478bee46e88-389f63ef317mr11729814eec.20.1797282942985; 
 Mon, 14 Dec 2026 13:15:42 -0800 (PST)
X-Received: by 2002:a05:7300:2152:b0:372:14fb:2573 with SMTP id
 5a478bee46e88-389f63ef317mr11729772eec.20.1797282942396; 
 Mon, 14 Dec 2026 13:15:42 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f76ad6d9sm41509139eec.15.2026.12.14.13.15.41
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 13:15:41 -0800 (PST)
Message-ID: <00fc12c6-da0f-4a2c-9403-a09378c1c657@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:15:40 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] win32: use __USE_MINGW_SETJMP_NON_SEH instead of
 overriding setjmp/longjmp
To: qemu-devel@nongnu.org
Cc: Stefan Weil <sw@weilnetz.de>, Mohamed Mediouni <mohamed@unpredictable.fr>,
 =?UTF-8?Q?Martin_Storsj=C3=B6?= <martin@martin.st>,
 Richard Henderson <richard.henderson@linaro.org>
References: <20261214205941.384193-1-pierrick.bouvier@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261214205941.384193-1-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4NCBTYWx0ZWRfX4u9FWo0FNCyQ
 iKClnbI/JIBvRk6aPF3LxDXaMZrODJ9CZvtlwhpeb8CTvMUMfSb7jdxJoKnd9D2hjq40Su6+iDS
 NcO4YAwE1X9kk6vpahucW24AuQQfeoCIJP2YN9qoBdJaKuMsx8CbNiyXcu3npPzisZjwY2Vh+Kd
 W5kmPI1N0m1BNk+VGqy93zLR6dAHWKsGkqoRuVZ20xbs+DTYDocXiehS8TS022lH6sQrbpUWPD6
 LtNQXaBkg57YptImh6ZCaMZazZMwgYukejyMqpEZV7nNkc+HpGrwRSpJNJBKDNycM+ZpnLaqLOp
 7w3qTQsqptHvv86HYZ7SzJ4wzFFknGeGTnO1asGR11aNTF09X7CN1HyUvkutJlgExy+txVyKrSf
 ypKT1MXFnFSbrPX/2c9flz9MxMeEWuNdGtRogwsBdTWTc+v2SxdVyMcw0sA4RVrTuOZjz1eWxaB
 Vlaz6t2PaJ0zuu/sGaQ==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b205c80 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=OE2fyeJ7ii6U_L-ATx0A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: 44IAy2dBuHs7iPS2omtStzuJKzsFnnbL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4NCBTYWx0ZWRfX3vYILTtd5Jte
 ME0J5mlXlqj3CRx0f/j37446Ezml84iw3kFZNQqaQKQmt9Nohrq+iBfogG6TrYlldabhr7BxPL6
 rcFGd3yjoFrek3Nn81sFdSVJ4QX8yrw=
X-Proofpoint-GUID: 44IAy2dBuHs7iPS2omtStzuJKzsFnnbL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140084
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/2026 12:59 PM, Pierrick Bouvier wrote:
> QEMU needs setjmp/longjmp that never perform SEH stack unwinding, as
> unwinding through generated code crashes. So far, os-win32.h redefined
> setjmp (and longjmp on windows-arm64, using __mingw_longjmp) by hand,
> and meson.build checked that __mingw_longjmp was available at link time.
> 
> mingw-w64 added __USE_MINGW_SETJMP_NON_SEH precisely for this use case
> (added in 2023, in v11.0.0):
> https://github.com/mingw-w64/mingw-w64/commit/ac7db0d3ff68276d932607a2d88a248572188a10
> 
> Define it in osdep.h, right before including setjmp.h, and drop our
> own definitions and the configure check.
> 
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>  include/qemu/osdep.h      | 16 ++++++++++++++--
>  include/system/os-win32.h | 30 ------------------------------
>  meson.build               | 21 ---------------------
>  3 files changed, 14 insertions(+), 53 deletions(-)
> 

This patch is for 12.0, there is already a fix upstreamed in 11.2.
This is the right approach long term.

Regards,
Pierrick

