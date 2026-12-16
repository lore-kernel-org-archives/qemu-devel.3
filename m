Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C015606A321
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ew0VkKBD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i+Az9cKL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdq5r-0005nM-L6; Wed, 16 Dec 2026 09:34:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdq5j-0005mQ-MK
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 09:34:52 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdq5i-0001No-0b
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 09:34:51 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBb3he3380465
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 14:34:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 5lN8jEfb3S1GrJnfyZGTuUD9zRE/gtAngF/ItyOl5wo=; b=Ew0VkKBDAoTBDtgk
 KRXA2enn5EWdcr6fh9KlxYMsHR9FokLpbx1UPNl1yBjjgaWuxTIgnmA7orH2Sti1
 hml9C+ojczGICORVZTkKDB9w1is8XmcDkg6tXqcoZJfqD+mRqKzSXBb6d8HYzlmb
 a9P82HVROM/qSxLatPN3c2Wu1TKpXOZ1CoM53uq/g7IEy4W+AlrgeNmY1qUGDzRN
 ArGSLBpK4R29H04DrZ4PK3aYZkvhwFVcvzEoTJk7zFF/0v7gRXlQrlh/qTgBQphe
 zSFdmwXnDlSIOQZASMzMp3vMNiJ/XcTmy7sLXZ+Z3P7MQ3Gp1VRm+pUTb5v7BbaH
 Mja/Mg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com
 [209.85.222.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a9j3m-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 14:34:47 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id
 a1e0cc1a2514c-9a1840dc0f2so42958241.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 06:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797431687; x=1798036487; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5lN8jEfb3S1GrJnfyZGTuUD9zRE/gtAngF/ItyOl5wo=;
 b=i+Az9cKL0kR4Qaj3pGDcDKT9v81juC2l5iqvy5bSdy1xYMb4EZKcDXRqKqW/IPWm7m
 pYGEHqoFvgnaf9MGrJEWf0AW41W1sg9udVlgjmrsCOlviQgJ/CJ9i6LXQx/sRAA9NDfn
 kSpUcdENi+js4vmSYtwNG5XzgHtgwRvC5LYQ1DVA41Dpp2KZYOO/LrYMWodzKSgIL2NA
 AHEE7SWOZ670yJXSeK/dnfGXiWkgFUQrKFspVp2B0s9JgnHUcLV/+DksxtRehDHHatEK
 rWl3Rke7504uEv/MNnYjmWfaP3nNmbXuFgMIjkiybwdUqBEs2exZ94kbJj+BAEtNqgEg
 txOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797431687; x=1798036487;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5lN8jEfb3S1GrJnfyZGTuUD9zRE/gtAngF/ItyOl5wo=;
 b=FaXI4BFwiCqmJB5MSmIBwHwviAgXONaph/78Jet7a023zE3FU0e21XcBzRsvX8AgXs
 7OKJzSCEObkn0zjEBltHlvnHkiUK9aoNEdfWmz/lXyr++vkXwP4Hqmu44pWhdVAtK8DM
 uqQFXwP9vJ8bs/XBdGjL2PulYCXc2wfnAH531jacPaU+IYwaEWeKVGha+nQC3Nf3EuOs
 qjHguejiMR0KlFyZ3chH8S64ab1/njRJPZxZ6LjMBQqWnBcqmCva9mz/fSsPX5f3AMgG
 409HYKGmzYkRwvWVNlVZFhQDiWVMp5FJxl/fxuiEbzT+UuQO9iOZYSxI+hH9tHMfk8Jh
 I+ug==
X-Forwarded-Encrypted: i=1;
 AL+hErHZJNpiO5fAs+okoL3DziiQ31bKARyevDzhr1m/HEUtoWIJwDyT1VmnFYrCMQ+vjsDykqELpv8XZnhc@nongnu.org
X-Gm-Message-State: AB4q+uExXEmQ0B0EkGUaz4wXTQLAf1Hq7jpGBPRQB3rTqcEFw9n/5WyT
 ziGjrxQbLCQBPR1z3lkjdLGdSvbvCk1k6TDq0yXyZuD1HIbZMRoP88XndU2hBvAgbir6FC/99kI
 EPngMfdCjZWH47vE6xbT9btnEIoy+VdnUmO5gPFY/X+HSTXAmc4SM/IPRRA==
X-Gm-Gg: AZFdTZekSJP246tDpPjSj5q3i0Ch7wC/ZAfFZyGIGn0CIeCy703b/FDO6WJiOMpTOjV
 u5cgugmjN33PO6EaCCTIK/HASFagziufHGxhuVfKVRKAIiUDhwjDhXp3pnqYO+uv4evsHECCyvK
 F196wIIrqGrCR1TGgay9AVkHcmAy3qf0+qbPzUPp+5RZR67GZZCAh27NM7vhwdmeh57HDK+PfF2
 pnAMk80iW6Jy4iQLSDCTJGoRODnwunZKKsPwDRthl/xbFGM9DmSLYeI/Dz57Chz2ti9IMLRTCew
 q7C4TrbhgI91jF+gz/TSYKFKMRwtgrrlWxqe7v2QqNS6+eYh2LJfB0D6S8gPJ8DBTyvva6VA1UE
 5E1CUQhm0c2eFogSLOSw6+xumB0mUsOY54W9rucWixtsC6gHqXAWiohlYhOqXWOJak5MlCkFPDG
 zaR74Tsf3ABOQDz48GGQ==
X-Received: by 2002:a05:6102:5348:b0:7db:cc9f:3faf with SMTP id
 ada2fe7eead31-7dbd033a866mr1258550137.30.1797431686853; 
 Wed, 16 Dec 2026 06:34:46 -0800 (PST)
X-Received: by 2002:a05:6102:5348:b0:7db:cc9f:3faf with SMTP id
 ada2fe7eead31-7dbd033a866mr1258535137.30.1797431686291; 
 Wed, 16 Dec 2026 06:34:46 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89efe9sm5888189f8f.20.2026.12.16.06.34.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 06:34:45 -0800 (PST)
Message-ID: <6e768cc8-5374-47af-942f-0a1987b23e68@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:34:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 08/15] hw/dma/i8257: use own AddressSpace for DMA
Content-Language: en-US
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <20261208225801.1458801-9-pierrick.bouvier@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261208225801.1458801-9-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b22a187 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=KdQ6Rig4SclTT7E9dogA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: -EnR5zuuczmCougFpmoTcZn_Ifnweb-D
X-Proofpoint-GUID: -EnR5zuuczmCougFpmoTcZn_Ifnweb-D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfXyfyY5ebO0Tlb
 asgZlEh1Ngi3ri3MDZcJPwWqAVWtxcu/43azNdrXw743Hxy2Xg45CmoSj7qT2RhP3VSQDBV/0vi
 TH5O0aUbdU8yChU4NWjFti9x1tUfRGM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX6/NVXtTemmX0
 ZsahBuWna72yYJvm+mi8Te7K2/zWS4j31336S7fKdex1psPCT7DaVNbSf0Hp3tBDMozJNUIg0GG
 99kdww2kt0hGBfDO3DG/zZv0Rco/51dNWtM9aIfjH0j0DMAylHUJv8E8k1GC8F/1TpOLayqGFbf
 +FP0YyfyEBr4egMD/FxsyxU2Xlf88fNOiZQYro37H6K04yXLqU8mRzwA4uXK0bsw6KNoV/qSc/4
 m7ulc41ngkDR+Ony5WYa9TZV370QMz8w41ZX6sAfaptf6SKpdOITI+mppMltMLREzUVvQJLpMMu
 vaqbdxt2K0GPkaQFOm4Z244bUkHBt1ZJgxz6i0AALXcmIY7qvIBnlLyxVS8Sgwkz6KS3qVVdhky
 zy+eiCtdWvrrjcVJS8eGUYEINk2/5PpYpPidj76KfLkWyI2ku0Y3RWKwmovaJWt24E6ukKClREr
 njFy3N0BghgKCJUV83Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057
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
> Replace global address_space_memory with a private address space,
> created from system memory.
> 
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>   hw/dma/i8257.c         | 23 ++++++++++++++++++-----
>   include/hw/dma/i8257.h |  1 +
>   2 files changed, 19 insertions(+), 5 deletions(-)


