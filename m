Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A5E606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QsmtIspw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NdhAsRYf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc5Ae-0002KA-SG; Fri, 11 Dec 2026 13:16:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc5Aa-0002IS-BQ
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 13:16:38 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc5AX-0003Hl-Ss
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 13:16:35 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBH4nSv2014690
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 18:16:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 iZAklXHORc18o+s8YSPjAhFwBJqgQD0rBKB35YgELUU=; b=QsmtIspwTwpUAPY6
 ffEjsjp56GV7nK4lkDSjXTsSSUUkUbUkUcsPv9RrsOG9UJCNyxBDJ8lkegZ5Jt29
 BII7wqP3USeiUr9I1xRSmCJrr0XmsJZiLE2XZx4kLLdSTnq7wsMPqG/zjwFMqTJN
 vBy3TZeK5MieXQSBH6i9hMsJtLScrYv5SBGpfz5dmuV52LmTBluYiPuizmR4Gryp
 wijQLEGSLx7uTsOvfuowQHGQtQ9o7zBMfLXhfSXCSyDjBqmgaUQWOVrKrtA6YlEo
 fNRDM+QhPhQmy1nTWLtD5wmZZWdm5uY/EYNOoeUO5KGR/XG2L8bJ4LjVrIQ2Xp2y
 5i3yqw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgn8nr9q6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 18:16:32 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55d414ff1e9so16901291cf.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 10:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797012992; x=1797617792; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=iZAklXHORc18o+s8YSPjAhFwBJqgQD0rBKB35YgELUU=;
 b=NdhAsRYf55noWQFkExellqKm/F/K6SkTnsqR3702DG/rz8nULQgJdoh8u/4MZkSdS7
 UDUZjBNCJyycqVy3W6cQQpt4f9EAXs3OQHAfIOORyqCqPQ1fNFhJpNzyc9GhdVQuqtsK
 LmN8f90fyt6MSBqdQ5Toy0or1MkN/0faM5oo3WEu2avBZ9eQqIRE+vJWtV4Ml5XTF8Iv
 JSdGl5szFMEbG1VrvtAyLh3PB7OD8XII65aYa0AeEu2pcAx0+zPeLs0SfISZdjzrkbVo
 DpKZ6JG6CyWFYM3fcPdq6eEKsLYxwefikEWtTv2ywNBJnBuj1ON073R7X6dVKExZ3zl2
 xbjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797012992; x=1797617792;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iZAklXHORc18o+s8YSPjAhFwBJqgQD0rBKB35YgELUU=;
 b=uJ1m5qrzZAHiw9s+lxZUFr2AK+0cuTLM6UTneMFnwkYC853wDdNS7oD27Y1DqF6Unf
 GmzCi+ciAvkNe7YAjP3zRlunA5T6k/ha2OtWWEfV/xcQXsnh7Jp6UGBUVTzKJDNW/z2I
 PMfUc1FSawAEFQgkbhu+CRsXK/jU6QsRleR7dY6EfhIxM9ilIcBBnOHy6wcf2FaI3oQY
 FYGSO2EPV//jspPotwjqBhV1+Ju/vEORm4YEgNd0qNX1Y7/QUOZcb79uzYVOD0VHuStL
 UF/uUc9tYts15UeOt3IZ1LLS/uEQbAsogDmDEWXGsOi2KC8D/lum+CrGQacdoLgcjUyJ
 5O+w==
X-Forwarded-Encrypted: i=1;
 AL+hErH/130YHepd+8+CI32OGtw0WzJuQuqCff3yOrlKFpQ9bZ+fRmLn7n+lWtvUWSdme6XlddgKji7d4lVC@nongnu.org
