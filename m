Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1E3606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UCJpb0o9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PTDlzO4j
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4ar-0006cM-8M; Fri, 11 Dec 2026 12:39:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc4ao-0006bl-Ax
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:39:38 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc4al-00076q-P3
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:39:38 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGuOA3787678
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 17:39:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 B184FxnpHTZpzRgaZM0OUrWYwPwIJ6LBEUysxY9Lh+8=; b=UCJpb0o9+7ce3l6+
 WVD9zc4FF88DmRMUqk5ZEdXXp+bfxx6Gjn6QN5cQ3ATSJ/gZv7KEpwHHUQC9wtou
 r2aArkouVStSEoFMGwvdsakhH0Kr4jlGB/vBryy/VXBmSSANTt0fLViicm89p00p
 VOw8Jgfc0vKOpY4atTIJuuv9bHEuAzpGfoxCEDtA10tlfvLJHur4mYvgni1CiEGC
 DuNkPU3ASFc5ubzc5vv7H7FXJQWAS6RxAY6CysNX7Hjj3djxaWUOTc59BUVH3j+v
 kBQ/sAYs8DY9BQ19riJeV/3mX9o76NVfpALo/5lbivXVzr9lM2dh1tm8bZiNNUGQ
 c2i33w==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv2m86-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 17:39:33 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-9308eafb465so299912385a.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 09:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797010772; x=1797615572; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=B184FxnpHTZpzRgaZM0OUrWYwPwIJ6LBEUysxY9Lh+8=;
 b=PTDlzO4jvd9LX8Mq92RD0/RzuFet0Ff34glp9eGH4W9P82OQNH+wxUk+dP7PnZgteU
 9GIPu9bGRjJ6y/sGZwgOXcXApvw6gVYbTBiOr/YqGig2z19SCKYhGk7OZzjPjzJ4SY7t
 CZ1w0JNyOZfpKydVOawZiptbDbao0qDJ6zuUPDU5eHz/x7mxBTadGzgaY3F49zgNGNPq
 /gAE+dco+785yOZOdOZPWHDB8Efn83j2RnSTeEFBkyVA4EMge3JFXpex5sLaGs1VizBD
 mKmGuEyGlGZebiRCA0g2/g5aO5WBp2FnSjgOSTANcGT9I3RzXscTSJLKulr/Ws2jih6A
 AdsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797010772; x=1797615572;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=B184FxnpHTZpzRgaZM0OUrWYwPwIJ6LBEUysxY9Lh+8=;
 b=P9jxL5Anbitv2kqpmk2lF2PBvtbsdF/MVkCUo+VtslBwKQ4J4cn/HhC7EzfEo2qui/
 P7HNCgJTvrJoHcxOt10eirFnGHNu4XWdJOu3ziHgffsXe8o0ZIzbrv5wm1Ae0ea6RBDw
 SXJdOqPb4uIpjmeatccJHqGuNM3u7nCMYUgPUHE6BuEqFhZUsCbju+CRfwPK2iKPzsou
 foVO26WWVoUPt8tyv0d2+cbCwbfgocoizVoN25BxkZOcMRhbDqAMmC9+wP2IjwulrwjS
 SP/0gSKVK4lyS/Cl+b8x3DYuTLTcVVZd5ghxTUF8O15riyJ1wbnU+yjvaJDQTT9YnfIs
 CHIA==
X-Forwarded-Encrypted: i=1;
 AL+hErG4H+JtEy879iUw/skZXjU0YVbmtxDRCQZyMYO93OwuqbHrDN6qSSi4LlqMKzaAyyI4Ga09OjK/+aio@nongnu.org
X-Gm-Message-State: APuU4Z9WOVkg4uk8fziuv+17IyvcNJuSyHe17LjxJXDYfiJGPW4VhGHN
 L66JlzefMfsG/As7hUP6UGUV9/xEc4b855sRzt5pSWet5U+CK0Z6TcRH9DBTRv/bS6n8trzeyes
 i3wYZ3AWKJyJ6mv//ISntqzDT9yKae1O4jMnylNOFR0+awBX2ajC0gxDnXQ==
