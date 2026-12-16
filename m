Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC7B606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 18:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SV8OgBP4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XwIZQbpl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdttl-0004rb-7H; Wed, 16 Dec 2026 13:38:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdttJ-0004ou-OW
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 13:38:22 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdttG-0005sh-V7
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 13:38:17 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGFpHHJ2594284
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:38:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 gasW0u8wCkb8Ff3K0AfG7UmMlvGv4xNYXt88kUfG2as=; b=SV8OgBP4pZWS8bnj
 vrbwGXNSMeg2HbINGzIUi+XoeV9t1JJ5OS9iD9i3e4Xe7VYK72XH+yYe3RF2PTI7
 Lvo7NKpzEVlUH1Dxo4vVYZZazPnXN6XvN9DfAV8D4Yb4aZ8JM+1qf1misDsbf6D2
 guLTG5OzjANXlSmas/YYAKua7Mw4MeHzTlQL5zwhCSTAEm6rHCa4jeJMALmdFPYd
 JBCGc0eHqmSuDzkgbrMiuOaJhcpzeBKmMYv60fdETtdpqk6iy2aK7yCHVs3iHIVJ
 9UNzLYJ4+blXdN0D1EEvZ29XCVVDhnI2Es0jJgCV8F1gELuv4rcl7Sw/UVtdRR8q
 d9UGLQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjkyxy-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:38:12 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-56025714867so10259631cf.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 10:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797446291; x=1798051091; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=gasW0u8wCkb8Ff3K0AfG7UmMlvGv4xNYXt88kUfG2as=;
 b=XwIZQbplV1/PMOnlUIzvPb1c6YOLSbaUsvlkHw6l1VjkMubXCSP7/U+veVsYrgNZIg
 m+LGKOtQbmqqlRNSMOwPbGeDdRRf6fj3uOhVxKM95eAjfQLt0ejuTaIbPaFjz2F+vw7Z
 IDjMyblLC60Yfkpi77+XA9UzkGf7jsXej6fhoQue3foKh0jAFnOIa//MInAbhTD+RrnS
 vZLxor418+7JsbziTV1imqJNbIPN5TEQDy6LRHDyTZYqdt/acsskdY9bPyIrw5K3RdPx
 VwBdbdmtlogy3ZONlGwk92NNlggq/+hlp1E8uXAX92GutyITV2SxVEmd+bu4iMvLVAZ3
 LXIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797446291; x=1798051091;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gasW0u8wCkb8Ff3K0AfG7UmMlvGv4xNYXt88kUfG2as=;
 b=VEJP40t8oqFJBI9OBsXEtdLsny9v47zXsDgcN5zEMqTlpcHiQudugwL9pnRNvF/xPC
 OYWSWlABWXJdYwkNoE+lykCm0a+K+hj5mDpfgQ7cPh9gY8562WPhUngw9qarXVGEHOAB
 x6wNSTvpC3AUUoJA44ovXgfAaiLOl7GYxvTkyhDhtRd4+2us5yL3f/4DG6KgGSz/0+WV
 qDWKLUdxZ7PlnjJOHAmBlnVOdu56rqYWN/Tl9/fYjxwQ7XFw2NmAQjj71XBaWQAsN+hU
 fuyOT7E7oA+YI5CKxCZ7V7UzrjOm2QjaZhnkDpXgKvICk23qnMNm4rlnZ/yLmRtbJmEo
 n13g==
X-Forwarded-Encrypted: i=1;
 AL+hErEYqXYd9+WLpj2N1o6GXvhN9XZG/qoO4bQKYaI7HHAfaSOq+XYuHdHAsrSkg/5fljGQMgSrkZgw3oHH@nongnu.org
X-Gm-Message-State: AB4q+uEj4GiET7c9dwr70B8bTFC/o6pKUAGRT0GprhbiNU3YoLreUAd+
 sv7ejcwPDFbcRifm8wAKpOWDesRwOULVYFKb/xGkjBRgMhkazPJ8zhpbRltk2rFt3wO/6RTJtbc
 tNYs4s0lgxob5aYpHievXAVTCvgvyOBPnDi+aaVYb2YGO0kIxug3uDJOpyw==
