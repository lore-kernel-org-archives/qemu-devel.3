Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0ABE606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lkSoiKbx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=arVzxoup
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfeWl-0002LO-Tm; Mon, 21 Dec 2026 09:38:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfeWB-0002Hb-UA
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:37:42 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfeW6-0003Q4-Ld
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:37:39 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBV1021289195
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 14:37:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 AD1Yo2S2c26TRLyk8kNKj28DdcnfE2yAK2ddZqLNwzU=; b=lkSoiKbxi1Fai6cp
 5M2kYv3270fJnNdy076sK6PHoGxtRWhp0tQ8P+xM6/nH+OQQoqqmZEbZWL8WavuY
 ox1nlfcdOr1gkcbsAqH4O/oSh5afs0gR+HD7JktgymzTmirwrTRKWMhLvx0UF+9/
 k3SyEqEv8zkXgJVjFg9ac2rumF8Ktk8jWc+VXiiPKb6v5ot+ufPBmvgIMBV2mYA4
 BxuaaG7Ot9vPFSi5QAJryJ1KfVNrtP8WwGazKgx1aos6ic7nvA9U2y47ohbijVAU
 D1L9Smw+5FV1xBz1ksYjpt2IbaZNaIzeV1/XL0Sm6Id6itbB4jtVHbr6hklJsxwH
 PRrVyw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx95br-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 14:37:26 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55f803d850aso30076301cf.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 06:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797863846; x=1798468646; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=AD1Yo2S2c26TRLyk8kNKj28DdcnfE2yAK2ddZqLNwzU=;
 b=arVzxoupptBKYZQPBFHthx012GX3KuDE+lDmK6GoOX+mOFCMMCrUTZMDmeYR0cbXky
 rClSjzC7x2GacPczOm64AuvX5fkPku66f95zTfQuQJjRqbj8D1i/bb5KfPvHpjV0GyFk
 q8KpTD3vYmoHoxzUWy+M/lYsT1CnuNUr/EzYw35G7A4VMPzx3n2pDRfWaaiUhNsKDmPT
 z8OGhnKRwzcKB+A5RFx1iyIe0IghzqSVrRz1lgDTOjAmj++MXLWXFV640nyK61xOb/lc
 Ptiy71h95YSKcvVcfBkRVYbURiOS2MK1HSV0mBKQjDH4mZH7CdYrz4uc/EwXgWJUwPAW
 IovA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797863846; x=1798468646;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=AD1Yo2S2c26TRLyk8kNKj28DdcnfE2yAK2ddZqLNwzU=;
 b=y64H+q9YijbXqyxm7CkvYXmbZm9YJQfg5UJ8jjUJXUXDTPOpqPW27PO2E3CD5M8DEh
 lSYRREefouIWlTjCONWEsNTrIsCttGj+WQR22Oce8t2xBKyslVX4B7AVkNEuLRjQ+2A1
 Sx6zd3xD2PhD2Loopp/BBRCg+dldUpDDL4o8N7WsesPpH5gO451CXx0mES5iF+uoQk8c
 IqCpVqgS5yB3dM4Y6WSgHXftu5IA3UXfiYId8/pvp/YUQow1+5SpBYJT14k05yeprMDW
 iYozk6ShF6+moDzC7S9mBcKIghKOYuYecjGmcBH4x2YZt+cBR4hK0Oam5rAgFprqKyhz
 Z/Cg==
X-Forwarded-Encrypted: i=1;
 AL+hErFZG2S6WwPYs0T8RX6fmxu8x672Bda4gW2HShZ/H0CERF6EyLGOjO/VeKs/L0d/M2bkYbHf2kgT97EA@nongnu.org
X-Gm-Message-State: AB4q+uEa6PojRKaUZYuqgjMEtz5hmu4XqyxItbU9S06Q+VAzMvZtxopM
 8J9qwEPD1g/l9asthmyjWq2bqz0r7J6sfJgPTAS7/dUMZj3Fl8xzy96BIE5X1F1bu4SV3W54qzo
 hBhZ4Kq0GCrFS/JRqPaDY4omMnF6XE8vEM82t24HrOYh9uQGerCF1qPn2jg==
