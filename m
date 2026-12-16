Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF1A606A33A
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 18:57:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k+zvUhNn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OlHigFGy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xduC0-00025O-5b; Wed, 16 Dec 2026 13:57:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xduBy-00024s-Or
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 13:57:34 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xduBx-0000PC-7c
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 13:57:34 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGH51vC450640
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:57:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 up4vPhW0Q3A2sW7nOD3byDTSFkOsI4DCeZnMsEnnOpU=; b=k+zvUhNnUsFeFCt4
 KcZQPXR3LLhHEfCRh01wrQQgE/nvej73K5QfvmrbD2IM0Ozl6B0GXAmGg43Ucqao
 C/u8FWfp4xFF10XfEIsWrBP2qtSfZdwPy4UK+/iXuIaosOwsgcOKz1O202MVGmD1
 ++ykyNxyJcAFNNrCuDaEUgmdmqs7nm0uiTQNoDXw0T4Hcdb5eiLb5FR0OcPw3BcZ
 BTi0s30m1qE8G6sb2P2akflxTpa3AxHgtmPf44X/LBo/BuQ34/f3DnvXGxlMz1ke
 gMxdYMxCADe3I8Oe5dQvulfv0O9Vl8KeQxLlkrjpjUg4lmWE58EK0/OYtfZEsr8M
 k2xOpQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxggyd-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:57:31 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-5602505b32aso22926021cf.3
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 10:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797447450; x=1798052250; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=up4vPhW0Q3A2sW7nOD3byDTSFkOsI4DCeZnMsEnnOpU=;
 b=OlHigFGync3nUaSIMYT1vH69B6+UPOgpC9D0JbDo4JFoCC2GsuHgbaYR7OJSpXu34p
 SJumJFFTeI0Ud8l46MqPvJqcgPJm2UcvXh5186Lsyk6b8TX7X2c7y6fjkvpOVZWTz2JL
 Fva4k5eEpXh5wvvUH3s2gnh+lpR1e3XhpieG3qlsIiD6G9SqU4sLfPbwJmHuNhX/SY/8
 ViJqbPkqtlPy7LV+Jrvy9jjBPD9zqVelEAUjJiepsx8dbmFJhA5XzTM3HRhD5mlcwez3
 HEKm7tdBHezuFfH/93hBykoP6+J+hdul20t7YPBl2eg5jBhbBXgiZu5IzFzj11/qylW8
 wywA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797447450; x=1798052250;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=up4vPhW0Q3A2sW7nOD3byDTSFkOsI4DCeZnMsEnnOpU=;
 b=WDUQxxHAzx82lnNZH3ShX7vLdkBglyQCnd/gH/SIp+Ij8Wql3JkvA4AxXGXBedBZFW
 L6QXeFoTxCDYoNsZ69T5a9GEe/djB8njIrUQvnf6IGQXqZ0oo6c/cJrsyD5Ud61HKsss
 ZbfAgYk7To2598EjBFnnf/ZruKKzeuhJVFjYwD9Rocc0duIdu4XpvlIbwWCR/fUx+yJs
 yXoRo76KVqKV7SRlj3RFkBLmTeWBHe5nyxSxxrYG/J67c1k7bU07teMh5Jcw4fPt6i28
 krFsC141kcbMOkjbMCVY2FRJ1IMP03VulxD3KC/qZOlev70G0hbn+k1Q28lczXgvzkeT
 Nfrw==
X-Forwarded-Encrypted: i=1;
 AL+hErEVgbA8RzUZl8XZ5tzfH00m3o1AWJUgdkP1zQzhpUQlGS8HyIz45WtLAKlOETCWyqDYCUMzoPL3nr0K@nongnu.org
X-Gm-Message-State: AB4q+uHWxapU6/qMsz0NfuQa0HUygtgtC/HUsYlYXOYk5XJv/JK0C4nv
 GcYOwo2MTBqM95bl0bsWsybzh5xeIeNYARebsyz6qsWcLfdtAyoLq3So53N5iiyFar48Puv4n/h
 KohbSmML+3IBxR19Id4kbFxftVjGbp0roICOZgA1WNHL0groxe1e6Akmrdg==
