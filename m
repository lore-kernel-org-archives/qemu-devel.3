Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D20E606A337
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U+UNp/lG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XCCk9k+O
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdMiG-0002Zr-2x; Tue, 15 Dec 2026 02:12:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdMiE-0002YN-0Y
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 02:12:38 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdMiB-0001lJ-MX
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 02:12:37 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3FxIT2170010
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 07:12:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 hcBJQcVdlwCHnu7FkTTOtitkAdWBSxG0eMxglK4lzhk=; b=U+UNp/lGSMQ5gdWo
 rZdA5sepT97MmkYZjqxyzNyScViCv5yZo7EcPbeXvVuvnDTrm6JFsMZ0jTKzBmFd
 godMXc9umtbB97o8PpQi+5dcQ2/JGjlphdtJ1sswlKuyFpfwNGOP6jFu7yNieI7a
 odYcoHtqUIwb9+yKdtgQA3FILdrzCaSodkJT/qv4MqQyhf0Kj1BlgeeZCHOVvQw1
 qNw7P69rN5oQWeTS9w+NVyaxWZykN4GGzNj6NnFyOoCFIdQ42YMhXmejK32rr3m+
 3zxD2fqAvMaP8H/d//jgrIIS1l9Ne8Sw4wrUnKQWw72BMx2TUC5nDFzBj0nt/09K
 rqyVOQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja8xsw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 07:12:32 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-5363b06bcb2so6519651cf.2
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 23:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797318751; x=1797923551; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=hcBJQcVdlwCHnu7FkTTOtitkAdWBSxG0eMxglK4lzhk=;
 b=XCCk9k+O/r83WD+eWD+Q0MPyXpkSyPrEnX/ppLGcrI6Xc96/IWRZbEOHMQurQDZ1gI
 4TL/76LX+AVQWAvks+lJtXeamFFrn0IPn4y45EDy+qlOanq7N+qcy+nE7lLXa/1Bvukf
 HFTH/qqH8ofvVH6ZQPk9FPIphk2RFyQQhyNRqk+s6u+iDFP6XcdllhHGoA4r2hDb3+k5
 W9iMBJsnBNSz6ZvRcjnojOdexiOBS0usRfS3gG8tMn7HlCheRZUosysrKm4IbWplUVIq
 0EkqhvM6eW5RAFCIKGMjnlu5UJLxHc0NOlnLqx9K6c3gmdzWxobD5ypu2Y53o8QglH0w
 TwEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797318751; x=1797923551;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hcBJQcVdlwCHnu7FkTTOtitkAdWBSxG0eMxglK4lzhk=;
 b=tYTGRlGRff2aOYEdIGu8rNc3Z4zTVwC9JlxBJbNg5Pac7a1aXnhCAZjRFj16xVpYRi
 lnOOHPm6FMZPLsolUumMapLxDQk5g9JzgRQfzKXrb5kBo3cB4o0VF9zY9KXc7OmBGbic
 6IvOu6kaXkk291kfcZo4JuhwxAq8iKpe1ybLuWe9gdUgf4qlcTVqNe2uJ6qTqpUaXYew
 loI7HyCAhCIemIqqhaa3qiWlmmkwSkBx3jSXGXrWj+SEfos5B5Hz6ApWcAxN5Nvn4xAw
 Kd4cNQwnVTFDjMTMqF0Ds89stJqBYxEf57AI7nFaZtXbyjuSdnhS6I2gpfw1MocoBvR4
 Nk8Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEb6IKTF4X+4rtFLtjH6LlTB7bRWbSayozSyT51c9XdgPtesVDERYbFyuYD3GbfXWIIwLzBzMiD8ruc@nongnu.org
X-Gm-Message-State: APuU4Z+eavmigyfyu/rap9uiSUzw6M8i6jhTrcdSghSdV7iLATNXdsi5
 0fqG0FATHD4o1ooDwsN1FzlwRVkTDkaOp4iGnZZah938Cik4nJVU5zA5K0Ou4XXeyCAJqWjEf8o
 82xUUZXryzWNYkkcFs/Vqprg77+Kjn/3dd0h883nVJB2KHWjZTYuM4ux6YA==
X-Gm-Gg: AZFdTZfMPxZxLXEhDACs6MPIzMa8RWNbX0AGud9kG8Dkoy2DNU4Sho+DWXlq0XWHvpD
 +Z7BAIK/luEgUKZkEc5XDNMZPCLXP4RbINBlgNBCEGuLmp9LKngydxLrHvkW3rqUaOlDJnlcdTA
 gHqc8h+KykXdfq5a1LlzGNoaZ+fZeo/Va2X17sG57cChHJN18d/UuOFX+bXnjNw/bDouDIwgmTr
 3ZaI+wKIGFmdXFvfvAbET3uEqLcunEZyDIob7tohMvFW9iPuEIcv2TSfg3a2iKr4KFfqH1lda5d
 JQsejW0FPhE1HDEDFCIReWGD12LP1aSrlSQ12zupf9jmuDSlUgnHnTDSvxa1y/RUkLsUIH7cRQR
 m7Mdx4s1YQGeDzwGNhe3wBUnoveidnwY5xR7ilY5r5+mgM01kcFVg9S1XbhOaCA+CPCL1rvNPMa
 sSyL1cdt1vDhreUI4x4A==
