Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA91B606A325
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:57:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W0+oviiQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QOnaDNsf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc17u-00074T-7G; Fri, 11 Dec 2026 08:57:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc17q-0006tk-Lx
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 08:57:30 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc17o-0007xH-6U
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 08:57:30 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8p4WI1483769
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 13:57:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 YXCR0/FyMybGa9Sw5HVwUDHoUOyDqBrr7dt07CCvSDI=; b=W0+oviiQlMTsIoFm
 2GEKxXRDPiQotgNQD3cVGwr0k85KDaEsvyvw3tVtQ1waDTShGPowPBmzD06uQLJs
 G8wEA37ES2Vm0v1SrLCKZ5tBs1dxNCXVRtYutpTS6X0wyK+M9pIoH/6ji2jM4lRq
 FqDfpB0Pm0PuDOIIEelbR9AaXJMued96rWnTTu2D1KbiAYxZwwipEw84QjSR18i1
 1+MN2KG1F69Qrt+mjZS7z+qx1sZDPZAwIXHQ7QR/9D8KJNzuJO1CemqyISIxAqO5
 muxDYOpCplrSZ4tEvKJbpSjIEoKO8EPTmqtVa0LJ4dOY8VS5cKR4Fl48SG8OOXU4
 Cp7Z9g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukhh49-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 13:57:26 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f5844e383so135741285a.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 05:57:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796997446; x=1797602246; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=YXCR0/FyMybGa9Sw5HVwUDHoUOyDqBrr7dt07CCvSDI=;
 b=QOnaDNsfm4tZRUiEytLQ4To1dNyq51UqX1uvtX0US1SFmQr6+o3v/nC+76GimjZOhv
 5I/xJNhgf2x2aXBEvMkYTJgi/jZnJPSO6mSIrywwolm3wJhrl6PFsglMiNzRcxKbH/3m
 joZBw6eC382EhezwBotVr7pk8cHybc/91KEZio2xPI789uvkm5OCt3PxEB8nSRH2M6Eb
 VhP6ksQ5T9gJief8cdM36J9zu81efFSlKMo7TqNAyikFmSorOI3HaKd/TstAmwX9dsBk
 8yAeaNsqBGLUsH3ZAy8+Sl4WJM59+P1dKb4GoB1CKIcTTYw2rZdJLAKFEMIn2h2srS3E
 1mMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796997446; x=1797602246;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YXCR0/FyMybGa9Sw5HVwUDHoUOyDqBrr7dt07CCvSDI=;
 b=dyaiEe4wVvpxipAFFcyt4t9sB57/MJhNtnVFpC5gVS6G2lmnNa+01e9nTejq6dKOzn
 7XJs6Gul1Jw1XvlD4O3c1bGA4TeH+aKMksXlrcRaTi8sd0y8v7OYmJuk3A3IDoxfoVCY
 9P/8F4FfTcKl8oSFpqkDCfrVsT99YKT5I5x7vjTMhuWf3nOSbEAawg5TGXj+WMT5IgrG
 gTQgMsxNZu+3Hug7ilTCPM4SQYJmKaWzTOJBAVDT6Kzm8wnEUDhaPTKhGWcDDOXdVsm+
 4Gr9UuY2EBOdcmWWa8CnzuMDW+0sN6+l868X/edFkqGDSo6LL+rg/3pOttlo2jR7M+Q0
 PQjg==
X-Forwarded-Encrypted: i=1;
 AL+hErEtahXT6JjnbjB9Oy+QlGv1JGKcKm8rjemUL5jjFjUyBldl+CsDALaJ6nRPy6yKtr1L44oDUsiWVakq@nongnu.org
