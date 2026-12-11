Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64466606A32F
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VsS+FeN/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yf3OrO4J
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc17f-0006Cw-PT; Fri, 11 Dec 2026 08:57:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc17T-0005pu-MY
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 08:57:10 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc17R-0006kI-Jb
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 08:57:07 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8pDO92380360
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 13:57:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 1znIRxgNEjFQ8YOHI1cWbeD7WZrjqPruRa8Hit7l18w=; b=VsS+FeN/bD7o8bOQ
 k9w85Fg7zIQVhuu5T+cS7cNIn8H+X7heZKgns7dLY1lTl4lMcyYptaYbKPavBKcu
 xIAJdY57qZvFnj1nVSEO7Z6mMLqtuK5TOOvSDKE6/IsQOdVeSyAi4xGh3u52L6al
 R1bOHlVjGBNxq7c0DCfHUNg8ouve5gByWyMf4p36uslaqgAOD4GRN/gplkSC7ynJ
 3bC5Tq9eB+1t8kYVNns2Rw7ccn0yluHt0sWcKpxx/KSn6ChwJ+mjUzaxAcCIWwAD
 AwCocs3acz9jn/J5GDTDriytU1vR8iTejY7lQQTAFFjUvOo3DmrLv+5ztL1Skq7x
 CyJ8YA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbammf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 13:57:03 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-9495dd0f07eso220118485a.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 05:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796997422; x=1797602222; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=1znIRxgNEjFQ8YOHI1cWbeD7WZrjqPruRa8Hit7l18w=;
 b=Yf3OrO4Jc5T4kC3ltnimbyb8Cz/rewwxpQF5ep413Cetb97glQDP/bLwrRPP/cAKYq
 pSLVwWBTBJK5MXNP+wBtBi/lVMObBBspaPW3F0gzLNGMhqWIbe9+QRj3o+mvG6LGFitT
 Bo49HuvZSRS7XBPj7OuevBTnOuy6VLq+wCwQZ5p3HEaUuciWkSB5RVMeimGGS8pDgUwV
 8LhCez0I1/pWobdkbJqWu7+qjgv/cJIWEhXp2+odDR1rbA7JQWtAs2zU1AwmQsD8BRTW
 +ZJDimAJTOpAxPb903kyQ2wCU/nirgPKkKfyu8B9tXOMIH3lzgVGKjLDeMvbxPEa1ctq
 aGtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796997422; x=1797602222;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1znIRxgNEjFQ8YOHI1cWbeD7WZrjqPruRa8Hit7l18w=;
 b=IefezDI2fg9hORdTIQM1tkgTslYFU2jocISclYCmPrXMiTSkOfMBYRRrAbnLJViA7I
 3+nlUbeX3zGJPJetkxlEw/2gWr3tKo9G6zFwLXtnMeVAzIJ0knCKiRn7YDT3T3+9N1ED
 LvCYO09C8g68u033NP8Xq9p5szRQFcvsWeaqxovoomDWWnutQinsrVv22o7khktyTLus
 Tnu16qnCM/TL7WEG1YKGLTYowAJtWapwiVkdqvAJ4YQ8+eIXvpH5xBIeMk+jRJy39Ov7
 WM6lha+Ewwkzfi+216BUnaxKKFWYegfKYDVh1Iho12ztYbW70MtPDa8nv9LF9ZZb1FA9
 uOEg==
X-Forwarded-Encrypted: i=1;
 AL+hErH6/jGJzgSjEY9A3RHgJMPNRSQO8Y1cfArjuugJZoQRm5CtOpWPhno00Ao4TSEwQFjoEh16ASQmXAFX@nongnu.org
X-Gm-Message-State: APuU4Z9GIcKF5D/VMHXKtH9M0krq1Lhnu+6XSyDhH40oYML8X5UKZUAA
 SWlJUMANOB7iUaRBYv9U2qTVGILKpaBopUOyNsnMDw+EK/x69U/OtKIXnw/xiZVNsGHAOdJs8Vh
 LI3mlyenOeLnwLuIaX0NpD9AJhLKeP3VNz3St+xTQe40IoUrt3t8daejknw==
X-Gm-Gg: AZFdTZdrF/OHdtsZneA9AZlr/gexbkFldOUAeKAvSUA2yLkFuFu/GWvGq2b4OaBNdLj
 i36Dm0Q6tJNy9X9EVWp3Aa8lxvJLuGVRW03TmOCFHQF2DUHZQw8Duwg75wqiNNzlQrdNjWO+Ofq
 3xD3Yn7iKyIo8iIN9Cavz0y1NNPp5f4nCSZ5XxJ3+n2T7rFVWhei7W8P0I94l2SAP8u2rLviWgL
 Ojhy3/3A/5cdp7sxfA8AefJ0G9thpHp29YHqoy+3Y/nejeitq+428MYZfUB7DHdU68URlcAoK2x
 RgTeRbKimW/87DXgQnpJUdMszQ9IgWZg0Wbex454MtUo4v5ljG13ROyZ5jq2FQ7ElkknOvhXU2u
 feIxmfQNz5Zhn6n+f4m28xOt64xaIchXmdO+NlwsrPjwLOncdC0bSq7lcfcBv46mPNafl77lder
 hxIHManvELUw==