X-Gm-Message-State: APuU4Z9m8BrWjEy+6d9qHcVtTdpG/GvlMAmtk7B24nWEbHAmg0YpxLIx
 bl1UagKdF8XOueiiE6N7PsVJW98tj9DeZa2Mtyj//mVy5bmKtioJZa/QgA9xsGvx25Gfz6H7RlV
 z33ay8H/R9r5mOO4cwOGXGGCO11eWSuWlK21WXnYszZP8vVI7vR24TQH39w==
X-Gm-Gg: AZFdTZdIw/YFDNw1k3ZOeU2FOhvTF4gPbvCRMFynBLr6xjBkAuqFgaNHfjKOjcp7KgG
 qsDkFRs0XA7irukd5BUDahsmU035x9JyXGDtJJl3BNRAAHVWMbKOTNJPjpNdi+l0TkS+jACxGEG
 1xg5dd+zxrJD3HJcSqZXQQSrmZkWRENy3XheuzAGNUTkv1CHYMg7/qVTCkKhKNmj3Kjpmf53tRn
 AGCRNa6XsVoeApFeWrlirGd1jU7ykh+6SzWqmZISUyLPID5fgjNjiJBUO+/OoSqomSxqB+c6fOs
 Kcayw5I64Z5T4nEK7FA4MJQb1rcMeuB2yG/wHzes3SsIB2pcQ1vNOFVWYuOfq+1awsSp1rFXsht
 OSc/eYW86EgzzIOLfLdjNl4ymiFZ60m6voaVkbbe9zYfJFaup1hHsLE4zBgHXLVuvzj21MqaOrm
 vXRHbZinodUA==
X-Received: by 2002:ac8:5d46:0:b0:55d:34ae:987 with SMTP id
 d75a77b69052e-55e991ec5bbmr60074691cf.55.1797012991730; 
 Fri, 11 Dec 2026 10:16:31 -0800 (PST)
X-Received: by 2002:ac8:5d46:0:b0:55d:34ae:987 with SMTP id
 d75a77b69052e-55e991ec5bbmr60074101cf.55.1797012991117; 
 Fri, 11 Dec 2026 10:16:31 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55e9a78f1b2sm22653951cf.23.2026.12.11.10.16.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 10:16:30 -0800 (PST)
Message-ID: <e2dd3572-2bf6-48c4-be12-1174c5ec77aa@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:16:27 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] target/riscv: Fix mnepc alignment for Smrnmi
To: Samarth Sarda <samarthsarda@utexas.edu>, qemu-devel@nongnu.org
Cc: Weiwei Li <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, qemu-riscv@nongnu.org,
 Dana Coates <elladana.coates@gmail.com>,
 Juliet Mathis <julietmathis2004@gmail.com>
References: <20261207184225.8701-1-samarthsarda@utexas.edu>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261207184225.8701-1-samarthsarda@utexas.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MiBTYWx0ZWRfX01a4VNZX6XM/
 KNePor3y82/Rvw73Dx/LpP1e9tSsSnuFhuwYsf7k9if9MyXldk2c8PwE5pSDwTYgmsnqVW0u8kK
 V66nw2iqrl3Qy0LaUysssvTeCsqWD0w=
X-Authority-Analysis: v=2.4 cv=L5+I0OT8 c=1 sm=1 tr=0 ts=6b1c3e00 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=ASbWQT5nDQvpJFIsy1YA:9
 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: 9_fGmx07Ehmc8cx2fagSwGBY0Tx5HyCu