X-Gm-Gg: AZFdTZdibDl5p4qZOjP/zyB71FXUWz2zrNdeoNMf3kTJXLPpv/QgvW0j2UT69iSxtI2
 YhCAw3YtajLQVkiHUyIKhrS52mF+sVGBkcisE93uHovKmzGnGkvOU8EJV1qpf+QthwwMoiGtejz
 1ybHWh6LZEB9pcN5B/L8o69RB4PVduVr65bEh+40qIXXMVHtf1vuaYWAxjhK5kvia1jr3SerQdo
 7k+1gi2vqziU5UJKqKp45lK0/CFrs1Nzq0MZ5i9EGerLC3V98c4CHX/8hqooPXeqsmvJLSERKt7
 JdYRJlh46LKfCkCN7tTOYVIBL3cfS4pIu9IQv89Iineva6yvj6iDk0tufoncS4GK009UOBOAdIc
 NRcg8xIaa+cvpLZP8Lhprdx2+x3kNCMAZgktXZcXOB7N7UdlcFvNRkCmVAICkFAn2c/Ybzg4azE
 UUgl3g
X-Received: by 2002:a05:622a:550f:b0:535:87c3:79e5 with SMTP id
 d75a77b69052e-5603dca93d6mr68688691cf.39.1797446291104; 
 Wed, 16 Dec 2026 10:38:11 -0800 (PST)
X-Received: by 2002:a05:622a:550f:b0:535:87c3:79e5 with SMTP id
 d75a77b69052e-5603dca93d6mr68688221cf.39.1797446290561; 
 Wed, 16 Dec 2026 10:38:10 -0800 (PST)
Received: from [10.111.129.99] ([212.136.9.21])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670ef5ecesm104443166b.78.2026.12.16.10.38.06
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 10:38:09 -0800 (PST)
Message-ID: <d7237ad3-cd5a-4b7f-a188-523f156ddf4b@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:38:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/15] hw/dma/pl330: always create an AddressSpace for DMA
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <20261208225801.1458801-4-pierrick.bouvier@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261208225801.1458801-4-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: vYieGfWBSvVZQambm3wKrNGu-d3ZTy8B
X-Proofpoint-ORIG-GUID: vYieGfWBSvVZQambm3wKrNGu-d3ZTy8B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NCBTYWx0ZWRfXxZY17WOZoSOR
 NoU7RMN5NY8kkKRqQ3fenCCwYB+2IVPnItIym+jsFnyCL/qmUskmIkvBC+tuA0SD1lrIlE9U1lN
 VC63gKA9qwGysSO/6C7Ee2R5+ATsLkI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NCBTYWx0ZWRfXzjO90aZloOIQ
 p7XVKzzOUGY52oQkkmyjghK03hbP1w/uKZyvPBTmkGV02o8FN8Ljhlct/cVQwFDmJPeU9BvM6MK
 qPr0KeSWfk1f+o3Du0Taka9+Mp+l5mAI9dGIoKTSbs4Q/BUR3JXhxpqRBwN+0UKz7QXr6BJquY2
 AzFVAihW9gXvpxdQoWO31C3n2xmkWHMKlgwYyB0BJ9CvHcFIZLnNDI1hgdunl9nn78DjQ66ws1x
 2NwK/MNjTLN8+TXTEBZN27ZgsrgHGEK6OAfGoQtVobjcptwYchvMAVBRSM6vAazHM+Pk1xfFtC1
 8yQMrYaEm9+GHfccCXSpZKhnD2tcj3dAKHrSpNLXQ0qyVuTZz8SzooDH6UMpGu+lz9LxL52B60v
 FxoEC1hKKdIyRf3byj8nSuhcGbNgRwZVzr/eQPXhCR4pdSSqJoD3wWGhDYUL0fRKThHUAMPra6/
 sQs0FlkHKsRf8hOb+IQ==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b22da94 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=/bviTfK1dmy+WGcHzWQ0gg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=1tSEMpTH9XP_W59IOagA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160074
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

On 2026-12-08 23:57, Pierrick Bouvier wrote:
> Remove the existing optimization to reuse global address_space_memory,
> and always create a new address space from mem_mr.
> 
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>   hw/dma/pl330.c | 26 ++++++++++++++------------
>   1 file changed, 14 insertions(+), 12 deletions(-)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

