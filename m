Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC6E6606A321
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 18:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vi2HrvsJ;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F6RL7iv/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdtrx-0004Rn-0R; Wed, 16 Dec 2026 13:36:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdtrv-0004RV-OF
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 13:36:51 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdtrs-0003cg-Mz
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 13:36:51 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGIXNP21832278
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:36:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /KGedvC7SCrtFCQ93WSWX7UxLHdODqIwJ5CanP+XbcQ=; b=Vi2HrvsJw/H/e1Ny
 m+H8JrBWGJdRg9PK6lhDtM4ck0eRM50UDjR/OEIEDs22Nak/d0u4MDQmFHhhlnwj
 QblI01QkDhh8XL/Oy+Vc2J1sDGJBfE4376WFyxlJj2Ltlwu2mFX3BQznK2WyTbrA
 LMllklMxKgAWHekt5yxmZKI35IQjI4vcCqqXHs6IBfG+4Cs5P1zwVjVdq36IC84s
 VWPznT+Gmh+nql/RxHD+HQRogmjs9XE/sr1kVoe6r5PQBH4T2m9xrAG762xFNXiJ
 icYPxvRTHxIgDlk7nu1Oc4pRMhX56f0tcqUmC7A4bgGmRUKoaUTd/nrelRHLVLnb
 ZQTpxg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01c80jh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:36:46 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55fc89a25dcso6354881cf.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 10:36:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797446205; x=1798051005; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/KGedvC7SCrtFCQ93WSWX7UxLHdODqIwJ5CanP+XbcQ=;
 b=F6RL7iv/D9DRAmg1gHWJd8WrsHZo7nM8FohUy8L3Fv1+qTVyyIoBi/tSFZ5yVj2cwu
 UKRyHY/bbgAOuMrNapc/jbhUduH5qD6wpo2EZWK5xNv9VkJy5Bv5Z7hVUohIzdCFh2nb
 CAtfjOUSFGFRLjEOcZ6Ci0hn/0H4sL7Vu5UNCgR4UiZVIzclkypgpW6P5v0fjdfJc3LI
 unF3jJEu/tDbiIBmFimF6kbEHaBqqyM+mU5BTkpovOHHNHOY+/5VahohWK0JHhQcxMKm
 2+N1wkg4bLC2J61JFyciZUz5igOC/qSCzhgAIQ4JbwuPYTyuz9qvKFIZTu1vXvrR/4fT
 pWoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797446205; x=1798051005;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/KGedvC7SCrtFCQ93WSWX7UxLHdODqIwJ5CanP+XbcQ=;
 b=m3t4L2Vj9TxvavzAdoGw3daoc1vi0lTa9u+9UJwjWhOPdo2FjaKXGqgu7pOnc7YijZ
 rvZUxdso7jNUxRK7Ng9eXO7JgB/aSxYRo/CdrfNxfkxk39ISDR6V/04Jajprh3LTi3Bk
 bZgkx4FnDTLx954eVOtY67XLAHBBFsJ6aL5SZzFnWa/EUiIuUX6VR59CmxGjKrHjHBQz
 oR+Jm1voicqMOn6e6pXCAo9OcKMIs5GTcxe/ilcHpaJEMCHHsp+i28TI59RBz29GyHdW
 tabYva9YSvPdtxlardjIeOaNR/1VIRt1vfXlw6vsnKJWkee+9DiWcned2GFeHsmCNs8o
 WGUA==
X-Forwarded-Encrypted: i=1;
 AL+hErE/aK/6XL5zbCxKimuaZZGwUYTLlqV4HHE55xfwIrfi45r8slUByD/PV/Sq1xHj/FNTHh/CSPkD2SmF@nongnu.org
X-Gm-Message-State: AB4q+uG4kquXck4Wz4Yfj2M2aIwYwFwap3AUAdzhwnVTyLkOLcy9ehKq
 1YAHFdHQWdJz5ZkbbOuWluo74e4ooZ8C+k1DhvFGVjmL7IaLoyxrLRxArhBZKlP1PEPsV8r66Yz
 1jIUGTo6SZ4qR9zNhC1S+LjNN5i4e8gUWZCXqy89cYskkppYenvNDgjYp8Q==
X-Gm-Gg: AZFdTZcEsiMlWLG6/jOV9GMr58y6gTq8pkGdeqGg02cORnAcVPemWVMM8Eso5Wc2TsV
 DnexmN/V7R/of/5jMu+VPPnCJHLa/SQc/elmRMMVaPkwBYJzqM0Tjz5z/U6QNDIyZGyIVAPIDGp
 wDxb4m8Aqh/RO+mhUVDAs66hARCzVPcs9Cyc2uKxb/Zl9GkYmPkyA/EVu9a93gBQEWwcZCvIgp2
 w8oZMgm1KN3DpK4gV8XsSJ2O/ZI6bvdLQTtGs3mSeLJeHwKyJdUzRuLgCsSPZEL+3uJyBrIeTmA
 ocqQ0umGGY5v6P+rTgAKZnI1EbGW6rEzuueb5wHXIrBHHIAWRqkMDtYJtkSzIVJRFI8pS1Z6qgA
 RTFQpMKofo2g+EoXtgbu+DiCRZDnVtWbMeF4B0quhmkS9q1edhe6rDGfeaXpbFw2uGTR46HBmXX
 uQH3Lr6Q==
