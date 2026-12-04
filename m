Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6938606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 12:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O5bXmmZZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RkVvsE7l
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZS9G-0008SM-KC; Fri, 04 Dec 2026 07:12:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZS9F-0008S0-Be
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 07:12:21 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZS9D-0000sG-42
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 07:12:21 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BI7QT2756587
 for <qemu-devel@nongnu.org>; Fri, 4 Dec 2026 12:12:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 6rP8jZISQwW8PN5PA6c51TqNKL1dZPqNChVMIU6tyn8=; b=O5bXmmZZhbuxbz00
 j7CDAPU8l3Z6rnNUotM2eGA0sWQZHLr3z1tFZVhOP5CveXvE2NUA45VFWpwEhNei
 Z2H0+uvjqPcSA03LSlbpoRFFKPX6slmFxHSi7A1Cil/nJSOwZWtUgKamfL2p7Jtk
 uluMMf/VZB10jUAosozTP0aXw7hLFtGdrEkcirsgH1A1ac33cuylWL6dcPCZzxn9
 WsSxzC+rVjC3v29yZ9UU5dZSoxA8lKONnSWOWMB1sVRrxvMc0aw2oeromcaJIHwR
 2T2BoCUAlUdVX3Q9i0VdS0/h16zwFuWnQeJmGrXOa7l1LlJVEXURNPKS9TUuI4ls
 q/UFnQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r17xj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 12:12:15 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b427e5a37dso809091a91.2
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 04:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796386335; x=1796991135; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=6rP8jZISQwW8PN5PA6c51TqNKL1dZPqNChVMIU6tyn8=;
 b=RkVvsE7lxi9PKGVaEALXh+3uwzXccODzngTb7ECAHyDELKL6xyjrVG2hYsTK8UjXE6
 b2vYnCm7w2idn7UezkWk/di0r3nI5JNN48Ay1iCuViO6ekUxQhhYBBufXAqNVsThgU+C
 Xjxnr3MtOSDl9TYClYvTw5v+xU45nGIN+WokYMovfbiLYwyoBkeSqQ9mFZuHCOl8lrEn
 GMDuZUW5KGGaFTKDrtDFCi02+MKO1NnIokd7ZRIOY3fgfcfFypElci9KpBAOCEsdab30
 KJivNX9ceiDLlgASJy226iYBXa5ultYhNrdLPYbhA26mCN0bz1Xk4lh0Skfz0N4VlQKU
 /ybw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796386335; x=1796991135;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6rP8jZISQwW8PN5PA6c51TqNKL1dZPqNChVMIU6tyn8=;
 b=lJVDQeDTghL8n0kgUCnZaRFEt3+dZY5xxGSZGg40LO+NiYnwtThMuFgn32Zeimq0Bh
 Sgdb/snAQvuGH4LZi5GEJbYfpmtODCrkesQ2Ewh1W+FpyFoHITr92kcNZMgylg42zUmd
 i4h98LA4rAqyNScgkK2sXNSZa8AlYa5FkYANJEgyGCdCxExqhsH2SEgBc5YAutgHEW2m
 NyyTHPLnGuSIgEcgBR68KyD6TjP6GUc0/lcmFkI0Wr0VaEb6dw6caOcK62JfxyOJrZXJ
 2gmsOzUC2H1k/WJRbcRLLbT2Ql1bIAEQIkZ1esqBW7LLK0adFMs/X2WyhejnYuujrfDf
 p16g==
X-Forwarded-Encrypted: i=1;
 AL+hErFifYCtOrXbvFp9nkr680U/OcbuNsnJcm6Y8MLsVkJ0JqMnZsynS6fCUxr0pZBpGvPrcqLhaTDOJfiC@nongnu.org
X-Gm-Message-State: AB4q+uEkuQQuZo3DA1jsT4XVmQmjsEkgPAOmzphSDUMgVbnorIcrEyoC
 XjyCsvPk0MY0KwLUJsQRnQg4Z3PmRja7QNozdBAOqWLhg+eKuygy/LRonk4cRBWLuocd2uPRBtI
 Z7bawvvO3UHv7DdsrcVtXkOXi1aPzFOORaVJ9tlTczkLykyJ5bM/2BERkYw==