X-Gm-Message-State: APuU4Z8Q25bpyQWcxuyrNOl3gsaxnt32AMa5mlc8G528311lHnIjzaKz
 jC0xZpyZ7SM3d7VzGSjQ0a4W9KaOkBT0MJ9lYz9qbBcxYxG6nAy/xzMvv8BSj5yoNqxNH3R2dZu
 9VrTaA4vGye70DXyryqQR5yGb+BzoNdgozlTNMctEYoNim/0geTWDCneRUw==
X-Gm-Gg: AZFdTZdYBeoo+thY4JCbaMAJJJWNkSZcFrsVdbjLXeTwN7FFWbYDoor7tjo7vDL6X3N
 4fLUQrYoODWVLXHWOg3SlFChXrGxzQnP8rbHSSgexKpRv4+Z2PnoDvjha+dkX5y/Mfgvf9Os5jq
 bkS4L+0YHPSqOASAAIFrFRw7djTh+ydg9v2jQPstTyalRF9TM3Ytby/2ar++sec4veagA+/qrxi
 HoH7mRimZ13SR87IQFJjEKWXPz3Z+KJ5yslCRN5Drcpad1oUuHzstxV4qJwROcUJA5EyUSQUh5K
 9QbcleoYCgn7sAxcVIrqECkwkF/zJKJSNa+qm1OMr6PA9iW5dz2HQABITz1hwdk/EuA/urJB75m
 X8BlqWV0pGa8lhInb1eWwWnc0QQ5xJ2qSRTvKriauAGyvpVlNkEWPZKMkH1YakO1L1SOMurwXZx
 pExWmPMHYpiw==
X-Received: by 2002:a05:620a:4143:b0:949:bbc8:4965 with SMTP id
 af79cd13be357-94ae6dc07fdmr380515785a.60.1796997446166; 
 Fri, 11 Dec 2026 05:57:26 -0800 (PST)
X-Received: by 2002:a05:620a:4143:b0:949:bbc8:4965 with SMTP id
 af79cd13be357-94ae6dc07fdmr380511485a.60.1796997445640; 
 Fri, 11 Dec 2026 05:57:25 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94ae4c01bf4sm242163885a.22.2026.12.11.05.57.22
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 05:57:24 -0800 (PST)
Message-ID: <ae2ccae5-f6ef-4932-98c1-ed714d285d76@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:57:22 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] target/riscv: Use GVEC for vmacc.vv and vnmsac.vv
To: WX Chen <wxchen0913@gmail.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 Tao Tang <tangtao1634@phytium.com.cn>,
 Richard Henderson <richard.henderson@linaro.org>
References: <20261203-optim-rvv_gvec-v1-0-062bda6c3495@gmail.com>
 <20261203-optim-rvv_gvec-v1-3-062bda6c3495@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261203-optim-rvv_gvec-v1-3-062bda6c3495@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: q1K0wt20qboYVMwco4qNYd1g4djCCERd
X-Proofpoint-ORIG-GUID: q1K0wt20qboYVMwco4qNYd1g4djCCERd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfXzDttv4fOtNAM
 rl6sEiKptCeeJLriVW9KvvHhOCPSzI+WikccEw1d4a2dOrvBFiWp/BU/b0GWb0PTTdYPr6TuvA1
 XlChOri1w/2dPi+ZZmkxryEuBb0bNyQRkwH+ZS0kZoa7TEmwzk7pi82J5TCKoWpmqmYTTwbOKP5
 5LKMLlfEe5wHsWAbbRjY9uQTd33A2LQK2t9/HZjLPdwmhETp5eqSzIp2yFK1NemvKugzDU8ZKFZ
 w5wql1SJ3QT7XrnW3vlUNyrcc7ZWa+oSlLr5AUPb4cw+G2Cih2x7ite7uo907Uv0uMAot3ZthcL
 BkViL4GJSR6riRqPDZ2+HDsJaO1Y6QAJJ4Dx1LGCXyZIlDzwBqJl1vrUn1rtNGcQiTUPEAF1CXf
 1Nm0/EwI+HbbQ5qWh4c8HZgoBwQp2JLvoHj181zN8UL13oN2wnMEKvI9QRjRQ6ky2SJWgZHAwFC
 3RlKG1h/lw3KeU/3eTQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfXwqIHYv9xWo+e
 8HBcgEqttZHD+FSchU1drrcUsEPqscQQKkI4xVPei6bWJDC2jryhV1gzq7EbJMfcfQtXQGKw7ND
 aZCkOaee7oUPby8muuK5FrOpMmon9ZA=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c0146 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=COV4iCLI_SFh_xoTTDEA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055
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



