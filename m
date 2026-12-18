Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432FA606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mpf+YqF9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f6JLvv7r
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYCg-0000B7-HL; Fri, 18 Dec 2026 08:40:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeYCX-0000A5-KT
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 08:40:53 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeYCR-00008V-ML
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 08:40:48 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBg1g01084122
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 13:40:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 LJ0wOgU3Ww3MggWj/K/vc4vAbkPdHUKLeqxkd4npAUs=; b=mpf+YqF9WMIHbcb1
 xn7j8IuhnDPI2A66toLXb8pBDIQcz6TvjlCup+An+ceTag2Xqr1kZ351jbZnTA73
 GM1TFGTEji9sd5m3IPV6s4ObVin0f/jUu6H8BmHrHQpj5IS1Mv9t2ToK2PDPlfrg
 uXxkLl8AR/jtmiO2h8V26CaYhMqsytHzpeuZ6P28Z92BmIa7XV26Q+rUjsN+IvQr
 7m9vM26lCQIEJ1rmjiFfMAPpLSAPXesN2Ozxuiv+ojS+o6m2tuBI/fukgahsyfUC
 83Jq5Rxxq29oUyFAI3W7pVOaYSHD16QG+NAV3HCy7NyuDkqLUmxgn++Athcsjyjr
 V4arlQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hby28-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 13:40:38 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-536720195ebso37345331cf.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 05:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797601238; x=1798206038; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=LJ0wOgU3Ww3MggWj/K/vc4vAbkPdHUKLeqxkd4npAUs=;
 b=f6JLvv7rXzIJUrTzkSKWDE65yjgTfcQKAMGvQug70eh3iMz7GFz+HBPaQ5TO5vZv0/
 edOARK/OTQoGrBGzV9Gq9sz7Bc/qcuBGLMrwix3Nuv76YckBtjVrO3ZtW2UdGorjBiyj
 xljsbf9SGD4xbS2bG4NJsPxOYEYW2uUzkQRlDnusytI8Sh+9MRPZERPhd5jYHmKPI4ls
 56A8huR6qllKJ2WVNCNCPPFIRlsI5ZVh5nwJgYBE6vR1V32ERaeSAkQ8yrcNh0kYkeN0
 0ApV333SwQXnMNDArsBlss9Ua3PiCNPnrO9BEdW3nIKb25PJIztIy44CtZnUHifjH5D+
 8QmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797601238; x=1798206038;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LJ0wOgU3Ww3MggWj/K/vc4vAbkPdHUKLeqxkd4npAUs=;
 b=R2H+iTkbhaBb7hskHv497/ibhBMJ1Ij0X9BB4MAZFNcXQE71lhHnDGdr5Ntz36QAG4
 yWWf9+y9Jhfb1q8niBvxyZNi80VKzKrq/R/McR4gU6wCq+CMfP533Z5bTgsTsdZ0jp4+
 pv1D8OP756ABNSJO0KkDuF/ObrK6KcqmjyMdwwlXgNKqGl5kxmoHBYkhVICNxZTaSQrM
 o7FulSfktNWFR6dwolJEjUm+nM9GTsURFkLL5XTROi89kuesjZmSfvacXaEhfSzUkjgu
 PPFl/0cUbDP8IJNowk5gxAYNKx/NbfWnqshSb5F9kQMHKIzF/WAB3iWWslN1XJmzylwq
 2liw==
X-Forwarded-Encrypted: i=1;
 AL+hErG/NR/bb+7Q6Zh/3EX+S4MaHLLUg9i/VjRCNqtx7T5aR4my+ZSCfiPJXxfHlncql+geaHY6rlkkZL6c@nongnu.org
X-Gm-Message-State: AB4q+uEp4Y9gt9P8YJxJ3+2WTqdNLQcd4UUjfyW3QCbv1PQqfstpyt9c
 xKpI6RFawgqMVcKI5iY0cn6UBq1YqeLOtaHuXVfRhzFagtleVO8qea1qrquUnz782ij2FklHS8+
 M5uiZLjay/IM3S+dqAZno66OYMjezQhQ0X5Vswe96YvA8ZO+OdjeFwyA2Lg==
