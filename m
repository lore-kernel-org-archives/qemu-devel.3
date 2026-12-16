Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 512E4606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C03Q1QDc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TQy3BX8k
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xduVf-0002os-LG; Wed, 16 Dec 2026 14:17:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xduVb-0002o3-3J
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 14:17:51 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xduVX-00081g-4F
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 14:17:49 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGFpM5t831879
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 19:17:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 cNVuI5b7S8s2/QTqCL06tlDtJWfBqnBEVGeC/8Ihoo4=; b=C03Q1QDcKdt7WY+q
 0tei5NKNCVZcMD75xDLAECqqwhvKwiBpgj94ST31Tc2AqVNApKp/enfJmVUV9i8U
 uTX/J85/KUg2DAMPQE9aLPIn49HCGX4LcdLpnEKHrRDa7j9B29ZLHdOwOx8fjCC8
 +hV5otrdIDnhEQaBEAb5XGp26Ut/x7ioheRaxGTxMcFRo/BCgF53Blq8az0m6Ycb
 hwHKlZSe/oUIIC+X5ITaiW8WN6KiJQMK2DZ3U+BRBRpfPUgjTEoWGA8NC3kzBIzN
 QceU1hWhJS1jH/VhW0IfacAYT0BaVqHD4bS2V95mFOyp1m1Tw+RAwNhlIImGslqs
 Jh8ogA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0jfsq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 19:17:45 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55eaf4e4f92so10563581cf.3
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 11:17:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797448665; x=1798053465; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=cNVuI5b7S8s2/QTqCL06tlDtJWfBqnBEVGeC/8Ihoo4=;
 b=TQy3BX8krijbfMN72E2vqbfxJtohVlUOUxsDW55w2rBsnP/Pqg7VaNzbar3aMsaWbp
 0ivhBqO0F3NrNKuxfkiXBmHPZi8V1DceqEczUEHua7lA38fut8fXJQydrXLjB6fs1Anl
 qfCcSUBM0/c6CDLMVb2Fne+AdFSc3yDRNjRyHlpaAWLN1BZ1dabCu/TWYkVUxogRpsRW
 wrbxd5KZ8tg0RZYRa4Zhq9C4W3URMGd2DzEexPzAmWJmitoGNlBKLc2BwriqPLRAjG7W
 As4qfr+zmYaMkXkRNiNdWwpqsVDncvhFnDM/ZHOgjhoKICfFP/P8gGXwRyG3sSk/fC2d
 JCLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797448665; x=1798053465;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cNVuI5b7S8s2/QTqCL06tlDtJWfBqnBEVGeC/8Ihoo4=;
 b=WvTvPhDthUVKlV/ZcbNyOh9/IbDUYeQdu9HhYWMUGbnIYGhSL7A6zrPpJ9kfhJhkZ4
 5DNEkWnTG4ZMUT49y+s51/NEZOwlonXoCglKR4tWv9fSNy32AFOuXaNpRRb6eGsHaAmu
 LB9oB2p15QBhCnKFQ0HC74rCmcc0aehHVPdLZj4uN05Thp31DHqC8g/a8E9xUEKda1Bb
 UNOWjcYqeF9Ja0vHyoJYEPyetVeOW0nvHq1gWDWTWn3MQjAFn+Wg9OX8dsZfUw4i3nAF
 aL37fe279VPTe+CbVc0Xv7Xqu112bYM+nMAeyK2RNg+w2DT5QVREgDssvQXybeIpzcrU
 i4KA==
X-Forwarded-Encrypted: i=1;
 AL+hErGH6Wjnu8mdVC6q1pZQyeCSJnhXH1KPNH+qTqeX/1EagKdHGmrzrcTTqep7eKHUdM8vS3+6FfSs9i2I@nongnu.org
X-Gm-Message-State: AB4q+uFUPLrUuzkbUeOuJi5si+XvoyTe/O1MnjXnfx1hZySgusY4MOEL
 q3C2/7k8vQhnerioVtgi9Rp7Y8VpUv6BzL7liELolaSFwvD6oPf8Cw1yB4+tYlD1xedU4iiiinX
 bLjjIgNmzYcbgEbdh8vAkxowhRwHubk3iwNPZd8P4ExXSBgDA1URSnnaTeQ==
X-Gm-Gg: AZFdTZcrl8tTxCYiFc+VEEOw8iq5Fld/c2d1NO11PjvqkS3vOne1Qctw+EOLnP/+Dix
 fvVEs/qzfZqvTxsIOTBsNNuUXdumPnW0OwAByP46BRTOeh9RE4zSEUKEqaFXA3AR2kTN+3SFdqp
 3v62Q9uH5Zm888ZEgUca9U2lawPqdnsha6vqAKM8cDp1PSgGmebthFuEZxajCymjoskRDssvn19
 fK0sg89AKAP3vtgKX2kqIii4HP2hwO6g5895WqdFZ9iTdd7SwX633LvnMj+BFBy2wO+fJblnxh8
 C/hmHNduQjTXGTi6+vndih0WwJJ/kHsPxBssFC8yX/i5oC7+catMEvngpNgmn35Lg4dO5cAtpmI
 X3XvknRPmxlph3Lo9Y5XqIjj9eePx4NSnH2YswivSpa30uTs5VCkt+invrbTHl9h5JYd4sg+6yS
 1v9qhRJQ==
