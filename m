Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27DB1606A330
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 20:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mP0MxCQJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kOXDDn2e
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc6tR-0007uE-MV; Fri, 11 Dec 2026 15:07:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc6tP-0007qC-JU
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 15:06:59 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc6tN-0007r6-6C
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 15:06:59 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBH4Fqg4071244
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 20:06:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 mFEc2HjJpQMuaypgmwFQJV/X8MDpW0RozTKvqjyIgFk=; b=mP0MxCQJJt0ou0Yx
 YkUcq2TdiNvqpFLa1pWyVAjO8xIzevLPvJCGCKdnc8Jgh0xWsw1ae0xbfpwEnX78
 bGcPdnFA3UpWUH3adeYnvG65tIXyhOjrOR5a2Qgy8QjAoiyJVWLSxAFii9McNbbn
 FA+BqO3yFSnKxQZXldafFPzN9uy6HA2voy3ESluo9yeyvLwfsuJZEuGXHPIF6G9M
 DvvFeqo5FVYsMqLa/KVBns6AJkh68AJDe1mSGwkiU61QqvjQPWTJq0ytA0xW74P8
 pPUErlAW8Ub3THBfBe/rIVxueRuzYA932H+39tJB3DN/qmDb3vJN9FEtYNRnZuQl
 LPsJtA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgn8h0nks-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 20:06:54 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55ca6405c20so16884011cf.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 12:06:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797019614; x=1797624414; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=mFEc2HjJpQMuaypgmwFQJV/X8MDpW0RozTKvqjyIgFk=;
 b=kOXDDn2ePU7obh6b5fjdCoVtIh+2D5jedVWshnUypQqvaqEvCTuZrAqXFLJa90mCIL
 TVXDCSLA+jr2Tr1TAGydikN+GIlI1y/qbHLEMxs25c383Z5YBtxRqvEqWimdqs/AaRoM
 oXiX9a9nfrbuQAj2AfGVZsqBNOEuJHMi6XaK1keUZq1c7ye6uFcmoMs4S509f6p+pgax
 R6gxemAwQVu1djrdnraqLpj20b3ieDOr5BGM27Y6USj0kpDHJeyK4dO6R7PZCI1BsFo5
 o2g0zXBSk7qgQqMo4S/b5SFOgMEh/byjc7abhVse4ts9d6dNKs0GUDCqe/T5XAVPJ4lZ
 ynsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797019614; x=1797624414;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mFEc2HjJpQMuaypgmwFQJV/X8MDpW0RozTKvqjyIgFk=;
 b=kz2heZER26GOKLejdj3+g6mh1GFuYSfKMKio6tIygpHN52ve2hYmrYfgsChyxs6LO5
 y5erWfPBbPYig30Mpou0pekg4xd+qt8CrQKVMZTFcdEEV0vAnlDUKMtr8TxPgZtBJfHz
 +e/lG336AZF1cNBAx7/5D5jNB8Ifr/mGE7eupF8x/hr/YhiybENwPMZkjDfAYa7tZi0o
 2kYQ2DiG+OmHkrB1wFBoun6I1mrz4/lio9oZuA6RbzE7MO1YhsjoshGcd6Ok7dfiRlph
 Klr2fhV32Ygj3N1yDyNMm1xfPGwhME1T3YztXsVqEI54+X+8Z8ysOK2T/TbemAeXQ5b/
 I/9w==
X-Forwarded-Encrypted: i=1;
 AL+hErHh8RjcTUlLD0/13Yina5oHgOwD+jJ8+qnuabEb0Ob4/P9gnJPPnbyAn//YjJAhmnrNgfgs1v2Pul/o@nongnu.org
X-Gm-Message-State: APuU4Z8eDkWtmRo+X6bksi33azHf4RTElldEVNz065CuMNA9L4JQ0ByG
 OnacB7vByOIefZFCaZvnkVkO4Qsv5k15Hn4iyhi4Pr2Z/+9n4jDa3rIvP4jq2lS3J0Im7srM1F8
 1YwIK/sD6ocX+Uvi7D7SS5QnWL8VLD3Gc7aG+LXJGvTucp0YK5jUQT/5GGg==
X-Gm-Gg: AZFdTZf6YYj+CVnJhWF6NtJTVlqz7TiItG96wJXY3o50CvafrycTZjmjyINbVfV5/zP
 0Nlld4Nb7emYQslBkWM496i2aivX5RrUdqsguJjzD8bAuk/qCwH+PPuD3KCDMn5yuw+vd1tYWli
 zhAcnv5/HyPILqMCpNub0Od6JJtiigY2kcnUbh6UzQgGL4GonKHGiT5Pw36qkuO1x7pW/Z0bjpx
 zfGOvAzudnmgQOti2+Tu/WsD6AuIJyxXU2eu+kvWAd6rNhnMK2lp39iKRbM8aiaxI1ebGsTlLAW
 xWHNsoTDhRGGuZJf25vRWUvHi/CZAyArJySfc2dGN2uBVdjUE/7rN19ipWSMrJnrsuTzeWg7uhH
 veuXVZ0m09FrFumXyVFBWqsvdKyMvniikN9vV14gxAA/oOE7YhhyJIhTJK873ANYXraME3nIiEn
 lIARgn0Nk1GQ==