X-Received: by 2002:a05:620a:3186:b0:949:6982:3f07 with SMTP id
 af79cd13be357-94ae6e56a0amr369500185a.32.1796997422380; 
 Fri, 11 Dec 2026 05:57:02 -0800 (PST)
X-Received: by 2002:a05:620a:3186:b0:949:6982:3f07 with SMTP id
 af79cd13be357-94ae6e56a0amr369495585a.32.1796997421899; 
 Fri, 11 Dec 2026 05:57:01 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94ae48bdafcsm247505885a.0.2026.12.11.05.56.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 05:57:01 -0800 (PST)
Message-ID: <60fb55c3-b41b-4b5e-9d6b-2a4dc0d5104d@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:56:58 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] target/riscv: Add a macro for three-operand integer
 vector helpers
To: WX Chen <wxchen0913@gmail.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 Tao Tang <tangtao1634@phytium.com.cn>,
 Richard Henderson <richard.henderson@linaro.org>
References: <20261203-optim-rvv_gvec-v1-0-062bda6c3495@gmail.com>
 <20261203-optim-rvv_gvec-v1-1-062bda6c3495@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261203-optim-rvv_gvec-v1-1-062bda6c3495@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfXx2Bu/FhwvAju
 TXFF3dK7xY3lR2t0JCQ0RY911fUAKX9LyXlB8HmRGfTvwBKwXKt4Waw556vTqBcYMOuGpmG+Zxt
 cugvuRYj7pZjOgXYXaeKDE7NyZjp/SE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX+dqJrxwF1CKD
 Fa3RHUaLzcSOjZ7NWi/6tbQ37VuIdQJuwWHcJdpzCnKngZt3sgiwODiib7kp4i5wHzA4ALJcMKi
 uGlrKMP1CAXNejWnlneeq7USzcJCdnTxhXeE0TPvy1Vo9xrSwi7wJlMdrz+Cd0aNTz8tUlhnFDY
 cxhSKvkj3cIL3hHou/g6IZaO5XW713WJzItGkVXsyUzcAq5B8Virfh+POLFpT4OJgL6qel5s3/j
 VXmCKmf1ncWaB2j8LYHQHSFfddb2TzBXEZ/sKovuSbv4RZuq9K+YJnHFcNlVD9Ic0zE/Uga4/Tr
 IOIPuzd7Tun4WK83IB335Mv2vJfbsvw0HzyDkL0sn+mckGSFEZZIXpxW+z5bxyShoxoeo+Ch1tk
 IID67X/vEIIhO0iYnoyg8msVuEsSY3PtbmdGrYWCMgk2Rn0cAUxdZrnvONOkEejQrQ2/hhZVa7B
 2B1NagA5ftKFjnefZNA==
X-Proofpoint-ORIG-GUID: Vapb6wzQcvSnjRjRazXsfhS7Ovlh0VGY
X-Proofpoint-GUID: Vapb6wzQcvSnjRjRazXsfhS7Ovlh0VGY
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1c012f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=0Nga5ROUd9EYAFY-3EAA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/2026 2:59 AM, WX Chen wrote:
> Add GEN_VEC_OPIVV3 to generate GVEC helpers that read two source
> elements and the old destination element.
> 
> Here I separate the arithmetic and storage type considering that the
> type narrower than int will be promoted to signed int in C, which
> may cause undefined signed integer overflow.
> 
> The following patches use this macro for single-width integer
> multiply-add and multiply-subtract instructions:
> - vmadd.vv
> - vnmsub.vv
> - vmacc.vv
> - vnmsac.vv
> 
> Signed-off-by: WX Chen <wxchen0913@gmail.com>
> ---

I'll leave to the maintainer to decide whether a macro/helper that has no
callers is worth its own patch.  It doesn't break the build if applied
standalone (I just tried it), so it's fine by me.


Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/vector_helper.c | 13 +++++++++++++
>   1 file changed, 13 insertions(+)
> 
> diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
> index 917a48b5106fbbafe46b7a10a5febcd4d003eb69..79908fae0b42e6e47578f98214b860bffd80d6a7 100644
> --- a/target/riscv/tcg/vector_helper.c
> +++ b/target/riscv/tcg/vector_helper.c
> @@ -2012,6 +2012,19 @@ static void do_##NAME(void *vd, void *vs1, void *vs2, int i)       \
>       *((TD *)vd + HD(i)) = OP(s2, s1, d);                           \
>   }
>   
> +#define GEN_VEC_OPIVV3(NAME, ETYPE, ATYPE, OP)                               \
> +void HELPER(NAME)(void *d, void *a, void *b, uint32_t desc)                  \
> +{                                                                            \
> +    intptr_t oprsz = simd_oprsz(desc);                                       \
> +    intptr_t i;                                                              \
> +                                                                             \
> +    for (i = 0; i < oprsz; i += sizeof(ETYPE)) {                             \
> +        *(ETYPE *)(d + i) = OP((ATYPE)(*(ETYPE *)(a + i)),                   \
> +                               (ATYPE)(*(ETYPE *)(b + i)),                   \
> +                               (ATYPE)(*(ETYPE *)(d + i)));                  \
> +    }                                                                        \
> +}
> +
>   #define DO_MACC(N, M, D) (M * N + D)
>   #define DO_NMSAC(N, M, D) (-(M * N) + D)
>   #define DO_MADD(N, M, D) (M * D + N)
> 


