Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E154E606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HHHkcdWz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iRzy9TGq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbRuq-0007BS-Dr; Wed, 09 Dec 2026 19:21:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRuo-0007An-2b
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:21:42 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRum-0004Mh-90
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:21:41 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9IX3GL2019493
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:21:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 4jStMZbHsak7Hgv0Abhl5tl5xZdqHq27lUDoliFIRgs=; b=HHHkcdWzDhBHTuw2
 zhcaZY4yFNzMqgznzL1+OodTBJHrntHhjjK7MJceyMx8/32+DzozmWID4tKBkayi
 Uob4cHEnD7i/sXJXO75iaF08o3/WPzRuOykGYGw9egDPl5LR/6/jV/Se4YvgYSxh
 EXKI5u2YE9ptJ93Lf8rNV2I4vP2C9hRgFnHD0MPl5oYWKLArZXdCEqEg62gIN1+B
 mUEJMr6iChI499cagO2i3cFFGGhwOBGWNlwtoaHDWrSvd+CjlNhhy/wjchLH+86w
 ePOuekO4OfOeSZaE+mK6Ut4LTifLkejpqsm8lPyELvvp9P5dzJXbzFtWIlO/M5QL
 98kqsw==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pnaf15-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:21:38 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-923c287b30eso29657856d6.1
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 16:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796862098; x=1797466898; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4jStMZbHsak7Hgv0Abhl5tl5xZdqHq27lUDoliFIRgs=;
 b=iRzy9TGqG7+H3bfj0NbeAPBSeNKx3FYP4F73f0EwtKXPZ6nvbftawBCXX1HUgd4F6v
 AIiu9U7s7n9nj2ESn5QH3wvtrGrkxU8OtOjKS89+1mr0nQfBvYmblv7nZWm/p//QZR7P
 mXZCs+urWd8Vgk/0IIsFXo0AFVKnaVSpHvJs8ttzOrZxoDFJWM+4M1kHbOnd6FX9iPKm
 U+U/izZiORYi23wM5dt5Eyb8rviP74SYSbC/Wc7PUDtJotSQ+RV7vTwu/ibF3UIMa9gL
 nRW91N5+W1KgtamcOwkK4+Hq8llxKtNZmfuaOB2LRZ4LCpK3QbPICEhJX6+m+CplmsTX
 vWBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796862098; x=1797466898;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4jStMZbHsak7Hgv0Abhl5tl5xZdqHq27lUDoliFIRgs=;
 b=Dg0/iu034Qi4meArQpFmADq/JKuQw+WKI4gn/OvqpBIgvef2HNpMCOtKGuWIGsPiTQ
 j8r9k/zufQK95XpUCoug8SB1AXYW1qdDuUdnZhZ35J/ohttx3qw9paCW7Ma8FHp25ubg
 S/g6U5XxFj60UHdY/bh9q52o7ynnEtlZtprCGXQPkQD1Hi2zQBqE2DH1RsYLlkNHZpo7
 eLPcXr5rYBEgG16avmeku5SVnyXWtLhlhQ5UEN9fZMzSvrTT6Dp6bpjwinoBQ6Tf0F3R
 7gE3qt08LxZWaIp1Efjb4RuO8ZyjrXnj+lROrZrfVTfM+86i6r4cABJ7ZTwskUZLjeUp
 hkNQ==
X-Gm-Message-State: APuU4Z+x1MePQAC4dsODarG8siCvDHf5HiWxX/ccucZmtnxaxEojFJds
 6nw7h9Hqun+bEfR2mh69347soiMxzkJ9bZp6VdI3bQa4O1m/CGdSqG2ZFg0ttPc05HwaN1Lbb6q
 qJaUMisgbSIZUusFqnzHmi2Z2iKFtkCqKHU2QEacXtfN52XI3SNCJAmonvXyjbg8R5A==
