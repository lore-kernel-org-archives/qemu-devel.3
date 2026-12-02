Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9887606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SR03uuDc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OSERPQCT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYsEN-00054x-4e; Wed, 02 Dec 2026 16:51:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYsDa-0004wB-PS
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:50:35 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYsDY-0007U3-7G
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:50:25 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2LG6tJ4132227
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 21:50:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 qBBm4mLFZF87cSqzJS7gzPFwkDmjmZ/6ehf/aSEf3Yk=; b=SR03uuDcRAqfdoGa
 oNYxFUB6ZXlf+sDQMcaCXxgjde5fk1ZX9I7a/gQagYabGGP8dm/nR3iSxFE9PYHt
 TVwnzPlBtSW7kQLUZ6LYw4oRA7DiYD/QK+QqGYTJIfETz0yGWfJHdaHLQNncfT7y
 nu52ooniCZ9j0BZB6nG70zVrShpUKjqXhbxNJT50PXPR/3lsYvRsjVT5zsbue0eD
 Sm9Fj4doKyesSpxC2Rhdq3KfHVm/lb9Xe9GxmjCJ2aawaGfMVJBndMMnCCBDu8Id
 Wlme0TviaWkOcXwZOTYWJWKMAFv7V0NKMe8AjCC+ANiFKLE3H3oNFU8flh5Zj6vC
 vNghTA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaqrt8x69-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:50:21 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b59dfe467eso3869906c88.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 13:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796248221; x=1796853021; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=qBBm4mLFZF87cSqzJS7gzPFwkDmjmZ/6ehf/aSEf3Yk=;
 b=OSERPQCTkbQ0T/KXEihuZS7p5vEU0BJUBYZ4KUW2dTO9kADUxChY71OdTGFHeTFHtU
 P5yuymvO4ed0wfYFFJjCEREP+XCLr4yKFNvYBlT57MxwGVwNtwBW1x0rSEdkrCgQ+BMH
 2IHdIyCwVewXFnBH46DEo2ZyGi38LAqX4lDoeni59vBX4fDbdy6ZgVw3tIkQodljP7WY
 Em4xitsqx43csVfchgDTzakZ/ca3eV798NoQnfpxnPYgTNuBgOxpGwwQR/eCTK4N37SQ
 /gsVNJB5p0duuRTxGKhlmLBT8PK1891NfY/hYYZ4Sy3BfEeKPApZAVU6xF8AQfXoozgB
 kTmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796248221; x=1796853021;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=qBBm4mLFZF87cSqzJS7gzPFwkDmjmZ/6ehf/aSEf3Yk=;
 b=hPWrO/jYVVvaeNV/FltSTtUJt86v8N/LtiR/G9VNaoS9tZJXrMOsJYPNvphKWAwTJ8
 7EFk38XgaB42Ry+p38jksAOS8uLAp0O5f8TrerDJfoYJW2JuEeWQtwUskTzA4Fr0MxLt
 d45HV0GEw8WQk5txhfeBZi49j821w1pMI8Moahr5e5i9EGIoNmaoJClHxWW5o87iIsax
 HgND2JEzAKCJuzFMg74Fsm983ZwBDcrlkqtKuEvA6gZS7K2b98TLnJdv9eETrqjXvCYA
 cOGsKqyAztBd0hnUQVlZIbh9FTFkogdB7ZfZlvv6pS0oJiCbAHDQzWsEq2InCzyZToOT
 7VUQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE2d2YS3NjQHfGM8gbd0TmnqsLnrDcKSwu6HWgQZb/1Vm8pycMWHLbNxg0Ctt4FWttqlRE6t6hj230i@nongnu.org
X-Gm-Message-State: APuU4Z9jfvFrmR/HmOaatJ0FZmfbcdIM9w8rS37JRefTfB0LkjzEceyJ
 IUcSD1y2gdFdX0bj7zVrrFdZ4zeUuNz9bCTL7m/yzjBP/HxDzwKlXhM+w80kik/9NY5HiRGkupn
 8iL2YRk0SQzLSjgcSGPJBiXtGBghKZeM5fJCaL5VU9NbRGs++YKa2rZEVBg==
X-Gm-Gg: AZFdTZf9mf1sC/dWaSecegsUOrlIvWY5kWU1+tuWT6JiZGTblLlhPN+aIiP//6q6+D3
 Rusvg03nJAe+M6UiLg3lolYVC9p2h79cB5cRiXDbsXlAU6hsdgQbla3Lce2xVANcC4JI2uZO8Jg
 MiD0h9i5oQHnG38Vz30fH95rEaApofp80p82yqHiE56DjSrPEC5gdDdrI0EtmcKTlf8M/aKvzdt
 38jnenv8M+SoXpbVG0A4gXSaSe+Fyc4oVJaNQ/L4un/6gQUAovGLgw3ALwgnUuAPUD/oIfi2ywJ
 66Gr2Q4XmpEPdCflCZSunwHVyQPHJH4OHUXc/g3E+gImL2crRMaERz3uKaYxccyL5Ap4uJlLABy
 PaYkKctrWhPbMKCfYTWGTs18CePm3CUNuGZuz0Y7jE0rxrwC3usO5pdSncFoG/+oGQPXnYH8Hcr
 zz0JZAaSbiIADP4pbTPJZeKI32f8YOLaSbTQmEMk/j4Q==
