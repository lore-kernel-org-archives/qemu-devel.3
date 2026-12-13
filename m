Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFEA4606A31D
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 22:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHYjydnD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y+xCFzlE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcsO5-0001Ek-LI; Sun, 13 Dec 2026 17:49:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcsNz-0001EF-Tt
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 17:49:44 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcsNy-0000fp-7d
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 17:49:43 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BDA02Yq075784
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 22:49:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 8b4RcUd0T2ee3J8DgiS58UtEZl4K5AFVHl3R9pDUH5g=; b=YHYjydnDIYBoyEY6
 +lW5RSFl5N+2TnXaDt4rTvKbKa1vx7jHhCaGJhraFlB+m4zG/1bzabD5QJ6OXIFa
 fAaFLK0V9dmGFZyPJi8IyIcY7MESjOs9xAWIPO7RKs8O5Q0mCe2URMk/8Zb584kL
 Jly9kWgV6O+bfOLLSal+bKrSUsIeEGYJExEtDKHCUSn75lo2WeZ6KDWZRWT8O1/d
 7l/ez8uD09w2p+Kwsji1uIhex/GRhhRLB1JPGN/FkZ98QzGSpIvszZgDCznO+pd1
 marc1e8fCDaWiAFMHn8bX3ZW3DTown8F6qleI63n/zkRupawxUqLMXeagsPrx0pu
 UblP5Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq3ngp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 22:49:35 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94b03c45677so208160885a.0
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 14:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797202174; x=1797806974; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=8b4RcUd0T2ee3J8DgiS58UtEZl4K5AFVHl3R9pDUH5g=;
 b=Y+xCFzlE0CkJUU82eXpy5d3OONM1WuSmuebtFct7ASaFsOUwKS+0im1OXPWLSdxgEd
 w5z60rnGmq1mYh/KFER7Cpk+3HJUErrf2WE9uXsnsAdrq/VqSbkxlKjYQcoSd6ltKEcz
 FqbP2Nn7yuvmC3eMALpcmh50TY+GJqVecnfC2sRo3xsgYttOBmxBJtSyPBdw94g5w1yU
 sOU0dP6IbhMb5xSlAfQnQMxqP7LG6w2xjpBhBwh5XgNI+rhYt5kHGQYUdtvrtIBdZn0a
 qQsA8kFExMTQ55Rk+xVB36XCWwARdzjg441sKF4WajqeQWQpOoOS3NCsM9nMtB1vqHte
 1Zzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797202174; x=1797806974;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=8b4RcUd0T2ee3J8DgiS58UtEZl4K5AFVHl3R9pDUH5g=;
 b=IZGduByGlLrYclvE3PD3tOvZsIX7ifFBNYDO+q6cqzXdUcjIhu+OfrAzL059L4/WwG
 5XB8rHWfbYM13F08xy3IvE10m1SQ4fshYpb5j7iHIQ251jDuBlfFLFrYCwKMOo/u8p0+
 z36LVvlLPzJvyOTIOEsu1XjvFAok8I/k5piyo+xf0JRU7qmYWy0pL3nXliXr1m+oheQB
 8FrLuwMdLj7qBht5bNxC64fPMr5JNifDAK5Bf4nQprAID8oY2MFs5RNj4gTlYi9Pb50O
 5ZauP2ax5NZ8Kzs2C5rZ31gDRWWQtmXpe63PRmMWWV5Loe9YgvZ4oOG0VKA141MeDCg5
 DARg==
X-Forwarded-Encrypted: i=1;
 AL+hErHCVqrBru5irAGcyylMu1VXiE8cd4/DAeqZ0p7h/eixvfErHbirCNyJK9i9ZqGxRVJLrGGIOqYAKQx1@nongnu.org
X-Gm-Message-State: APuU4Z9mshP7A9AbSlvr7fI9Bw/pDOvMmdlm6GDifXegkiH2N3zAW8g1
 zfC1FDifv2EqE5aC4qY8NGVpOGLGOuAxUfDC/oYn+Fa+yckcKEPVnj9E4ntGfjR4d0n9muKrsXB
 TSKWCbEtuv9b/bbzkC6Lr5e0+USTkAlCq4x2xCJ9486pxtInjh3sQdf64V9nhF2A7fA==
