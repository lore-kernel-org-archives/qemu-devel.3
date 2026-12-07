Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F7DA606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=brD4G/WZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IJQdlwBR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaWbB-00088u-R8; Mon, 07 Dec 2026 06:09:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWb3-00080P-7N
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 06:09:29 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWb0-0000Ez-Od
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 06:09:28 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7APpoC069097
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 11:09:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 h2QE4+ysiIwPFJcVoKn+HvscJFTx3zY7J0lQZGuhM7M=; b=brD4G/WZhPZqWROX
 CR5qPTw57DF4etndB6Bh1ydURKP/b9INEQ3gByiDF9+QPDUy+P9U9zXOpXG37oUQ
 ih1EckVh9ibaMYKM/VnPrbR31QrWG5Wozg4DQfdN1OJ7tpyn+eie+iRK+I4N4wQI
 Wbqs9p9ZQ6WKMGSg0U/qGWwMh3Z4sl2v/Kd+jeLvomZgRv9dcZNEmtGlamiWAjHD
 IFVDB1TKYE8vzkJ1NytQRVNVkWY3MT7x1K7lDiUBuXzEuDcPzLvH4nb52pEG9vKy
 v3AIrGystIDT+kR/v2/6O/oJJ8X4D22DWSHZvQfhI4MFHFlZfDBTGhBUVqncdr3y
 gM0H0Q==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com
 [209.85.222.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8gg42-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 11:09:24 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id
 a1e0cc1a2514c-99077a0be0bso572942241.2
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 03:09:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796641763; x=1797246563; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=h2QE4+ysiIwPFJcVoKn+HvscJFTx3zY7J0lQZGuhM7M=;
 b=IJQdlwBRc5xENjwjQdnncSHrQwTOUzYttHRBmttTWf8kvDio+g5fB9XzNYJCRBYg8i
 vQVGWBLqzZMV8dUjCqsfhriqJkqnT6yMlUso9ztn7MWS9Nrm9aaEsaTFY0VizsoYp7fr
 1kEHDIMpx2junI7MG2xrMWNaLVb/5BudvTtBKgc7j3sAmzkseUTdPrswP3OeoWLiDabO
 XWkZaX2o20O9A0F3Fi/yhqkMI43cxJUj1a/S6XdZKZbTjst3pZG8sdL1DgEiAPTp3N3A
 Qt0UppAvfiJ7mKUWSRoSF7xoOaFUXvIJ3lOvbkvZ8lkiE/XnPMsv9PyOmy6AD6zTdrC+
 Yfeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796641763; x=1797246563;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h2QE4+ysiIwPFJcVoKn+HvscJFTx3zY7J0lQZGuhM7M=;
 b=sxp+LM4Vha0OLjQG3nvijrsli/zG0897zzwiV/XH/Lqg1pMIPxCI+L6AEPbl+DSu8b
 BuNYVdTkDrQ6Y73M62vvJmLwT+Wwm67ooRP8P1VEodkI2/JYrM2AIqSm0YVx7HRXMHoo
 9FXNsP3UfUYOnHCGDii4WEPlJG0g6TAFAXDRxjY+lMTlDcpucolFT27VOZwxl27bcso7
 tKo3zrGHx+ur6JmF9dxyUWMMsxWBxIk4HauI0Hy3trDYNnSFj5X02BL32sPctYU+eeOa
 nKKG7948PyUFMep/1FpRc2bZQDCCnK4paqZS2iEoHgCTaU6JGIUMVZ5WE9prtE/8dyWW
 4O6A==
X-Forwarded-Encrypted: i=1;
 AL+hErEov9MbpfMZWS2+7N2MjT8H+eyA/VP9+U6XstCTREA9JGSG5GpKNtesmPBuSpYKUP7w4GY181BejeJO@nongnu.org
X-Gm-Message-State: AB4q+uGKmM9vKAMhj+SywcSNIwGAx+zMQxO5Fi1LdYG1hmdmVCV9XKEY
 Fq48EXROWpZ65GnJ0cwEckykJ+KpXwEa+DU2qRBot39OMYRpFM9WdoxsVG5nFPqEiVAb3uQHykU
 a8fZqi7mG+5GXm23G5+EiWMzbLNAKiaKWDCxoK9M2xMkXVgxsPjRdSu/YXw==
X-Gm-Gg: AZFdTZcgichvznU8Ka2esJ1Ka4zfCDJVf+wS8ovAoQP6jvCCLDphOfvBhMTaKjzW6Kd
 VTZunJl3ofWCbmPuWah1mg2OKbswxp3TXkwHQUQ5XNGDfkWxlpcX6lAFFr1dJGZM/+n+K9QJEW3
 /TwT0FsUJb5oAjoAewe2WT7RhaSpVSKD1N7w1ybYfOEvLnWlauki0/5Oh8pKD0vhHmdhrY0dY53
 fEx+f9wF9PlGxiAOA1O22MW2f+W1xen1s0ZEFebsMt3QrxhA1Av9knMStvcEhY1XBRB/JjqKvVc
 90ThPq4GJHsuSnZ8TNZu+jr0i4GhCoNsZ8EE+fbrsRfHjvhyuzV8cSTJsXAKqzQA3V/RM1TgZsr
 FJinNqZPwszqYT6LTnRJTiD7xqEJcjuP0h1FwCOVhX/cDjnlB7LVN1Y9fzWJ7oLkkoaA069Oj3c
 K6Fm1l7w==
X-Received: by 2002:a05:6102:442b:b0:7cc:32ce:4c51 with SMTP id
 ada2fe7eead31-7daec71f0c6mr7759056137.8.1796641762986; 
 Mon, 07 Dec 2026 03:09:22 -0800 (PST)
X-Received: by 2002:a05:6102:442b:b0:7cc:32ce:4c51 with SMTP id
 ada2fe7eead31-7daec71f0c6mr7759022137.8.1796641762560; 
 Mon, 07 Dec 2026 03:09:22 -0800 (PST)
Received: from [192.168.69.201] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b07dsm22956707f8f.30.2026.12.07.03.09.21
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 03:09:21 -0800 (PST)
Message-ID: <5c879cc0-5c2d-49be-96c5-a7d81f640e91@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:09:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/mips: Clamp negative Loongson PACKUSHB inputs to
 zero
Content-Language: en-US
To: fxlin0261 <fxlin0261@gmail.com>, qemu-devel@nongnu.org
Cc: aurelien@aurel32.net, jiaxun.yang@flygoat.com, arikalo@gmail.com,
 qemu-stable@nongnu.org
References: <20261205150306.194227-1-fxlin0261@gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261205150306.194227-1-fxlin0261@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNCBTYWx0ZWRfXxUGd1U5+mkr/
 Gynza4VMG1CpDUVgfZCMfo4gWc8VlcT5PUoc8af/x0RRG7gvE7IqBUSFIIAYNxVOKUQSUf47tgZ
 yv/8bD6yC8V/yOhVV7dtVeJVs74UnA0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNCBTYWx0ZWRfX5awXt3nxieNd
 qp91Lu8ZqRuREaDzQx00Y+t36zh4e/TjFX4a4zzoDkAt1RFMOo5Wywbyv0xVXj8imAbNSdvhR3E
 OmPhL4J7s4KUyDswx65NhckPwTkPOYHWeXhMFF+3IqHoL5vmc9sY+XPiHBL1IIUZT7M78y6tDOu
 FhjXxkvEDTMNwCzy1cR1NxpwCDCE6PQ2xEuRu/kVC8qQOSR2Y6g2tyMIrbbt2rpIfc0BPNMWxTf
 sdhkW6ixvlKeqQrTFf277JxebtLlyu+HKd7pi14DaVs66CmQZJaD2Ag6gMTyEzj6oUjyigQrKOv
 rddvP5SeEK9kfuMgChLtk5wfVm3TYUqpOtOOFVeJz/eGt2++s28w0Pw9rwQ4gPLBCQoeDj5es4p
 +JNiQ2LxMgSsHwwm/Hk8ULRNeBysdCbAMuils+1x4ravpvzOJRBbsWnGkai0LV28jlTRVoK0AHp
 fMjK/WzZWss/MJ2f6gw==
X-Proofpoint-GUID: Fr6Id6g4HBiGyWNPkBKEVR2rYhiWIFHb
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b1693e4 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=41SARYRrUCXZVomeezEA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: Fr6Id6g4HBiGyWNPkBKEVR2rYhiWIFHb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070034
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

Hi,

On 5/12/26 16:03, fxlin0261 wrote:
> Loongson PACKUSHB packs signed 16-bit values into unsigned bytes.
> The helper clamps values above 255 but leaves negative values unchanged
> before taking the low eight bits. As a result, -1 produces 255 when it
> should produce 0.

Indeed, this is in Loongson 2F user guide: section C.6 "PACKUSHB - pack 
with unsigned saturation", p. 164 of 201).

> Clamp each halfword to the range 0 to 255 before packing it. Add a TCG
> regression test with negative values in both source registers so that
> it catches the bug in either half of the packed result.
> 
> Fixes: bd277fa1966b ("target-mips: Implement Loongson Multimedia Instructions")
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5083
> AI-used-for: code, tests
> Signed-off-by: fxlin0261 <fxlin0261@gmail.com>
> ---
>   target/mips/tcg/lmmi_helper.c        |  6 ++----
>   tests/tcg/mips64/meson.build         |  4 ++++
>   tests/tcg/mips64/test_mmi_packushb.c | 31 ++++++++++++++++++++++++++++
>   3 files changed, 37 insertions(+), 4 deletions(-)
>   create mode 100644 tests/tcg/mips64/test_mmi_packushb.c
> 
> diff --git a/target/mips/tcg/lmmi_helper.c b/target/mips/tcg/lmmi_helper.c
> index acda1b69be..a2f3b50d99 100644
> --- a/target/mips/tcg/lmmi_helper.c
> +++ b/target/mips/tcg/lmmi_helper.c
> @@ -307,13 +307,11 @@ uint64_t HELPER(packushb)(uint64_t fs, uint64_t ft)
>   
>       for (i = 0; i < 4; ++i) {
>           int16_t tmp = fs >> (i * 16);
> -        tmp = SATUB(tmp);
> -        fd |= (uint64_t)(tmp & 0xff) << (i * 8);
> +        fd |= (uint64_t)MIN(MAX(tmp, 0), UINT8_MAX) << (i * 8);
>       }
>       for (i = 0; i < 4; ++i) {
>           int16_t tmp = ft >> (i * 16);
> -        tmp = SATUB(tmp);
> -        fd |= (uint64_t)(tmp & 0xff) << (i * 8 + 32);
> +        fd |= (uint64_t)MIN(MAX(tmp, 0), UINT8_MAX) << (i * 8 + 32);
>       }

This is correct, so:
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

But hart do read. I'd / I will rewrite it introducing a self
descriptive sat_s16_to_u8() helper as:

static inline uint8_t sat_s16_to_u8(int16_t x)
{
     return x < 0 ? 0 : x > 0xff ? 0xff : x;
}

uint64_t HELPER(packushb)(uint64_t fs, uint64_t ft)
{
     uint64_t fd = 0;

     for (unsigned int i = 0; i < 4; ++i) {
         fd |= (uint64_t)sat_s16_to_u8(fs >> (i * 16)) << (i * 8);
         fd |= (uint64_t)sat_s16_to_u8(ft >> (i * 16)) << (i * 8 + 32);
     }
     return fd;
}

Thanks,

Phil.