X-Received: by 2002:a05:622a:1a96:b0:536:5696:165e with SMTP id
 d75a77b69052e-5602fbe73f0mr29247821cf.2.1797318750960; 
 Mon, 14 Dec 2026 23:12:30 -0800 (PST)
X-Received: by 2002:a05:622a:1a96:b0:536:5696:165e with SMTP id
 d75a77b69052e-5602fbe73f0mr29247551cf.2.1797318750351; 
 Mon, 14 Dec 2026 23:12:30 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95ae5fbc1sm1662563f8f.4.2026.12.14.23.12.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 23:12:29 -0800 (PST)
Message-ID: <305262d0-f79c-4a28-b925-b74c90935237@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 08:12:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 3/9] fpu: Make the tininess detection mode an enum
To: Matt Turner <mattst88@gmail.com>, qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@gmx.de>, Aurelien Jarno <aurelien@aurel32.net>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
References: <20261214-alpha-fpcr-status-s-v6-0-01a5c85b22b9@gmail.com>
 <20261214-alpha-fpcr-status-s-v6-3-01a5c85b22b9@gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261214-alpha-fpcr-status-s-v6-3-01a5c85b22b9@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfXzcqNGz1eWBqz
 EUTPKje/aXiO96fvwPY07j2JT8Ek5wpLJyn04mGj0cY6lAkySI66CCnjKHN+ljBBMVlGp12nFpG
 ZED5t0Zt2wEfgvp0jTQHJT5bHUyUp/c=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b20e860 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=5VdcqkKMzFO_cMXTaTQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: EljGG-zAEXImC7HOEp_7WK0DbGULOBad
X-Proofpoint-GUID: EljGG-zAEXImC7HOEp_7WK0DbGULOBad
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX2tB82jUOnywH
 Ygst4ulBzUVmygjSIkJ1HoOK5WuD94PhpYu9cP047tOGfN4cOz3jgaUUYBFXTvl2Hl0WhVbGQ0B
 4ajZPAIUDiraKEUQnh0CZqAEoudtMkQWmmP1IsV5cCpjw+8t9mxBVAY74jIhQvJa7M+1COjWgA0
 dWnm1t5PbL46DPPQjNIRitx6gof4z+TsRtb3Hs/rNkrpE7CeGn76oMRwV2V0uJA4ZDbDFeyVQ/B
 rLNnny3GB/XIzeaBth+GplVni6e7AlpsM4lC6cbG1+xwEl6sY/2aNe4XgIRhVNrI3Fwe7hDIoMk
 hBx7SDsTsyXzQ+HPDYY+U4Qsy/sfyFBE9OSO2E83k/KYxGRPrriRQcWuZUUW76aRv5oyAxsU9oO
 ABIaGl2sfs+IcjfcbfktXs20yWdZAPIBKmaWcscfHzMQ9/4KDdAH9cA8QBCR0itZrWXDf7tIknu
 SlxiekyTsQmcOo52QiQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150028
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

On 15/12/26 05:36, Matt Turner wrote:
> Turn float_tininess_after_rounding and float_tininess_before_rounding
> into a FloatTininess enum

I'd keep that for the next patch:

'''
, and the tininess_before_rounding flag in
> float_status into a two-bit field, so that a third mode can be added.
'''

Otherwise,

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

> After rounding stays the zero value, so a target that never sets the
> mode keeps getting it.
> 
> No functional change.
> 
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
>   fpu/softfloat-specialize.c.inc  |  2 +-
>   include/fpu/softfloat-helpers.h |  5 +++--
>   include/fpu/softfloat-types.h   | 13 +++++++------
>   3 files changed, 11 insertions(+), 9 deletions(-)


> -#define float_tininess_after_rounding  false
> -#define float_tininess_before_rounding true
> +typedef enum __attribute__((__packed__)) {
> +    float_tininess_after_rounding,
> +    float_tininess_before_rounding,
> +} FloatTininess;


> @@ -427,7 +428,7 @@ typedef struct float_status {
>        * Items that, in general, will be set at cpu realization because
>        * the behaviour is baked into the specific hardware implementation.
>        */
> -    bool tininess_before_rounding : 1;
> +    FloatTininess tininess : 2;
>       /* do we detect and flush denormal results before or after rounding? */
>       bool ftz_before_rounding : 1;
>       FloatSNaNRule float_snan_rule : 2;
> 