X-Gm-Gg: AZFdTZdmYHfZ9def3uUbRjDhCWKypJOxljEX1wfM11qXq88hCExcDYqS6V9BkivkNaD
 kwpHi38aTmQu7rMf7bVAzx1lCBKbnjUhxiwXPl7tud4X2aMIIVsF28FVPnLFbz0drCMPDBg0mDB
 5jN8AXqIi39OQU81VDrWRoJLT9sO7Vbzphq852lI8eK2ERsSgSgVm2mDUyWLro0ckYq9Q4qWyh9
 PTh9zfSJd7+tgPrvw45/vkFyB/+oqOezjU00CKAZrdRQfhZRI/XOp+RJ/Eg6ZdebZtMmvaoVirv
 mEvJTN0CF9+E+4OP+XBEVjeAoWF2rY/cWBpQjMp9XlX4Rj/dmw7t3HMFTut8QNmNIA3mEL1iKMW
 edW+t9aVHI0gAJ0+tK88aHq/XSW4pPUNg4pzcjGa6f43S8xL9E8RvScb2OhXcW80mMy5NzGJSFH
 Px9sV2T0dL
X-Received: by 2002:a05:622a:4c14:b0:533:8f29:e5fd with SMTP id
 d75a77b69052e-55e7da0c9femr65879561cf.18.1796862097461; 
 Wed, 09 Dec 2026 16:21:37 -0800 (PST)
X-Received: by 2002:a05:622a:4c14:b0:533:8f29:e5fd with SMTP id
 d75a77b69052e-55e7da0c9femr65879231cf.18.1796862096834; 
 Wed, 09 Dec 2026 16:21:36 -0800 (PST)
Received: from [192.168.68.101] ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55e7c43b6a0sm33343501cf.11.2026.12.09.16.21.34
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 16:21:35 -0800 (PST)
Message-ID: <e3a894ce-8499-4950-b6c5-8944873a2082@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 21:21:33 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/12] target/riscv/pmp.c: move pmpaddr read masking to
 pmpaddr_csr_read()
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Palmer Dabbelt <palmer@dabbelt.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
 <20261210000118.1212-4-daniel.barboza@oss.qualcomm.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261210000118.1212-4-daniel.barboza@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 7CBl4Q33Pqi96WajdTrUN_Ho3NqSUXxT
X-Proofpoint-ORIG-GUID: 7CBl4Q33Pqi96WajdTrUN_Ho3NqSUXxT
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b19f092 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=rd_iZ4RWRNw9XGA45roA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwMSBTYWx0ZWRfX0infL/6Rshp0
 WZKkZWN8+kDbMm8LmHPl2MeAIielTyafJL4nnTzxz1bfWyCj8l+STkPZvv8wWOF1pCoyU+EO+Es
 Y+ShlBqmbzotL4hGZfmV7FRS7fr0Kqc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwMSBTYWx0ZWRfXzoMfLiDgE/ee
 LqJEjEs+TLyL8077ukPrIMATJLBlsGmBUJYHlUxeSkxQjzPxsnnOaWiL6e1Rbb9Dd4pkOVESiIg
 jG/UZZtlwAom9sp4obaTsjl/QKFz2CyJlP/HB6rA5JPt3XxJMTGA8LtQ898t1Rir8XwDo+VQjaa
 ajleYVGx4R8AukaT/sD2K5j/LaNfTdAkozmrQoQUscVHMWtTLG1aP8PM52yiSLwKLascqqcyDF3
 FCKh0g2MeajqxvZX4mhGkSVBdz+UzrmKVw4MZBExRlxcRFNfO8t0TZ9ydC4q8Jd3tDmcIbXHM6+
 BL7pXaNCEbmRhEEyoXDQ0iU3NwG19a0lwR+6TKJt/C/KXWaeP0v/inpgmzooC7yg4yf4UyFSpaL
 CcBrb+8Hiw8owpw9kbV+jD5K5vMyReMkc30DOXl0NeHCRXDSoGklLUxMrhDKvh8mSBsxYcrqcn6
 G+iWY7DT8C+infptagA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100001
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/2026 9:01 PM, Daniel Henrique Barboza wrote:
> Commit ..... added the masking of the WARL zero bits 63:54 in
> csr.c:read_pmpaddr().

