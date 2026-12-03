Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C868606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fd5zWYLt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jkY/BfnE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZAKX-0007oa-61; Thu, 03 Dec 2026 12:10:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xZAKB-0007iR-CG
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:10:30 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xZAK9-0003DL-Hn
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:10:27 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3FmQUm4074260
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 17:10:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 7w0nOX35JqWe6YsQs8VSg2VsL90vSCULD/O4VXXIzLM=; b=Fd5zWYLtioLJhr5P
 DiZrkiQGcl6tA/r88ioGhWx9XNJ0u6OI5LreJJPypqNG3UT3TYN0WPh1hhWqk0h2
 EL3K1EiaVuumGrvucNaNWpOWWDPusApxV06VWxcKXNQ+g6zu18fUOxsVZvaBl2Vb
 V5YxfDZtouo2wsND+T9izheh2FEx/uotop31iZeBV3d1BpaRM43HRtU0lQ04xAa4
 Ejaqwhr1EKoKv7cDNd6sDpOuLPFL13jZTfqpvCyWk1qZ0XbfQTn5scleFWSOEDO6
 K8NIo0OlKuTmVXXNGoK+foxhJBMVFat2DSUNy2YqvxayF0wu/pvx5qQQjrsvrbNe
 O3J+lA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y7b23k-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 17:10:24 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-386a65fca25so14562027eec.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 09:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796317824; x=1796922624; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7w0nOX35JqWe6YsQs8VSg2VsL90vSCULD/O4VXXIzLM=;
 b=jkY/BfnEEboE1AmK61iBiVvx1C/4DPBzbxx7k2hYRRXpMG0Ds/yBSAKhoWgZQ4qWIo
 xgzJ9nI3XWwV8xY87e//7h18C2Q6092tmxz3F1HzoB/o9NUKxIMDjgeRSXqCr0/Bzwyn
 U6ZEJRvQtmpLHKAgcZKyx3jh55NCr8giJl5uZK0mSrT30VyxCLj0TF4yQEJom2V9bOax
 2Zbx3C+q4A3yzdfM+y9wOf5zGanjGuOe0ghJZs7bl7OGrZQIYPbctQSHth3L7/tTqkkF
 9FG9isbnilVUWAgkRvqT2C/fAPX+Xpn1XGIbq7UMYFm15t7dfIwKZAWhgvHyWN/hYxO3
 dSoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796317824; x=1796922624;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7w0nOX35JqWe6YsQs8VSg2VsL90vSCULD/O4VXXIzLM=;
 b=1K7tDv96Lg86oBW0jlQA68FZ4+sqVlS1WHIHhP1UKegK3Yy/bsXc4rQS7m8gEhF+nf
 /5TbaJmqutgiC+KqU97N+uV4pzZikeMomfA20yYLucAgKaFSE1QcqR+KpMa9/B36XkrX
 +4suRet7FScLndD7S8aWPtc7YP40DguihHRXq0OGmJpKBgSe1RYzralh/5QKAgfFwadZ
 1JlykKWzrJAOEsiHa6pMblGtCJoxa6V1oraER6LiBnwgy5rjGZwEA223ktgBRKHtIlfh
 jeKmVJaIAEfxeWxGNBmRy49AEdLFet/NsKdY+QQ8AJrCCOnpQjEKGTxuAnnhv3qwIBia
 RYJw==
X-Gm-Message-State: APuU4Z9eb472+opf2mAyy8Ejd4FwNwMzTw5+feFBV70S5D5yQNILpR4A
 VutVeoEgzFBidzRSI2UEJftJXjUKiZOB8uAOoIXLn1r7xBFopaH++qtVWKd5MG+yrFFdKEU3hvp
 aAfETZaT9pRqWhQkiiieLgNEYB/RX1RMyih5N4Gwa0NCuQA31nEb1PcnajvssT+HMBA==
X-Gm-Gg: AZFdTZf4Jyu/bsI8zoagWa57Odm8JIGknehG6jjRQd+UJBhAahCZswOjdK86mNQRys6
 y6AADMOh3CxemrKvwAJ2yvRxVG4Fo80YrFx2eKwnRFz9yTN2t8Rm67jviUtVqrIP1wQu6GmHJFw
 4HQoaIKEb4C3Ytkrf7IzxejZei6kuE0F8Bp+DjhUNV0DPrTwRp66avvCH4LC5jTxTPnxm0QI1zE
 fvUQrXBzsda4Bek6DBjLTTTx4+AtDjZVoJpgrzRHkgTiECW2/sOvpC6kmR2qpUzcElnAWUZDy9y
 zGirkMkV/Mxe8m+RCdHXIl1USEXlP+zSNtjf6Q3Zu5CiYbSrv+2ZFrJGdP1mgKQJAGZJhYaUF2I
 UlsLbmZIze9qyVcUCVtPS6JX8LoYAfBUaWbzH0pKO9xGUunTGE7WUPOTvnoFVLRU218K6ZhK2kg
 xbF4GeZPlj/60t82eOJEjy8JQJfht6Jh4+2bEuiO1JAQ==
