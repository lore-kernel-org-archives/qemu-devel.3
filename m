Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F331606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BmdrhGM+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZhnmC9Ux
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc17n-0006fq-Qq; Fri, 11 Dec 2026 08:57:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc17i-0006RX-JN
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 08:57:23 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc17g-0007Ll-9e
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 08:57:22 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8pCZf2380305
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 13:57:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 mDc5NXAbc2epH2f8fHT6ajJqvc1g9DurZToofGHlmCw=; b=BmdrhGM+/qudMDM4
 lIZbChhyrDk138PS9LP40+PjP7xgmfwzQ3GpWLPc2rwK691xzjmoFmXZbUs4iKUR
 gQj1Ygy5KstfVqgzQPAlSIoBsFUNmIhcXh3hR8MpWXT3pmMOT6EBMElUUKAL4qFM
 /OQitoWoF5nPtKjOyc5U/hfjs/wELbpK4QSC5FptX6Bel5qwnvBJZd6LZgCg1Ovb
 JlY4syuaXZXGutUlgCR7c+3XWRT/mCp1t1Dk/S8w1wvgFXTy02IajB+3yAGS6VMt
 8U+cRzopqq1rH8UdNjfyuIRnpDl36cOewOYPFBSA/MSkdVL90c7NVYPN/k6slcaj
 eDo0OA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbamnj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 13:57:18 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-9495a1f5e47so165918185a.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 05:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796997438; x=1797602238; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=mDc5NXAbc2epH2f8fHT6ajJqvc1g9DurZToofGHlmCw=;
 b=ZhnmC9UxWhxY91Owxplckl6MoBvBFp3EBb0cfNhiGKjKfnCmGchAWGBJKm2Z4bsRp0
 fbvrErlhEQ+MiQ2yJq7T+/X8boy700uawf9Dh7VxF4rzFbyY97nzfBHnNC/CX7acqs5H
 E2KOGt49RAWQaWncggz9EI4BNvlkDDuNc2OUS1FYaH6zkTvGysM0i/lSwfUHPJET2cyD
 q48AVeCCXm2APWQ3A8qOUW9o2GpGyQpUXkFM5OccAXGCwXUVeljAzyv1jLI8SUWKAUS8
 QRz1IhTxOuPn0EVRjKpKIdBwzmpiMIYU6ohD35rl12fNfpzIR02umEaE+IeGWNqCh7WL
 flpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796997438; x=1797602238;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mDc5NXAbc2epH2f8fHT6ajJqvc1g9DurZToofGHlmCw=;
 b=zD4rGi9lYxCAkdAy+bcQmG3O8eQJtOIxltPk22bgP3K3ZjMc6OntUQ4miHfsWTtGI6
 a15nFBCYi0hO/XDfqAK5sTOLBouNTRXn8qwTgYEZ/7HrRsjS/zSX1RsA8chysAJL6ssN
 j5bQarCScpebIwHnbutXwEZwHtn60ZJq8b1rlVNCj/U6DtUdI7+JeVieQTQgF8hZRiL4
 uJkAQMg6lpNANNHCUYRmckrVFOasAVshOtItOvJxNMHmnmY9ELgupkNpIB6IW5HmVTn+
 6+8NX5sCr3sCz7blAm9XwbvvwXB3MzmPFv5QUStEtT7j7tuc9XuajyJYvsKGvItcHagO
 0qOg==
X-Forwarded-Encrypted: i=1;
 AL+hErFq3/wTmYllBvGSC/ZlByZy9DWO43OfSVcT5jdVyB3zRk47WwNS10m35sGK3rq9eQFEkod8FOaSL37Z@nongnu.org
X-Gm-Message-State: APuU4Z9+PrVizOmuGXyYbFxSa8fApdY5ulzAvMVRIaC4xwd3yXjkvv3R
 pIT3bzjt5Tw63KaValJiP108tIlj3wG9qyGamhmaryotXdgoi5+rTzUbT+SZgglrqutEkLcopm8
 GgRkuhasLBTviSfCe6E5WcQx9O3D2r1S4+ImMd84EFrtGe0PjpDCTb2dtOQ==
X-Gm-Gg: AZFdTZdwKHMB1AD2QHQEeyWj4hKlgaKDR6pc1hOjl3sDbEwcZVaRDbJItRWrbzgqh56
 5BTBNN06pDXlt7m1xkhxCSjIBGQHMqmvmHCr5giTONXlhgFzQq95GWZe5PsjcpVaKDiFbwLPlWN
 csvaPGTQv8HwLnuQIQvHEEskwLMg7/mRpwoQHhjPTOc7E3/9Yh3EqI/v93GKswBdkNSljCRWapC
 MDyLYl/bWuoOjcfyVGBmm0hODA9ypCPouscyDYLwvjJirb9TRXweT9E0rU7BMpu1qSDGjqXdGft
 eT2s7V7SLAoH/elv8UaWDBmKco5elZ4y8xL+tCVsKzs2Bitb950CA66q4F81kJN5ywLLsfpk8OA
 1fX62w1z2YkUTnVN1VOMynnHW1YLBX6scsqEpk1V5lUYsVizMYJFSQ/6LMTtklR8hBlkjcXmlKE
 eAjKZRwP4arw==
