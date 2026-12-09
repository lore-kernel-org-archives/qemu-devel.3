Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ABAF606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 22:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ieRFaMO7;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VNVCpM6f
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbQ2P-0002r8-Ox; Wed, 09 Dec 2026 17:21:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbQ2N-0002qf-Kb
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 17:21:23 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbQ2L-0004bZ-Ab
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 17:21:23 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9I8FIL513334
 for <qemu-devel@nongnu.org>; Wed, 9 Dec 2026 22:21:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 61OuWr4ghxqI0EpHgE3todb8J3s0vY3JcieQTUc4TMI=; b=ieRFaMO77P/QWvc8
 /nYdLtX0spA5BlDFmovtJjMn9R2XcYl38ZYR5r/pFe/o1Nd1EAwfj4QdqkJeuAen
 ArKyrab7XfF02uL8EZSYULbvBNsIQU4pGnn+HHV+Z/013QGsuEiJERNgC7g1ar0s
 4PZIKcAy76sKhuC1SbUO+igQVaiyiA+qeq2inBcRq97CalqbI/ZTo01+mhmg443w
 T9kZ6sk5LorWf7a8NA3iQv8GjufkdPoZcsDUIdQLJUQt5gEWZW5Ty2FMtwoWa7WS
 Kd1rG/tJal1qX6WzDZBniGMTOamrK7qsNEVqjzG6Q6YDVUzqP/4W2N5emhW+ofTT
 A1ZeRA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k0vjm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 22:21:19 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b5fdc87a7eso10041c88.1
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 14:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796854878; x=1797459678; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=61OuWr4ghxqI0EpHgE3todb8J3s0vY3JcieQTUc4TMI=;
 b=VNVCpM6fE745omXIpgnDb4jaLI54dU0nE46kcDAHp63G/PzcyA/USoRBNUxvXmuBMT
 mOuFnnKvHwH9Vv/3S4/kr3sfas7qNAE74vMnTW1YyJvlzfrxJrtXzoKt+1MOTQgPWK2v
 XIwDd5f7SSvSvOudhXle7eJaAbDniNO9HuJDI1xwmXyIUKXppPQrmYbATgFXWt6QkYu9
 ev1LX6mvMmuFIkK8z/4v7vdUS8CxXg8sUVp3XnJusMIj8U3FUOnnYGdniTD89RKH68JJ
 sqEoatwsqUUYiPW9Hj+dLoy77N79i3s6Cq+ys5dYT3cYV9OJg0V34l+bMQ0o1uNMvl/C
 g7/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796854878; x=1797459678;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=61OuWr4ghxqI0EpHgE3todb8J3s0vY3JcieQTUc4TMI=;
 b=JPaqPAqi/YKQXWhSPcnRBq1T73xISbIWuU2kOxlOJwqEsyOuzo9It7PGUglEHQTQVY
 4C7GTz8ATqG61H7X7mBss7EoKZVHPjmT92B1E4HFOd9Ak+M4Gk6pNur0HPH4NsmI+aZp
 IL6NJLvolF5ON7HiGNBYsqdqtAXe3da48M1jTwP+he/ptb9o6oV0wDD/JX8cOxNUXju1
 D5sPF2yEFGu+gLimsnmoTqcPfonrV66GMp/zye/WlsNp8zUKkrUo6v8LlqquuECG9yl/
 uxcMeL27CwJPwHcxezynNyOZkFGc2hk3ePJCyJDskQhW/Og4CvBXV0vNr8fCOS1dIOOg
 SdEQ==
X-Forwarded-Encrypted: i=1;
 AL+hErESiABTHspZTyNvt5cnqpk1j6Pm38/lRwhHxyTm5rnjd3gHHBek1oWAQU2BNSaZoV78El/QArRTDWqS@nongnu.org
X-Gm-Message-State: APuU4Z+iQMLNFASDH6X6WG3Zl1IWGjleHh4si+R2YOXumAyuNSqNfkOi
 d7S6GfW5tqQvxVquagjJs7RozA27B9zF/+j4eSzK1urUHdZrYD3pi00DCf2a+dUOubY8+ik4R6X
 WC2CwxbE2d/1rL1u4wKTwnqVrMiBWxy3RrjrYy36QTrHIqrw/1Nu5ugcH1A==