Bah I forgot to mention the commit :( I wanted to mention commit 53cc9747ed7c.

I'll wait for reviews and fix that in v2.  Thanks,

Daniel

> 
> This works, but it works better if we move it to pmpaddr_csr_read().
> We'll avoid doing masking for read values that are being ignored and
> throwing GUEST_ERROR, something we can't figure out easily in csr.c, and
> we'll clean up csr.c a bit by throwing PMP bits in the pmp.c file.
> 
> While we're at it, add a macro for the rv64 pmpaddr valid bits.  Next
> patch will use it as well.
> 
> Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
> ---
>   target/riscv/cpu_bits.h |  2 ++
>   target/riscv/tcg/csr.c  | 17 -----------------
>   target/riscv/tcg/pmp.c  | 16 ++++++++++++++++
>   3 files changed, 18 insertions(+), 17 deletions(-)
> 
> diff --git a/target/riscv/cpu_bits.h b/target/riscv/cpu_bits.h
> index cdb6ebe032..e063eb0ddf 100644
> --- a/target/riscv/cpu_bits.h
> +++ b/target/riscv/cpu_bits.h
> @@ -449,6 +449,8 @@
>   #define CSR_PMPADDR62       0x3ee
>   #define CSR_PMPADDR63       0x3ef
>   
> +#define PMPADDR_RV64_RWMASK    MAKE_64BIT_MASK(0, 54);
> +
>   /* RNMI */
>   #define CSR_MNSCRATCH       0x740
>   #define CSR_MNEPC           0x741
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index 20eab5dc33..b62f063126 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -5826,23 +5826,6 @@ static RISCVException read_pmpaddr(CPURISCVState *env, int csrno,
>                                      target_ulong *val)
>   {
>       *val = pmpaddr_csr_read(env, csrno - CSR_PMPADDR0);
> -
> -    /*
> -     * For RV64, bits 54-63 of the address registers
> -     * PMPAADDR(0-63) is a WARL zero field (priv spec,
> -     * section "Physical Memory Protection CSRs").
> -     *
> -     * We'll have to add an annoying TARGET_RISCV64 gate
> -     * here to avoid complaints about masking bits 0-53
> -     * of a potential 32 bit target_ulong '*var'.
> -     */
> -#ifdef TARGET_RISCV64
> -    if (env->misa_mxl == MXL_RV64
> -        && csrno >= CSR_PMPADDR0 && csrno <= CSR_PMPADDR63) {
> -        target_ulong read_mask = MAKE_64BIT_MASK(0, 54);
> -        *val &= read_mask;
> -    }
> -#endif
>       return RISCV_EXCP_NONE;
>   }
>   
> diff --git a/target/riscv/tcg/pmp.c b/target/riscv/tcg/pmp.c
> index 5ea52d55a8..cdcdea64d8 100644
> --- a/target/riscv/tcg/pmp.c
> +++ b/target/riscv/tcg/pmp.c
> @@ -673,6 +673,22 @@ target_ulong pmpaddr_csr_read(CPURISCVState *env, uint32_t addr_index)
>           default:
>               break;
>           }
> +
> +        /*
> +         * For RV64, bits 54-63 of the address registers
> +         * PMPAADDR(0-63) is a WARL zero field (priv spec,
> +         * section "Physical Memory Protection CSRs").
> +         *
> +         * We'll have to add an annoying TARGET_RISCV64 gate
> +         * here to avoid complaints about masking bits 0-53
> +         * of a potential 32 bit target_ulong '*var'.
> +         */
> +#ifdef TARGET_RISCV64
> +        if (env->misa_mxl == MXL_RV64) {
> +            val &= PMPADDR_RV64_RWMASK;
> +        }
> +#endif
> +
>           trace_pmpaddr_csr_read(env->mhartid, addr_index, val);
>       } else {
>           qemu_log_mask(LOG_GUEST_ERROR,


