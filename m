Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0DFD606A6A9
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oBLiAsI1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aFRTPhjF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc0Um-0001dj-4P; Fri, 11 Dec 2026 08:17:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc0UX-0001XM-3j
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 08:17:02 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc0UU-0004AO-UL
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 08:16:52 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8pW1e3513085
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 13:16:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 LCH208qdPy8W2q36jBttOeCvzR1nub/ucwPwe4aEn7E=; b=oBLiAsI18Q5yZJB3
 BXsLYCS39PydX54OIQsXYadvc+nw7iXBIIH3tPCbr90eKnS8zOyvh9Tt82Xoosx1
 yoSsiwFK7s0oJuDkafZxx4qwQmMYDZ8M9TXsQLbS4bg46psCPGe2j9EEGQ4ge7hH
 ynT/YO8dUqAJCH9tgtxfQA/GLm+qlX83V/3kha59Wc+ZtUIEIjMXA1T5TyxmPaRj
 vCpdJmCo/Xn00CIwLHN+lMJVPksMnS3Hct90rIM64pE6VmZc8QcNlRAYhMrjVNZG
 R0QLwwB4dRvJzqNbuuIWj87MpToGUtPbGyrTe2gvPeL9tJKMa2n5Cag+ZrWh3wJ7
 YHmhRQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdbcqt-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 13:16:48 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-921dfb7ca12so17697356d6.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 05:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796995008; x=1797599808; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=LCH208qdPy8W2q36jBttOeCvzR1nub/ucwPwe4aEn7E=;
 b=aFRTPhjF/qaXh3HuXGHcAWBCOj0vU71Xfk4rzyDDaLepe2TdiEibC7ZtdjRMj031H0
 uj6ji24zOW3VRzJhQ6HfZfkUWXoVLbdcqNSZJcYwwPZTOmKZkkU4pmqMoe5i02EARBJK
 BmlyvFSk9fvsO+n0TQk1VlwqRWWWQ9gojfnJ75M+iWLSiZYU4vYzDoUbxrRUH+pXDm3X
 RBSjFTsfQXmdTs7DyTe4Bn5bAhIHHOAsUy0A6Sq9WgZcqiLxBhtEX1w717B0KoKVPXrJ
 K1C2qgSoh6EsbMK3epf0Mzm0iI9MCH+jib6FMVDVnFklbcJIs0FxUnHFzgP9PRRb7JaW
 C3Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796995008; x=1797599808;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LCH208qdPy8W2q36jBttOeCvzR1nub/ucwPwe4aEn7E=;
 b=JGojd1AhxfKUNl+COLpKJnSTjC6qbV6fwlkdt2CEf8ekMUuXSfOeKhZbK0PmlqOu2A
 hJ7IKwbuLoW36nbb+TwH8DbwjLstnuWJIFU3x8Y7NwtSU4XvxysjH2lFrRAqlHtrFE6O
 ekOnI4NAcOv89TmQY2rW1oFZ5CeeRykydL25Zy13SXVwFt7o53hJmpt0g2deKw/jfDke
 lhUGt9ewcc9S9WzzoigkqQTPtkzpYSRzL43+nLwz0gylxKD4aCBRRI5XCLJ6jE9fSO+5
 DBYteboSkR/5TQZ6czqNew7TCq/F5BwSqep1wwK0wGv03S3vXHyAqRjXuKmlikQZyn5t
 ev8g==
X-Forwarded-Encrypted: i=1;
 AL+hErGnTOrt3NUOrGzhTnr1qumeToS770/jZVn01ysznF3Ry8FQq5GS6NgyowAfftgOX6jKe3z2DWjdDg+C@nongnu.org
X-Gm-Message-State: AB4q+uF2AR2uiP5YYno3+iG+hb5ZigMmwdhcmJKG5eIgPonbqnWOPRL7
 doR6OnrHpVtJSOxiSuBzFLI5Y95U0M8MfVJlqd3JwNpuTrlnVx3J3vxK9yzREhM51K/MQHvUldZ
 l4Rf61Q/WcNLeqULBejLMZdXYwiGlf83/3KhS4F8YpQMm0Sgid7+ZPaFTHQ==