X-Gm-Gg: AZFdTZc6N3ZTO+PnsQAu8PQp1GU5Rj0AQprhnIQc1x6fFBIM1AKH0MQ9r9YoA/hGphe
 tACGeyhJ/zZjj5miWQ45ysI9w2c97HWhUNZ8UBc943hf6XDNLh6vgJs8usQu5IVGZQIcNngl/gl
 wTvUmkfrVkNdCgHr3XOWV1V7cEHU4Z2SXRJZqRc7JGKKhDA2lGAYgFHsTvauQDB82u3XWAvu/e9
 BHLWM0xFeqid+aqGJMJZHfUsLI6+cRf+txNOmB5B9y0y6dvfxsNJO5c7h+RNFiS6OUeWLLDB2Nc
 8xA76QpgRcJ5U1ei7nXF9HfbOZE6kVEmkJdgY808ihqfk0OFevRtXzZLQxHm8gATYN6Ig8I91d0
 oviNKvueje0mQHaJTWpANpE0YKPad+LoEuscAfToC+ewXtv3V4+/fsYKH4IXuej53O129bpxgP8
 15knTu12w=
X-Received: by 2002:a17:90b:4404:b0:3b4:192c:a4d8 with SMTP id
 98e67ed59e1d1-3b5e0680dfamr1560786a91.32.1796386334639; 
 Fri, 04 Dec 2026 04:12:14 -0800 (PST)
X-Received: by 2002:a17:90b:4404:b0:3b4:192c:a4d8 with SMTP id
 98e67ed59e1d1-3b5e0680dfamr1560752a91.32.1796386334010; 
 Fri, 04 Dec 2026 04:12:14 -0800 (PST)
Received: from [192.168.68.101] ([179.133.98.224])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5de13b6c3sm1702677a91.0.2026.12.04.04.12.10
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 04:12:13 -0800 (PST)
Message-ID: <ec9f0db0-5fd0-4cd6-9cf7-de495dde1585@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 09:12:08 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: fix VS-mode sireg access to a counter
 exception
To: Juliet Mathis <julietmathis2004@gmail.com>, qemu-devel@nongnu.org
Cc: Weiwei Li <liwei1518@gmail.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Alistair Francis <alistair.francis@wdc.com>, qemu-riscv@nongnu.org,
 Chao Liu <chao.liu@processmission.com>,
 Samarth Sarda <samarthsarda@utexas.edu>,
 Dana Coates <elladana.coates@gmail.com>
References: <20261129080854.1860-1-julietmathis2004@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261129080854.1860-1-julietmathis2004@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX9ghEUEoYy9hs
 y9bNU24Eb7DJyztm2AGVCS+rsORaRJ1zcACanpIiWNKYxmMLDdA1bhrOSHFsi6t7cvhKu3o4tcr
 Hn/DI1xgqJSaOep3U4RFqFNZiwHhIBh35yuVC8Ff3AaWJniaK7tlo1wtF4UM8+j2BlPyT81o6hX
 ZW6Mdz/3wff/yYkMxT5TU8k3pMo5kRI6MsxiHviKj5hJNh6PC53jlMlcFxLMe7KTF0bq3PDlUVE
 79zcqrUSHzVcHvN9vxS2DdHDt3ql8q3FfYSp3GZnyQ5pEhTkFd/cfBqw9R7DXjb2YquvaaqAMJZ
 kILJdjv8WHBePJA6MYcjxVX3ZJ7F47F623ws2G3awASrfnVSprk30HPw6RnojPGhwTjn1hY0T8i
 2yA0e8g81auOrWGgqvW/lJRulPcTv9F8NFQW/mMBYdnAnxMHjopK756RWjnK0zvqkdSMCypxY+D
 4WYxx3qLTvS+gaDrtYg==
