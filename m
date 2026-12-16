Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA20606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:18:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B2WOF2Jv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FYt2vJc7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xduVY-0002nX-Sp; Wed, 16 Dec 2026 14:17:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xduVV-0002nC-Bs
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 14:17:46 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xduVR-00060n-9m
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 14:17:44 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGFpNcE3501568
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 19:17:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 f6Lorau3Ic4ouHny7TizIcjl1NDNYeAMGl9GpEcjEpU=; b=B2WOF2Jv8KCG+ToT
 kVKHbB2zJQfrBhOzSaayQ0t5Gc31PeeWBEOcBUAUsK9xBCKEI/oeHBk6/Fufw4km
 ZcOI7cSz1tpEmdRPx7m7/23Qg68KFCLRN9oyFNJviJA0uyf443JXDNzyDrE6d8wo
 jOHpM9+VHfip8DlIXcxOk+ZTSNz5ii9OuKT0ZubOj78qnj/cq2e3/ybMbFC7foX6
 Xm5wZIms65jI4gyNT4eWxgUTs8uTioEz2zO1KVtQJVglBTSASlBeW96vAXsB0SOt
 f5R/JOzddYfOB/2aUsX9/XEISpj6Tt+/aYfLxbnGa+oM6KAnmwEMYgc9GVTPLgro
 J1CfDw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com
 [209.85.217.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46jkhb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 19:16:35 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id
 ada2fe7eead31-7db153cacb6so1142156137.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 11:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797448585; x=1798053385; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=f6Lorau3Ic4ouHny7TizIcjl1NDNYeAMGl9GpEcjEpU=;
 b=FYt2vJc7ywCuAka8mvhb6XBlph1CoCU0sAQNfjazM8Jf7LjmsWqOxB+olSY85koTCF
 nkrq/c9Ekyr5eWt6fgUw5zLThx/if7G8CgkevkbByhTuC3CMsGFCN2slclrX+uNeJu+l
 yUdD+j2GsXBN9EGlUGizWPXBZ80qskMrq9je5rZvy2n/5Zaw6uoMA0M//xgI2vujR8/O
 DFXzwNZCoDixBl33X0QpfolSpWHIvSYIU5ucQ3v9qkeJrjXBnUmtlY0/YMcmCWRU7ZmK
 Ekpj/G6x73vZviu9KCwfEtdk9IgdTSdMJXWDJ93qmrk3Hqng/4CyLcoM7ScwDjTz2WtT
 iAyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797448585; x=1798053385;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=f6Lorau3Ic4ouHny7TizIcjl1NDNYeAMGl9GpEcjEpU=;
 b=zPS9zygNw8X64ZBgv6vhtR6COvS8yjUsAzdCiHHVRA+TKUbU8VN/b25+gk8PI9shbJ
 tNzuM1l5nZus+EHmXZSVNGHSWucQdG4xQsmebdvZS719/WUMOh8B0W5ix7WvDaJXFFj3
 fvFhlBaOjSugsUS1JBlwwcJDjJUvdoXHrNDGHMk0zMM7SpVHENYoyPtmMtE9PS7kdYqm
 3VlB2CsMsHueomuiRMLUeuhfSFUYne15QPLQIBLLbI+oUjhbA3OcMOD76DomjGMJZTru
 LpMrNMpVfsfh/X8xyI5e86VpR8mxjXkJDpj+XFWR3778UI4MKcqqsmHRUkM5dPrzHMr5
 cOfw==
X-Forwarded-Encrypted: i=1;
 AL+hErFwwzEmrjf/D6shHqRWVVbCB1yGubfvd58TbOJbR46ftTjYkc6SBGJpa6jn1qHVNoS0n4o3/csmjHly@nongnu.org
X-Gm-Message-State: AB4q+uGuAF4G5d92Om4P3YDQbKTIhkybtc+oYW9OHFrZmqQ1ue0xsG1B
 l73h482GbJ0zr+PrVJrTRBVu0xQSaGz8C28ty3S1892UoOfjAZGF6+cNA/9HZU0sgjN6brZNilp
 aebHAqsvlb44t1UiwauhUZNsDG1H+aO/D/LPQeN0fKJyC19y/t2Ha6qGeow==
X-Gm-Gg: AZFdTZeQq6wEnmNmNDJ2l/pob7HXDMccx9PK80Y7r8fMcsLuJkCBtfC1Xmtwqy8DSsM
 SarcpNZl7qH5JqZAfV9tKOx1Q5AkvMWBXwcaYE9YzGkWnPlS2dILPqNf4+Y91Hhhfbv/IQpRhKJ
 5buP/oCq1Sz/LKvUMAc+oi0zsiSunVgtl78APJqfCDeYIr8kdKO3mJOdDddL4TpJjYos37uv+4f
 UixCg6ChOJlCWlYw/tRFS83Wppa09+Y+ceSt5qxkm/j94zEBK4KHxAv/KbTREJFuUOxzKu6KeV0
 6H9dT2bZAZ5DSgGZ0uVWBrlUAqsFd2O5bUkR6+o46H6U5sIm1TDqd3TFxu78D0d/K8rz4Lc/KJK
 TpnXh9vhsM09FzIdV1geoCD4/7f/wDF8ax6jF246Xb0Y6hIhLR4gIbxdEwE7JI/LH94z/+jgYaU
 UFAMxFyQ==
X-Received: by 2002:a05:6102:955:b0:7db:1ccc:42dd with SMTP id
 ada2fe7eead31-7dbd207766dmr1695112137.4.1797448584658; 
 Wed, 16 Dec 2026 11:16:24 -0800 (PST)
X-Received: by 2002:a05:6102:955:b0:7db:1ccc:42dd with SMTP id
 ada2fe7eead31-7dbd207766dmr1695081137.4.1797448584251; 
 Wed, 16 Dec 2026 11:16:24 -0800 (PST)
Received: from [10.111.129.99] ([212.136.9.21])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c805c1d950sm2115901a12.21.2026.12.16.11.16.21
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 11:16:22 -0800 (PST)
Message-ID: <e96bb05b-6f3e-479e-a288-0e9f99402551@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 20:16:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 10/15] hw/dma/sifive_pdma: use own AddressSpace for DMA
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <20261208225801.1458801-11-pierrick.bouvier@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261208225801.1458801-11-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b22e393 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=/bviTfK1dmy+WGcHzWQ0gg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=9k161vvdrAg15fBJsVoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: 4kP9BWCa-mT3CMgCdZsJf04VcnDgXFdm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX1pcZKwOHDR5D
 0JitfiXqt9TRrTSKN+L9D0vg49sxBWrnvU+cJLK9G3yTwQCW1yYgwtffyAnEYCrrJo7tcU2DaBc
 1DyUZ9PQUUSFhRUpwlkfr1DeEIMYjwo=