X-Gm-Gg: AZFdTZeQqnLw8DANJ33vAalvQJz0r27xgq10mR50pwjt+DibZ8+SuYWvz2BaCWwEwz4
 1ATH5MtoKLDhSS0DDlEz4J56d5yqb3rFEjSXvU/DSKJilg7Mm1ErjZKq81qXZ1RQqhZbNNbQBAl
 NEDjGWYc2Sxz7/HPkVNPCUMVjWvYrr9t8zpr92f+merdjOc4T9TbakfE1a88Pwe+rKL0zdBGbZv
 eZRML0BK7icqEcNKUpUxCr0VgWc7j6n6KodZeJcqIFW97OfuFcvmbkT6gv7BpgLkaR1KvQlY8DS
 cgF01fnqTdf1i7NdFRoHGyvTPVHObr707k1oXOwGMQ7h9gnmEkMPtChTfFvvW1egEy39cu+sjtm
 g0zmwQeABpAAvfBt/pnmP4A9c1qsY1JC9aYWs7XamWbicRCgGsNRFqmpnQZ1IoCOefDumMhc39H
 50FAkPan2Ymg==
X-Received: by 2002:a05:6214:29ee:b0:923:c0f3:772d with SMTP id
 6a1803df08f44-923e589dd1fmr35075506d6.37.1796995007243; 
 Fri, 11 Dec 2026 05:16:47 -0800 (PST)
X-Received: by 2002:a05:6214:29ee:b0:923:c0f3:772d with SMTP id
 6a1803df08f44-923e589dd1fmr35074736d6.37.1796995006233; 
 Fri, 11 Dec 2026 05:16:46 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923e3e95b8dsm21408236d6.9.2026.12.11.05.16.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 05:16:45 -0800 (PST)
Message-ID: <d1b95b7d-eb04-446a-8ab7-05f475ad9b08@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:16:42 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 13/38] target/riscv: rvv: Implement Zvfwdota16bf
 instruction
To: Max Chou <max.chou@sifive.com>, qemu-devel@nongnu.org,
 qemu-riscv@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <Alistair.Francis@wdc.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Weiwei Li <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
 <20261201160100.1911581-14-max.chou@sifive.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261201160100.1911581-14-max.chou@sifive.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 5j6e9eYMPiCdZ_F5xaE0dTQhP00332KX
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bf7c0 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=FRSEYCzRAAAA:8 a=pFyQfRViAAAA:8 a=EUspDBNiAAAA:8 a=HEIHqTYH2p8Bl3rUUkAA:9
 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22 a=H4N_Y-AU75W7NKDNhZlT:22
 a=oJz5jJLG1JtSoe7EL652:22
