Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF735606A33F
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 22:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LCc91Gjn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NZV1jeoZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcsX9-0002s2-JO; Sun, 13 Dec 2026 17:59:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcsX7-0002ro-R9
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 17:59:09 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcsX6-0003Wz-79
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 17:59:09 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BDFQ1tx1124192
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 22:59:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 8p6WYwx3madTWKqPCb98rKQjlKKm6Yb52gIT9VQ2hYA=; b=LCc91Gjn3P/RfQSI
 VPeN0C7t8l4rkYmiYgpt+Bz6UIZNgUSAqOgJHyB8KISJqKe34EbryqoZ25R10v57
 P/ErOrkCmU017FNtiEm/jSiif7c/0OH7DFMLwSBDvvqmP5Ks7m5u8JDN8kAvHRHN
 ytNsfp+OGoriAoDY8kK7AtXERqqfdymEyZdVtMSB2c1LCqjyJ5ajvSfvmAV7X5kP
 5K1MEK+rj4mJI5TPboaa7v55PW9B4QrJfn0CSd3DB9Nf3fxwNzA1ji4XROrTm8wE
 UN0yhUJu60BTitEzYMrdMray3/lJB9Zvt78y7sH7tC0OgI7OejHesIVxYeaRC0Jx
 BgWHBA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfhbq91-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 22:59:06 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-93f33438950so593712785a.1
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 14:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797202746; x=1797807546; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=8p6WYwx3madTWKqPCb98rKQjlKKm6Yb52gIT9VQ2hYA=;
 b=NZV1jeoZx7ud4ZJthh/8P2pwEU3CQS6xCmUNFPQVsWcsHtd6GDRZds/ktxIzowO+vN
 kIUouqaIYslbgtshL8X8dHeON65q4NYFpSlWMYLSCS+QDFXzWSfefDGpcKzprd+TcFdX
 THgZgE94CnEvf8+KEL70o/RUbBeVGcdoGXuZG5e06NwEHWf1vW25hVYJWebdQ+UoeOTF
 arb3xdUHse/Trw5P8iEEe1XVUR3IK1nyeg6Fzu5MxD1viECxZEWmf75J2rX8lNGsLaoH
 Um8vmCvcmXCLMNmBOp6Q9ModMWK5N/sTWdC9WFrYAZUCKFoj8cE29kIwrGN/lq0a+5GA
 I09g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797202746; x=1797807546;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=8p6WYwx3madTWKqPCb98rKQjlKKm6Yb52gIT9VQ2hYA=;
 b=zaSXaDkWhgK/fpyaW19fHgNCf0CW3seUEcqmOwqorZJ9KRcqvY+FBZcMieH+OGeKHo
 DlSbUFQYR5QiG2RGOP07aBzEHlextttaqnoRjmuHLyus7EGyYjBaZnmeYI79XJ5UOWLt
 qZi4/wPCfid6bCCXtf8T9Jf//2f6jRJDa1RHUWmGLod0I2AsazM57X2HIFVairYpAClg
 5+WpvLEMTHFoFSix4PBzbHMQEFCWtawJzeJ6fKLB0Phk2eeR03LGlTDOTc/3rTChH68z
 J+Hp2JTU6UL97IXuSWlhUcS1WTNZM5pJwFnVmg6N0gSRpIvWW3NetK/o+/GoyY+VtK/E
 c/CQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHG9/vYEUhO0KxNyvkqupwK+tx1Dh7kePxRo7ncue6qN6dfs3Ng9b11XGjVqllmVLLp89gMSi7Fzvm8@nongnu.org
X-Gm-Message-State: APuU4Z+IfftAwAbl7Bxx//HEDVDrYB01USuN9SveaNiSlrcxZX6jqJGG
 DPSHss3VWFivyU6bLPMmw0YvmYdaAENpe1hoki/pZ59H/hnSTFbFylf8iuHShFYQyp4qw6SYXyb
 pD3eOPg0xPVa6gGCpwS/Mmqx4EsaO9UgQzgaAqG/9Ca2U8ZaiLlkhN+M55g==
X-Gm-Gg: AZFdTZenHscrusY5vgWKDRyAMod/e7FUcDjYmfGyHIYeWR/vODKObs+DEOTkB5A2LAu
 Qy9p13GEeqzHYfLK04AtTQM6hyOdtrKwPEfGYyJBmANp+A8TtR6r1hRwqu26GF5HZAwf2GGB8Nt
 zfDMLtmVMJ2haB3YWJiIMdT/hNRGq7FvUM5JhLY7plyofkksTqW8Gs4GSgrDpOwmQ+jiDlV8LvV
 bcGLd5InCGRRhIbk7HjRg9zVQcRobgxlxQVKaQc30UfEzgdyWrZ4YSPvezfEiHp7uc3eYNLmrm+
 yetLvu5mFxD99wBLZS1cgehJmVPoe8zwmcSVaDSFDLIyXIvY4YdZaLA6K812izqHG36xX5EnKTY
 lxcrwKiHIAhnxCBxDAfJOnGTdbtv3tAK5zj4ypKZODuZs1x/DB1VKQLmZbCy3H3Sv8JobHsnAuL
 W1pmb6ciXqxcujO0PQ6w==
