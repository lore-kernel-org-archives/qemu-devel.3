Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F84D606A31D
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 22:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WrrftDZE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T5h7iT16
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcsSZ-0001yQ-Gc; Sun, 13 Dec 2026 17:54:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcsSX-0001y0-EV
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 17:54:25 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcsSV-00012K-OQ
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 17:54:25 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BDEsqJ41651074
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 22:54:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 GUJqZoLnh1u8vPOkxIbD6NmaH1qSH5XJgnjfroHQA0o=; b=WrrftDZEFo7ohKxA
 xa4A4/uzvEyK7KfQBzs65B1W+6fkznSEtP562GZ0AGZiall2GOrkmZpiYW59P9kS
 FWme8xEfievi3QnolyOtVlqd77J0BkPJ4ESIbXQwWO2vPEYAspgNlR1s7ziTZmBD
 Olj5wPz/MjtBLqpThht93zCLaSITM6bfxGz1aKh2rfUGMuwH7Iockfef2BXC3tCX
 R53tdvrjuMbpHPQM5IXvXVXLhvvdcoCkkZOfvpehCXlU7OqHD07O3C6uG3Y4Fy/P
 bAbE33/QU+SWIw/MWeyI+pS+qmyfIH6cR1VZQ1iEe1DWZcR19TCBGMAr65fjgPjF
 988Eyw==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk63mr8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 22:54:21 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-921e1950a0dso45986886d6.2
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 14:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797202461; x=1797807261; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GUJqZoLnh1u8vPOkxIbD6NmaH1qSH5XJgnjfroHQA0o=;
 b=T5h7iT16BPQTN3n9hVr8kuBKAlUvyYI+0brh8NOTH0htFWlSz4WXJzHxR2soRRl+7N
 IyXtOeuPBwcT+IPN6FJY0BPA3dV+p5PEhSS+vTCjyJFPg1cGk2w+p/HSYaFyLSyBwbsg
 dcSqONCDELu8OrlQAweASmjF2I8aInOGawpx6Y9BCt0GxiLse77AYbbfLTrKgXHJeotn
 hGFskItens3xtr+H5L/4+IJy0MJ99kIaABzO8rFJsGz1oZ5qXP4e33/ynRZT13F6I8To
 zgbLPhVXUAOZQBdyB7l5yA40a6aNJ+ZwGXeioEUQ6fm50B2/kKl1azvLEisqwZIkSlF8
 smmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797202461; x=1797807261;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=GUJqZoLnh1u8vPOkxIbD6NmaH1qSH5XJgnjfroHQA0o=;
 b=uZLcAWGYm+juoggsKMCHaxgIHfbhMPapYgX33Nq7Eyjw2/UMaRKK8NUtKHIMKgJj1P
 QaDzD28ZM3GJ2Unup5jQdBZu5tWNDUy9h3lOhssT6vPZxD5BmgX772rt9A5nFhXtnt/v
 Df2/QxPi+OS3E1itHFe+dE7tQ5i3a1s8xqHYnKWqVn36+t/uQYuj86bU8EhlcyZ1Qg1H
 ObWdqHLHSeYyWYZ+R79HlpPjGsyqSiIPOGQRDhjSNUBsW42UKV7k+/vreMLVInbKE/CS
 N4/idZXJEOANcZQid9GH/0STS96VuyHLGIni3Aw7hkBD7i9Qv0hZld/BkhkLGpL/LFRr
 /1cw==
X-Forwarded-Encrypted: i=1;
 AL+hErEHuOUinPJg7QFhX4MgIYwdJIjT0TC/xToLy5h8C7Fl1kNoo4F2RVqA5nbxyt/C0BZhby4Tp9GehIOJ@nongnu.org
X-Gm-Message-State: APuU4Z9tozWNjHqF1rDImK17xjJeAXa9aCoS4Zfh+ntw4tEXLHThmbnU
 wv3bg/nuqalgIohxR910fARrgKZVeT+wlDjpC+IpUtZvihsIn97m8yABKGHGnvR+YkwLlBKD/Y5
 YSZZ40v3s6xQU/A4rLfy1SSTPvLB3zCdP2stbDu65qaGc9Ppq4nJffEzg5Qk2gj8arg==
X-Gm-Gg: AZFdTZdcndUmZRzAAL6vsiXeP/Gq1Gsb/X26QY69WXWIJU3efmsaQCXXLQoZiNmZEUV
 nLf0HdiUDJWSZBWqHP7lqBijMFpH5+7Nu8j5xxCjMXzdtvrxnQXVybwBJ/S1Sw2cybXRrOW45dj
 rjT4Oy86kIp2fzsOP30WZGMFyU9SKOSzoZAdcQ1ufV0KRd8MLu/cfLQBJ1yIm+x6NvDHckuLK2m
 YoQZORpRoBpUh1hbYar/aeqGdG/eTLbq7CsGxljcMdVSJH21Cq+AfU4+wqKGEjQlISBibtN5+wV
 e/NzhITPzGwDXYLJhJH7PjIm6WCzKEEUSJmgl5Teqe1r+92udw+Q+1EUswkpn7axLD4iJHqHJ3d
 dtCR7E6CPIaX9k2pQbHHy0v+EVO3ClI6Hpf5NgXRAG7Bzr/l3E4qFMPhvSSXsvEmfVexl8Y6+aL
 ZXPAmNV4JJUoF/+Q3JJw==
X-Received: by 2002:a05:622a:4d1:b0:560:2598:2791 with SMTP id
 d75a77b69052e-56025982a52mr2283331cf.24.1797202461045; 
 Sun, 13 Dec 2026 14:54:21 -0800 (PST)