X-Gm-Gg: AZFdTZdKH5w7GinF3eGB7gxuMqG+33GY2dfnhlEbN4RDEvtM21sZy5AmBUp1MkrQ1qf
 msKl8BZOMNDi9yumjXWKQdTihG4cunqh2Wuvf4xGrCHEE2W1n1il18kfU/TgA5pt8QmxeFBT+4X
 vs2mbNBRlKcrA1X7MBPdkK7Na95Nf0cVrhAczK2jPjhh+deiOdZPUuQ0QNjfreILFD65kJLfgUZ
 SlRVAlheFijhk0IPDMOLDAFw5DCz+7tPaJn0zlfUgh1PZuGEGSBzsBumzzCDA6JDACY3eZqM157
 Gphl2QdKU5GQYDvdsAD9owMLm4BBNtoJMnwAx6OAYcgPefUaMZMbJdPE3cn95vAshd6IaWEYB1K
 YDUwCWERxoU/DIzokb2eUUsspVuEPjhvgTsOJeuUOdKR17hCsPPcY+7vBdpZbAMNAhzsYLk0juJ
 AeQ5XZ5g==
X-Received: by 2002:ac8:5fce:0:b0:560:48fb:1a04 with SMTP id
 d75a77b69052e-56048fba97dmr17948321cf.1.1797447450130; 
 Wed, 16 Dec 2026 10:57:30 -0800 (PST)
X-Received: by 2002:ac8:5fce:0:b0:560:48fb:1a04 with SMTP id
 d75a77b69052e-56048fba97dmr17947741cf.1.1797447449476; 
 Wed, 16 Dec 2026 10:57:29 -0800 (PST)
Received: from [10.111.129.99] ([212.136.9.21])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670eb1b43sm105117066b.41.2026.12.16.10.57.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 10:57:28 -0800 (PST)
Message-ID: <90ce62f0-f1a7-45cc-a37f-a757fb8310dd@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:57:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/15] hw/dma/k230_gsdma: use own AddressSpace for DMA
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-devel@nongnu.org, Tao Ding <dingtao0430@163.com>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <20261208225801.1458801-2-pierrick.bouvier@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261208225801.1458801-2-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: rY2b7SqbqJIK1CUEQXmU-h-GkPR6a6Ln
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NSBTYWx0ZWRfX7KRg0PSLur9w
 OkFkTBnVbHJRX9/SUkdF4ISNKV9BK427imdBKKhFBKFEyhluyU2Oq/tkTAiCJezsOxLwW3/SWHP
 HEWAS3lBCPHPFnqpjP4UjCyfajIgvxk=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b22df1b cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=/bviTfK1dmy+WGcHzWQ0gg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=01193kRFx1eoXNbw16kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NSBTYWx0ZWRfXzZ8jkLNuPHpp
 yfkUPMd3023F0JpUYV7ubxTMqT+zWrvdovAxXbkuIZeIfnV3c+wSNGmlrGnstjnHJBjrcwWbK/r
 Wr2UAtKeWOF9wHc/WfwLGFUPGAvee9dup8Y7T//gdAWWPR0yi2EYD/lyFh4a7F6oJ+3+Vs5PqQ6
 Z2wu4uUS4uxab6QhVj7+z3tBMVSFByQANMX1v3H9UXNHUGhPZBzERxoaLbcvc/hMqNRiraojI2x
 5+zgCIyB6UlaNlPKgLI+pDAD8Nt4e2Cp2xvS9fjrdbHR+egC5qImerk4XpchtmBWwND9TjJR2Pp
 krVqH9qehkS2bC6A3jNCJkphMcwS3D3+Wc52+zq+kUqZ0iCGwId1MxaYCLIiJG2d+3nXbBVv4Aq
 sgdctm44gdUUwiOAgx6/WVMWIiMoHtbL/juaMEuYFIBoZE97fPeSojyB8XFOMdH5cpwev1IN3gQ
 lpzK+1X9sPMqTaWRlmA==
X-Proofpoint-ORIG-GUID: rY2b7SqbqJIK1CUEQXmU-h-GkPR6a6Ln
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160075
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
> Replace global address_space_memory with a private address space,
> created from system memory.
> 
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>   hw/dma/k230_gsdma.c         | 29 ++++++++++++++++++++---------
>   include/hw/dma/k230_gsdma.h |  1 +
>   2 files changed, 21 insertions(+), 9 deletions(-)

Nice model, I wasn't aware of it.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