X-Received: by 2002:a05:7023:e41:10b0:1b5:43f6:74ee with SMTP id
 a92af1059eb24-1b5567c1250mr36716253c88.1.1796248220457; 
 Wed, 02 Dec 2026 13:50:20 -0800 (PST)
X-Received: by 2002:a05:7023:e41:10b0:1b5:43f6:74ee with SMTP id
 a92af1059eb24-1b5567c1250mr36716234c88.1.1796248219692; 
 Wed, 02 Dec 2026 13:50:19 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b556840494sm95515389c88.12.2026.12.02.13.50.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 13:50:19 -0800 (PST)
Message-ID: <a56f37fc-4076-4894-9eb9-0405a7ad1503@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:50:18 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 2/6] pc-bios: add prebuilt minivm binaries
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
References: <20261201214715.3042464-1-brian.cain@oss.qualcomm.com>
 <20261201214715.3042464-3-brian.cain@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261201214715.3042464-3-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: bGTTHk04hjWrFupTyGVCauytBuF3NQaH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NiBTYWx0ZWRfX4SNioaNlPY8N
 4/ni5vnfkSlsRksemkd0Li5CX8Bd59ittgVyobmO7J/3zXpk3RNGQMCSpWsNdHG9ZYMgz/NG49Z
 EDefrdNl8oJFKPBIQhmKUUrqAja3zYM=
X-Proofpoint-ORIG-GUID: bGTTHk04hjWrFupTyGVCauytBuF3NQaH
X-Authority-Analysis: v=2.4 cv=B54sQ+tM c=1 sm=1 tr=0 ts=6b10929d cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=XdsFNjKKuBSDio4JKYgA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NiBTYWx0ZWRfXw7Q79TADAFaB
 Li2H5XHG+Dn/dcJrXib1VtJGyQ1MmA4Vwdx+p52MmXGWKVsYAdHkLbIswj6AZ3KThEaO1bM7IP4
 kXX8h/UnSBLwlMzVUmFDjkqv+yZjwY1J3lB+MZpPPPRAmYzwvUuZlyYuwQuCaaAAmZeplDCNQDt
 P3o12e1W0Gf+lsLwY2hjJ+DPaAqBPy9/Y47Lh0lW8PiGgzgw+CEoHBNkTEPjfh0X8xXnr6e5oRG
 DrnI5WMfGZbt0eajrh2jSgcVVkA+4c19Sid4mJ/3QzPf7QKJsD4eKw/02hRfJbtXwvMraqxqte1
 DcYagbHsfOv5Qh+3x3EzQpoTrx9DQAtzObFrcRDWmFJQbsg5ccHzqvBplqIHTfAnK347hIidV7p
 XvxKT8hlSpTcINpcstba7x/yLmquClFTCmscVqjWsEUwmNssPRdmRn2CzKkujxMPpj0LArxkbt5
 0ADmJN+/PrNyDLvSFxw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020086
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/2026 1:47 PM, Brian Cain wrote:
> Binary only, so the code changes can be reviewed separately.
> 
> Built from hexagonMVM v0.6.2
> 
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>  pc-bios/hexagon_minivm_qcs6490_cdsp  | Bin 0 -> 137412 bytes
>  pc-bios/hexagon_minivm_sa8775p_cdsp  | Bin 0 -> 137412 bytes
>  pc-bios/hexagon_minivm_sa8797p_nsp0  | Bin 0 -> 137412 bytes
>  pc-bios/hexagon_minivm_sc8480xp_nsp0 | Bin 0 -> 137412 bytes
>  pc-bios/hexagon_minivm_sim           | Bin 0 -> 137412 bytes
>  pc-bios/hexagon_minivm_sm8975_nsp    | Bin 0 -> 137412 bytes
>  6 files changed, 0 insertions(+), 0 deletions(-)
>  create mode 100644 pc-bios/hexagon_minivm_qcs6490_cdsp
>  create mode 100644 pc-bios/hexagon_minivm_sa8775p_cdsp
>  create mode 100644 pc-bios/hexagon_minivm_sa8797p_nsp0
>  create mode 100644 pc-bios/hexagon_minivm_sc8480xp_nsp0
>  create mode 100644 pc-bios/hexagon_minivm_sim
>  create mode 100644 pc-bios/hexagon_minivm_sm8975_nsp
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