X-Gm-Gg: AZFdTZeFPuDsUeo0usszefmCqgnWb6g/6gb6wpGJ60fmJ4v1eZXxC6v41RxQuEjxXYn
 K3zP9zYEUb2LPUrEJ+xuh1jOM/asZ3AX4K9gEZwzhnYV2UAveMNXJPlNhoINR4xQOuXlpNzTjMo
 +/870P4+dXrhTq3K4HpQfdn+U/Xam9btUliXMz4pqH/ZbTqYxafEsU+MndHURw8r9jDH0/F/pmZ
 pb47zw8Ek64RGFwJX2d7VYi/dkNkd1zM/t7+j+ZsFc6LPhOZ5KIhZgwhSU3qrnxvNyYKFPkSA5f
 k3YFnDUjUKdX5vz8GfhUf63ttNnk84GKCkc3QLk7vFrJk1vII8a/+dt8dccLCwhDVoa90Ul8lR6
 bo7+4w/TNOowvwvFebikUJ5uGWnUjKXbdfd5SUCrkkBMf0LyZeyEUseldfKsQ8ys7Tc0uEp02wk
 NxX/92//VqTEyhGJjrLw==
X-Received: by 2002:a05:622a:3d0:b0:535:a5fb:67f6 with SMTP id
 d75a77b69052e-55eab5d4566mr86662531cf.66.1797202174440; 
 Sun, 13 Dec 2026 14:49:34 -0800 (PST)
X-Received: by 2002:a05:622a:3d0:b0:535:a5fb:67f6 with SMTP id
 d75a77b69052e-55eab5d4566mr86662311cf.66.1797202174009; 
 Sun, 13 Dec 2026 14:49:34 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae4e83sm262942385e9.3.2026.12.13.14.49.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 14:49:33 -0800 (PST)
Message-ID: <0fc2d0cd-feed-42f3-8c9c-255a2b8f9925@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 23:49:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 05/51] accel/tcg: Fix flags usage in mmu_lookup1,
 atomic_mmu_lookup
Content-Language: en-US
To: Richard Henderson <richard.henderson@linaro.org>, qemu-devel@nongnu.org
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
 <20261211234202.2345016-6-richard.henderson@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261211234202.2345016-6-richard.henderson@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA4OSBTYWx0ZWRfX1iANyeKMqTTg
 xTJdWLatbCzJRAn/jVLhYnVQO6dCLs2SssNlq+EqucdKtuXn5ZGrAKpxDdOGUT7Acv/NWnxbNAe
 GStXWmwx79WIoAjOMz5Y/mRBfjBV3PhUQiaFtzooApU0s/DrLyjgoGqgQZfDmwct8kRyvTERZx6
 uG0F9HuVvby4AyNKkX5i7HvN0a7PRIJnr6uieJd5gn1wC3cWur46a9cqedzT5JB/d2BAZDrDAMu
 3JYlgwkNeqOGmUb/iMxWZUBz6FERKi68/hAiZDDvwRgIdJSJSeQZzVaxLhWGtKQnmBn01Org/0H
 DpHXaBqtvfsmxqQXTDc8XSONfq6u7zpYQTJpgu4JKBmPvxg0WibwXN1/4yehN8zb0k4JnZwxl7I
 ht3CqZfbOLIZTY9YVkdJEqEnt601hE7MP/VLeTcShveUbwVW0fiajz/za8sgS2IwvwFuBZIl9gM
 t/YPKfI4O57yaOyvQGg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA4OSBTYWx0ZWRfX5PBESzzzK92a
 dIRkuYj96Q06MW9yYKgeJdJz5ckBC7luYdc6ErGDI1jg0+eTsEC+6vDvDYc2KEunrnYGzqhfBDE
 kOyays9oomZuq1kIAxJsXz4N6lwgE1E=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1f20ff cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=KKAkSRfTAAAA:8 a=0I-vPpsa8RetYOv7y4YA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: Typy2gfEkKaOpNGPvICMhGXy9ce23z7c
X-Proofpoint-GUID: Typy2gfEkKaOpNGPvICMhGXy9ce23z7c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130089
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

On 12/12/26 00:41, Richard Henderson wrote:
> The INVALID bit should only be auto-cleared when we have
> just called tlb_fill, not along the victim_tlb_hit path.

These look like 2 atomic changes in a single patch.

> In atomic_mmu_lookup, rename tlb_addr to flags, as that
> is what we're actually carrying around.
> 
> Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
> ---
>   accel/tcg/cputlb.c | 36 +++++++++++++++++++++++-------------
>   1 file changed, 23 insertions(+), 13 deletions(-)