X-Proofpoint-ORIG-GUID: 4kP9BWCa-mT3CMgCdZsJf04VcnDgXFdm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfXz+kM2UTnKbns
 5Jdasr4tPDCQiUYFP7QaztbPlopp+5fSNUMBCtfcAvbtDX/0Il0otOoooBMWgis9z4oS/Z9nEyr
 uxm0tlHzyBSUzJlCA0rRaNt2VAAhVXmq3oZ/opy8T9SjFJNnXXBwLbJmWS17zDGkuJ1qiEWED5U
 C2aN+XdtPZ42rymDPaPO8cgOif3UzG7REoTX30m+OeSor2AaBlLAcOqfrrtczQ3A4wVT81x2xJp
 DdLIqbkgzKJ/rYqUaN1h3LNSYj4h878w4+67mzGB2CuBV5BbbrN9eGYN7MGkcgH99SmKHsqtIfe
 ZwxUoiLkyMEagkRodgd+oOlVkK2n7/i75YHYhF+fNzOxnHR8xZhO9uWhWtQdpISHiTsPS7g6j6j
 oH8JPCGeXxKfZM1kFLQpJVyQ0AuMsec9YfNNOcxO5jpayJCR23z/1ysMq+gW+SgAdgmgxRnJlp3
 wHUou+WMWAaxB2Pk/OA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160076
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

On 2026-12-08 23:57, Pierrick Bouvier wrote:
> Replace global address_space_memory with a private address space,
> created from system memory.
> 
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>   hw/dma/sifive_pdma.c         | 24 +++++++++++++++++++-----
>   include/hw/dma/sifive_pdma.h |  1 +
>   2 files changed, 20 insertions(+), 5 deletions(-)


> @@ -122,16 +122,20 @@ static void sifive_pdma_run(SiFivePDMAState *s, int ch)

     const MemTxAttrs attrs = MEMTXATTRS_UNSPECIFIED;

Otherwise,
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

>       s->chan[ch].exec_src = src;
>   
>       for (n = 0; n < bytes / size; n++) {
> -        physical_memory_read(s->chan[ch].exec_src, buf, size);
> -        physical_memory_write(s->chan[ch].exec_dst, buf, size);
> +        address_space_read(&s->dma_as, s->chan[ch].exec_src,
> +                           MEMTXATTRS_UNSPECIFIED, buf, size);
> +        address_space_write(&s->dma_as, s->chan[ch].exec_dst,
> +                            MEMTXATTRS_UNSPECIFIED, buf, size);
>           s->chan[ch].exec_src += size;
>           s->chan[ch].exec_dst += size;
>           s->chan[ch].exec_bytes -= size;
>       }
>   
>       if (remainder) {
> -        physical_memory_read(s->chan[ch].exec_src, buf, remainder);
> -        physical_memory_write(s->chan[ch].exec_dst, buf, remainder);
> +        address_space_read(&s->dma_as, s->chan[ch].exec_src,
> +                           MEMTXATTRS_UNSPECIFIED, buf, remainder);
> +        address_space_write(&s->dma_as, s->chan[ch].exec_dst,
> +                            MEMTXATTRS_UNSPECIFIED, buf, remainder);
>           s->chan[ch].exec_src += remainder;
>           s->chan[ch].exec_dst += remainder;
>           s->chan[ch].exec_bytes -= remainder;