X-Gm-Gg: AZFdTZerI7RhqcoTHKNX0nJx8kdHr7NQ1DeoZNq6/UeztGzJpFZyT11cgsCnu2Cqs/q
 koEnkrsZMrEom7JG9e8Qx4E/Tl/5cDgz7QJx7XHxPwApD3CoggkJKRp98K0unpZXElkEywaDgm8
 g9BhsINon5IG71FBxWyx7lRdBe3mbS+1rONW1CNnk0GdyzppQXaUGSj7rWPrA9jMIkdFbDfLif4
 xPW1ylQtBwswSouz/piSEHJirPgYvm2qzoUhrkkSI1ynYmtLl8eZYIcRoJgmAM7IH4gwo56Fxsh
 RiGftZweSPWRl0qktxnVRn4h7L0DnLMuJLL3161fzkwkjn0WqHABRCZiVW/qGJ7dnDADYVFJV1T
 ovpGZqLfEjZjiTIsQu4d3rhKUus3d0fz+p5GO38puGuKhT0Z3vCGTyNSrcWRm3GvK4fB6kXjdKC
 IPBD0TTI9vQNZn3EUKdtvc+11wrOtvwoprD9kvhTvxzw==
X-Received: by 2002:a05:701b:4292:10b0:1b5:1ee6:b6a1 with SMTP id
 a92af1059eb24-1b5fe89e74fmr3489133c88.38.1796854878037; 
 Wed, 09 Dec 2026 14:21:18 -0800 (PST)
X-Received: by 2002:a05:701b:4292:10b0:1b5:1ee6:b6a1 with SMTP id
 a92af1059eb24-1b5fe89e74fmr3489111c88.38.1796854877323; 
 Wed, 09 Dec 2026 14:21:17 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5fe693ea6sm11219259c88.11.2026.12.09.14.21.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 14:21:16 -0800 (PST)
Message-ID: <10526279-8b54-431e-a2e8-4b08e1b2dbb6@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 14:21:15 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0] target/hexagon: take exceptions for cache
 operations
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
References: <20261202225822.2473978-1-brian.cain@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261202225822.2473978-1-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: wSwebDwdFdzs-_JcbiWyE94d8iGyO57D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4NSBTYWx0ZWRfX/nRHfR7nAi3k
 gbJGcM6KVVIwXhts4nynKYX2bBRpSNFugc3upQwKcQ46IXeQfDOp88MdcudvPktq039y0IQML/2
 zGaGTpT4YOCdvpOJMzghN6bEmXG/ook=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4NSBTYWx0ZWRfX47nFLNwAxp1k
 IitQTfodhTEMPUOGJWDcUh55eRHJGIH8fFpgUILIf4ZWa/usk3TUI1a1yFZg+SoP/CI8eM1xMbk
 ukqkSQ0g/64DWpCrDGreJnGoE2zsmBSE9kAguAah7u+1RT86XhcXGoVrtjmnEqs5hMH2RS86cqf
 Pg7R+2h3pD0uM+z6WHHFr2bAhWPlGyYsaehjNpv3z2ZqjX0KqrsCgCMbyp6SZgZ0hPIVBSqX1x4
 YVJPRtK5ZXLk/MEQarDkz259OxIpG8wM8b2AjXXVzECSjU+NTX8qnM3X4ZiJ+wEK9p9HUYJ+QGi
 R0lKSpBwCcJ7l4Rma4q+n47T7Qx1Fi1J0OIK9S2d+pHmniVgXIdmegjD1DqrwtsD5szSbWQg3US
 MMXu2i05gCrDTVnOG8sBHsv9aUl2zXgeQuZrcYeRYysYSCQ/gez4fh7oyLURCjrmgmllSzHiQSJ
 JE+qXwgZJ5eu/FhK81Q==