X-Received: by 2002:ac8:5f49:0:b0:55e:67c4:6992 with SMTP id
 d75a77b69052e-55ea6d3218amr3721121cf.37.1797019614264; 
 Fri, 11 Dec 2026 12:06:54 -0800 (PST)
X-Received: by 2002:ac8:5f49:0:b0:55e:67c4:6992 with SMTP id
 d75a77b69052e-55ea6d3218amr3720751cf.37.1797019613839; 
 Fri, 11 Dec 2026 12:06:53 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55e9a761db9sm24191611cf.11.2026.12.11.12.06.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 12:06:53 -0800 (PST)
Message-ID: <7c6aeb42-c2a7-488b-a692-44a7917a4d9a@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 17:06:49 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/6] target/riscv/cpu: Add cache descriptors to CPU
 definitions
To: Sunil V L <sunilvl@oss.qualcomm.com>, qemu-devel@nongnu.org,
 qemu-riscv@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, "Michael S . Tsirkin"
 <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 Drew Fustini <fustini@kernel.org>,
 Anup Patel <anup.patel@oss.qualcomm.com>,
 Prajwal N <prajwal.n@oss.qualcomm.com>,
 Shankar C <shankar.c@oss.qualcomm.com>
References: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
 <20261203173358.992632-4-sunilvl@oss.qualcomm.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261203173358.992632-4-sunilvl@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4MCBTYWx0ZWRfX3cI+BpWTPNfa
 aO8L8ej3v2tjN4HAfp4cUyg5oU6vU8pqk5Bnbugp6AIa9eEl9mwt6Hqblop5nCiC6WCa6idaHW8
 NwfqOhUiO1L8Ybl+wFQU6FQ3cSqKa9U=
X-Authority-Analysis: v=2.4 cv=JfUpPkKV c=1 sm=1 tr=0 ts=6b1c57de cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=lL6ToRIOTXNLqBKaGRQA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4MCBTYWx0ZWRfX5UpuVdgGAaXf
 Es/kPBPrJcWaGYDnbCXsWepQ+HP3ysCdYt+L83QetaZYuAEYxSRWqo0qImUOoroAs6Aqm8t+Ue9
 OxhpeDq8D0WL3yZjbDr026RDlJCpXSSBjgI6gX5voXiHW+TZqMImqnO9Eib8pVHFn0gKP4tAPGo
 3w9EQWD/eoarN3iXphWcE/dQWI0RcENGR0JkTkg7jzDgWWNY+4ifnjDBwFyJNrVLEWlDvdzXNyM
 AcCHmvhvEG9lJyYoBonINBzkBwX55JK6MK+HfLaTw3Uh1DnZndIWavEd/yIb2mU5dyOEApzzYAK
 ZfFz3qhqpSpf4KWn6h2x2USUzoB4/iK/vGjyz6uh3aD0cwCleSNFv1NGWr5AIZGhRkamI+978lJ
 lgD1/MF/s7qq4xD0L0T/DldKbNpAHmoOmQRaiaX0DzZZksA5hGHx3x38ZzNqpzn00W/p3+EpKuQ
 mXBeNWLCv7N2Q5ywfMg==
X-Proofpoint-ORIG-GUID: FD_0c4mRrBjumewJiS8sLXtQTOFfVYpM
X-Proofpoint-GUID: FD_0c4mRrBjumewJiS8sLXtQTOFfVYpM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 suspectscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110080
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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



On 12/3/2026 2:33 PM, Sunil V L wrote:
> Allow each RISC-V CPU type to describe its cache hierarchy and
> geometry.
> 
> The virt machine or any other machine types can this information when
> building the ACPI PPTT.
> 
> Signed-off-by: Sunil V L <sunilvl@oss.qualcomm.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/cpu.c | 5 +++++
>   target/riscv/cpu.h | 2 ++
>   2 files changed, 7 insertions(+)
> 
> diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
> index 3b64fab0d760..176eeba67206 100644
> --- a/target/riscv/cpu.c
> +++ b/target/riscv/cpu.c
> @@ -3291,6 +3291,11 @@ static void riscv_cpu_class_base_init(ObjectClass *c, const void *data)
>           }
>           mcc->def->misa_ext |= def->misa_ext;
>   
> +        if (def->cache_desc) {
> +            mcc->def->cache_desc = def->cache_desc;
> +            mcc->def->num_cache_desc = def->num_cache_desc;
> +        }
> +
>           riscv_cpu_cfg_merge(&mcc->def->cfg, &def->cfg);
>   
>   #if defined(CONFIG_TCG) && !defined(CONFIG_USER_ONLY)
> diff --git a/target/riscv/cpu.h b/target/riscv/cpu.h
> index d0e2a6584d90..7a9e738ccfa2 100644
> --- a/target/riscv/cpu.h
> +++ b/target/riscv/cpu.h
> @@ -616,6 +616,8 @@ typedef struct RISCVCPUDef {
>   #endif
>       /* This is just a setter for env->num_triggers.  */
>       uint32_t num_triggers;
> +    const CPUCoreCaches *cache_desc;
> +    unsigned int num_cache_desc;
>   } RISCVCPUDef;
>   
>   /**


