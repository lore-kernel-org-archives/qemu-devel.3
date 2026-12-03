Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8379606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oZLgxGw1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VM4NUJkv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZAx1-0008Na-19; Thu, 03 Dec 2026 12:50:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZAwt-0008IY-Fb
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:50:28 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZAwp-0007zE-PR
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:50:26 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3FmeU32625390
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 17:50:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 FjwC7lyyVwRy+Nt2vX3yArE8CddQXa1ecfcYAV1hbLQ=; b=oZLgxGw1G9RKLQNX
 cMLrZfwo4Iq6bFH76x62xv0TzQmMtWcdBHFfW9UPgP5leMM6vbiU9U51x3z0cCTx
 3qPa3OeVur8IjC8MZD9gpIrhcAFk7rKLyMBYZ7H3RwY/JAxk9Chf42L6PhuMkIKk
 WujxFAqEYFPDhyNk9+8HOA4Ke5QOvDBIeWCjpTKCHqPdzVhcTmvA7DOdZBIVpVHt
 yL+W+FagjIydQ74UKbeHnZl3+JI7VVBUXjtd7Bj1WX+U8peO4xeh+XneBrovOUaD
 IrZO02xkRrM/ZiHBu3TSswCMpiAM4gcO8P3M7usJHmUOvmKejLkB+kpyujWItIIi
 NjLdhQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f2aukw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 17:50:22 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-341eff9e381so21859724eec.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 09:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796320222; x=1796925022; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FjwC7lyyVwRy+Nt2vX3yArE8CddQXa1ecfcYAV1hbLQ=;
 b=VM4NUJkvxXRBBneMrpqvoeljUsu09NM7VC7VgZeMIYnTHxudYUKZ2XTyWXfVXJQiHz
 pwT7rCWfAdKzxd3v0cYdU4rXB1faJ7UA9M+Q93w7QTspQnFB/s/QSqCCBpoZZ4Xwdy9O
 eEbPKTPl1IGiHTNRN9JRaoHAhfkMFwpVCWQMtNv4RJi/kGuXXlm+nPDUWjeWWHXiX3Yv
 iy3yzb3Z2F07kSaq3OuiNF22a5re98YOhm9BJY7ZShaEe5bALbxLmmn//yPhU6HXClwA
 DXD9Wij/azB6jZT9ioDocBqsQy0ezBp73vZDNHAPJ8EontftUKLmWy0Duinvb1CsADZ2
 WPzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796320222; x=1796925022;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FjwC7lyyVwRy+Nt2vX3yArE8CddQXa1ecfcYAV1hbLQ=;
 b=fT6Jwqb8DMVWnC/Rlao0HOxG9C5zeHdpmiC7Xl3KkTjk6CWm/9dwqjtFMz6odjRROg
 cbLr9zYSEJxTf1g+gD8Uujy4i3S7jjNRWF+0ZAwQPW4DHvfQfwnXs7N8Dfh1sSAhrR0n
 a9A8ARAiv804foL3qzCVlIf37w3v7rqB/zf0KPbkUeoLyAP6b0qIUiZoI0nBWo5QIEHm
 Y7MWbB+RcKVRzWJzGSoG3czy7b9HZ+KNdztDpmdErONCqau8SQUBhX0QilmEZEkBW+8C
 hGVawYDc+7+hIu69j9sRcOvyQB4QzW8r0gp+tF4if/UoIepIdJo8yx5mVuaukhA0Px70
 UZlQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGjwxBMEmVHvEBPU/PG7Um2oMQPjsOKY5AsYKs/NkS1YKJ5QAAbD8HMWIAhz0c14l8yibPJIawjlNF+@nongnu.org
X-Gm-Message-State: APuU4Z+rj6aMPP6JdyEVInYCG2w1fUxqFR968l5G+5TGOMryYn1UmjIM
 iJ2llltasWWyfo5ddRQxrdUx9/I1l3izDHcSffkh65iC1gQps+Ik0Du880y6lf3XNggRYLk2fs4
 ReS8KsvFbFMRQUns5ZXvmoQ0HkI7fEiS10ZAotN5eAzFf/YM35SWTeVRMrA==