X-Proofpoint-ORIG-GUID: 5j6e9eYMPiCdZ_F5xaE0dTQhP00332KX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX7fl0wwwCXbjI
 8pUyuPOJ2FdK4SyG/jhCIwxlO/ao523+XKnuxwaJ6fbTdNAsd2ZcE+JC1y4n3sv2XJGCzCmPo1i
 WILcDqSI7ORahjk2wPDYoEz1dpXd6aGV2nqnaQJoH+FQo9pGLhpoVgJ/Mv79Hd89Q9lEALTP+0k
 m44+qLX3sqBn3nAybFXgEbmQeqZ/aMcaMo+CyEq4jpze96CslYKS8e59DkGO8XeagCGGVymfIMX
 RJk2UAQ6sEZ1CG/pBbk+z3rrTY62YOuexp7IHV0yXYjOO7qOlinJTfPMbChiz7q9c+zibI3MNxL
 fIQ6IV9Gml2oOyOmO5oK8oav1XFerIZH87pb5z5jaY/+949oFwIowSsIulwLQnUOY6sBneJI79q
 bg0S6/5YXBPVBhhWiRZd5FSTdd4BKA4Cup+oneaZmQfH3MbB6tDYLMwE7NtFCSNTN3sEz1re6Xf
 Zo7bDFCegRz06K52thw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX5+4KWvn6aU9x
 2nqF4Zja7pVB0TCxmOoLzlhzdkexzE+TRlk6BhMH4X1cT4Nu/QC/ttSIMbLkn5T1Xz9Tf1nc6RH
 +7PhhexqUsPdh3Tm+wN+eIIYlO1DObo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110052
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/1/2026 1:00 PM, Max Chou wrote:
> Implement the vfwdota.vv instruction from the Zvfwdota16bf extension.
> This instruction computes a dot product between two BF16 vectors,
> accumulating into an FP32 scalar in vd[0].
> 
> Reviewed-by: Chao Liu <chao.liu@processmission.com>
> Tested-by: Chao Liu <chao.liu@processmission.com>
> Signed-off-by: Max Chou <max.chou@sifive.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/helper.h                       |  3 +
>   target/riscv/insn32.decode                  |  3 +
>   target/riscv/tcg/insn_trans/trans_rvv.c.inc | 23 ++++++
>   target/riscv/tcg/vector_helper.c            | 79 +++++++++++++++++++++
>   4 files changed, 108 insertions(+)
> 
> diff --git a/target/riscv/helper.h b/target/riscv/helper.h
> index db3ff132fa5..a234ad5da22 100644
> --- a/target/riscv/helper.h
> +++ b/target/riscv/helper.h
> @@ -1393,6 +1393,9 @@ DEF_HELPER_6(vqwdotas_vv_b, void, ptr, ptr, ptr, ptr, env, i32)
>   DEF_HELPER_6(vqwdotau_vv_h, void, ptr, ptr, ptr, ptr, env, i32)
>   DEF_HELPER_6(vqwdotas_vv_h, void, ptr, ptr, ptr, ptr, env, i32)
>   
> +/* Zvfwdota16bf - BF16 dot product */
> +DEF_HELPER_6(vfwdota_vv, void, ptr, ptr, ptr, ptr, env, i32)
> +
>   /* SiFive Custom int8 Matrix-Multiply */
>   DEF_HELPER_5(sf_vqmaccu_4x8x4, void, ptr, ptr, ptr, env, i32)
>   DEF_HELPER_5(sf_vqmacc_4x8x4, void, ptr, ptr, ptr, env, i32)
> diff --git a/target/riscv/insn32.decode b/target/riscv/insn32.decode
> index b8a5d0567b1..d800ad99451 100644
> --- a/target/riscv/insn32.decode
> +++ b/target/riscv/insn32.decode
> @@ -1101,3 +1101,6 @@ vwabdau_vx    111110 . ..... ..... 100 ..... 1010111 @r_vm
>   # *** Zvqwdota8i/Zvqwdota16i Integer Dot-Product Extension ***
>   vqwdotau_vv  100110 . ..... ..... 000 ..... 1110111 @r_vm
>   vqwdotas_vv  100111 . ..... ..... 000 ..... 1110111 @r_vm
> +
> +# *** Zvfwdota16bf BF16 Dot-Product Extension ***
> +vfwdota_vv  100100 . ..... ..... 001 ..... 1110111 @r_vm
> diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> index dc794d13b7a..f0eb749e48b 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> @@ -4176,3 +4176,26 @@ static bool vext_vqwdota_check(DisasContext *s, arg_rmrr *a)
>   
>   GEN_ZVDOTA_INT_TRANS(vqwdotau_vv, vext_vqwdota_check)
>   GEN_ZVDOTA_INT_TRANS(vqwdotas_vv, vext_vqwdota_check)
> +
> +#define GEN_ZVDOTA_FP_TRANS(NAME, CHECK)                 \
> +static bool trans_##NAME(DisasContext *s, arg_rmrr *a)   \
> +{                                                        \
> +    if (CHECK(s, a)) {                                   \
> +        gen_set_rm(s, RISCV_FRM_DYN);                    \
> +        return opivv_trans(a->rd, a->rs1, a->rs2, a->vm, \
> +                           gen_helper_##NAME, s);        \
> +    }                                                    \
> +    return false;                                        \
> +}
> +
> +/*
> + * Zvfwdota16bf - BF16 dot-product extension
> + */
> +static bool vext_vfwdota_check(DisasContext *s, arg_rmrr * a)
> +{
> +    return s->mstatus_fs != EXT_STATUS_DISABLED &&
> +           vext_zvdota_base_check(s, a) &&
> +           (s->cfg_ptr->ext_zvfwdota16bf && s->sew == MO_16 && s->altfmt == 1);
> +}
> +
> +GEN_ZVDOTA_FP_TRANS(vfwdota_vv, vext_vfwdota_check)
> diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
> index ee327b30d7a..3320ae7370f 100644
> --- a/target/riscv/tcg/vector_helper.c
> +++ b/target/riscv/tcg/vector_helper.c
> @@ -6048,3 +6048,82 @@ GEN_VEXT_ZVDOTA_INT(vqwdotau_vv_b, do_dotau_b)
>   GEN_VEXT_ZVDOTA_INT(vqwdotas_vv_b, do_dotas_b)
>   GEN_VEXT_ZVDOTA_INT(vqwdotau_vv_h, do_dotau_h)
>   GEN_VEXT_ZVDOTA_INT(vqwdotas_vv_h, do_dotas_h)
> +
> +static inline float32 op_rvbna_bf16(const bfloat16 *a, const bfloat16 *b,
> +                                    uint32_t n_prod, bool altfmt,
> +                                    float_status *status)
> +{
> +    return rvbna_dot_bfloat16_bfloat16(a, b, n_prod, status);
> +}
> +
> +#define GEN_OP_DOTA_FP(TYPE_VS2, TYPE, HS)                               \
> +static void do_dota_##TYPE_VS2(void *vd, void *v0, void *vs1, void *vs2, \
> +                               uint32_t ci, bool batched,                \
> +                               CPURISCVState *env, uint32_t desc)        \
> +{                                                                        \
> +    uint32_t vl = env->vl;                                               \
> +    uint32_t vm = vext_vm(desc);                                         \
> +    uint32_t vlenb = riscv_cpu_cfg(env)->vlenb;                          \
> +    uint32_t log_esz = ctzl(sizeof(TYPE));                               \
> +    uint32_t vlmax = batched ? vlenb >> log_esz :                        \
> +                               vext_max_elems(desc, log_esz);            \
> +    uint32_t total_elems = batched ?                                     \
> +        vext_zvbdota_total_elems(desc, sizeof(float32)) : vlenb >> 2;    \
> +    uint32_t outputs = batched ? 8 : 1;                                  \
> +    bool altfmt = FIELD_EX64(env->vtype, VTYPE, ALTFMT);                 \
> +    bool vs1_gathered = false;                                           \
> +    FloatExceptionFlags pre_fflag;                                       \
> +    float32 partial, acc;                                                \
> +    g_autofree TYPE *a_vec = NULL;                                       \
> +    g_autofree TYPE *b_vec = NULL;                                       \
> +                                                                         \
> +    VSTART_CHECK_EARLY_EXIT(env, vl);                                    \
> +                                                                         \
> +    a_vec = g_new0(TYPE, vlmax);                                         \
> +    b_vec = g_new0(TYPE, vlmax);                                         \
> +                                                                         \
> +    pre_fflag = get_float_exception_flags(&env->fp_status);              \
> +    for (uint32_t n = 0; n < outputs; n++) {                             \
> +        if (batched && !vm && !vext_elem_mask(v0, ci + n)) {             \
> +            continue;                                                    \
> +        }                                                                \
> +        if (!vs1_gathered) {                                             \
> +            for (uint32_t k = 0; k < vl; k++) {                          \
> +                if (!batched && !vm && !vext_elem_mask(v0, k)) {         \
> +                    continue;                                            \
> +                }                                                        \
> +                b_vec[k] = *((TYPE *)vs1 + HS(k));                       \
> +            }                                                            \
> +            vs1_gathered = true;                                         \
> +        }                                                                \
> +        for (uint32_t k = 0; k < vl; k++) {                              \
> +            if (!batched && !vm && !vext_elem_mask(v0, k)) {             \
> +                continue;                                                \
> +            }                                                            \
> +            a_vec[k] = *((TYPE *)vs2 + n * vlmax + HS(k));               \
> +        }                                                                \
> +        partial = op_rvbna_##TYPE_VS2(a_vec, b_vec, vlmax, altfmt,       \
> +                                      &env->fp_status);                  \
> +        acc = *((float32 *)vd + H4(ci + n));                             \
> +        *((float32 *)vd + H4(ci + n)) = rvbna_final_f32_add(             \
> +            partial, acc, &env->fp_status);                              \
> +    }                                                                    \
> +    riscv_cpu_check_fflags(env, pre_fflag);                              \
> +    env->vstart = 0;                                                     \
> +    vext_set_elems_1s(vd, vext_vta(desc),                                \
> +                      (ci + outputs) * 4, total_elems * 4);              \
> +}
> +
> +GEN_OP_DOTA_FP(bf16, bfloat16, H2)
> +
> +/*
> + * Zvfwdota16bf - BF16 dot product
> + */
> +#define GEN_VEXT_ZVDOTA_FP(NAME, OP)                         \
> +void HELPER(NAME)(void *vd, void *v0, void *vs1, void *vs2,  \
> +                  CPURISCVState *env, uint32_t desc)         \
> +{                                                            \
> +    OP(vd, v0, vs1, vs2, 0, false, env, desc);               \
> +}
> +
> +GEN_VEXT_ZVDOTA_FP(vfwdota_vv, do_dota_bf16)