On 12/3/2026 2:59 AM, WX Chen wrote:
> Add GVEC inline expansion and helpers for vmacc.vv and vnmsac.vv.
> 
> Signed-off-by: WX Chen <wxchen0913@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/helper.h                       |   8 ++
>   target/riscv/tcg/insn_trans/trans_rvv.c.inc | 115 +++++++++++++++++++++++++++-
>   target/riscv/tcg/vector_helper.c            |  10 +++
>   3 files changed, 131 insertions(+), 2 deletions(-)
> 
> diff --git a/target/riscv/helper.h b/target/riscv/helper.h
> index dea63603842ba7d2847ac47f6887634bdd90619f..83849618854520d60b16fe00b8b2b465e6aee814 100644
> --- a/target/riscv/helper.h
> +++ b/target/riscv/helper.h
> @@ -597,10 +597,18 @@ DEF_HELPER_6(vmacc_vv_b, void, ptr, ptr, ptr, ptr, env, i32)
>   DEF_HELPER_6(vmacc_vv_h, void, ptr, ptr, ptr, ptr, env, i32)
>   DEF_HELPER_6(vmacc_vv_w, void, ptr, ptr, ptr, ptr, env, i32)
>   DEF_HELPER_6(vmacc_vv_d, void, ptr, ptr, ptr, ptr, env, i32)
> +DEF_HELPER_FLAGS_4(vec_vmacc8, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
> +DEF_HELPER_FLAGS_4(vec_vmacc16, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
> +DEF_HELPER_FLAGS_4(vec_vmacc32, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
> +DEF_HELPER_FLAGS_4(vec_vmacc64, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
>   DEF_HELPER_6(vnmsac_vv_b, void, ptr, ptr, ptr, ptr, env, i32)
>   DEF_HELPER_6(vnmsac_vv_h, void, ptr, ptr, ptr, ptr, env, i32)
>   DEF_HELPER_6(vnmsac_vv_w, void, ptr, ptr, ptr, ptr, env, i32)
>   DEF_HELPER_6(vnmsac_vv_d, void, ptr, ptr, ptr, ptr, env, i32)
> +DEF_HELPER_FLAGS_4(vec_vnmsac8, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
> +DEF_HELPER_FLAGS_4(vec_vnmsac16, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
> +DEF_HELPER_FLAGS_4(vec_vnmsac32, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
> +DEF_HELPER_FLAGS_4(vec_vnmsac64, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
>   DEF_HELPER_6(vmadd_vv_b, void, ptr, ptr, ptr, ptr, env, i32)
>   DEF_HELPER_6(vmadd_vv_h, void, ptr, ptr, ptr, ptr, env, i32)
>   DEF_HELPER_6(vmadd_vv_w, void, ptr, ptr, ptr, ptr, env, i32)
> diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> index 5a4906b83d6d700e9f5f4f1cd6644705e5f6a081..afddccb8907665a01a98fd9b6e290d0cf0fc9f08 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> @@ -2125,13 +2125,124 @@ GEN_OPIVX_WIDEN_TRANS(vwmulu_vx, opivx_widen_check)
>   GEN_OPIVX_WIDEN_TRANS(vwmulsu_vx, opivx_widen_check)
>   
>   /* Vector Single-Width Integer Multiply-Add Instructions */
> -GEN_OPIVV_TRANS(vmacc_vv, opivv_check)
> -GEN_OPIVV_TRANS(vnmsac_vv, opivv_check)
>   GEN_OPIVX_TRANS(vmacc_vx, opivx_check)
>   GEN_OPIVX_TRANS(vnmsac_vx, opivx_check)
>   GEN_OPIVX_TRANS(vmadd_vx, opivx_check)
>   GEN_OPIVX_TRANS(vnmsub_vx, opivx_check)
>   
> +static void gen_vmacc_vec(unsigned vece, TCGv_vec d, TCGv_vec a, TCGv_vec b)
> +{
> +    tcg_gen_mul_vec(vece, a, a, b);
> +    tcg_gen_add_vec(vece, d, d, a);
> +}
> +
> +static void gen_vmacc_i32(TCGv_i32 d, TCGv_i32 a, TCGv_i32 b)
> +{
> +    tcg_gen_mul_i32(a, a, b);
> +    tcg_gen_add_i32(d, d, a);
> +}
> +
> +static void gen_vmacc_i64(TCGv_i64 d, TCGv_i64 a, TCGv_i64 b)
> +{
> +    tcg_gen_mul_i64(a, a, b);
> +    tcg_gen_add_i64(d, d, a);
> +}
> +
> +static void gen_vnmsac_vec(unsigned vece, TCGv_vec d, TCGv_vec a, TCGv_vec b)
> +{
> +    tcg_gen_mul_vec(vece, a, a, b);
> +    tcg_gen_sub_vec(vece, d, d, a);
> +}
> +
> +static void gen_vnmsac_i32(TCGv_i32 d, TCGv_i32 a, TCGv_i32 b)
> +{
> +    tcg_gen_mul_i32(a, a, b);
> +    tcg_gen_sub_i32(d, d, a);
> +}
> +
> +static void gen_vnmsac_i64(TCGv_i64 d, TCGv_i64 a, TCGv_i64 b)
> +{
> +    tcg_gen_mul_i64(a, a, b);
> +    tcg_gen_sub_i64(d, d, a);
> +}
> +
> +static void tcg_gen_gvec_vmacc_vv(unsigned vece, uint32_t dofs,
> +                                  uint32_t aofs, uint32_t bofs,
> +                                  uint32_t oprsz, uint32_t maxsz)
> +{
> +    static const TCGOpcode vecop_list[] = {
> +        INDEX_op_mul_vec, INDEX_op_add_vec, 0
> +    };
> +    static const GVecGen3 vmacc_op[4] = {
> +        { .fniv = gen_vmacc_vec,
> +          .fno = gen_helper_vec_vmacc8,
> +          .load_dest = true,
> +          .opt_opc = vecop_list,
> +          .vece = MO_8 },
> +        { .fniv = gen_vmacc_vec,
> +          .fno = gen_helper_vec_vmacc16,
> +          .load_dest = true,
> +          .opt_opc = vecop_list,
> +          .vece = MO_16 },
> +        { .fni4 = gen_vmacc_i32,
> +          .fniv = gen_vmacc_vec,
> +          .fno = gen_helper_vec_vmacc32,
> +          .load_dest = true,
> +          .opt_opc = vecop_list,
> +          .vece = MO_32 },
> +        { .fni8 = gen_vmacc_i64,
> +          .fniv = gen_vmacc_vec,
> +          .fno = gen_helper_vec_vmacc64,
> +          .load_dest = true,
> +          .prefer_i64 = true,
> +          .opt_opc = vecop_list,
> +          .vece = MO_64 },
> +    };
> +
> +    tcg_debug_assert(vece <= MO_64);
> +    tcg_gen_gvec_3(dofs, aofs, bofs, oprsz, maxsz, &vmacc_op[vece]);
> +}
> +
> +static void tcg_gen_gvec_vnmsac_vv(unsigned vece, uint32_t dofs,
> +                                   uint32_t aofs, uint32_t bofs,
> +                                   uint32_t oprsz, uint32_t maxsz)
> +{
> +    static const TCGOpcode vecop_list[] = {
> +        INDEX_op_mul_vec, INDEX_op_sub_vec, 0
> +    };
> +    static const GVecGen3 vnmsac_op[4] = {
> +        { .fniv = gen_vnmsac_vec,
> +          .fno = gen_helper_vec_vnmsac8,
> +          .load_dest = true,
> +          .opt_opc = vecop_list,
> +          .vece = MO_8 },
> +        { .fniv = gen_vnmsac_vec,
> +          .fno = gen_helper_vec_vnmsac16,
> +          .load_dest = true,
> +          .opt_opc = vecop_list,
> +          .vece = MO_16 },
> +        { .fni4 = gen_vnmsac_i32,
> +          .fniv = gen_vnmsac_vec,
> +          .fno = gen_helper_vec_vnmsac32,
> +          .load_dest = true,
> +          .opt_opc = vecop_list,
> +          .vece = MO_32 },
> +        { .fni8 = gen_vnmsac_i64,
> +          .fniv = gen_vnmsac_vec,
> +          .fno = gen_helper_vec_vnmsac64,
> +          .load_dest = true,
> +          .prefer_i64 = true,
> +          .opt_opc = vecop_list,
> +          .vece = MO_64 },
> +    };
> +
> +    tcg_debug_assert(vece <= MO_64);
> +    tcg_gen_gvec_3(dofs, aofs, bofs, oprsz, maxsz, &vnmsac_op[vece]);
> +}
> +
> +GEN_OPIVV_GVEC_TRANS(vmacc_vv, vmacc_vv)
> +GEN_OPIVV_GVEC_TRANS(vnmsac_vv, vnmsac_vv)
> +
>   static void gen_vmadd_vec(unsigned vece, TCGv_vec d, TCGv_vec a, TCGv_vec b)
>   {
>       tcg_gen_mul_vec(vece, b, b, d);
> diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
> index bfef44a70534bca8a8087bf4fbcea721198b79b0..8897b63c5044cb48822d8bf342cadca09acf4134 100644
> --- a/target/riscv/tcg/vector_helper.c
> +++ b/target/riscv/tcg/vector_helper.c
> @@ -2062,6 +2062,16 @@ GEN_VEXT_VV(vnmsub_vv_h, 2)
>   GEN_VEXT_VV(vnmsub_vv_w, 4)
>   GEN_VEXT_VV(vnmsub_vv_d, 8)
>   
> +GEN_VEC_OPIVV3(vec_vmacc8, uint8_t, uint32_t, DO_MACC)
> +GEN_VEC_OPIVV3(vec_vmacc16, uint16_t, uint32_t, DO_MACC)
> +GEN_VEC_OPIVV3(vec_vmacc32, uint32_t, uint32_t, DO_MACC)
> +GEN_VEC_OPIVV3(vec_vmacc64, uint64_t, uint64_t, DO_MACC)
> +
> +GEN_VEC_OPIVV3(vec_vnmsac8, uint8_t, uint32_t, DO_NMSAC)
> +GEN_VEC_OPIVV3(vec_vnmsac16, uint16_t, uint32_t, DO_NMSAC)
> +GEN_VEC_OPIVV3(vec_vnmsac32, uint32_t, uint32_t, DO_NMSAC)
> +GEN_VEC_OPIVV3(vec_vnmsac64, uint64_t, uint64_t, DO_NMSAC)
> +
>   GEN_VEC_OPIVV3(vec_vmadd8, uint8_t, uint32_t, DO_MADD)
>   GEN_VEC_OPIVV3(vec_vmadd16, uint16_t, uint32_t, DO_MADD)
>   GEN_VEC_OPIVV3(vec_vmadd32, uint32_t, uint32_t, DO_MADD)
> 


