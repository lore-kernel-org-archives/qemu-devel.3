Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64566606A321
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:50:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C7Xv1NRT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AEtelunS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaWIS-0008OC-2Q; Mon, 07 Dec 2026 05:50:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWIO-0008M6-1z
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 05:50:12 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWIM-0000aT-1h
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 05:50:11 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7AQEuQ4162559
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 10:50:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 JacbnwFMTdlNyrQQHtniadWrkckql4gdfo9DE/wOpos=; b=C7Xv1NRTbp9AYBNV
 XZV2DrDHsLgX2/MNq7FmVPbVg2LqAMPxCqYbHgEzlObvf0fd59oPyMYgHCtL274C
 FVTb+QX3T8GGaWz9SyeWjSGiB2rCTRHixVs6Km7hI0z0vgdbLoXPUZzlaH7Osy1f
 JejtUyIMmiow5Judnb3WEqOS5d7OSy7vYmiJlq1dEEvwZcrj36saaZat2foH++A/
 b7HslaWbFStbhVHEyx9CW9wRl1LXryleug/yMG7ypautZoXwdXllPOKitmEbE7CJ
 hj45oyUHr2MBqpDpt3eY/oO9O4mpWWYX0lhT2OhDs7LCGZwG4cGOyW4z7+9vrmp/
 sZDQKQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com
 [209.85.222.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt055r-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 10:50:07 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id
 a1e0cc1a2514c-99089f9591aso669853241.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 02:50:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796640607; x=1797245407; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=JacbnwFMTdlNyrQQHtniadWrkckql4gdfo9DE/wOpos=;
 b=AEtelunSOOorFYcx6PQu8q5rpKhvtWBJmlE0OW0gLpryLhfdhVsNV5LsoWprsveHVd
 dUYBf+AHTOTEW1Yw+WnzzdeQ+tnM/j6NFflHDnlvsD/QbM+lW+0acv5v1e/GMp1/aFjW
 6SC4BFX8XpBasYLUkHPq5XvJ3iUEY+IdVuGB0NUYoyVbQfAIdg48046CrE53lKyco9QU
 V4k2j/dNqoGJBgg+v5YuWWhfncuw2k4eXTQWfOQtPNLwpcUQKTv4DxkVPdCGPfCmVaFK
 NsqRcRpm4gIy2LSjfnil0+CcE+i4FGnMExVEAOJ5SW9k/m8K2ACPpc0KiI+BeNLeWoqN
 y3bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796640607; x=1797245407;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JacbnwFMTdlNyrQQHtniadWrkckql4gdfo9DE/wOpos=;
 b=A9UORe4GiSqlWhdTx9K5xYvP/tXBSKRo5fLj9w5treSA4WpysTTUlfveZc/FjssP9W
 +OfPqeHBz+2w4fh023f9umZMjyfWUlLH0vVA4okafEVOBJZ07SVe3WV48Tn+KZzOstg9
 5enTG3OqHWj3JmjsMz3n53oTUo1yoNpSj9Xnb6biodD9vv7IlAKDccL3heCScykP12Bp
 p2/behnbixW9h9HwCegLyBPGyYzLfnnuf6i3k/DyjJNFIYghLxRclppJ273G8Yi1wkdv
 WWHHtN+qt0K/fBmrPX5KsfmAcTF5TV2TM5Rjhn2y4ztsRvvZ/VxXfTIh6ON6lkPKCM7V
 hHeQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHa9l+wYQ34Jc8QtwBg3vkbPmgpEygtKz3aA6cQWicjt1vEkYCiOEZcP4VutoN50pSIPP9820rsX6Xs@nongnu.org
X-Gm-Message-State: AB4q+uHDxbMcQdoFAP0hjHv4D1+TKBv4Iozn7Od/zEgeV3RCM6Gp21ap
 Yz32h8jCW0Tt/80XZszcM0WxKQbP0uIpNnU7Q8STntX7Gq4UnqZN8iH85lkHlNYb2R3xkFqZTiZ
 r99pTzbgxE8uJ6syFF4FeRh5d/mHSYfuEkfAN2TC2HScl2r9Ttb8xgeBAJg==
X-Gm-Gg: AZFdTZfYmrnQU9qCBEKdQJFkmuGVlZYT5WZm1bG48lpjD/DoQJVJQOUuGALVdhU/ERA
 M/CXa2g3E0iYyXG/nJLHR+1ynHrX6wRfXZ34sUhLeW0wShbvGqBsNTWDRpCL/kBWCv9V0TNPia1
 DxVHws3T+j0NTnHqbHrkKgO2V+WmBTtNrlrWKQNqPN+svkeePZRNH8EIwf3i6lvHtxGxeQoYGf9
 Jvg/xl69ZaCsEOdjQSredD05QyLmp6YZk8iJizTr09hMDOBt1a1Jv/4cUmRxaPdc7vb8rDKoE0z
 uY0aQPg/QsDr45BzVWK3grzQzusSlXvUeeJ/oAtfgnH6YPZSpP2AZjRxnDHHCLkIuglbv5Sn4az
 Swi1YRvx8zXWOhlmJpzjj3iRKD62MaENcRLeNm0pxtp987tUpPCBgmNOOyCz/aCsAwlMLJAr9T3
 mWFAD+cg==
X-Received: by 2002:a05:6102:8098:b0:7d2:cb94:b177 with SMTP id
 ada2fe7eead31-7daec8085dbmr8398134137.17.1796640607075; 
 Mon, 07 Dec 2026 02:50:07 -0800 (PST)
X-Received: by 2002:a05:6102:8098:b0:7d2:cb94:b177 with SMTP id
 ada2fe7eead31-7daec8085dbmr8398119137.17.1796640606511; 
 Mon, 07 Dec 2026 02:50:06 -0800 (PST)
Received: from [192.168.69.201] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174fe6fc7sm25573307f8f.57.2026.12.07.02.50.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 02:50:05 -0800 (PST)
Message-ID: <3379e21e-2b28-4032-a527-86c057304508@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:50:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] tcg/optimize: Use 256b integers in `TempOptInfo`
Content-Language: en-US
To: ash <tnuha@proton.me>, qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
References: <20261206-simd_arith_transfer_functions-v1-0-2d603dfa8678@proton.me>
 <20261206-simd_arith_transfer_functions-v1-1-2d603dfa8678@proton.me>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261206-simd_arith_transfer_functions-v1-1-2d603dfa8678@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX5nW1Y1sRjTs4
 DATANQxeATnt/88Z5wVY+R79dfQjzioWn2ey3z25OO3oIbqIytN2z6dmqsz9iDLCIYoxZwOjSWM
 2GRq8TSgyRjMFpy3HWfaQiObM090qT8=
