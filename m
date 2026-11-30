Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2525A606A688
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LA9D+t4O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rch98KmB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY3zb-0005lB-S1; Mon, 30 Nov 2026 11:12:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY3yx-0005K7-Qr
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 11:12:02 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY3yq-0006hE-Gn
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 11:11:58 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUG8MJx1251283
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 16:11:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 HRGr+1mmsOP0LIpG5enXYiBgeVb1bDnUrLvmNeeol5s=; b=LA9D+t4Ov3Exz/ZU
 NK0+Y0h5mAfQFzlTmmk/BVtceGJRRx4grO7PZ4V/3LeZCxWxPWzdcyUVER/c56/F
 s5MQQjUbKBZqLKMIEz9GKwEly2WsZvJHbP383CDtqlkoLHRIaHPPWKQClOKnUzWy
 +yW4iXCyC5MK1qMMDiX/pY10tiE6lWg65gKnFp/jPax5nbNU6tytVaJ7Rt0IbXaq
 eY9av7DNhvwbCJZINhrCcb4ff33Kk5pwMC4dUOvB4WtbjN+pkMMAMb1AqhicaPKC
 cfF2JP2OpGlqv06D90gpV6kpzIAFk3+/usUiJ3yITFUgGqoZrwP9EArKlI1pA6QX
 kwUeEw==
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com
 [209.85.160.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3g0gy-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 16:11:49 +0000 (GMT)
Received: by mail-oa1-f72.google.com with SMTP id
 586e51a60fabf-45a07949855so10773189fac.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 08:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796055109; x=1796659909; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HRGr+1mmsOP0LIpG5enXYiBgeVb1bDnUrLvmNeeol5s=;
 b=Rch98KmBD+vsb+NmfxB52wxn4jzM1vUaPBpXb4CUBFTMBathLPFA3u2uhMpsTqZh7b
 W9OYPbtt9+2R/kzPwUt/yTljF/pwHmcGvgxZfDNUydfhWn1QsiWX76BeWjFIpFwJSWst
 +Hy5k83uSpJL/sX/g2usUS2fOqS0kKoPK10DRKx7SeVRNwVg+D0dr/3HcBu6BE/oWZLl
 zBSKXM8DvZbGJsPTCHUgsRICdy4TvJOkmcAlOkU592M/dFPzJzzAbdyZcyjUetL+v4aA
 4CDQJhJMzQ5h3xw+e9V77enM1W2BxDCMx6YPC06Xfa9VQg1ImEqRGUOkLE2+efBfQ25t
 DnUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796055109; x=1796659909;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HRGr+1mmsOP0LIpG5enXYiBgeVb1bDnUrLvmNeeol5s=;
 b=fhFEpXg4kxiHigR2TD8Nbi+8EgHWOuBAD5BFP9WrQXET4gdiCAVAKHjLlsINZza37C
 BBPr1/nMWohQJIufJvBtlwUPUUeSmeyWF/yuJZUEfAxU3Kp9x+RWWz2TiSPFh0yVj+Ns
 XaVn/t2OmjWRWhR/U6n3wJHi/REwnYY2u0m41lQi0TJEx9q2u7BqNBkkWgnDk7vn36+h
 lunIh2++oWWOyV7nmrY3a+gXg+Lr1RbGN1q+BEZH2QjQs5qy+hE7T25vusV2r3o8hUU7
 FiIEwrLegjyWVd+uXXY4nftlPOkiIOPP8bnTEf8mQ4Aw1Cas6iBNaAE0wRQ6RXWBLRv1
 wAXQ==
X-Gm-Message-State: APuU4Z+O1N7Hacorp3u+4+vaYeJr161wsI50iCWAUtgWEjmV2H0IQcl9
 E+Erwcgs4atzv9vYmrVq25WoneUDunP1EP4IQI4L94Q75EK/Ur+tZyoytxv1AYKMfyTlmPlNd47
 MZ+lEODtXwg5AOAsIoQTuRoaB6Ws0bjhAM4YzNxoNhfxgtYKykzFFJYl3A63H/EUs+A==
X-Gm-Gg: AZFdTZexvVNxqyleFdS2NonkkuIXIyT+9VsKlazmfx8VApDAgIf8hxFS453CMraIjUQ
 bDzgJk1avMRZcA8lTJJD26Abhg+ilTM8kPvq81kPs3I+0Y6vVM+nX+GqQ/PQJwTFRnh3DcWvWXA
 7bfnOAiA8Y1XJFZ7CCWDZG/bk0DkaKfUeTP7GcmTAxId0TyZbB6/ZK3kv3cUB8vA7/4OVOvvUJw
 bdUZOtaaEEdK39uZfhczM+h/Tk89xD0ITehEXuIYHu5qDmi2FyB/29MVVX2D0EESA6WdPvskUrJ
 mazGf1kk7sMbQPYWk0IYuOdCNX0h4I9ajg1toqHqE0A4k2fohCsGV8gp5RJOYm+sl9KGMYsxgS/
 /6piDfr+Tm3mVOoMPIWzJITvuzd0jy5qvU1GMQTR6Jkx9pLbQ31ZKF2qK8P42zNAe/BRGe7TPYZ
 cooDwC8vyQl4p7J4msURjZlgKflFt6Ty8=
X-Received: by 2002:a05:6820:628:b0:71a:f035:824d with SMTP id
 006d021491bc7-71b7a55f4damr17094392eaf.37.1796055108765; 
 Mon, 30 Nov 2026 08:11:48 -0800 (PST)
X-Received: by 2002:a05:6820:628:b0:71a:f035:824d with SMTP id
 006d021491bc7-71b7a55f4damr17094319eaf.37.1796055108087; 
 Mon, 30 Nov 2026 08:11:48 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b205443sm69135322f8f.39.2026.11.30.08.11.46
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 08:11:47 -0800 (PST)
Message-ID: <00592953-c5d8-4efe-92ab-7f7bb5bc0cf8@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:11:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 05/17] hw/ppc/vof: Replace deprecated sprintf() with
 snprintf()