X-Proofpoint-ORIG-GUID: wSwebDwdFdzs-_JcbiWyE94d8iGyO57D
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b19d45f cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=5vFef2XoAAAA:20 a=eDwfnJsRY8SgsEwI93MA:9
 a=QEXdDO2ut3YA:10 a=vBUdepa8ALXHeOFLBtFW:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090085
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/2026 2:58 PM, Brian Cain wrote:
> The dcinva, dccleaninva, dccleana and icinva instructions did nothing
> in system mode, but the hardware translates their address.  A data cache
> operation takes a TLB miss exception if the address is unmapped, and a
> privilege exception if the mapping can be neither read nor written.  The
> reads and writes are only probes of the permissions.
> 
> The data cache operations probe the address through the normal TLB fill
> path, which also reports the packet that faulted.
> 
> Link: https://lore.kernel.org/qemu-devel/20261117183629.2002840-7-marco.liebel@oss.qualcomm.com/
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>  target/hexagon/cpu_bits.h                 |  1 +
>  target/hexagon/gen_tcg.h                  | 18 ++++++++++---
>  target/hexagon/helper.h                   |  2 ++
>  target/hexagon/internal.h                 |  2 ++
>  target/hexagon/cpu.c                      | 15 +++++++++++
>  target/hexagon/hexswi.c                   |  1 +
>  target/hexagon/op_helper.c                | 33 +++++++++++++++++++++++
>  tests/functional/hexagon/test_systests.py | 10 ++++---
>  8 files changed, 75 insertions(+), 7 deletions(-)
> 
> diff --git a/target/hexagon/cpu_bits.h b/target/hexagon/cpu_bits.h
> index 65dda2175d5..a94b94452ae 100644
> --- a/target/hexagon/cpu_bits.h
> +++ b/target/hexagon/cpu_bits.h
> @@ -98,6 +98,7 @@ enum hex_cause {
>      HEX_CAUSE_IMPRECISE_MULTI_TLB_MATCH = 0x044,
>      HEX_CAUSE_TLBMISSX_CAUSE_NORMAL = 0x060,
>      HEX_CAUSE_TLBMISSX_CAUSE_NEXTPAGE = 0x061,
> +    HEX_CAUSE_TLBMISSX_CAUSE_ICINVA = 0x062,
>      HEX_CAUSE_TLBMISSRW_CAUSE_READ = 0x070,
>      HEX_CAUSE_TLBMISSRW_CAUSE_WRITE = 0x071,
>      HEX_CAUSE_DEBUG_SINGLESTEP = 0x80,
> diff --git a/target/hexagon/gen_tcg.h b/target/hexagon/gen_tcg.h
> index e82f89aee42..e45d09cd8d0 100644
> --- a/target/hexagon/gen_tcg.h
> +++ b/target/hexagon/gen_tcg.h
> @@ -512,23 +512,33 @@
>  #define fGEN_TCG_Y2_dczeroa(SHORTCODE) SHORTCODE
>  #define fGEN_TCG_Y2_dczeroa_nt(SHORTCODE) SHORTCODE
>  
> -/* In linux-user mode, these are not modelled, suppress compiler warning */
> +#ifdef CONFIG_USER_ONLY
> +/* In linux-user mode, the data cache is not modelled */
>  #define fGEN_TCG_Y2_dcinva(SHORTCODE) \
>      do { RsV = RsV; } while (0)
>  #define fGEN_TCG_Y2_dccleaninva(SHORTCODE) \
>      do { RsV = RsV; } while (0)
>  #define fGEN_TCG_Y2_dccleana(SHORTCODE) \
>      do { RsV = RsV; } while (0)
> -
> -#ifdef CONFIG_USER_ONLY
>  #define fGEN_TCG_Y2_icinva(SHORTCODE) \
>      gen_helper_insn_cache_op(tcg_env, RsV, \
>                               tcg_constant_tl(insn->slot), \
>                               tcg_constant_tl(ctx->mem_idx), \
>                               tcg_constant_tl(ctx->pkt.pc))
>  #else
> +/*
> + * In system mode the caches are not modelled either, but the operations
> + * translate their address so they can take TLB miss and privilege exceptions.
> + */
> +#define fGEN_TCG_Y2_dcinva(SHORTCODE) \
> +    gen_helper_data_cache_op(tcg_env, RsV, tcg_constant_i32(ctx->mem_idx))
> +#define fGEN_TCG_Y2_dccleaninva(SHORTCODE) \
> +    gen_helper_data_cache_op(tcg_env, RsV, tcg_constant_i32(ctx->mem_idx))
> +#define fGEN_TCG_Y2_dccleana(SHORTCODE) \
> +    gen_helper_data_cache_op(tcg_env, RsV, tcg_constant_i32(ctx->mem_idx))
>  #define fGEN_TCG_Y2_icinva(SHORTCODE) \
> -    do { RsV = RsV; } while (0)
> +    gen_helper_insn_cache_op_check(tcg_env, RsV, \
> +                                   tcg_constant_i32(ctx->mem_idx))
>  #endif
>  
>  #define fGEN_TCG_V2_CHECK_AND_WRITE_VSP(VSP) \
> diff --git a/target/hexagon/helper.h b/target/hexagon/helper.h
> index e658f8068f4..e7e7ab2c02e 100644
> --- a/target/hexagon/helper.h
> +++ b/target/hexagon/helper.h
> @@ -159,6 +159,8 @@ DEF_HELPER_5(insn_cache_op, void, env, i32, int, int, i32)
>  
>  #if !defined(CONFIG_USER_ONLY)
>  DEF_HELPER_4(raise_stack_overflow, void, env, i32, i32, i32)
> +DEF_HELPER_3(data_cache_op, void, env, i32, i32)
> +DEF_HELPER_3(insn_cache_op_check, void, env, i32, i32)
>  DEF_HELPER_2(swi, void, env, i32)
>  DEF_HELPER_2(cswi, void, env, i32)
>  DEF_HELPER_2(ciad, void, env, i32)
> diff --git a/target/hexagon/internal.h b/target/hexagon/internal.h
> index 6def331a83a..d72f9b70241 100644
> --- a/target/hexagon/internal.h
> +++ b/target/hexagon/internal.h
> @@ -59,6 +59,8 @@ void G_NORETURN do_raise_exception(CPUHexagonState *env,
>  })
>  
>  #ifndef CONFIG_USER_ONLY
> +void G_NORETURN hexagon_raise_icinva_tlbmiss(CPUHexagonState *env, uint32_t VA,
> +                                             uintptr_t retaddr);
>  extern const VMStateDescription vmstate_hexagon_cpu;
>  #endif
>  
> diff --git a/target/hexagon/cpu.c b/target/hexagon/cpu.c
> index 3575b31d196..87c6b9680d3 100644
> --- a/target/hexagon/cpu.c
> +++ b/target/hexagon/cpu.c
> @@ -868,6 +868,21 @@ static bool hexagon_tlb_fill(CPUState *cs, vaddr address, int size,
>      do_raise_exception(env, cs->exception_index, env->gpr[HEX_REG_PC], retaddr);
>  }
>  
> +/*
> + * A TLB miss due to icinva reports the faulting page, not the address, and
> + * has its own cause code.
> + */
> +G_NORETURN void hexagon_raise_icinva_tlbmiss(CPUHexagonState *env, uint32_t VA,
> +                                             uintptr_t retaddr)
> +{
> +    CPUState *cs = env_cpu(env);
> +
> +    set_badva_regs(env, VA & TARGET_PAGE_MASK, 0, MMU_INST_FETCH);
> +    cs->exception_index = HEX_EVENT_TLB_MISS_X;
> +    env->cause_code = HEX_CAUSE_TLBMISSX_CAUSE_ICINVA;
> +    do_raise_exception(env, cs->exception_index, env->gpr[HEX_REG_PC], retaddr);
> +}
> +
>  #include "hw/core/sysemu-cpu-ops.h"
>  
>  static const struct SysemuCPUOps hexagon_sysemu_ops = {
> diff --git a/target/hexagon/hexswi.c b/target/hexagon/hexswi.c
> index 96d4a783ed4..c0698fb0c0f 100644
> --- a/target/hexagon/hexswi.c
> +++ b/target/hexagon/hexswi.c
> @@ -914,6 +914,7 @@ void hexagon_cpu_do_interrupt(CPUState *cs)
>          switch (env->cause_code) {
>          case HEX_CAUSE_TLBMISSX_CAUSE_NORMAL:
>          case HEX_CAUSE_TLBMISSX_CAUSE_NEXTPAGE:
> +        case HEX_CAUSE_TLBMISSX_CAUSE_ICINVA:
>              qemu_log_mask(CPU_LOG_MMU,
>                            "TLB miss EX exception (0x%02" PRIx32 ") caught: "
>                            "Cause code (0x%" PRIx32 ") "
> diff --git a/target/hexagon/op_helper.c b/target/hexagon/op_helper.c
> index cdb731160eb..84d1082af8a 100644
> --- a/target/hexagon/op_helper.c
> +++ b/target/hexagon/op_helper.c
> @@ -25,6 +25,7 @@
>  #include "exec/helper-proto.h"
>  #include "exec/mmap-lock.h"
>  #include "exec/target_page.h"
> +#include "exec/tlb-flags.h"
>  #include "exec/translation-block.h"
>  #include "fpu/softfloat.h"
>  #include "exec/cpu-interrupt.h"
> @@ -1659,6 +1660,38 @@ void HELPER(vwhist128qm)(CPUHexagonState *env, int32_t uiV)
>  }
>  
>  #ifndef CONFIG_USER_ONLY
> +void HELPER(data_cache_op)(CPUHexagonState *env, uint32_t RsV,
> +                           uint32_t mmu_idx)
> +{
> +    uintptr_t ra = GETPC();
> +    void *host;
> +
> +    if ((probe_access_flags(env, RsV, 1, MMU_DATA_LOAD, mmu_idx, true,
> +                            &host, ra) & TLB_INVALID_MASK) &&
> +        (probe_access_flags(env, RsV, 1, MMU_DATA_STORE, mmu_idx, true,
> +                            &host, ra) & TLB_INVALID_MASK)) {
> +        /* Not accessible at all, take the exception for a read */
> +        probe_read(env, RsV, 1, mmu_idx, ra);
> +    }

The fact we call probe_access_flags with nonfault == true is a bit
implicit: worth adding a comment.

Also, the fact we use probe_access_flags to benefit from cached TLB
instead of hex_tlb_find_match (which rewalks the Hexagon TLB and thus is
slower) would be worth explaining.

> +}
> +
> +void HELPER(insn_cache_op_check)(CPUHexagonState *env, uint32_t RsV,
> +                                 uint32_t mmu_idx)
> +{
> +    hwaddr phys;
> +    int prot;
> +    uint64_t size;
> +    int32_t excp;
> +
> +    if (!hexagon_cpu_mmu_enabled(env)) {
> +        return;
> +    }
> +    if (!hex_tlb_find_match(env, RsV, MMU_INST_FETCH, &phys, &prot, &size,
> +                            &excp, mmu_idx)) {
> +        hexagon_raise_icinva_tlbmiss(env, RsV, GETPC());
> +    }
> +}
> +

Any reason to call that _check instead of insn_cache_op?

>  void HELPER(raise_stack_overflow)(CPUHexagonState *env, uint32_t slot,
>                                    uint32_t badva, uint32_t pc)
>  {
> diff --git a/tests/functional/hexagon/test_systests.py b/tests/functional/hexagon/test_systests.py
> index 4130c1b4ee1..e4e172645d2 100755
> --- a/tests/functional/hexagon/test_systests.py
> +++ b/tests/functional/hexagon/test_systests.py
> @@ -22,9 +22,9 @@ class SysTestsStandaloneTests(QemuSystemTest):
>  
>      ASSET_TARBALL = Asset(
>          "https://github.com/qualcomm/qemu-hexagon-testing/releases/"
> -        "download/v0.3.1/systests_standalone.tar.gz",
> -        "40163fa94d67a63e5ef645fc83682e4e"
> -        "b56e1d79a9068614055e74f35d4cf70d",
> +        "download/v0.3.8/systests_standalone.tar.gz",
> +        "b94d391052cdced7a88a9a859da7325e"
> +        "d245592976d973e62e10e0d67025a896",
>      )
>  
>      def setUp(self):
> @@ -92,6 +92,10 @@ def test_framelimit(self):
>          exception at the allocframe packet."""
>          self.run_exit_zero("framelimit")
>  
> +    def test_mmu_cacheops(self):
> +        """Cache operations raise TLB miss and privilege exceptions."""
> +        self.run_exit_zero("mmu_cacheops")
> +
>      def test_llsc_on_excp(self):
>          """An exception between a load-locked and the store-conditional
>          clears the reservation."""