X-Gm-Gg: AZFdTZd59J9GOHLA40K5peL1Gf9e8+kquEuUtCjndZH9DpgVSWa3A3km+1BfJSFG2nx
 f5t4TGagBisbmH6GR7AAIZaENoyHODUWe5g05yrURH9bfs6A14x+o4hx2p2rtQoqNubdNfHV0e8
 3/X+utNkwHpQvdomtCxdQ8WEMhTqxMUzPDTOSb2tI1So6UdkWFwt4FKC14VYL8/lydMqVrsa96B
 mQxMXgZPbP3YnyjttZT7eSwgQdNn5e5uBPjMiO5RX05J7n6hLypYLUKpy6xCibETsTnbe98XLfS
 5JrDCOz0+mbqc3w0isCU0ez002ChByBxgqEhIlB6zX6o5uFZnSKi24WNZNp0dxuo7wnalQ4W9Nw
 zg2X/d1zpXztgUfeI71FojEFcKDR8iZ48uequ9/O+E7OebgM4VfQQ8FPXn9mY9pAecZneTA9ClW
 Tnb+2XfUzsFtbVSha/6kvh8cssERHoEm2HpVEbXK6tQ5vA7SIfZ5U=
X-Received: by 2002:a05:622a:1f11:b0:560:3093:d86 with SMTP id
 d75a77b69052e-56050ae52f9mr88480651cf.62.1797601237704; 
 Fri, 18 Dec 2026 05:40:37 -0800 (PST)
X-Received: by 2002:a05:622a:1f11:b0:560:3093:d86 with SMTP id
 d75a77b69052e-56050ae52f9mr88480261cf.62.1797601237026; 
 Fri, 18 Dec 2026 05:40:37 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e0ca49esm70510231cf.22.2026.12.18.05.40.34
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 05:40:36 -0800 (PST)
Message-ID: <3a264acc-21e2-4fb2-9a5a-8396c832e067@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:40:33 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: fix TB chaining after clearing vstart
To: WX Chen <wxchen0913@gmail.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 Tao Tang <tangtao1634@phytium.com.cn>
References: <20261217-fix-riscv-vl-eq-vlmax-vstart-v1-1-aea06a3c3b55@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261217-fix-riscv-vl-eq-vlmax-vstart-v1-1-aea06a3c3b55@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NCBTYWx0ZWRfX5hWL4LXICo1B
 yDvPzzI+q+BmqUz8KAl70g7SoTHRYa9JoOVHTCGqY8xXH79/oAMVcbellT/ZD7dH7iRyf52Ofl8
 4xyPt0Q27qnt1W9jP+uTEJ1MQTJWAnbmjgWksnDxTCSx7224ln5M6EazAUlDEJIBd2LT424P6V0
 fxuhKeef+V5HwN1gX1PWNrBzLx0ipW4jpO37taM7P4N2TbJuEJefE27607wl7xcwFXWRFc0kMUf
 s3D9y6BPqHeKsRySIaYQ6oRV8lYgNt7UKtTY+WooQ/1mCw4G/sEUPdk0aKewfjA6J7jWj3bwKra
 Dnm2tgIjyczpuB4pDpFYqn9osdcOvEOL8ytwB/80mzPTV1DesvdGTCWlUDb7whKAzEmnoWwSfOr
 BQGCmUmmzUfpC5aRTLUNPNozwf7uwIxcRlJ+k6yfY6s2N8h8InBqfFQYb9f5HX9a0F6m9R9WGg7
 knbc99cmfe0lOGlhhHA==