X-Gm-Gg: AZFdTZfQVp1xWgF560UpPL/yXrSjiiBvA5fwKxRwMNPhMc9c3dXP0OUzbMhMYOXj5Ui
 F1gVCiAqTEk8NyTbaBYitdqKxwCqJDS/1RMlqMm8O5FU6Q/wnCkiJ7B+QnBE36i+67SOCba3KUb
 Di3iftV+Ou2ehuBkYt/Ouc6PdkN4FN/YvMgC8nP1X+nNlYz8YmtKjAj1rHPgeQAGiSoPREN2PNu
 gIBN0RuvSbTd/8yoitPtY7w+jP99F618zCppinYD9YeFmvH2yYICEjbyn15pyvgbDEitOMapG5b
 /8d0tbgw2P1J3T2BV2JOgHc01oQSeCRgQlUM3jAl+3AlBrMbtg3mNm0dcE4jhTjj6YWd7LrnMUF
 nc2LyaQic1Oaf/9hVbCcMRjGRwD/qqwmIFuwG9TQZ7tRjxV5/7cv8sHWLhpNTv0I7h9riRHRzz1
 Zvu/GmRM/pww==
X-Received: by 2002:a05:620a:1729:b0:949:723d:f7ce with SMTP id
 af79cd13be357-94ae6e5acc5mr476361585a.30.1797010772326; 
 Fri, 11 Dec 2026 09:39:32 -0800 (PST)
X-Received: by 2002:a05:620a:1729:b0:949:723d:f7ce with SMTP id
 af79cd13be357-94ae6e5acc5mr476357685a.30.1797010771821; 
 Fri, 11 Dec 2026 09:39:31 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94ae50f2e3csm285425585a.38.2026.12.11.09.39.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 09:39:31 -0800 (PST)
Message-ID: <b304a06b-6f2b-40ca-81e2-c5448610eef7@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:39:28 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 1/4] target/riscv: fix pmp sanitize error for x-rv128
To: frederic.petrot@univ-grenoble-alpes.fr, qemu-devel@nongnu.org
Cc: alistair.francis@wdc.com, peter.maydell@linaro.org, palmer@dabbelt.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, qemu-riscv@nongnu.org
References: <20261203192759.470258-1-frederic.petrot@univ-grenoble-alpes.fr>
 <20261203192759.470258-2-frederic.petrot@univ-grenoble-alpes.fr>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261203192759.470258-2-frederic.petrot@univ-grenoble-alpes.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 1Z-qJkQOuibo_krk-NwVCD-cAi3Z5BRW
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c3555 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=_EcbVLBAEgHsPYbzsSwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX2T0K8Lh0T0Hh
 aVOkZ+Yd0ecQaFLLGCH8VqCWOUEON7eRWVBXaf7KSMbK+yNbbzjWfslX0uIu614VqrTMtSmuzMD
 uc4tiWoYSQ4A+gLS28U8Fe+aie8QXEb8jvnMy1L3ZHG3GqK5eZNq/Ncg/sJIiU4vqNO75yRo2FZ
 ZDO0wHkZZYHPcT+eQPJwWEMujZBEXPmMOf8/wTfArPZvaOrJWvhxiL5jRobUO2CtGSBBBFzkmJ5
 JJPumDo7DMtE3meAuAeavWEM7LCcfVsA3+vJuD2oY0B5yTxzctdMZsqgIiZdkepA/vj1EsLOcE4
 ZxQuMzu6LjOHBlfm5mqGizGMY5yBT5Mvc+n+KhFgIKy1DMkTPESkl8AENYEFi/li/fLSMceDKoc
 AozljmjoQRw+gHHLdRbZGEqv7qvwKQ24q/21M5z+5uZ91wiGd90ufoFnkmehxfS8CklIBi5kM3i
 Ky+1G3io+4e4Foo8mQA==
