Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BBF6606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QFdgs3Ru;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gGuft3Ch
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdp0l-0002SF-7t; Wed, 16 Dec 2026 08:25:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdp0g-0002QR-Mr
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:25:34 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdp0e-0004CD-AD
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:25:34 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbFse3909898
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 13:25:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 k/SaSob7oiGTmKLwdq730C7qXROjuyVnOEjx9yOI0QE=; b=QFdgs3Ru1ghg1tJj
 Wbq48zFyp6gxc2t56jHRO6qqgE+w6jBV5vdghL89CfQSHd47DndPD6OucB0qIdTV
 ANX9BNOxoTU72LnrgAIyfu9XMgYc+LyGiiiCEfmYrTb5D5H0mOJZQeSxnG3od7T/
 kCtbtRr8xRJGPRiZxk9JLq3G5J5+PrgAsfW0LIaySIihp043LYotqCULaxvnBm3C
 TIQbHWa1+Fi6IxsafC1Whi9wiKgt5mQXrFdY6aPGQKq7Zvm2zvkSOHdKJnp/rW+I
 U4FYHmn/OhDmgXuMRMocoB+6tOkZ/S5KSbvQ41xIwqJkMZasIYE6BFMcC9BBZEPy
 LFINAA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com
 [209.85.222.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh2wbg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 13:25:29 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id
 a1e0cc1a2514c-9907539aff7so1276626241.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 05:25:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797427528; x=1798032328; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=k/SaSob7oiGTmKLwdq730C7qXROjuyVnOEjx9yOI0QE=;
 b=gGuft3ChfwAHnvbdzo3ti4ry4XIjnSODsAb7lPjxwtKv9QWTqkJe7+LFiRIoYGsGst
 gNn7BqyR3ypzmAQIC3AUeDZGFUHRHxdAOInpg1AEkxjsVE1LYYFhjTmhMiUF4ocr/8di
 sxSsMVeW4RFPSSFUPTtqpXHyJKSuOuzGVeoHLJoBheECs4E4D3exNs1t1DMUX+RClx4G
 uMxqlrkIzVe2ge9PPhRIoM7xvGLPIUvx9g4cMhS8OY4slYPQpAlA2bGz41ibC8wxjINk
 /Ry0fgjNL8PlkWeidg5Z52/73k/ya7aS6Jm3yRW4q7f4kIFvi2BUK5PQNndVsEKGYszw
 G0Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797427528; x=1798032328;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=k/SaSob7oiGTmKLwdq730C7qXROjuyVnOEjx9yOI0QE=;
 b=WctdvpGEveE4fLTyDEvtlBVQqCZDw7Q7zU79eLmqHe+utYL3WwJjt0z2LKjuhD3YAP
 nHDRoegNCC3uekeRDicxFI106nzuKu6wf0WQCzypRnt++lqRrwbs2vdM8+SHi1YN49hW
 xNGVOeFOEL86y7Ex/Kg93ncGYcrHAOgwiolE7pZOdHJSQ3XcNeRfQ2UkLZPFKZndEH52
 YwK9ePIaOZRlRZCg5FUs4BmfE2Q2AtN/Ylo6fhXu4iLmXFNJjn3xh8HGsYMMJY02zVus
 MqcJAH3wflZzSaJXP0yVdDQ2d5UzK94rHDO+YUKTJNcZW6k1wJ1eUQECI80xs1lDBajX
 cPgQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFJ8lcugbPhvp+5+/9ivU2v+vhB5iFANot4LmY4hAy1FDyBcYa/EXl6ooXFWHdttsTZKMJJTI9fUXeu@nongnu.org
X-Gm-Message-State: AB4q+uHW5zemz5snJshvBn/+0hPFsaUIngJ3nLwoZaXnpd+uXJypGbql
 b4RJfP5U81zC79Yv4wZrbG7S5RgemSQ0DQKCI+iEVK2OUEmUVOgMozNUbZut7WABv4wzSPqvLfl
 m1EzcDfQUdvmR4XUheOKRNJk9DaEt8ZQPBq21RXSmjQ+gAPRRV+rI18YPcA==
X-Gm-Gg: AZFdTZeX5b3NPGRHerrdKWNvOnjTuT2CVXHHetBDxQYviywLFv7yU4btsmHbAX0RbEE
 rPgfggURvpedHNE5YR3+UnzPUix3JEy3qIqP2ZWgFSdCe0j1ZsoUIly+HwDWQ2y9uXhP21e5+Cx
 1aoZeEJKnebFOdu92itZjZ5uh5weJ4dWS10HEKKlBX2OwXLZOLsKRYx9jXAwnw94gkDxKvBKQRz
 Mb87mEwvaCO2/igPmYBXg5TkvkmPYmF9lLmvwbf3bYja/CTlEod2wDTnp6iPHo9GaZC4xfj7NPH
 AUfaX8ptidjdoWQm66N2JcwpdPyc1x+oddw6TrXMPaulAAw7BcwM7m5FHu2LnwOHnVdxtrHY/ko
 6deBGxwli9N9y1H8lLDA5+Zo2laMUaVAmM6YJXF4dMGevHdUz/jzY9WCgsV1NJPOyUcy4ZLpciv
 9rSP6FUYh8MgVdZZTXUA==
X-Received: by 2002:a05:6102:448a:b0:7db:867a:ef76 with SMTP id
 ada2fe7eead31-7dbd25d815amr882133137.24.1797427527899; 
 Wed, 16 Dec 2026 05:25:27 -0800 (PST)
X-Received: by 2002:a05:6102:448a:b0:7db:867a:ef76 with SMTP id
 ada2fe7eead31-7dbd25d815amr882124137.24.1797427527481; 
 Wed, 16 Dec 2026 05:25:27 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c573sm5862044f8f.22.2026.12.16.05.25.26
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 05:25:26 -0800 (PST)
Message-ID: <3b025169-4f67-41c0-9f09-1c568666e9a4@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:25:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 05/15] hw/dma/xlnx_dpdma: add a mandatory dma link property
Content-Language: en-US
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <20261208225801.1458801-6-pierrick.bouvier@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261208225801.1458801-6-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: aWce56erQI4G2b5fHlFqpPmiMhiIu0BU
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b229149 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=QytKD3D7lLeA-L0ojrsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: aWce56erQI4G2b5fHlFqpPmiMhiIu0BU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfXyQablKyz11RC
 fpVdr9yQTRurfBy4LNHHmafSrHHRCddvf82D4484SDNXikOtYxxBYHr1VO08QTKcIhfRYxNOJXc
 e4QH2YJcQLPGO7xlFw1W4yJRDfuEw88=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX3y9bQijv5B6R
 3RQ3F3R/YunzlMRODH1d5G6YpxmP3jYZCrtFk561MlM0hYF0ntjeavodc9s9zZ1HU9Sy18KFIuc
 FJkTb4mqJnWWcAnLO9fvqU8mItoOAYBS8iy/2dA7BFLmOfHndtorAWepfecWLTJb31TE+F54oJc
 KgZw0zfEc0STN7WWnXZGynFHHSR7w2MjG3pCGoi4j/PbxBpLSOPtMsJoYKvQfo6MFjGXNcmju1F
 715J8ChYwHUWt6jZBl75ldC1968J7uIgLGLI0Sh3QVWfNxtotR3DikEB+1ULq+YXlrVQITwEpiS
 xAsqqaneYw2fXQGr+l5LN9eWDnM0VVXQkFdqmhxTcP7PhHQQGIVRhxMW6OPLomxQyxrE7ujcPvd
 SrFo9ng3aGh92QpHskW9DMryqDFxZVTcWqqThKFuT7GSIdo6/t4MHePYdgA97PQfpjRghDfbPJX
 DHrLEK/UmHBX2C2Zzmg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160053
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

On 8/12/26 23:57, Pierrick Bouvier wrote:
> Instead of accessing system memory, add a link property for it.
> As the device is not user creatable, make it mandatory, and set it
> where it's used.
> 
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>   hw/arm/xlnx-zynqmp.c        |  2 ++
>   hw/dma/xlnx_dpdma.c         | 15 ++++++++++++++-
>   include/hw/dma/xlnx_dpdma.h |  1 +
>   3 files changed, 17 insertions(+), 1 deletion(-)


> +static const Property xlnx_dpdma_properties[] = {
> +    DEFINE_PROP_LINK("dma", XlnxDPDMAState, dma_mr, TYPE_MEMORY_REGION,
> +                     MemoryRegion *),
> +};
Looking at "UG1085: Zynq UltraScale+ Device Technical Reference Manual"
the DisplayPort Controller chapter (chapter 33) says "the DisplayPort
controller accesses DDR memory using the XPI port (slot) 3" (for
descriptor writeback to DDR). IIUC there should be a SMMU TBU, but we
are happy with direct DDR access. I'd name it "dma-axi" to clarify this
is the DMA AXI master interface. Bonus renaming dma_axi_mr / dma_axi_as.

Anyway besides the nitpicking naming review, the logical change is good:

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