X-Proofpoint-ORIG-GUID: 9_fGmx07Ehmc8cx2fagSwGBY0Tx5HyCu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MiBTYWx0ZWRfX8zWW6u25lQf1
 iq9ACTxlYBL+Qg72TSXIirQlegydKcJMlw/TuXOWm/K9Hm3ajmKwPs1VLuPBsWluzNb8zosQyrb
 sEjUijwuq68smE4BmFt1l6mqkOuqEHoR3tiDk+6EhZvYZFt+wc/gDOBEYmkvG41fjRvEOxzpr05
 ljH+UZT3soSshddzPK4kIslv96M/lRL6TxXVKGJ/XofUz01bkro01HTYbhpLESsQ43xh3cDORy9
 GamlKs7FXDT0VV4VOM/CXx5Vooea7FQcadbSkR0jjiHU9GQi4CEH7oubXWUJD9IzRFslAFSlqBZ
 jlmtwOTza+fFGZCWiJiFzQs2XGW/yXyMHKIS2mzjnIIvWWVgXW0aEMV5IC1untEELvYOLvwdwEX
 TmDRYZ+aWdMZbovGUa9dWHsmUo9BTr2kw/RjqZO6wGY+bFqBLyviaNexUjsmn4RZoyZyBCYmeQR
 3vezZYGDdIoIelROoSQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110072
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/2026 3:42 PM, Samarth Sarda wrote:
> When the RISC-V C extension is enabled, instructions may only need
> to be 16-bit aligned. Some RISC-V implementations allow software to
> dynamically enable/disable the extension through misa.C. That means
> IALIGN can change while the CPU is running. When switching between
> IALIGN=16 and IALIGN=32, bit 1 must be preserved when written, even
> when IALIGN=32. However, bit 1 must appear as zero when read under
> IALIGN=32. The same masking applies to the implicit read performed
> by MNRET.
> 
> Bit 1 of mnepc is being cleared permanently when IALIGN=32.
> 
> Our fix preserves bit 1 of mnepc if IALIGN is switchable
> regardless of the current IALIGN value.
> 
> Fixes: 5db557f82bff ("target/riscv: Add Smrnmi CSRs")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4825
> Signed-off-by: Samarth Sarda <samarthsarda@utexas.edu>
> Signed-off-by: Dana Coates <elladana.coates@gmail.com>
> Signed-off-by: Juliet Mathis <julietmathis2004@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

> v3: Replaced target_ulong with uint64_t for alignment mask and set bit 1 directly with 0b10. Changes made according to review.
> 
>   target/riscv/tcg/csr.c       | 11 +++++++++--
>   target/riscv/tcg/op_helper.c |  2 +-
>   2 files changed, 10 insertions(+), 3 deletions(-)
> 
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index af444e3e6f..aa417f9e15 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -5752,14 +5752,21 @@ static RISCVException write_mnscratch(CPURISCVState *env, int csrno,
>   static RISCVException read_mnepc(CPURISCVState *env, int csrno,
>                                    target_ulong *val)
>   {
> -    *val = env->mnepc;
> +    *val = env->mnepc & get_xepc_mask(env);
>       return RISCV_EXCP_NONE;
>   }
>   
>   static RISCVException write_mnepc(CPURISCVState *env, int csrno,
>                                     target_ulong val, uintptr_t ra)
>   {
> -    env->mnepc = val;
> +    uint64_t mask = get_xepc_mask(env);
> +
> +    /* Preserve bit 1 when IALIGN can change from 32 to 16. */
> +    if (riscv_cpu_cfg(env)->misa_w && (env->misa_ext_mask & RVC)) {
> +        mask |= 0b10;
> +    }
> +
> +    env->mnepc = val & mask;
>       return RISCV_EXCP_NONE;
>   }
>   
> diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
> index f9c79fe6b9..001241cea1 100644
> --- a/target/riscv/tcg/op_helper.c
> +++ b/target/riscv/tcg/op_helper.c
> @@ -543,7 +543,7 @@ void HELPER(sdext_ebreak)(CPURISCVState *env, target_ulong pc)
>   
>   target_ulong HELPER(mnret)(CPURISCVState *env)
>   {
> -    target_ulong retpc = env->mnepc;
> +    target_ulong retpc = env->mnepc & get_xepc_mask(env);
>       privilege_mode_t prev_priv = get_field(env->mnstatus, MNSTATUS_MNPP);
>       bool prev_virt;
>       uintptr_t ra = GETPC();