X-Gm-Gg: AZFdTZfV/mzFp/H3eVy+G94B/+6XcCPvFxVhNRL+L7dtW+O70nMZoCSROfGvVFZlqTe
 81CaaOKlTLZxE0kZv5ZPDztpwqGYB/N5oD09Lr0+L64TKV6Ll3801jQjSgRL6b03icFRw23rSnh
 TbqDUS+AwKlCpt874BAe/mkbpCeUDLTDlQChdKgMOxFtSqhipo+5mu6gtgfPYSVBMeH/irKGjpG
 A9Ze2yoxsrpQ0dcgmK2BVdlMSFDhorSzyuXpyYl3pTwH+N0JNDBvMbaoI4daTa5Xk9ZRzi0n0iB
 4tRK+40HCY/Yq48a2jzQaCLNCbfluayLSuAM788GDF8+y3ogJTtwjiqfvZ35CTRiPpfrY2V1YTK
 4Op18y52My8CZaBmx/iys22y6Rsi9hlPoAyu4pgbhXE3nZr1LK9A8dCzlnDexim0f8qc+9i1q/N
 S+m+HOPfQ=
X-Received: by 2002:a05:7301:211a:b0:373:5561:8d06 with SMTP id
 5a478bee46e88-38570c36e7cmr39240954eec.37.1796320221639; 
 Thu, 03 Dec 2026 09:50:21 -0800 (PST)
X-Received: by 2002:a05:7301:211a:b0:373:5561:8d06 with SMTP id
 5a478bee46e88-38570c36e7cmr39240930eec.37.1796320220986; 
 Thu, 03 Dec 2026 09:50:20 -0800 (PST)
Received: from [192.168.68.101] ([179.133.98.224])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3874af8e2b5sm3801471eec.7.2026.12.03.09.50.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 09:50:20 -0800 (PST)
Message-ID: <a93a0136-8658-4e5d-8bd8-4cac145aba37@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:50:16 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/riscv: add RVTSO memory ordering for vector
 memory accesses
To: WX Chen <wxchen0913@gmail.com>, qemu-devel@nongnu.org
Cc: Tao Tang <tangtao1634@phytium.com.cn>, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
References: <20261125-fix-rvtso-vector-stride-v2-1-4aa58066e0b3@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261125-fix-rvtso-vector-stride-v2-1-4aa58066e0b3@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA3MCBTYWx0ZWRfX3fpHwMkz43QZ
 b9F0fC0lHZfaDuyoGIJa5ZULQXfPSZfgfSnmmmITGNDCjAciVmthhEPp2JRMbYJASGdaLOzEMbc
 NrOO5LHQtcVhkejp9RBEohqPyTNMclyI9wmihB2lp+1bRppzE0gqw+Kizz+Ng6X/9X0xuW70/ou
 XREhe6Q3wT3iN84fooG8io4k01GiAXAG3TZ25IldDwbI+CuXzO1hg5VGzyyWg7JoY1xA3jZl+QW
 fMC5lkgNqDlGx9fHyXVx/o6tEqzIjH4uudaKP2WRK1IgU+EqNERVP+MvDo2qFEd+Pa3+CgJIJPJ
 +RFGfWSirf/y/drF99QF5dCnrTcmyt6X4pCUQL+ntJ5IfTWS6g/VEZcEgY0m/RRlOGA5GeqAD+A
 ugElnKqenwu2Dkuy9h2DhFQTzmAHT0BXrTJVQ0CziOR1TpTdH32tffGImG90bAmXe+oovmxrE2y
 dNAQjE0Iszjy0yItRqw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA3MCBTYWx0ZWRfX4p4xUkdojQL+
 yVzrHdrhpzK1GbEdd+4/OrBZBLr/tLFIriSodLuEuKD66aqEyhCfcgeUcZfdVh9Apgkx7mhms/J
 puGhGsrIaUXv8eYaFjgHWNQsFZQThDQ=