X-Received: by 2002:ac8:5f09:0:b0:560:1f4d:d469 with SMTP id
 d75a77b69052e-56048db5059mr15912831cf.38.1797446205519; 
 Wed, 16 Dec 2026 10:36:45 -0800 (PST)
X-Received: by 2002:ac8:5f09:0:b0:560:1f4d:d469 with SMTP id
 d75a77b69052e-56048db5059mr15912421cf.38.1797446205072; 
 Wed, 16 Dec 2026 10:36:45 -0800 (PST)
Received: from [10.111.129.99] ([212.136.9.21])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670eb1b43sm103807566b.41.2026.12.16.10.36.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 10:36:44 -0800 (PST)
Message-ID: <fd51bfb3-d79a-4db6-b7c1-7afcfc1b47c4@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:36:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 15/15] hw/dma/soc_dma: use own AddressSpace for DMA
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <20261208225801.1458801-16-pierrick.bouvier@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261208225801.1458801-16-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: sNvZZ8Pv7k2x1YHinl0_677uYJHAMmQe
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b22da3e cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=/bviTfK1dmy+WGcHzWQ0gg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=KdQ6Rig4SclTT7E9dogA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3MyBTYWx0ZWRfX3qUMok+AxFfM
 ObTCMuuR4nOyRdfdsGs8kLKNhNh6g7XqI2/Fw9SYWdEifKCkUwZXDPgdPHkWl6huhGsKioXQC62
 h6po5eb1AnSVHUMYLSO9mL4ptPqaz0Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3MyBTYWx0ZWRfX+2XogbDV7L3u
 a3H/XhdjBYtTcSwjkCZj3TrubvZSfSObuW9v2TrTc9Ldpb/o8DHsOB2Dc7Wxi95+bxoLIw/jZ+9
 xvLlHXc5M94rqLN5DdWTQvEtgd72zpuKK/0tFiKI2ee/3r9X+XPGFzA/+b5OY7PG0A4ODDOK3I2
 T8ji9sqftvOhyWV5lomL+7e0NpAcU+OeOuG7k5JlX7tiCFcuH4m796x5wiNOk8XsB033RIQJsxA
 wE3TIB07hKRPJ04BZtudX5B2/RZz75TxfpaIPOBJnquZvOh+CEMYrc7EKn4g9C7GI+wJpua3P5h
 BFOAI7PDvsMLAueWc51+YeFoOYeyC894c1w5B8I3OPbMfo48LzGCfRMMSKss4hOGoR4Be0neIjl
 Fm+19EyQi9gxzhAxnJOb9G9Nak8hZCz1524bMp/OBQSZ1OwtPP15zWOgg3QW2IUxpBT7XsPkqBd
 F6/UF05mGs0xa9Z73Lw==
X-Proofpoint-ORIG-GUID: sNvZZ8Pv7k2x1YHinl0_677uYJHAMmQe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160073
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

On 2026-12-08 23:58, Pierrick Bouvier wrote:
> Replace global address_space_memory with a private address space,
> created from memory region passed in parameter, from omap_dma, which
> originally comes from hw/arm/omap1.c.
> 
> Since none of the devices involved are qdev (no realize/unrealize step),
> we never free this address space since there is no deinit step
> implemented.
> 
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>   hw/dma/omap_dma.c        |  9 +++++----
>   hw/dma/soc_dma.c         | 14 ++++++++------
>   include/hw/dma/soc_dma.h |  4 +++-
>   3 files changed, 16 insertions(+), 11 deletions(-)
> 
> diff --git a/hw/dma/omap_dma.c b/hw/dma/omap_dma.c
> index 16575e73b78..8d82b3085c5 100644
> --- a/hw/dma/omap_dma.c
> +++ b/hw/dma/omap_dma.c
> @@ -23,7 +23,6 @@
>   #include "hw/arm/omap.h"
>   #include "hw/core/irq.h"
>   #include "hw/dma/soc_dma.h"
> -#include "system/physmem.h"
>   
>   struct omap_dma_channel_s {
>       /* transfer data */
> @@ -348,12 +347,14 @@ static void omap_dma_transfer_generic(struct soc_dma_ch_s *dma)
>           /* Transfer a single element */
>           /* FIXME: check the endianness */
>           if (!ch->constant_fill)
> -            physical_memory_read(a->src, value, ch->data_type);
> +            address_space_read(&dma->dma->as, a->src, MEMTXATTRS_UNSPECIFIED,
> +                               value, ch->data_type);
>           else
>               *(uint32_t *) value = ch->color;
>   
>           if (!ch->transparent_copy || *(uint32_t *) value != ch->color)
> -            physical_memory_write(a->dest, value, ch->data_type);
> +            address_space_write(&dma->dma->as, a->dest, MEMTXATTRS_UNSPECIFIED,
> +                                value, ch->data_type);

I'd expect checkpatch to cry for { }

>   /* TODO: take a functional-clock argument */
> -struct soc_dma_s *soc_dma_init(int n)
> +struct soc_dma_s *soc_dma_init(int n, MemoryRegion *memory)
>   {
>       int i;
>       struct dma_s *s = g_malloc0(sizeof(*s) + n * sizeof(*s->ch));
>   
>       s->chnum = n;
>       s->soc.ch = s->ch;
> +    address_space_init(&s->soc.as, memory, "soc-dma");

Eh, not worse than what we have today. SX1 code base has so many
technical debt...

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