X-Received: by 2002:a05:620a:7118:b0:94a:9a6f:a9d2 with SMTP id
 af79cd13be357-94ae6e4d7dbmr392727085a.46.1796997437794; 
 Fri, 11 Dec 2026 05:57:17 -0800 (PST)
X-Received: by 2002:a05:620a:7118:b0:94a:9a6f:a9d2 with SMTP id
 af79cd13be357-94ae6e4d7dbmr392722785a.46.1796997437213; 
 Fri, 11 Dec 2026 05:57:17 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94ae4c01bf4sm242163885a.22.2026.12.11.05.57.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 05:57:16 -0800 (PST)
Message-ID: <9ca1a54d-1f08-416b-92a3-256e7aa32bc1@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:57:13 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] target/riscv: Use GVEC for vmadd.vv and vnmsub.vv
To: WX Chen <wxchen0913@gmail.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 Tao Tang <tangtao1634@phytium.com.cn>,
 Richard Henderson <richard.henderson@linaro.org>
References: <20261203-optim-rvv_gvec-v1-0-062bda6c3495@gmail.com>
 <20261203-optim-rvv_gvec-v1-2-062bda6c3495@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261203-optim-rvv_gvec-v1-2-062bda6c3495@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfXzCihUx8wq7hV
 FuK48LNUO/7LWlbPaGQs9i220IY3dFSPxRsTHLwO4MxpnNXdqej2XBuKNoGi0v2s6Xfn4sJIBHg
 dJNyib4XQM3zDxFipBHHqVzpBM7wtZc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX/gx2Jqp9JTdM
 onMQyIlBl0IWAv+0QjtmUE3Ee2tYGanXGJh3TDwCYBbp/p5rNBuGlyYinFWQZWHkgTvl6hCkiRX
 hdiCGl7+zLwl/SGftymD1vfTx7QEFWdmZY/DZTUIx4oPbP/fv7R80VhbPUyuaZK2kfYyvak3PyR
 0Z9EgwJnpYSATCAKLUB9Dn73ui+djqt9aZcWwZjH/pMQtW6/Gtw47yKcCBpGUyJUn920sX6i80J
 sZEZP01jALMUecUMKHxZoYIfG9AhIYLownsNfJrk2W+jeXT+Zwktvei+NiX7mjg8Ikcfj6aF3Ig
 wRijxDCHYjVIamK1DRSEm2+FsXfJ4FyxEAc8JVc+GG7aDyHHD5pusiobaqBqvGxeJIFIlyixT04
 X9ktEHQ7hcCmng1B8vi7I0Qj/f41ISnaJJUWVcC+8XN5lV5LtD8viBoY2yCYNk4Xhp4t2jzmRK+
 AVe+pDwhM044O8m/TfQ==