X-Received: by 2002:a05:622a:4d1:b0:560:2598:2791 with SMTP id
 d75a77b69052e-56025982a52mr2283181cf.24.1797202460634; 
 Sun, 13 Dec 2026 14:54:20 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c209b4asm6110988f8f.16.2026.12.13.14.54.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 14:54:19 -0800 (PST)
Message-ID: <9febb882-d266-4b07-99f6-ebd8d891f8fc@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 23:54:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 07/51] accel/tcg: Assert bits in range in
 tlb_flush_range_by_mmuidx*
Content-Language: en-US
To: Richard Henderson <richard.henderson@linaro.org>, qemu-devel@nongnu.org
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
 <20261211234202.2345016-8-richard.henderson@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261211234202.2345016-8-richard.henderson@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA5MCBTYWx0ZWRfX0C1NGgHUpi/K
 F2nO2TF6o6vSvVHBj306KNSrHDBfJfAiHPbSwE8fCCFfbotz4p47TzSDHjHJ/Lo4lvvPX+SXwgd
 HDG63eHhaQXmEVUZx9e4BPedyPWKoOJLKVqcLNZu8TGZC+5psxuMSsOLPi42Dh9NCaX5bpYc0Ft
 C0jAE4wA2OUEgoWRISNbHD86rBVaLXtVC2pM8iYAG3z6Lb2k2xXCyHt4EK5rIuYFqsln1IHhsuw
 RkhOHxzH8wMRxVviBQNSnDuv77DtBECdoH2Z7MFbErVH+7vfjIHkuzpmdDvm2Ox4AAozMYpeNyT
 dR6t/mhcBCy4PSZP7EkezB0BpdfVuW44Tw1VvstJo1Xg162ALyFtM0q2zTpfMRDOOyPDc4lHwZI
 LmqJQsXdO5A8qcsKN0+QhFqAxikRBo5x+l2kkBxHBApyoFirv3GEHiaU5jh9s0OD+GZy50k74ha
 5CyObZnna8zxZhMVLxA==
X-Proofpoint-GUID: PS4oAmKRTFhcyt4k_WSq-Ms9nphkw1LL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA5MCBTYWx0ZWRfX9gLZ5OQgqNW4
 XfwdH6QqiUgqnU4c8JC10BtiVK52Uu9M4HpG9bV2aFS8NbyxQeYrh55kBpRMPd6YLK2H/dKGeHH
 Z5j7trM8/pZY0n4vVTijRn+s/bALJ/U=
X-Proofpoint-ORIG-GUID: PS4oAmKRTFhcyt4k_WSq-Ms9nphkw1LL
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1f221d cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=PnE9NiBO5pO7HoerWgQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130090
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

On 12/12/26 00:41, Richard Henderson wrote:
> The only target that does not use TARGET_LONG_BITS is Arm, which
> only reduces bits based on TBI.  There is no point in handling
> odd combinations of parameters.
> 
> Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
> ---
>   accel/tcg/cputlb.c | 18 ++++++------------
>   1 file changed, 6 insertions(+), 12 deletions(-)
> 
> diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
> index a874a06994..65c954ca3b 100644
> --- a/accel/tcg/cputlb.c
> +++ b/accel/tcg/cputlb.c
> @@ -752,20 +752,17 @@ void tlb_flush_range_by_mmuidx(CPUState *cpu, vaddr addr,
>                                  unsigned bits)
>   {
>       TLBFlushRangeData d;
> +    vaddr tl_bits = target_long_bits();

tl_bits is used to count, vaddr surprises me, I'd rather unsigned type.

>   
>       assert_cpu_is_self_or_stopped(cpu);
>       assert(len != 0);
> +    assert(bits >= TARGET_PAGE_BITS && bits <= tl_bits);
>   
> -    /* If no page bits are significant, this devolves to tlb_flush. */
> -    if (bits < TARGET_PAGE_BITS) {
> -        tlb_flush_by_mmuidx(cpu, idxmap);
> -        return;
> -    }
>       /*
>        * If all bits are significant, and len is small,
>        * this devolves to tlb_flush_page.
>        */
> -    if (len <= TARGET_PAGE_SIZE && bits >= target_long_bits()) {
> +    if (len <= TARGET_PAGE_SIZE && bits == tl_bits) {
>           tlb_flush_page_by_mmuidx(cpu, addr, idxmap);
>           return;
>       }
> @@ -793,19 +790,16 @@ void tlb_flush_range_by_mmuidx_all_cpus_synced(CPUState *src_cpu,
>   {
>       TLBFlushRangeData d, *p;
>       CPUState *dst_cpu;
> +    vaddr tl_bits = target_long_bits();

Ditto. Otherwise,
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

>   
>       assert(len != 0);
> +    assert(bits >= TARGET_PAGE_BITS && bits <= tl_bits);
>   
> -    /* If no page bits are significant, this devolves to tlb_flush. */
> -    if (bits < TARGET_PAGE_BITS) {
> -        tlb_flush_by_mmuidx_all_cpus_synced(src_cpu, idxmap);
> -        return;
> -    }
>       /*
>        * If all bits are significant, and len is small,
>        * this devolves to tlb_flush_page.
>        */
> -    if (len <= TARGET_PAGE_SIZE && bits >= target_long_bits()) {
> +    if (len <= TARGET_PAGE_SIZE && bits == tl_bits) {
>           tlb_flush_page_by_mmuidx_all_cpus_synced(src_cpu, addr, idxmap);
>           return;
>       }