X-Proofpoint-ORIG-GUID: 1Z-qJkQOuibo_krk-NwVCD-cAi3Z5BRW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX1zUxFNJ5vao2
 iwjdy50jqN/qNKk6vX3I/8XyqNr6tWx/WQ0cADwopXOX0CLmYukMspmt6ea6NJ/GVNql2CyI30J
 S+meuHUY8F/qM4xYIfgzrQfdOCpRTS4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110070
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/2026 4:27 PM, frederic.petrot@univ-grenoble-alpes.fr wrote:
> From: Frédéric Pétrot <frederic.petrot@univ-grenoble-alpes.fr>
> 
> UndefinedBehaviorSanitizer reports an undefined behavior due to shifts
> larger than type in the handling of the pmp configuration registers for the
> x-rv128 cpu.
> Adding an "i128" version for the functions accessing the pmpcfg registers
> to properly handle the 128-bit case, and make sure only legal accesses to
> these pmp registers can take place.
> 
> Fixes: 444cffd37b69 ("target/riscv: Extend PMP region up to 64")
> Reported-by: Peter Maydell <peter.maydell@linaro.org>
> Signed-off-by: Frédéric Pétrot <frederic.petrot@univ-grenoble-alpes.fr>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/csr.c | 16 +++++++++++-----
>   target/riscv/tcg/csr.h |  3 +++
>   target/riscv/tcg/pmp.c | 38 ++++++++++++++++++++++++++++++++++++++
>   3 files changed, 52 insertions(+), 5 deletions(-)
> 
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index af444e3e6f..c3ef16cf1a 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -775,10 +775,12 @@ static RISCVException pmp(CPURISCVState *env, int csrno)
>           if (csrno <= max_pmpcfg) {
>               uint32_t reg_index = csrno - CSR_PMPCFG0;
>   
> -            /* TODO: RV128 restriction check */
>               if ((reg_index & 1) && (riscv_cpu_mxl(env) == MXL_RV64)) {
>                   return RISCV_EXCP_ILLEGAL_INST;
>               }
> +            if ((reg_index & 3) && (riscv_cpu_mxl(env) == MXL_RV128)) {
> +                return RISCV_EXCP_ILLEGAL_INST;
> +            }
>           }
>   
>           return RISCV_EXCP_NONE;
> @@ -6508,11 +6510,13 @@ riscv_csr_operations csr_ops[CSR_TABLE_SIZE] = {
>       /* Physical Memory Protection */
>       [CSR_MSECCFG]    = { "mseccfg",   have_mseccfg, read_mseccfg, write_mseccfg,
>                            .min_priv_ver = PRIV_VERSION_1_11_0           },
> -    [CSR_PMPCFG0]    = { "pmpcfg0",   pmp, read_pmpcfg,  write_pmpcfg  },
> +    [CSR_PMPCFG0]    = { "pmpcfg0",   pmp, read_pmpcfg,  write_pmpcfg, NULL,
> +                          read_pmpcfg_i128,  write_pmpcfg_i128 },
>       [CSR_PMPCFG1]    = { "pmpcfg1",   pmp, read_pmpcfg,  write_pmpcfg  },
>       [CSR_PMPCFG2]    = { "pmpcfg2",   pmp, read_pmpcfg,  write_pmpcfg  },
>       [CSR_PMPCFG3]    = { "pmpcfg3",   pmp, read_pmpcfg,  write_pmpcfg  },
> -    [CSR_PMPCFG4]    = { "pmpcfg4",   pmp, read_pmpcfg,  write_pmpcfg,
> +    [CSR_PMPCFG4]    = { "pmpcfg4",   pmp, read_pmpcfg,  write_pmpcfg, NULL,
> +                          read_pmpcfg_i128,  write_pmpcfg_i128,
>                            .min_priv_ver = PRIV_VERSION_1_12_0           },
>       [CSR_PMPCFG5]    = { "pmpcfg5",   pmp, read_pmpcfg,  write_pmpcfg,
>                            .min_priv_ver = PRIV_VERSION_1_12_0           },
> @@ -6520,7 +6524,8 @@ riscv_csr_operations csr_ops[CSR_TABLE_SIZE] = {
>                            .min_priv_ver = PRIV_VERSION_1_12_0           },
>       [CSR_PMPCFG7]    = { "pmpcfg7",   pmp, read_pmpcfg,  write_pmpcfg,
>                            .min_priv_ver = PRIV_VERSION_1_12_0           },
> -    [CSR_PMPCFG8]    = { "pmpcfg8",   pmp, read_pmpcfg,  write_pmpcfg,
> +    [CSR_PMPCFG8]    = { "pmpcfg8",   pmp, read_pmpcfg,  write_pmpcfg, NULL,
> +                         read_pmpcfg_i128,  write_pmpcfg_i128,
>                            .min_priv_ver = PRIV_VERSION_1_12_0           },
>       [CSR_PMPCFG9]    = { "pmpcfg9",   pmp, read_pmpcfg,  write_pmpcfg,
>                            .min_priv_ver = PRIV_VERSION_1_12_0           },
> @@ -6528,7 +6533,8 @@ riscv_csr_operations csr_ops[CSR_TABLE_SIZE] = {
>                            .min_priv_ver = PRIV_VERSION_1_12_0           },
>       [CSR_PMPCFG11]   = { "pmpcfg11",  pmp, read_pmpcfg,  write_pmpcfg,
>                            .min_priv_ver = PRIV_VERSION_1_12_0           },
> -    [CSR_PMPCFG12]   = { "pmpcfg12",  pmp, read_pmpcfg,  write_pmpcfg,
> +    [CSR_PMPCFG12]   = { "pmpcfg12",  pmp, read_pmpcfg,  write_pmpcfg, NULL,
> +                         read_pmpcfg_i128,  write_pmpcfg_i128,
>                            .min_priv_ver = PRIV_VERSION_1_12_0           },
>       [CSR_PMPCFG13]   = { "pmpcfg13",  pmp, read_pmpcfg,  write_pmpcfg,
>                            .min_priv_ver = PRIV_VERSION_1_12_0           },
> diff --git a/target/riscv/tcg/csr.h b/target/riscv/tcg/csr.h
> index 53ba3b4a4d..40396bafdb 100644
> --- a/target/riscv/tcg/csr.h
> +++ b/target/riscv/tcg/csr.h
> @@ -91,6 +91,9 @@ extern const RISCVCSR mips_csr_list[];
>   void pmpcfg_csr_write(CPURISCVState *env, uint32_t reg_index,
>                         target_ulong val);
>   target_ulong pmpcfg_csr_read(CPURISCVState *env, uint32_t reg_index);
> +void pmpcfg_csr_write_i128(CPURISCVState *env, uint32_t reg_index,
> +                           Int128 val);
> +Int128 pmpcfg_csr_read_i128(CPURISCVState *env, uint32_t reg_index);
>   
>   void mseccfg_csr_write(CPURISCVState *env, uint64_t val);
>   uint64_t mseccfg_csr_read(CPURISCVState *env);
> diff --git a/target/riscv/tcg/pmp.c b/target/riscv/tcg/pmp.c
> index 04df53c234..7ca60bf854 100644
> --- a/target/riscv/tcg/pmp.c
> +++ b/target/riscv/tcg/pmp.c
> @@ -564,6 +564,28 @@ void pmpcfg_csr_write(CPURISCVState *env, uint32_t reg_index,
>       }
>   }
>   
> +void pmpcfg_csr_write_i128(CPURISCVState *env, uint32_t reg_index,
> +                           Int128 val)
> +{
> +    int i;
> +    uint8_t cfg_val;
> +    int pmpcfg_nums = 2 << riscv_cpu_mxl(env);
> +    bool modified = false;
> +
> +    trace_pmpcfg_csr_write(env->mhartid, reg_index, int128_getlo(val));
> +    trace_pmpcfg_csr_write(env->mhartid, reg_index, int128_gethi(val));
> +
> +    for (i = 0; i < pmpcfg_nums; i++) {
> +        cfg_val = int128_getlo(int128_rshift(val, 8 * i)) & 0xff;
> +        modified |= pmp_write_cfg(env, (reg_index * 4) + i, cfg_val);
> +    }
> +
> +    /* If PMP permission of any addr has been changed, flush TLB pages. */
> +    if (modified) {
> +        pmp_update_rule_nums(env);
> +        tlb_flush(env_cpu(env));
> +    }
> +}
>   
>   /*
>    * Handle a read from a pmpcfg CSR
> @@ -584,6 +606,22 @@ target_ulong pmpcfg_csr_read(CPURISCVState *env, uint32_t reg_index)
>       return cfg_val;
>   }
>   
> +Int128 pmpcfg_csr_read_i128(CPURISCVState *env, uint32_t reg_index)
> +{
> +    int i;
> +    Int128 cfg_val = int128_zero();
> +    target_ulong val = 0;
> +    int pmpcfg_nums = 2 << riscv_cpu_mxl(env);
> +
> +    for (i = 0; i < pmpcfg_nums; i++) {
> +        val = pmp_read_cfg(env, (reg_index * 4) + i);
> +        cfg_val = int128_or(cfg_val, int128_lshift(int128_make64(val), i * 8));
> +    }
> +    trace_pmpcfg_csr_read(env->mhartid, reg_index, int128_getlo(cfg_val));
> +    trace_pmpcfg_csr_read(env->mhartid, reg_index, int128_gethi(cfg_val));
> +
> +    return cfg_val;
> +}
>   
>   /*
>    * Handle a write to a pmpaddr CSR