X-Authority-Analysis: v=2.4 cv=VsC2kO2n c=1 sm=1 tr=0 ts=6b12ae1f cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=MQ8T2A7RkUMw5vfm3Gk7XQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=yJv9NmXLwbjXFyBoxyIA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: 9hok4c5s7wZAsH6VxeIdjY7ma2tJeLZm
X-Proofpoint-GUID: 9hok4c5s7wZAsH6VxeIdjY7ma2tJeLZm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX5snN5UJxCswI
 63mtT1P45tz9k7+izEAsrnno6WgPFTQzTp4KJMLU6X8AKTiqwtJW2+QZMNhXfFsXJBAZ8qrfHMy
 S83/NvQa5mo2EJwv6JOzKU6tBTnafYg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 bulkscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040048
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On 11/29/2026 5:08 AM, Juliet Mathis wrote:
> When counter delegation is disabled, the counter range is unimplemented.
> Any access to a counter while in VS-mode should raise an illegal
> instruction exception.
> 
> Any failure to access a register in VS-mode raises a virtual instruction
> exception without considering the value of menvcfg.CDE.
> 
> Our fix raises an illegal instruction exception on failure to access
> a register in VS-mode if menvcfg.CDE = 0 and vsiselect is within the
> counter range.
> 
> Fixes: 5e33a2082715 ("target/riscv: Support generic CSR indirect access")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4830
> Signed-off-by: Samarth Sarda <samarthsarda@utexas.edu>
> Signed-off-by: Dana Coates <elladana.coates@gmail.com>
> Signed-off-by: Juliet Mathis <julietmathis2004@gmail.com>
> ---
>   target/riscv/tcg/csr.c | 6 ++++++
>   1 file changed, 6 insertions(+)
> 
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index af444e3e6f..ed9ae72c8c 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -2923,6 +2923,12 @@ static int rmw_xireg_csrind(CPURISCVState *env, int csrno,
>   
>       if (xiselect_cd_range(isel)) {
>           ret = rmw_xireg_cd(env, csrno, isel, val, new_val, wr_mask);
> +
> +        if (ret && env->virt_enabled && virt &&
> +                !get_field(env->menvcfg, MENVCFG_CDE)) {
> +            return RISCV_EXCP_ILLEGAL_INST;
> +        }
> +

The fix looks right to me but I think we can do better with the placing.  The
VSIREGs are are defined in this file in the csr_ops[] array:


     [CSR_VSIREG]      = { "vsireg",      csrind_or_aia_hmode, NULL, NULL,
                           rmw_xireg                                         },

     /* Virtual Supervisor Indirect Alias */
     [CSR_VSIREG2]     = { "vsireg2", csrind_hmode, NULL, NULL, rmw_xiregi,
                           .min_priv_ver = PRIV_VERSION_1_12_0                },
    (...)

The second parameter there after the CSR name is called predicate.  It is a
callback that is run every time any access, of any kind, is made to it.  Every
time we do anything with CSR_VSIREG we'll execute csrind_or_aia_hmode, and for
CSR_VSIREG2..VSR_VSIREG6 we'll run csrind_hmode.

A predicate is supposed to map the cases where a CSR is not available/not
implemented, either because a certain extension isn't present or because a
certain precondition isn't met, making the CSR unavailable.  The bug you're
fixing here seems to fit this category.  And the gitlab bug seems to agree:

-----------
Spec, smcdeleg.adoc:105, norm:Ssccfg_hyp_vs_access_sireg_conditional: "An attempt
from VS-mode to access any sireg* (really vsireg*) raises an illegal-instruction
exception if menvcfg.CDE = 0, or a virtual-instruction exception if menvcfg.CDE = 1."
CDE = 0 makes the counter range appear unimplemented, which smcsrind.adoc:274 would
leave UNSPECIFIED, but smcdeleg.adoc:105 is the more specific rule written for
exactly this case, smcsrind.adoc:282-288 defers to the extension that owns the
select range, and smcsrind.adoc:279 recommends illegal-instruction anyway."
-----------

Thus, if we want to make VSIREG* unavailable when menvcfg.CDE = 0 and the select
CSR is within the counter delegation range, I suggest something like this in
the predicates:


static bool xiselect_cd_range(uint16_t isel);

static RISCVException csrind_hmode(CPURISCVState *env, int csrno)
{
     if (!csrind_extensions_present(env)) {
         return RISCV_EXCP_ILLEGAL_INST;
     }

     /*
      * If vsiselect is on counter delegation range and menvcfg.CDE = 0
      * the CSR is unavailable, throwing an ILLEGAL_INSN excp regardless
      * of VS mode.
      */
     if (xiselect_cd_range(env->vsiselect)
         && get_field(env->menvcfg, MENVCFG_CDE) == 0) {
         return RISCV_EXCP_ILLEGAL_INST;
     }

     return hmode(env, csrno);
}


(NOTE: not sure if this compiles)


For CSR_VSIREG you'll need to do a csrno check because the predicate is also used
for vsiselect.

Also, if you could take the opportunity to do the same change for the SIREGs (they
have the same restrictions with CDE = 0) that would be great.


Finally: note that all I said above implies that rmw_xireg_cd() is already doing
stuff that should be on predicates instead (e.g. checking for smcdeleg and ssccfg).
Refactoring rmw_xireg_cd() is out of scope for this patch - for now let's worry
about adding new stuff in the right place.



Thanks,
Daniel









>       } else if (xiselect_ctr_range(csrno, isel)) {
>           ret = rmw_xireg_ctr(env, csrno, isel, val, new_val, wr_mask);
>       } else {