X-Received: by 2002:a05:622a:346:b0:560:414a:558e with SMTP id
 d75a77b69052e-560414a5757mr55370651cf.43.1797448664650; 
 Wed, 16 Dec 2026 11:17:44 -0800 (PST)
X-Received: by 2002:a05:622a:346:b0:560:414a:558e with SMTP id
 d75a77b69052e-560414a5757mr55370021cf.43.1797448664012; 
 Wed, 16 Dec 2026 11:17:44 -0800 (PST)
Received: from [10.111.129.99] ([212.136.9.21])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c8065cf6cdsm2099945a12.36.2026.12.16.11.17.41
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 11:17:42 -0800 (PST)
Message-ID: <de4efe43-cd8a-4a0c-8a20-b8c6bc7786fc@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 20:17:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 11/15] hw/dma/sifive_pdma: add a mandatory dma link
 property
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <20261208225801.1458801-12-pierrick.bouvier@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261208225801.1458801-12-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: cnNNMzS4a_Mlr0_SRdRqAuD4S2AdtkLS
X-Proofpoint-GUID: cnNNMzS4a_Mlr0_SRdRqAuD4S2AdtkLS
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22e3d9 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=/bviTfK1dmy+WGcHzWQ0gg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=wHCFQBtGBRN5nLs9CcwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX26gVTGbvvJhr
 JrtBJgWyO8OsX4oJZH363mpXwW8iPxVnin3mYt+cnFfBrZxLQU3rGsngx/4e+Msl18aQALdh9qk
 cnyLNUt6nENHaFNFlXVObM7G3GUGgP0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfXxzqo4VJBe9Ty
 /3IUe3ccUMxSeKr6uZxr5o+aKaxekd7BKPbWsPUFyuFDgbEpeQjfXciKIrI2Zv3KGOZ03affaNM
 tP11R3Pj+B8+/lrViVl+SbE/kIFjrln/PTnPbbVlEsAkRYS48EAEyAlx59lKiqaSpAvvlNvX2Jb
 45eG8PEW9V3LdKAhasogJoXuKtpci0BIs+1V2mYC2Qr3Mymhh3wNP1bAm2JRYOqFd6VRM805CKJ
 KEYN4diwWk/Npj5xh1fOn9zdgEUUxjNdIg/nmG11q7r8sPMl8D6nn7Kf5JyfKzLNe/pXP58Rb8r
 y6m6AZMsFouHZ7XErFSuBGUHD/g3xbOP13zkKdgHbj6nWJG90Uvzs6nvy9hA4htFSpdmoKUPjxk
 5t7o/2+ewpJCicITuT5qk/N05PZpbl5DUDestQz1tewRTEodjoqNLrVn/fNlMtxbO2aIoI907dn
 LVIyIZP/2+Ozc95ponA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160076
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
> Instead of accessing system memory, add a link property for it.
> As the device is not user creatable, make it mandatory, and set it where
> it's used.
> 
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>   hw/dma/sifive_pdma.c         | 14 ++++++++++++--
>   hw/riscv/microchip_pfsoc.c   |  2 ++
>   hw/riscv/sifive_u.c          |  2 ++
>   include/hw/dma/sifive_pdma.h |  1 +
>   4 files changed, 17 insertions(+), 2 deletions(-)


> diff --git a/hw/riscv/microchip_pfsoc.c b/hw/riscv/microchip_pfsoc.c
> index 27c7c42231a..2b3786e309e 100644
> --- a/hw/riscv/microchip_pfsoc.c
> +++ b/hw/riscv/microchip_pfsoc.c
> @@ -297,6 +297,8 @@ static void microchip_pfsoc_soc_realize(DeviceState *dev, Error **errp)
>       g_free(plic_hart_config);
>   
>       /* DMA */
> +    object_property_set_link(OBJECT(&s->dma), "dma", OBJECT(system_memory),
> +                             &error_abort);

Same &error_abort use worry.

>       sysbus_realize(SYS_BUS_DEVICE(&s->dma), errp);
>       sysbus_mmio_map(SYS_BUS_DEVICE(&s->dma), 0,
>                       memmap[MICROCHIP_PFSOC_DMA].base);
> diff --git a/hw/riscv/sifive_u.c b/hw/riscv/sifive_u.c
> index b7d5e7b4dac..12e5180efa0 100644
> --- a/hw/riscv/sifive_u.c
> +++ b/hw/riscv/sifive_u.c
> @@ -820,6 +820,8 @@ static void sifive_u_soc_realize(DeviceState *dev, Error **errp)
>       }
>   
>       /* PDMA */
> +    object_property_set_link(OBJECT(&s->dma), "dma", OBJECT(system_memory),
> +                             &error_abort);

Otherwise,
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

>       sysbus_realize(SYS_BUS_DEVICE(&s->dma), errp);
>       sysbus_mmio_map(SYS_BUS_DEVICE(&s->dma), 0, memmap[SIFIVE_U_DEV_PDMA].base);