Content-Language: en-US
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, qemu-arm@nongnu.org, qemu-ppc@nongnu.org,
 Alexey Kardashevskiy <aik@ozlabs.ru>
References: <20261105125203.40320-1-philmd@oss.qualcomm.com>
 <20261105125203.40320-6-philmd@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261105125203.40320-6-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: OoCpDl-G0zbOL6PMrTzuwI_C2hu2eM1E
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfXw+gFwin7IENN
 yBam6Q1RClnLL8b68efWmF6AwzpsZ/vUX/ChX+IaJH/h8J7faYhknYzqbfbPS3XUKRWTkibFAJe
 j2Tqh0QyHn+ZsUf9Am9JMpZsxq4Eb7TCM7qdjIq/Pltoi9AK/z8LfetoSlzTBjMpAPE3DIqLJ0f
 7HrGP2zzVeQo6igrHwo+pqd6hILr9NEjvEwon9kKZDZr5653wYDsLeQBRnlOM1rjTFhG1b3KamE
 jJCIsM8mUu59HDwiMFqX7Sz8mDb3RBI92Vs0T2axmqphDJoo5YblZ5d2Y4FEO96kbO4clbYiKG7
 ZGpp2SYOEwoXshKbwIYqI6yrCDFj8ReX1bGC3+xOypc2PYxPK3/+lz4sqC84luHbBb8wjnMpbxC
 x+d7uGag1hxOcjr2nKQth0p4rMvrvqmYc1Vt8s6CTpkVITAY9kJZkF0xsZss/hYySLN+5eQsSEC
 u5via0zOMvuSmekVMtA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX6FRbLoXjlYIm
 DnBQsTkpecFzKoqHrm1QCLzAjE3zGp/HR/xSE1SRfS8A+O1uoS7rlLF9/6H2Z3Pp2a8Svin2LJ/
 CLDxH0z9ag16adl09QsedjcUeky8iiE=
X-Proofpoint-GUID: OoCpDl-G0zbOL6PMrTzuwI_C2hu2eM1E
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0da045 cx=c_pps
 a=Z3eh007fzM5o9awBa1HkYQ==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=R-6oIgqtTm9mYedTzdsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=eBU8X_Hb5SQ8N-bgNfv4:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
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
>    ../hw/ppc/vof.c:104:14: warning: 'sprintf' is deprecated [-Wdeprecated-declarations]
> 
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---
>   hw/ppc/vof.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/hw/ppc/vof.c b/hw/ppc/vof.c
> index 873e967f1e4d..ef89b71f7336 100644
> --- a/hw/ppc/vof.c
> +++ b/hw/ppc/vof.c
> @@ -101,7 +101,7 @@ static void prop_format(char *tval, int tlen, const void *prop, int len)
>               strcat(t, " ");
>               ++t;
>           }
> -        t += sprintf(t, "%02X", *c & 0xFF);
> +        t += snprintf(t, tval + tlen - t, "%02X", *c & 0xFF);
>       }
>   }
>   

ping?

