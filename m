Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D2C606A330
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 23:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xXNXRW8a
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbnv2-0003ef-TC; Thu, 10 Dec 2026 18:51:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbnv0-0003e5-JL
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 18:51:22 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbnuy-0000ri-KU
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 18:51:22 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f04f61282dso1393915ad.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 15:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796946679; x=1797551479; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=x5bTrxgXgcIko2DwAN9vM0tuFSXzydX64wNujmI91UI=;
 b=xXNXRW8axp+boYV1DwGYq3cF08Rzf0vF9cSIhLcUIWu4MbbZg+QyAn5a+FAONBtHjo
 G3lvG9lvxB/nRgOAS2BJXiAKVToeJVJ4TJa8drL85W5m8rG1VaoADhZZ13jS868S5WX0
 YrCCn0SQHE4fO0G5xkRjZpcVDiL+Ba5l57wNU1uIilpqX67royM5dhgLRliKhMQ9V3tU
 Vxd1GNW/bjdaYjY8CTeTRUISozR6XOvshRtHOvcKNzxjuqWKxYme5jjlJd+Uw4FzdkVb
 lQ42v3/mtXfas48ATtmKPCFwjsG7JaU3E1YOamTcrdhh6eXkE/s6z5Zm+Vhh1Ya7FxyE
 momA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796946679; x=1797551479;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=x5bTrxgXgcIko2DwAN9vM0tuFSXzydX64wNujmI91UI=;
 b=KFGjRXFxfGrD2wAH/x5QXlSnKxAy6GixY/zY+hNq30aSvaTG7Ctd7y/aFMJzjeELeb
 PH/8T+BgxZVbccNiwJhGnPr9kyZnYtAHwVzrGcRxDkfSVcO+XMD/sgSl+U/GEW+a91bV
 2MaUQ0gwFNwB7ROOQip1lao6o88FHOVF8FZNQxZPN4nkhmjjfUvanwAwfj8WR4Y9Il6K
 Rf/HKmuC5gNwelPSLJ1K9EWaUmC0Rcz+fNAXgfyD/o/gJnnERGaKM1OqoCtE6wXPNSxt
 DYrSII8NfP/K3joO+5cCnijvfzCxduYnxa0h9BTL9ne1Ty/HA46q6I1zYgODiZwjwnwz
 bDYg==
X-Forwarded-Encrypted: i=1;
 AL+hErHHYF9t6q4LI9FxSZ0tflXafBLIg4EpyDawO6EiIc75B0AlbbDIAWwxrEquaoXZQfMVeYIk0sbH3YeE@nongnu.org
X-Gm-Message-State: AB4q+uFaRS1pIcTe6dqnRtRf5GvLWwL6lnIf34jutY+BeNpNEzqgrRfX
 WLQu4HpKHKslCofaq0a3wM6CMxmv448laMJ8beizzqlhq7NHDQpFRGGNQdTWLL5Mwuc=
X-Gm-Gg: AZFdTZdaEyIxfW21LOYmBuiDyhA8qepPSjq/2obez7ZgJXaQFxo5Dz5s43sAyaL0J95
 52+hLiZVjblRzQk1gXSaVU0ky2Dq2TYI1pjHheZ2UzpDvmvMlAlEmLV7soElDxIzShlI6DJevHZ
 A77ZWoCIBh3KAzd1DngyJkxMBXDwbk5ZxG6t7eHFxZuGb7BRqeiPeohoOQqfhEPV5f1alx8nHbx
 zeIM1t2yIwtFXz4p93J3/dkScx/6PLAdPhdnnnUvcATBIXfU1g8kpUV5BJQ3r2dHpiaqIq7V1Xi
 oY+ZtsfdGiqnUfSZRfDjXenbHdshSeA0lF2CvdDoktBGKBxsYPMLnKw9HJ51EDIFLdbYbTHhk/1
 h95R8wOB+QJLPTcnLlIMxFwsUnBC5Oz3/WBQixEj8JDCNOiZLs/u3ZmM0U1vtL0LG9YCHckF0Rf
 xI7UtCA9cSRJdI3TwdflhW3P9Rn+hwZezP2PHqoui/AuBxdm8IVtRvxQ5xaloqJm3+cY8Yh6y3x
 yCjam8YT0ZMXRLyv68mKJzwyuWn9KdpmIkHVz3sAYHF4OtzMJ5xC0ifxgtI1v3XUDcUFEPPxm3k
 GLNJxFxYf75jy5MJFEwsFgmVGb0wX7WTmqasw0aHLkcmTIOcd4QhICLjnJS2gr6BI0EtwJ+YESw
 LVRGRbdIbhW+YIw3BBxurPcNI4b7K/g==
X-Received: by 2002:a17:902:ecc9:b0:2f0:8965:58e0 with SMTP id
 d9443c01a7336-2f47b58a4c8mr9276185ad.4.1796946678917; 
 Thu, 10 Dec 2026 15:51:18 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f47d976410sm3062525ad.17.2026.12.10.15.51.15
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 15:51:18 -0800 (PST)
Message-ID: <840ef546-ac3e-4447-9af9-0eeeca967e49@linaro.org>
Date: Fri, 11 Dec 2026 10:51:12 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 04/10] target/arm: helper, translate-a64: BTYPE check
 for BTIE
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
 <20261207154607.18329-5-mohamed.mediouni@linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261207154607.18329-5-mohamed.mediouni@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x629.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