X-Received: by 2002:ac8:5f51:0:b0:55e:a8dd:5d01 with SMTP id
 d75a77b69052e-55eab57fd4fmr76163551cf.14.1797202746069; 
 Sun, 13 Dec 2026 14:59:06 -0800 (PST)
X-Received: by 2002:ac8:5f51:0:b0:55e:a8dd:5d01 with SMTP id
 d75a77b69052e-55eab57fd4fmr76163361cf.14.1797202745495; 
 Sun, 13 Dec 2026 14:59:05 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64d16cf51sm5718063f8f.45.2026.12.13.14.59.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 14:59:04 -0800 (PST)
Message-ID: <896fb656-4a3a-4e33-8bc4-fd6e77d8323e@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 23:59:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 08/51] accel/tcg: Flush entire tlb when a masked range
 wraps
Content-Language: en-US
To: Richard Henderson <richard.henderson@linaro.org>, qemu-devel@nongnu.org
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
 <20261211234202.2345016-9-richard.henderson@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261211234202.2345016-9-richard.henderson@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA5MCBTYWx0ZWRfX3OK240abJopM
 0TPcIybqUA+BnVYdr4QROQYLu/TiqWw5jB8wArB4ykJXT/Zjgz2brGhsQcou2hCN4QW8CprW0Gg
 F9rGO2JwYLz8YWCkN4m53zSDngUEtORjGB54ZyZXtYIhxRhNOxbltzr6i3Gu65gVUEkbdRI60AE
 ZZzR25MjtwsmYl2qu4Pj+4dwjR12cAehqClJmBnTxqZtb0Q2/jN5Q4NwhuUsBBaFNbnty6dy2Go
 536/obphrAj3jhBFW7si1a5O+cOekTtkRCKNmTiWSNQ9FDZi9QDxm0wS8OkJw/m5typJJpq8nyq
 Q7135JHe6RLeVHyFxOzxL5xCe4RaDVCbJ3FKPslmMDDxIWB7f3H8zjWNLq+L/HuRL1V+8h/RnAT
 2SAsw4CnVYPYH+BUYTv7ui4vZkNhV1634rZqCCjibxoMQbLE1OP5Bn0pcuHJ79kzUCzgB68cnrP
 y84vLJh/ItnbRZ2ouMg==
X-Proofpoint-GUID: SuUjrNL89FUY1qCsz9DVu5h81Z_KRQ82
X-Proofpoint-ORIG-GUID: SuUjrNL89FUY1qCsz9DVu5h81Z_KRQ82
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1f233a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=AwZp9BHePZpMUwxHHtEA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA5MCBTYWx0ZWRfXx8V1hgeJbO/I
 HkSt5LevJEaS2ynmScbfzQWO2HfKcuj4JlArQ/qJg9aKH1oRkNb7geUoQxdN5kPJe3PWwjRSkh0
 FW+dpYNQ0b1kpPI64gZi2w0KW4qKKeg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130090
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
> We expect masked address spaces to be quite large, e.g. 56 bits
> for AArch64 top-byte-ignore mode.  We do not expect addr+len to
> wrap around, but it is possible with AArch64 guest flush range
> instructions.
> 
> Convert this unlikely case to a full tlb flush.  This can simplify
> the subroutines actually performing the range flush.
> 
> Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
> ---
>   accel/tcg/cputlb.c | 10 ++++++++++
>   1 file changed, 10 insertions(+)
> 
> diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
> index 65c954ca3b..817d01ad69 100644
> --- a/accel/tcg/cputlb.c
> +++ b/accel/tcg/cputlb.c
> @@ -766,6 +766,11 @@ void tlb_flush_range_by_mmuidx(CPUState *cpu, vaddr addr,
>           tlb_flush_page_by_mmuidx(cpu, addr, idxmap);
>           return;
>       }
> +    /* If addr+len wraps in len bits, fall back to full flush. */

len is a byte count, so "len bits" reads as a bit width.
Reword mentioning '2^bits boundary crossing'?

> +    if (bits < tl_bits && ((addr ^ (addr + len - 1)) >> bits)) {
> +        tlb_flush_by_mmuidx(cpu, idxmap);
> +        return;
> +    }
>   
>       /* This should already be page aligned */
>       d.addr = addr & TARGET_PAGE_MASK;
> @@ -803,6 +808,11 @@ void tlb_flush_range_by_mmuidx_all_cpus_synced(CPUState *src_cpu,
>           tlb_flush_page_by_mmuidx_all_cpus_synced(src_cpu, addr, idxmap);
>           return;
>       }
> +    /* If addr+len wraps in len bits, fall back to full flush. */

Ditto. Otherwise,

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

> +    if (bits < tl_bits && ((addr ^ (addr + len - 1)) >> bits)) {
> +        tlb_flush_by_mmuidx_all_cpus_synced(src_cpu, idxmap);
> +        return;
> +    }
>   
>       /* This should already be page aligned */
>       d.addr = addr & TARGET_PAGE_MASK;