X-Gm-Gg: AZFdTZfvRPaVRe253dbTHs9aaK7FXvo+449t6XEU6N/SbRPLMjhvsc58XNMJBp/c9GO
 OM8jsfCFO1oLbEUY0DqtaVDhXGF77Pd/4lp5NJ6grITIaoIad5ncJ51CQ2yQNNWdG+eE4dkHjVQ
 cxmXuVhrL/djMUOUBodsa2HYQ71A1R2/iiBE4Ik9NK5v9qKyXF8+xfdXysux8xZWOPsIilzFutN
 VSa7FjkWRDtvnCEFsw2d7lXOdPDfTBnQNPP3GUmWjNrsxqDu4M4gJRNG2kMbnOKvXwArIiF9F9J
 ypSgo5v7fUF4Aq1or/a5BIrkAndJS5a4rAHv7je+PKlmwPVig+O8t6D8YbVBTGsg1BJe/3AO2Cj
 Qc1nMeTWe9oI9giTloqazrN8CUCI4mWmixj02jGvU1zeICGRTFLCFaq4L/jMHOBCJQQUVidWQyz
 5sdMA62M9lehepMdpLaw==
X-Received: by 2002:ac8:5f8d:0:b0:55c:3b4b:45 with SMTP id
 d75a77b69052e-5606c44a1e3mr112772171cf.24.1797863845523; 
 Mon, 21 Dec 2026 06:37:25 -0800 (PST)
X-Received: by 2002:ac8:5f8d:0:b0:55c:3b4b:45 with SMTP id
 d75a77b69052e-5606c44a1e3mr112771621cf.24.1797863844993; 
 Mon, 21 Dec 2026 06:37:24 -0800 (PST)
Received: from [192.168.68.102] ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a42bb6csm65021071cf.0.2026.12.21.06.37.22
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 06:37:24 -0800 (PST)
Message-ID: <9304aec9-c4e1-45b9-b882-12bc918f3429@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:37:21 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] target/riscv: Keep tdata CSRs available for
 disabled slots
To: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>,
 qemu-devel@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
References: <20261218152150.3912737-1-himanshu.chauhan@oss.qualcomm.com>
 <20261218152150.3912737-2-himanshu.chauhan@oss.qualcomm.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261218152150.3912737-2-himanshu.chauhan@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX4anLub8wPsuP
 7B4HqYapYmVd3pfOU43xoBec9ghKsU1O5GB/Ri4PHR778tYMLjt6kXA6DSA1ds9Jn6TABxP9O9b
 cpa2a3XMWDjFAhmVUVPZb39pwSM49Jk=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b2939a6 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Pk_qp4Yd0QN3FsfdVUAA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: B-ubywteeBHcpnLpdOvDx3d_LtGLvnHR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX5TeYGdWijdKx
 /R0GmAcN8BTKcrUcdOqILK1Voso4ZHn+K8RkQ3GcQXwt4F5NZUTlJo3o8iw0FsOeO7qrVvccqNy
 +p927qSR2+eCbI5DgYh9KewLg/hk3YKCoExw5IY02jTJAdMhd6GTYk5ppC2RrJdjud7aiMcCX3X
 OAaxttdUciD64RN4moiX/a5a8A/r/sGqX0TpOszgxmfIcHS3djFRWgQAqLIM/u6CYLsDURTb2Cq
 P82e1r2aayKOHCXVrW9moclBl5Gl3kOzT4F5AUmFe7INPia/1J87cPyHdncbIBGdAuOFrpTSnEC
 rSlI8ulGOL2iDMMYk4v9I4WuRensETp85+4KnnhYiog+SakpeQpffud/gT6Z/9xMC/8f4F4hapk
 YFUhSYDd5mbw4CkbfxqHPBusuvDf/q0wa/eDUQbYbdzOHvFNN289KA/iQETlde+D+HeNk7ndg7/
 gz2n18ZFcQL4Yp9xH8A==
X-Proofpoint-ORIG-GUID: B-ubywteeBHcpnLpdOvDx3d_LtGLvnHR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210035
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