X-Proofpoint-ORIG-GUID: u3GYoGl1_gsHCKBIn17tNxEAWaM2--Y1
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b2537d6 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=CUVXE-ckUZ7hWgVJu8kA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NCBTYWx0ZWRfX1N5TO2z4VJGR
 QVySIsA65zYtZhhlPVuMNh2uuz4bDdTMXQb6Tg4L9YNBJp2uFohZV4EwlflTeCd5D8iZmB6b+B9
 EjfRY1pDuBbOjfM7294IejkE8auFgyc=
X-Proofpoint-GUID: u3GYoGl1_gsHCKBIn17tNxEAWaM2--Y1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180054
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/2026 12:51 AM, WX Chen wrote:
> Currently, the definition of VL_EQ_VLMAX is given as:
> 
>      vl_eq_vlmax = (env->vstart == 0) && (vlmax == env->vl) &&
>                    (maxsz >= 8);
> 
> Consider a program like:
> 
>          vsetvli t0, zero, e8, m1, tu, mu   # TB 1
>          vmv.v.i v8, 0                      # TB 2
>          vmv.v.i v10, -1                    # TB 2
>          vsetvli zero, a0, e8, m1, tu, mu   # TB 2, a0_1 = vlmax, a0_2 = 3
>          csrwi   vstart, 1                  # TB 3
>      TB_A:
>          vle8.v  v9, (a1)     # just to clear the vstart
>          j       TB_B
>      TB_B:
>          vadd.vi v10, v8, 1
> 
> v8 is initialized to all zeros, and v10 to all 0xff:
> v8:   0x0  0x0  0x0 ...... 0x0
> v10:  0xff 0xff 0xff ....  0xff
> 
> We set vstart = 1 before TB_A. According to the definition of
> vl_eq_vlmax, this will make vl_eq_vlmax = false. Hence, the lookup
> key for TB_A will be: (other states, vl_eq_vlmax = false).
> 
> Then, we execute a vector instruction in TB_A just to clear vstart,
> according to the RVV specification.
> For the first time running this program (vl = a0_1 = vlmax), after TB_B,
> v10 will become:
> v10: 0x1 0x1 0x1 ..... 0x1
> 
> Since the `j` instruction uses direct chaining, the second time running
> this program will directly go to the same full-length TB_B, if we enter
> the same TB_A.
> 
> We set vl = a0_2 = 3 and again, vstart = 1 the second time.
> This will make vl_eq_vlmax = false again. The lookup key after
> executing `csrwi vstart, 1` is still (other states, vl_eq_vlmax = false),
> and thus enters the same TB_A as the first run, and thus v10 will
> finally become:
> v10: 0x1 0x1 0x1 ..... 0x1
> 
> But the correct v10 should be:
> v10: 0x1 0x1 0x1 0xff 0xff .... 0xff
> 
> since vl = 3 this time.
> 
> This issue can happen on any TB exit that uses direct chaining
> (gen_goto_tb()), such as j/jal, conditional branches (both taken and
> fall-through), or even straight-line code split by DISAS_TOO_MANY.
> 
> Fix this by removing env->vstart == 0 from vl_eq_vlmax, and checking
> vstart_eq_zero at the sites that previously assumed vl_eq_vlmax
> implied vstart == 0.
> 
> AI-used-for: tests
> Signed-off-by: WX Chen <wxchen0913@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/insn_trans/trans_rvv.c.inc | 26 +++++++----
>   target/riscv/tcg/tcg-cpu.c                  |  3 +-
>   tests/tcg/riscv64/meson.build               |  4 ++
>   tests/tcg/riscv64/test-rvv-vstart-chain.c   | 71 +++++++++++++++++++++++++++++
>   4 files changed, 92 insertions(+), 12 deletions(-)
> 
> diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> index 7e1295f33e7d4b7a2ff26cbf428f6b5d9eb682ff..b58006f8ffdac5941a10cdfd6ba5d775ab678b79 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> @@ -1318,7 +1318,8 @@ static inline bool
>   do_opivv_gvec(DisasContext *s, arg_rmrr *a, GVecGen3Fn *gvec_fn,
>                 gen_helper_gvec_4_ptr *fn)
>   {
> -    if (a->vm && s->vl_eq_vlmax && !(s->vta && s->lmul < 0)) {
> +    if (a->vm && s->vl_eq_vlmax && s->vstart_eq_zero &&
> +        !(s->vta && s->lmul < 0)) {
>           gvec_fn(s->sew, vreg_ofs(s, a->rd),
>                   vreg_ofs(s, a->rs2), vreg_ofs(s, a->rs1),
>                   MAXSZ(s), MAXSZ(s));
> @@ -1403,7 +1404,8 @@ static inline bool
>   do_opivx_gvec(DisasContext *s, arg_rmrr *a, GVecGen2sFn *gvec_fn,
>                 gen_helper_opivx *fn)
>   {
> -    if (a->vm && s->vl_eq_vlmax && !(s->vta && s->lmul < 0)) {
> +    if (a->vm && s->vl_eq_vlmax && s->vstart_eq_zero &&
> +        !(s->vta && s->lmul < 0)) {
>           TCGv_i64 src1 = tcg_temp_new_i64();
>   
>           tcg_gen_ext_tl_i64(src1, get_gpr(s, a->rs1, EXT_SIGN));
> @@ -1554,7 +1556,8 @@ static inline bool
>   do_opivi_gvec(DisasContext *s, arg_rmrr *a, GVecGen2iFn *gvec_fn,
>                 gen_helper_opivx *fn, imm_mode_t imm_mode)
>   {
> -    if (a->vm && s->vl_eq_vlmax && !(s->vta && s->lmul < 0)) {
> +    if (a->vm && s->vl_eq_vlmax && s->vstart_eq_zero &&
> +        !(s->vta && s->lmul < 0)) {
>           gvec_fn(s->sew, vreg_ofs(s, a->rd), vreg_ofs(s, a->rs2),
>                   extract_imm(s, a->rs1, imm_mode), MAXSZ(s), MAXSZ(s));
>           finalize_rvv_inst(s);
> @@ -1899,7 +1902,8 @@ static inline bool
>   do_opivx_gvec_shift(DisasContext *s, arg_rmrr *a, GVecGen2sFn32 *gvec_fn,
>                       gen_helper_opivx *fn)
>   {
> -    if (a->vm && s->vl_eq_vlmax && !(s->vta && s->lmul < 0)) {
> +    if (a->vm && s->vl_eq_vlmax && s->vstart_eq_zero &&
> +        !(s->vta && s->lmul < 0)) {
>           TCGv_i32 src1 = tcg_temp_new_i32();
>   
>           tcg_gen_trunc_tl_i32(src1, get_gpr(s, a->rs1, EXT_NONE));
> @@ -2150,7 +2154,7 @@ static bool trans_vmv_v_v(DisasContext *s, arg_vmv_v_v *a)
>           vext_check_isa_ill(s) &&
>           /* vmv.v.v has rs2 = 0 and vm = 1 */
>           vext_check_sss(s, a->rd, a->rs1, 0, 1)) {
> -        if (s->vl_eq_vlmax && !(s->vta && s->lmul < 0)) {
> +        if (s->vl_eq_vlmax && s->vstart_eq_zero && !(s->vta && s->lmul < 0)) {
>               tcg_gen_gvec_mov(s->sew, vreg_ofs(s, a->rd),
>                                vreg_ofs(s, a->rs1),
>                                MAXSZ(s), MAXSZ(s));
> @@ -2184,7 +2188,7 @@ static bool trans_vmv_v_x(DisasContext *s, arg_vmv_v_x *a)
>   
>           s1 = get_gpr(s, a->rs1, EXT_SIGN);
>   
> -        if (s->vl_eq_vlmax && !(s->vta && s->lmul < 0)) {
> +        if (s->vl_eq_vlmax && s->vstart_eq_zero && !(s->vta && s->lmul < 0)) {
>               if (get_xl(s) == MXL_RV32 && s->sew == MO_64) {
>                   TCGv_i64 s1_i64 = tcg_temp_new_i64();
>                   tcg_gen_ext_tl_i64(s1_i64, s1);
> @@ -2225,7 +2229,7 @@ static bool trans_vmv_v_i(DisasContext *s, arg_vmv_v_i *a)
>           /* vmv.v.i has rs2 = 0 and vm = 1 */
>           vext_check_ss(s, a->rd, 0, 1)) {
>           int64_t simm = sextract64(a->rs1, 0, 5);
> -        if (s->vl_eq_vlmax && !(s->vta && s->lmul < 0)) {
> +        if (s->vl_eq_vlmax && s->vstart_eq_zero && !(s->vta && s->lmul < 0)) {
>               tcg_gen_gvec_dup_imm(s->sew, vreg_ofs(s, a->rd),
>                                    MAXSZ(s), MAXSZ(s), simm);
>           } else {
> @@ -2927,7 +2931,7 @@ static bool trans_vfmv_v_f(DisasContext *s, arg_vfmv_v_f *a)
>   
>           TCGv_i64 t1;
>   
> -        if (s->vl_eq_vlmax && !(s->vta && s->lmul < 0)) {
> +        if (s->vl_eq_vlmax && s->vstart_eq_zero && !(s->vta && s->lmul < 0)) {
>               t1 = tcg_temp_new_i64();
>               /* NaN-box f[rs1] */
>               do_nanbox(s, t1, cpu_fpr[a->rs1]);
> @@ -3888,7 +3892,8 @@ static bool trans_vrgather_vx(DisasContext *s, arg_rmrr *a)
>           return false;
>       }
>   
> -    if (a->vm && s->vl_eq_vlmax && !(s->vta && s->lmul < 0)) {
> +    if (a->vm && s->vl_eq_vlmax && s->vstart_eq_zero &&
> +        !(s->vta && s->lmul < 0)) {
>           int vlmax = vext_get_vlmax(s->cfg_ptr->vlenb, s->sew, s->lmul);
>           TCGv_i64 dest = tcg_temp_new_i64();
>   
> @@ -3918,7 +3923,8 @@ static bool trans_vrgather_vi(DisasContext *s, arg_rmrr *a)
>           return false;
>       }
>   
> -    if (a->vm && s->vl_eq_vlmax && !(s->vta && s->lmul < 0)) {
> +    if (a->vm && s->vl_eq_vlmax && s->vstart_eq_zero &&
> +        !(s->vta && s->lmul < 0)) {
>           int vlmax = vext_get_vlmax(s->cfg_ptr->vlenb, s->sew, s->lmul);
>           if (a->rs1 >= vlmax) {
>               tcg_gen_gvec_dup_imm(MO_64, vreg_ofs(s, a->rd),
> diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
> index 5834ec1524f1616a8b18a4ce87a46441f8d9a815..e79bb055fb9ad2517e6b706346ecfb8113d0bf61 100644
> --- a/target/riscv/tcg/tcg-cpu.c
> +++ b/target/riscv/tcg/tcg-cpu.c
> @@ -124,8 +124,7 @@ static TCGTBCPUState riscv_get_tb_cpu_state(CPUState *cs)
>           uint32_t vsew = FIELD_EX64(env->vtype, VTYPE, VSEW);
>           uint32_t vlmax = vext_get_vlmax(cpu->cfg.vlenb, vsew, lmul);
>           uint32_t maxsz = vlmax << vsew;
> -        bool vl_eq_vlmax = (env->vstart == 0) && (vlmax == env->vl) &&
> -                           (maxsz >= 8);
> +        bool vl_eq_vlmax = (vlmax == env->vl) && (maxsz >= 8);
>           flags = FIELD_DP32(flags, TB_FLAGS, VILL, env->vill);
>           flags = FIELD_DP32(flags, TB_FLAGS, SEW, vsew);
>           flags = FIELD_DP32(flags, TB_FLAGS, LMUL,
> diff --git a/tests/tcg/riscv64/meson.build b/tests/tcg/riscv64/meson.build
> index 68157aceec500b8c76c768c9b3f8eadde3049835..1e7f5ceeba38e185bc3ba4c74cffaf9aa743493b 100644
> --- a/tests/tcg/riscv64/meson.build
> +++ b/tests/tcg/riscv64/meson.build
> @@ -17,6 +17,10 @@ tests += {
>       'cflags': ['-nostdlib'],
>       'qemu_args': ['-cpu', 'rv64,c=false'],
>     },
> +  'test-rvv-vstart-chain.c': {
> +    'cflags': ['-march=rv64gcv'],
> +    'qemu_args': ['-cpu', 'rv64,v=true'],
> +  },
>   }
>   
>   if 'qemu-riscv64' in emulators
> diff --git a/tests/tcg/riscv64/test-rvv-vstart-chain.c b/tests/tcg/riscv64/test-rvv-vstart-chain.c
> new file mode 100644
> index 0000000000000000000000000000000000000000..256cedfb941f556318a71aaed47b59bbe2eefb2f
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-rvv-vstart-chain.c
> @@ -0,0 +1,71 @@
> +/*
> + * Run the same instruction sequence twice with vstart = 1,
> + * first with vl = VLMAX and then with vl = 3.
> + *
> + * The vle8.v instruction clears vstart before the jump. If both
> + * runs share the same source TB, the second run may follow the
> + * direct link established by the first run and execute a full-length
> + * vadd.vi, incorrectly overwriting the tail elements of v10.
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include <assert.h>
> +#include <stddef.h>
> +#include <stdint.h>
> +#include <string.h>
> +
> +static const uint8_t src[128];
> +
> +static __attribute__((noinline)) void
> +run_once(size_t vl, size_t vlmax, uint8_t *dst)
> +{
> +    asm volatile(
> +        "vsetvli zero, %[vlmax], e8, m1, tu, mu\n\t"
> +        "vmv.v.i v8, 0\n\t"
> +        "vle8.v v10, (%[dst])\n\t"
> +        "vsetvli zero, %[vl], e8, m1, tu, mu\n\t"
> +        "csrwi vstart, 1\n\t"
> +        ".balign 16\n\t"
> +        "vle8.v v9, (%[src])\n\t"
> +        "j 1f\n\t"
> +        "1:\n\t"
> +        "vadd.vi v10, v8, 1\n\t"
> +        "vsetvli zero, %[vlmax], e8, m1, tu, mu\n\t"
> +        "vse8.v v10, (%[dst])\n\t"
> +        :
> +        : [vl] "r" (vl),
> +          [vlmax] "r" (vlmax),
> +          [src] "r" (src),
> +          [dst] "r" (dst)
> +        : "v8", "v9", "v10", "memory"
> +    );
> +}
> +
> +int main(void)
> +{
> +    uint8_t dst[128];
> +    size_t vlmax, i;
> +
> +    asm volatile("vsetvli %0, zero, e8, m1, tu, mu" : "=r" (vlmax));
> +    assert(vlmax >= 8 && vlmax <= sizeof(dst));
> +
> +    /* Round 1: enter TB_A with vstart = 1, vl = vlmax -> links to full TB_B. */
> +    memset(dst, 0xff, vlmax);
> +    run_once(vlmax, vlmax, dst);
> +    for (i = 0; i < vlmax; i++) {
> +        assert(dst[i] == 1);
> +    }
> +
> +    /* Round 2: enter TB_A with vstart = 1, vl = 3 -> must preserve tail. */
> +    memset(dst, 0xff, vlmax);
> +    run_once(3, vlmax, dst);
> +    for (i = 0; i < 3; i++) {
> +        assert(dst[i] == 1);
> +    }
> +    for (i = 3; i < vlmax; i++) {
> +        assert(dst[i] == 0xff);
> +    }
> +
> +    return 0;
> +}
> 
> ---
> base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
> change-id: 20261217-fix-riscv-vl-eq-vlmax-vstart-a39ca29d39c3
> 
> Best regards,