X-Proofpoint-GUID: JOcTZpt4z48OUJUKDDunX-g-otx5ACaa
X-Proofpoint-ORIG-GUID: JOcTZpt4z48OUJUKDDunX-g-otx5ACaa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfXw/0eKgIVRefn
 5M2t7vyPnS5lQWVkXV9+Y5anZCVwN6KGqkWrmQcmZZC7QQM9YUny2feghy7EEI5tL5gtHTwNWst
 ed5ujpPICzmvpI9Uif0DQs/MQ6HfRksrcgu6bhBF+eHnlKl7uEVpxuid9T9+kCwAiRsZ4VAAM+9
 gy3wKbfuYabD/oYVWjw9gJGFFRMpEaMQE9FNbUhwQB/LqO+aslx4Ok2wf5NG4mjstkAgUusMLMd
 0Wlay/P4I6vJ1HfAJbgF/cdmOZrMDty29W37GqQI75m2qW0H1gJubaogR0dfnkH+iNqqRuczp+p
 muGKXKmb8xeg2ZJ32cqnzsLZx0tHBGhXp6HS6wldqW3Sn577mEX0uhbRomTz6FO7duC4+kw0hMN
 8pSS0ZL0LWze7xfYK/vX41KUvP4FWodFG4Sq4kEthAaQr2sf4ZI/g3bpxqOLG0wHDf88IX0Pa0a
 YFZf3YAqlYlBiV2Kmrw==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b168f5f cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=UZO0RhusdvxorWHvxWYA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070032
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 7/12/26 04:19, ash wrote:

Missing the rationale.

> Signed-off-by: Ashton Hunt <tnuha@proton.me>
> ---
>   tcg/optimize.c | 75 +++++++++++++++++++++++++++++++++++-----------------------
>   1 file changed, 45 insertions(+), 30 deletions(-)
> 
> diff --git a/tcg/optimize.c b/tcg/optimize.c
> index a518707887..d9621583de 100644
> --- a/tcg/optimize.c
> +++ b/tcg/optimize.c
> @@ -38,13 +38,15 @@ typedef struct MemCopyInfo {
>       TCGType type;
>   } MemCopyInfo;
>   
> +typedef unsigned _BitInt(256) BitInfo;

While I'm still not fully getting your motivation, I'd split this
patch in 2, first introduce/use BitInfo as a no-op change:

    typedef uint64_t BitInfo;

> +
>   typedef struct TempOptInfo {
>       TCGTemp *prev_copy;
>       TCGTemp *next_copy;
>       QSIMPLEQ_HEAD(, MemCopyInfo) mem_copy;
> -    uint64_t z_mask;  /* mask bit is 0 if and only if value bit is 0 */
> -    uint64_t o_mask;  /* mask bit is 1 if and only if value bit is 1 */
> -    uint64_t s_mask;  /* mask bit is 1 if value bit matches msb */
> +    BitInfo z_mask;  /* mask bit is 0 if and only if value bit is 0 */
> +    BitInfo o_mask;  /* mask bit is 1 if and only if value bit is 1 */
> +    BitInfo s_mask;  /* mask bit is 1 if value bit matches msb */
>   } TempOptInfo;


> -static uint64_t do_constant_folding(TCGOpcode op, TCGType type,
> -                                    uint64_t x, uint64_t y)
> +static BitInfo do_constant_folding(TCGOpcode op, TCGType type,
> +                                   BitInfo x, BitInfo y)
>   {
> -    uint64_t res = do_constant_folding_2(op, type, x, y);
> -    if (type == TCG_TYPE_I32) {
> -        res = (int32_t)res;
> +    BitInfo res = do_constant_folding_2(op, type, x, y);
> +    switch (type) {
> +    case TCG_TYPE_I32:
> +        res = (unsigned _BitInt(32))res;
> +        break;

Expanding do_constant_folding() as a second well-described
patch.

> +    case TCG_TYPE_V64:
> +    case TCG_TYPE_I64:
> +        res = (unsigned _BitInt(64))res;
> +        break;
> +    case TCG_TYPE_V128:
> +    case TCG_TYPE_I128:
> +        res = (unsigned _BitInt(128))res;
> +        break;
> +    case TCG_TYPE_V256:
> +        res = (unsigned _BitInt(256))res;
> +        break;
>       }
>       return res;
>   }