X-Received: by 2002:a05:7301:259a:b0:36e:800a:71fe with SMTP id
 5a478bee46e88-3856c4b844cmr43177109eec.1.1796317823295; 
 Thu, 03 Dec 2026 09:10:23 -0800 (PST)
X-Received: by 2002:a05:7301:259a:b0:36e:800a:71fe with SMTP id
 5a478bee46e88-3856c4b844cmr43177085eec.1.1796317822465; 
 Thu, 03 Dec 2026 09:10:22 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385666e99fdsm149272824eec.5.2026.12.03.09.10.21
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 09:10:21 -0800 (PST)
Message-ID: <9fa30546-ecd9-47da-b34a-7f4f027bf9e8@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 09:10:20 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] meson.build: windows-arm64 build fix, use _setjmpex
 instead of (removed) __mingw_setjmp
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Stefan Weil <sw@weilnetz.de>, =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?=
 <marcandre.lureau@redhat.com>
References: <20261130221153.1182504-1-pierrick.bouvier@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261130221153.1182504-1-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2OCBTYWx0ZWRfX6/+xOrkABpzP
 88fTRBJsRRD3Vh5qe2Y+JouJeyJ50LPSNS7pJXFPhwp1U7w9jfVGG8fHC/krtKhY7FIC1loSmbc
 449M6sI9dHlrGweSNiHR9LnWEoHL15o7Zt5lj/EAURJCqahm3SJ0OQIByJ6BswYv64iDHOWCpk2
 UEULcL/MSdCw8TLqlp4boxtwhO5ylBPtBOoaxDaBulgxdfLeD6MVRNHWKvGMz6/2zy31UPy0pch
 pWaOuowcU9MhtSy9sY8lbxfXzb4i+txhac7e4tRB7/mVq0Egt/pvMIoBv+SORpgvOIEE2XWTOeD
 sSkQ6AOR98pkS2cKRj5O704QQz87O4P+gDRlcW6981xllUIoSvdK06i9NhGWkAWenHy1eFM8Jck
 v7O3s9Fn4GT0b2rHiQj/UMcrJHNPAmG03Jk1A/JekhLa15Km0urYZTZC5PUtOBJgQq9Hjy1UC/T
 aRcdXpLk4bE4tmb64jg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2OCBTYWx0ZWRfXwnOeczUcKppV
 +stqtOddVNB8uSH8lRPO5C11lBZzSVaIuMOJoeetPLbV34lafxZwmeOReIWt6zibxExx/rxx0TQ
 FokEI+vLpGBPcLA973I0m+zGVSJb6ZQ=
X-Proofpoint-ORIG-GUID: _Nn9Ps0jCHoAVfvlMbRLIlGaPi0ZWrhf
X-Proofpoint-GUID: _Nn9Ps0jCHoAVfvlMbRLIlGaPi0ZWrhf
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b11a280 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=4g8vOQ240sxCKNJv9IMA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030068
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/2026 2:11 PM, Pierrick Bouvier wrote:
> mingw-w64 removed __mingw_setjmp for aarch64, as its usage was
> replaced by _setjmpex, which has the same functionality:
> https://github.com/mingw-w64/mingw-w64/commit/326b51ef75c4dde099edb063a573b7d114a93af1
> 
> This change reached MSYS2 with toolchain update a few days ago,
> mingw-w64-clang-aarch64-crt14.0.0.r757.g7dceb7d77, and configure now
> fails on windows-arm64:
> 
>   ld.lld: error: undefined symbol: __mingw_setjmp
>   ../meson.build:3226:4: ERROR: Problem encountered: mingw must provide
>   setjmp/longjmp for windows-arm64
> 
> _setjmpex is provided by the Windows CRT, so this works with
> both older and newer mingw-w64 versions.
> 
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>  include/system/os-win32.h | 14 ++++++++------
>  meson.build               |  6 +++---
>  2 files changed, 11 insertions(+), 9 deletions(-)
> 

This was merged into master (fbb87b0d358a3e8ab11d59bcdf80ac34c97f6e3e).

Regards,
Pierrick