X-Proofpoint-ORIG-GUID: 7TDaNF18xhdeVz60qQLnJdWay0uMXzSb
X-Proofpoint-GUID: 7TDaNF18xhdeVz60qQLnJdWay0uMXzSb
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1c013e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=COV4iCLI_SFh_xoTTDEA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/2026 2:59 AM, WX Chen wrote:
> Add GVEC inline expansion and helpers for vmadd.vv and vnmsub.vv.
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
> index 1cffcad580c2b92e9d643792b9dd2492d9a8f534..dea63603842ba7d2847ac47f6887634bdd90619f 100644
> --- a/target/riscv/helper.h
> +++ b/target/riscv/helper.h
> @@ -605,10 +605,18 @@ DEF_HELPER_6(vmadd_vv_b, void, ptr, ptr, ptr, ptr, env, i32)
>   DEF_HELPER_6(vmadd_vv_h, void, ptr, ptr, ptr, ptr, env, i32)
>   DEF_HELPER_6(vmadd_vv_w, void, ptr, ptr, ptr, ptr, env, i32)
>   DEF_HELPER_6(vmadd_vv_d, void, ptr, ptr, ptr, ptr, env, i32)
> +DEF_HELPER_FLAGS_4(vec_vmadd8, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
> +DEF_HELPER_FLAGS_4(vec_vmadd16, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
> +DEF_HELPER_FLAGS_4(vec_vmadd32, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
> +DEF_HELPER_FLAGS_4(vec_vmadd64, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
>   DEF_HELPER_6(vnmsub_vv_b, void, ptr, ptr, ptr, ptr, env, i32)
>   DEF_HELPER_6(vnmsub_vv_h, void, ptr, ptr, ptr, ptr, env, i32)
>   DEF_HELPER_6(vnmsub_vv_w, void, ptr, ptr, ptr, ptr, env, i32)
>   DEF_HELPER_6(vnmsub_vv_d, void, ptr, ptr, ptr, ptr, env, i32)
> +DEF_HELPER_FLAGS_4(vec_vnmsub8, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
> +DEF_HELPER_FLAGS_4(vec_vnmsub16, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
> +DEF_HELPER_FLAGS_4(vec_vnmsub32, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
> +DEF_HELPER_FLAGS_4(vec_vnmsub64, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
>   DEF_HELPER_6(vmacc_vx_b, void, ptr, ptr, tl, ptr, env, i32)
>   DEF_HELPER_6(vmacc_vx_h, void, ptr, ptr, tl, ptr, env, i32)
>   DEF_HELPER_6(vmacc_vx_w, void, ptr, ptr, tl, ptr, env, i32)
> diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> index 7e1295f33e7d4b7a2ff26cbf428f6b5d9eb682ff..5a4906b83d6d700e9f5f4f1cd6644705e5f6a081 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> @@ -2127,13 +2127,124 @@ GEN_OPIVX_WIDEN_TRANS(vwmulsu_vx, opivx_widen_check)
>   /* Vector Single-Width Integer Multiply-Add Instructions */
>   GEN_OPIVV_TRANS(vmacc_vv, opivv_check)
>   GEN_OPIVV_TRANS(vnmsac_vv, opivv_check)
> -GEN_OPIVV_TRANS(vmadd_vv, opivv_check)
> -GEN_OPIVV_TRANS(vnmsub_vv, opivv_check)
>   GEN_OPIVX_TRANS(vmacc_vx, opivx_check)
>   GEN_OPIVX_TRANS(vnmsac_vx, opivx_check)
>   GEN_OPIVX_TRANS(vmadd_vx, opivx_check)
>   GEN_OPIVX_TRANS(vnmsub_vx, opivx_check)
>   
> +static void gen_vmadd_vec(unsigned vece, TCGv_vec d, TCGv_vec a, TCGv_vec b)
> +{
> +    tcg_gen_mul_vec(vece, b, b, d);
> +    tcg_gen_add_vec(vece, d, a, b);
> +}
> +
> +static void gen_vmadd_i32(TCGv_i32 d, TCGv_i32 a, TCGv_i32 b)
> +{
> +    tcg_gen_mul_i32(b, b, d);
> +    tcg_gen_add_i32(d, a, b);
> +}
> +
> +static void gen_vmadd_i64(TCGv_i64 d, TCGv_i64 a, TCGv_i64 b)
> +{
> +    tcg_gen_mul_i64(b, b, d);
> +    tcg_gen_add_i64(d, a, b);
> +}
> +
> +static void gen_vnmsub_vec(unsigned vece, TCGv_vec d, TCGv_vec a, TCGv_vec b)
> +{
> +    tcg_gen_mul_vec(vece, b, b, d);
> +    tcg_gen_sub_vec(vece, d, a, b);
> +}
> +
> +static void gen_vnmsub_i32(TCGv_i32 d, TCGv_i32 a, TCGv_i32 b)
> +{
> +    tcg_gen_mul_i32(b, b, d);
> +    tcg_gen_sub_i32(d, a, b);
> +}
> +
> +static void gen_vnmsub_i64(TCGv_i64 d, TCGv_i64 a, TCGv_i64 b)
> +{
> +    tcg_gen_mul_i64(b, b, d);
> +    tcg_gen_sub_i64(d, a, b);
> +}
> +
> +static void tcg_gen_gvec_vmadd_vv(unsigned vece, uint32_t dofs,
> +                                  uint32_t aofs, uint32_t bofs,
> +                                  uint32_t oprsz, uint32_t maxsz)
> +{
> +    static const TCGOpcode vecop_list[] = {
> +        INDEX_op_mul_vec, INDEX_op_add_vec, 0
> +    };
> +    static const GVecGen3 vmadd_op[4] = {
> +        { .fniv = gen_vmadd_vec,
> +          .fno = gen_helper_vec_vmadd8,
> +          .load_dest = true,
> +          .opt_opc = vecop_list,
> +          .vece = MO_8 },
> +        { .fniv = gen_vmadd_vec,
> +          .fno = gen_helper_vec_vmadd16,
> +          .load_dest = true,
> +          .opt_opc = vecop_list,
> +          .vece = MO_16 },
> +        { .fni4 = gen_vmadd_i32,
> +          .fniv = gen_vmadd_vec,
> +          .fno = gen_helper_vec_vmadd32,
> +          .load_dest = true,
> +          .opt_opc = vecop_list,
> +          .vece = MO_32 },
> +        { .fni8 = gen_vmadd_i64,
> +          .fniv = gen_vmadd_vec,
> +          .fno = gen_helper_vec_vmadd64,
> +          .load_dest = true,
> +          .prefer_i64 = true,
> +          .opt_opc = vecop_list,
> +          .vece = MO_64 },
> +    };
> +
> +    tcg_debug_assert(vece <= MO_64);
> +    tcg_gen_gvec_3(dofs, aofs, bofs, oprsz, maxsz, &vmadd_op[vece]);
> +}
> +
> +static void tcg_gen_gvec_vnmsub_vv(unsigned vece, uint32_t dofs,
> +                                   uint32_t aofs, uint32_t bofs,
> +                                   uint32_t oprsz, uint32_t maxsz)
> +{
> +    static const TCGOpcode vecop_list[] = {
> +        INDEX_op_mul_vec, INDEX_op_sub_vec, 0
> +    };
> +    static const GVecGen3 vnmsub_op[4] = {
> +        { .fniv = gen_vnmsub_vec,
> +          .fno = gen_helper_vec_vnmsub8,
> +          .load_dest = true,
> +          .opt_opc = vecop_list,
> +          .vece = MO_8 },
> +        { .fniv = gen_vnmsub_vec,
> +          .fno = gen_helper_vec_vnmsub16,
> +          .load_dest = true,
> +          .opt_opc = vecop_list,
> +          .vece = MO_16 },
> +        { .fni4 = gen_vnmsub_i32,
> +          .fniv = gen_vnmsub_vec,
> +          .fno = gen_helper_vec_vnmsub32,
> +          .load_dest = true,
> +          .opt_opc = vecop_list,
> +          .vece = MO_32 },
> +        { .fni8 = gen_vnmsub_i64,
> +          .fniv = gen_vnmsub_vec,
> +          .fno = gen_helper_vec_vnmsub64,
> +          .load_dest = true,
> +          .prefer_i64 = true,
> +          .opt_opc = vecop_list,
> +          .vece = MO_64 },
> +    };
> +
> +    tcg_debug_assert(vece <= MO_64);
> +    tcg_gen_gvec_3(dofs, aofs, bofs, oprsz, maxsz, &vnmsub_op[vece]);
> +}
> +
> +GEN_OPIVV_GVEC_TRANS(vmadd_vv, vmadd_vv)
> +GEN_OPIVV_GVEC_TRANS(vnmsub_vv, vnmsub_vv)
> +
>   /* Vector Widening Integer Multiply-Add Instructions */
>   GEN_OPIVV_WIDEN_TRANS(vwmaccu_vv, opivv_overwrite_widen_check)
>   GEN_OPIVV_WIDEN_TRANS(vwmacc_vv, opivv_overwrite_widen_check)
> diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
> index 79908fae0b42e6e47578f98214b860bffd80d6a7..bfef44a70534bca8a8087bf4fbcea721198b79b0 100644
> --- a/target/riscv/tcg/vector_helper.c
> +++ b/target/riscv/tcg/vector_helper.c
> @@ -2062,6 +2062,16 @@ GEN_VEXT_VV(vnmsub_vv_h, 2)
>   GEN_VEXT_VV(vnmsub_vv_w, 4)
>   GEN_VEXT_VV(vnmsub_vv_d, 8)
>   
> +GEN_VEC_OPIVV3(vec_vmadd8, uint8_t, uint32_t, DO_MADD)
> +GEN_VEC_OPIVV3(vec_vmadd16, uint16_t, uint32_t, DO_MADD)
> +GEN_VEC_OPIVV3(vec_vmadd32, uint32_t, uint32_t, DO_MADD)
> +GEN_VEC_OPIVV3(vec_vmadd64, uint64_t, uint64_t, DO_MADD)
> +
> +GEN_VEC_OPIVV3(vec_vnmsub8, uint8_t, uint32_t, DO_NMSUB)
> +GEN_VEC_OPIVV3(vec_vnmsub16, uint16_t, uint32_t, DO_NMSUB)
> +GEN_VEC_OPIVV3(vec_vnmsub32, uint32_t, uint32_t, DO_NMSUB)
> +GEN_VEC_OPIVV3(vec_vnmsub64, uint64_t, uint64_t, DO_NMSUB)
> +
>   #define OPIVX3(NAME, TD, T1, T2, TX1, TX2, HD, HS2, OP)             \
>   static void do_##NAME(void *vd, target_long s1, void *vs2, int i)   \
>   {                                                                   \
> 