On 12/8/26 02:46, Mohamed Mediouni wrote:
> Implement a runtime check that incorporates
> enhanced guarded pages.
> 
> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> ---
>   target/arm/tcg/helper-a64-defs.h |  2 +-
>   target/arm/tcg/helper-a64.c      | 30 +++++++++++++++++++++++++++---
>   target/arm/tcg/translate-a64.c   | 13 +++++++++++--
>   3 files changed, 39 insertions(+), 6 deletions(-)
> 
> diff --git a/target/arm/tcg/helper-a64-defs.h b/target/arm/tcg/helper-a64-defs.h
> index c1e5d86b27..a64bb67d00 100644
> --- a/target/arm/tcg/helper-a64-defs.h
> +++ b/target/arm/tcg/helper-a64-defs.h
> @@ -129,7 +129,7 @@ DEF_HELPER_4(cpyfp, void, env, i32, i32, i32)
>   DEF_HELPER_4(cpyfm, void, env, i32, i32, i32)
>   DEF_HELPER_4(cpyfe, void, env, i32, i32, i32)
>   
> -DEF_HELPER_FLAGS_1(guarded_page_check, TCG_CALL_NO_WG, void, env)
> +DEF_HELPER_FLAGS_3(guarded_page_check, TCG_CALL_NO_WG, void, env, i32, i32)
>   DEF_HELPER_FLAGS_2(guarded_page_br, TCG_CALL_NO_RWG, void, env, vaddr)
>   
>   DEF_HELPER_FLAGS_5(gvec_fdiv_h, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, fpst, i32)
> diff --git a/target/arm/tcg/helper-a64.c b/target/arm/tcg/helper-a64.c
> index fdfa220574..7e96f25033 100644
> --- a/target/arm/tcg/helper-a64.c
> +++ b/target/arm/tcg/helper-a64.c
> @@ -1750,7 +1750,24 @@ static bool is_guarded_page(CPUARMState *env, vaddr addr, uintptr_t ra)
>   #endif
>   }
>   
> -void HELPER(guarded_page_check)(CPUARMState *env)
> +static bool is_enhanced_guarded_page(CPUARMState *env, vaddr addr, uintptr_t ra)
> +{
> +#ifdef CONFIG_USER_ONLY
> +    return false;
> +#else
> +    CPUTLBEntryFull *full;
> +    void *host;
> +    int mmu_idx = cpu_mmu_index(env_cpu(env), true);
> +    int flags = probe_access_full(env, addr, 0, MMU_INST_FETCH, mmu_idx,
> +                                  false, &host, &full, ra);
> +
> +    assert(!(flags & TLB_INVALID_MASK));
> +    return full->extra.arm.enhanced_guarded;
> +#endif
> +}
> +
> +void HELPER(guarded_page_check)(CPUARMState *env,
> +    uint32_t btype_ok_bti, uint32_t btype_ok_btie)
>   {
>       /*
>        * We have already verified that bti is enabled, and that the
> @@ -1758,9 +1775,16 @@ void HELPER(guarded_page_check)(CPUARMState *env)
>        * the beginning of a block, so PC is always up-to-date and
>        * no unwind is required.
>        */
> -    if (is_guarded_page(env, env->pc, 0)) {
> -        raise_exception(env, EXCP_UDEF, syn_btitrap(env->btype),
> +    if (is_enhanced_guarded_page(env, env->pc, 0)) {
> +        if (!btype_ok_btie) {
> +            raise_exception(env, EXCP_UDEF, syn_btitrap(env->btype),
> +                        exception_target_el(env));
> +        }
> +    } else if (is_guarded_page(env, env->pc, 0)) {
> +        if (!btype_ok_bti) {
> +            raise_exception(env, EXCP_UDEF, syn_btitrap(env->btype),
>                           exception_target_el(env));
> +        }
>       }
>   }

Per comments vs patch 1, guarded_page_check should have exactly one page 
lookup, not two.	


>   
> diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
> index 851dbb7817..4c222e4128 100644
> --- a/target/arm/tcg/translate-a64.c
> +++ b/target/arm/tcg/translate-a64.c
> @@ -11257,8 +11257,17 @@ static void aarch64_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
>                * We can check all but the guarded page check here;
>                * defer the latter to a helper.
>                */
> -            if (btype && !btype_destination_ok(insn, s->bt, btype)) {
> -                gen_helper_guarded_page_check(tcg_env);
> +            int32_t btype_ok_bti = btype_destination_ok(insn, s->bt, btype);
> +            int32_t btype_ok_btie = true;
> +
> +            if (dc_isar_feature(aa64_btie, s)) {
> +                btype_ok_btie = btype_destination_ok_btie(insn, btype);
> +            }
> +
> +            if (btype && (!btype_ok_bti || !btype_ok_btie)) {
> +                gen_helper_guarded_page_check(tcg_env,
> +                    tcg_constant_i32(btype_ok_bti),
> +                    tcg_constant_i32(btype_ok_btie));
This is becoming ugly enough that it might be better to pass the whole 
insn to the helper for verification.

This might simplify some other things as well, requiring only (btype != 
0) in tb_flags, instead of all 3 bits.  The pending goto_jc patch set 
might be helped by this.

I guess we'd still want to filter by the complete set of insns that can 
accept any non-zero btype, of which there are only a handful.


r~