X-Proofpoint-ORIG-GUID: 8kROdE6msiSW6Lk5SLXhCB6t78-QQOdc
X-Proofpoint-GUID: 8kROdE6msiSW6Lk5SLXhCB6t78-QQOdc
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b11abde cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=MQ8T2A7RkUMw5vfm3Gk7XQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=zeZ2HJ45neQYnpvkYioA:9
 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030070
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/25/2026 5:11 AM, WX Chen wrote:
> The RISC-V Ztso extension provides default memory ordering of:
>      R -> R,  R -> W,  W -> W,  without W -> R,
> but ldst_stride_trans, ldst_index_trans, ldff_trans and ldst_whole_trans
> currently lack the ordering listed above. This may not satisfy the guest
> requirements on hosts with weak memory ordering.
> This patch adds the above ordering in these functions.
> 
> Signed-off-by: WX Chen <wxchen0913@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

> Changes in v2:
> - Handle ldst_index_trans, ldff_trans, ldst_whole_trans.
> - Add references to the Ztso comment in ldst_us_trans.
> - Link to v1: https://lore.kernel.org/qemu-devel/20261121-fix-rvtso-vector-stride-v1-1-1c451042b0b5@gmail.com
> ---
>   target/riscv/tcg/insn_trans/trans_rvv.c.inc | 56 +++++++++++++++++++++++++----
>   1 file changed, 50 insertions(+), 6 deletions(-)
> 
> diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> index 7e1295f33e7d4b7a2ff26cbf428f6b5d9eb682ff..0949884b426b7d0995c76d11c1fde9445a9dcac9 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> @@ -880,7 +880,7 @@ typedef void gen_helper_ldst_stride(TCGv_ptr, TCGv_ptr, TCGv,
>   
>   static bool ldst_stride_trans(uint32_t vd, uint32_t rs1, uint32_t rs2,
>                                 uint32_t data, gen_helper_ldst_stride *fn,
> -                              DisasContext *s)
> +                              DisasContext *s, bool is_store)
>   {
>       TCGv_ptr dest, mask;
>       TCGv base, stride;
> @@ -896,10 +896,22 @@ static bool ldst_stride_trans(uint32_t vd, uint32_t rs1, uint32_t rs2,
>       tcg_gen_addi_ptr(dest, tcg_env, vreg_ofs(s, vd));
>       tcg_gen_addi_ptr(mask, tcg_env, vreg_ofs(s, 0));
>   
> +    /*
> +     * See ztso comment in ldst_us_trans for more info on why
> +     * the barriers are put around the loop.
> +     */
> +    if (is_store && s->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
> +    }
> +
>       mark_vs_dirty(s);
>   
>       fn(dest, mask, base, stride, tcg_env, desc);
>   
> +    if (!is_store && s->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
> +    }
> +
>       finalize_rvv_inst(s);
>       return true;
>   }
> @@ -924,7 +936,7 @@ static bool ld_stride_op(DisasContext *s, arg_rnfvm *a, uint8_t eew)
>       data = FIELD_DP32(data, VDATA, NF, a->nf);
>       data = FIELD_DP32(data, VDATA, VTA, s->vta);
>       data = FIELD_DP32(data, VDATA, VMA, s->vma);
> -    return ldst_stride_trans(a->rd, a->rs1, a->rs2, data, fn, s);
> +    return ldst_stride_trans(a->rd, a->rs1, a->rs2, data, fn, s, false);
>   }
>   
>   static bool ld_stride_check(DisasContext *s, arg_rnfvm* a, uint8_t eew)
> @@ -958,7 +970,7 @@ static bool st_stride_op(DisasContext *s, arg_rnfvm *a, uint8_t eew)
>           return false;
>       }
>   
> -    return ldst_stride_trans(a->rd, a->rs1, a->rs2, data, fn, s);
> +    return ldst_stride_trans(a->rd, a->rs1, a->rs2, data, fn, s, true);
>   }
>   
>   static bool st_stride_check(DisasContext *s, arg_rnfvm* a, uint8_t eew)
> @@ -981,7 +993,7 @@ typedef void gen_helper_ldst_index(TCGv_ptr, TCGv_ptr, TCGv,
>   
>   static bool ldst_index_trans(uint32_t vd, uint32_t rs1, uint32_t vs2,
>                                uint32_t data, gen_helper_ldst_index *fn,
> -                             DisasContext *s)
> +                             DisasContext *s, bool is_store)
>   {
>       TCGv_ptr dest, mask, index;
>       TCGv base;
> @@ -998,10 +1010,22 @@ static bool ldst_index_trans(uint32_t vd, uint32_t rs1, uint32_t vs2,
>       tcg_gen_addi_ptr(index, tcg_env, vreg_ofs(s, vs2));
>       tcg_gen_addi_ptr(mask, tcg_env, vreg_ofs(s, 0));
>   
> +    /*
> +     * See ztso comment in ldst_us_trans for more info on why
> +     * the barriers are put around the loop.
> +     */
> +    if (is_store && s->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
> +    }
> +
>       mark_vs_dirty(s);
>   
>       fn(dest, mask, base, index, tcg_env, desc);
>   
> +    if (!is_store && s->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
> +    }
> +
>       finalize_rvv_inst(s);
>       return true;
>   }
> @@ -1045,7 +1069,7 @@ static bool ld_index_op(DisasContext *s, arg_rnfvm *a, uint8_t eew)
>       data = FIELD_DP32(data, VDATA, NF, a->nf);
>       data = FIELD_DP32(data, VDATA, VTA, s->vta);
>       data = FIELD_DP32(data, VDATA, VMA, s->vma);
> -    return ldst_index_trans(a->rd, a->rs1, a->rs2, data, fn, s);
> +    return ldst_index_trans(a->rd, a->rs1, a->rs2, data, fn, s, false);
>   }
>   
>   static bool ld_index_check(DisasContext *s, arg_rnfvm* a, uint8_t eew)
> @@ -1098,7 +1122,7 @@ static bool st_index_op(DisasContext *s, arg_rnfvm *a, uint8_t eew)
>       data = FIELD_DP32(data, VDATA, VM, a->vm);
>       data = FIELD_DP32(data, VDATA, LMUL, emul);
>       data = FIELD_DP32(data, VDATA, NF, a->nf);
> -    return ldst_index_trans(a->rd, a->rs1, a->rs2, data, fn, s);
> +    return ldst_index_trans(a->rd, a->rs1, a->rs2, data, fn, s, true);
>   }
>   
>   static bool st_index_check(DisasContext *s, arg_rnfvm* a, uint8_t eew)
> @@ -1135,6 +1159,14 @@ static bool ldff_trans(uint32_t vd, uint32_t rs1, uint32_t data,
>   
>       fn(dest, mask, base, tcg_env, desc);
>   
> +    /*
> +     * See ztso comment in ldst_us_trans for more info on why
> +     * the barriers are put around the loop.
> +     */
> +    if (s->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
> +    }
> +
>       finalize_rvv_inst(s);
>   
>       /* vector unit-stride fault-only-first load may modify vl CSR */
> @@ -1193,6 +1225,14 @@ static bool ldst_whole_trans(uint32_t vd, uint32_t rs1, uint32_t nf,
>        */
>       bool use_helper_fn = !s->vstart_eq_zero;
>   
> +    /*
> +     * See ztso comment in ldst_us_trans for more info on why
> +     * the barriers are put around the loop.
> +     */
> +    if (!is_load && s->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
> +    }
> +
>       if (!use_helper_fn) {
>           uint32_t size = s->cfg_ptr->vlenb * nf;
>           TCGv_i64 t8 = tcg_temp_new_i64();
> @@ -1244,6 +1284,10 @@ static bool ldst_whole_trans(uint32_t vd, uint32_t rs1, uint32_t nf,
>           fn(dest, base, tcg_env, desc);
>       }
>   
> +    if (is_load && s->ztso) {
> +        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
> +    }
> +
>       finalize_rvv_inst(s);
>       return true;
>   }
> 
> ---
> base-commit: 08ed97c33c3818ef51a7c852347a28e9f66807b5
> change-id: 20261121-fix-rvtso-vector-stride-39fd6f035f17
> 
> Best regards,