On 12/18/2026 12:21 PM, Himanshu Chauhan wrote:
> The tdata CSRs belong to an implemented trigger slot, not only to the
> trigger type currently selected in tdata1. Writing zero to tdata1 disables
> the trigger by selecting type zero, but it does not remove the slot.
> 
> Keep tdata access tied to the selected slot being present and let type-zero
> slots accept those writes while clearing any active breakpoint state.
> 
> Fixes: 95799e36c15a ("target/riscv: Add initial support for the Sdtrig extension")
> Signed-off-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/debug.c | 50 ++++++++++++++++++++++++++--------------
>   1 file changed, 33 insertions(+), 17 deletions(-)
> 
> diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
> index 988bc815d7..07e69bc49b 100644
> --- a/target/riscv/tcg/debug.c
> +++ b/target/riscv/tcg/debug.c
> @@ -53,20 +53,6 @@
>    *     1 |    2 |         tdata1, tdata2 | Address / Data Match
>    */
>   
> -/* tdata availability of a trigger */
> -typedef bool tdata_avail[TDATA_NUM];
> -
> -static tdata_avail tdata_mapping[TRIGGER_TYPE_NUM] = {
> -    [TRIGGER_TYPE_NO_EXIST] = { false, false, false },
> -    [TRIGGER_TYPE_AD_MATCH] = { true, true, true },
> -    [TRIGGER_TYPE_INST_CNT] = { true, false, true },
> -    [TRIGGER_TYPE_INT] = { true, true, true },
> -    [TRIGGER_TYPE_EXCP] = { true, true, true },
> -    [TRIGGER_TYPE_AD_MATCH6] = { true, true, true },
> -    [TRIGGER_TYPE_EXT_SRC] = { true, false, false },
> -    [TRIGGER_TYPE_UNAVAIL] = { true, true, true }
> -};
> -
>   /* only breakpoint size 1/2/4/8 supported */
>   static int access_size[SIZE_NUM] = {
>       [SIZE_ANY] = 0,
> @@ -165,13 +151,17 @@ static inline target_ulong build_tdata1(CPURISCVState *env,
>   
>   bool tdata_available(CPURISCVState *env, int tdata_index)
>   {
> -    int trigger_type = get_trigger_type(env, env->trigger_cur);
> -
>       if (unlikely(tdata_index >= TDATA_NUM)) {
>           return false;
>       }
>   
> -    return tdata_mapping[trigger_type][tdata_index];
> +    /*
> +     * tdata CSRs belong to the trigger slot, not to the currently selected
> +     * trigger type.  A type-zero trigger is disabled, but the slot still
> +     * exists, so software must still be able to write tdata2/tdata3 before
> +     * selecting a supported trigger type.
> +     */
> +    return env->trigger_cur < env->num_triggers;
>   }
>   
>   target_ulong tselect_csr_read(CPURISCVState *env)
> @@ -729,6 +719,30 @@ static void type6_reg_write(CPURISCVState *env, target_ulong index,
>       }
>   }
>   
> +static void no_trigger_reg_write(CPURISCVState *env, target_ulong index,
> +                                 int tdata_index, target_ulong val)
> +{
> +    /*
> +     * OpenSBI programs DBTR slots by first writing type zero to tdata1, then
> +     * writing tdata2/tdata3, and finally writing the desired trigger type.
> +     */
> +    switch (tdata_index) {
> +    case TDATA1:
> +        type2_breakpoint_remove(env, index);
> +        env->tdata1[index] = 0;
> +        env->itrigger_enabled = riscv_itrigger_enabled(env);
> +        break;
> +    case TDATA2:
> +        env->tdata2[index] = val;
> +        break;
> +    case TDATA3:
> +        env->tdata3[index] = textra_validate(env, val);
> +        break;
> +    default:
> +        g_assert_not_reached();
> +    }
> +}
> +
>   /* icount trigger type */
>   static inline int
>   itrigger_get_count(CPURISCVState *env, int index)
> @@ -995,6 +1009,8 @@ void tdata_csr_write(CPURISCVState *env, int tdata_index, target_ulong val)
>                         trigger_type);
>           break;
>       case TRIGGER_TYPE_NO_EXIST:
> +        no_trigger_reg_write(env, env->trigger_cur, tdata_index, val);
> +        break;
>       case TRIGGER_TYPE_UNAVAIL:
>           qemu_log_mask(LOG_GUEST_ERROR, "trigger type: %d does not exit\n",
>                         trigger_type);