> @@ -435,7 +435,8 @@ static int i8257_dma_read_memory(IsaDma *obj, int nchan, void *buf, int pos,
>           int i;
>           uint8_t *p = buf;
>   
> -        physical_memory_read(addr - pos - len, buf, len);
> +        address_space_read(&d->dma_as, addr - pos - len, MEMTXATTRS_UNSPECIFIED,
> +                           buf, len);
>           /* What about 16bit transfers? */
>           for (i = 0; i < len >> 1; i++) {
>               uint8_t b = p[len - i - 1];
> @@ -443,7 +444,8 @@ static int i8257_dma_read_memory(IsaDma *obj, int nchan, void *buf, int pos,
>           }
>       }
>       else
> -        physical_memory_read(addr + pos, buf, len);
> +        address_space_read(&d->dma_as, addr + pos, MEMTXATTRS_UNSPECIFIED, buf,
> +                           len);
>   
>       return len;
>   }
> @@ -463,7 +465,8 @@ static int i8257_dma_write_memory(IsaDma *obj, int nchan, void *buf, int pos,
>           int i;
>           uint8_t *p = buf;
>   
> -        physical_memory_write(addr - pos - len, buf, len);
> +        address_space_write(&s->dma_as, addr - pos - len,
> +                            MEMTXATTRS_UNSPECIFIED, buf, len);
>           /* What about 16bit transfers? */
>           for (i = 0; i < len; i++) {
>               uint8_t b = p[len - i - 1];

Ouch... The decrement path seems completly broken. Both RD/WR. For age.
Pre-existing.

> @@ -471,7 +474,8 @@ static int i8257_dma_write_memory(IsaDma *obj, int nchan, void *buf, int pos,
>           }
>       }
>       else
> -        physical_memory_write(addr + pos, buf, len);
> +        address_space_write(&s->dma_as, addr + pos, MEMTXATTRS_UNSPECIFIED, buf,
> +                            len);
>   
>       return len;
>   }


